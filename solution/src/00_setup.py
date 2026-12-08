# %% [markdown]
# # AI624 Assignment 5 — Solution Notebook
# **ML Compilation and Edge Runtimes: TVM, LiteRT and llama.cpp**
#
# This notebook solves every task of PA5. It keeps the structure of the course tutorial
# notebook (`pa5_tutorial.ipynb`): the same configuration cell, helpers, install step, working
# directory, evaluation data and model export, followed by one section per task.
#
# | `SESSION` | Tasks solved in this session |
# |---|---|
# | `'tvm'` | Task 1, Task 2, Task 4 (TVM half) |
# | `'litert'` | Task 1, Task 3, Task 4 (LiteRT half) |
# | `'llamacpp'` | Tasks 5, 6, 7, 8, 9 |
#
# **How to run (Kaggle, CPU, Internet on):** make one copy of this notebook per session, set
# `SESSION` in the configuration cell, and *Run All*. Long jobs (MetaSchedule tuning, perplexity
# sweeps) are switched on by flags in the configuration cell so that a first run finishes quickly.
#
# Every cell that produces a number for `results.md` also saves it under `WORK/results/` (JSON)
# and `WORK/tables/` (Markdown), and every IR / code / profiler dump goes to `WORK/ir/` or
# `WORK/logs/`, which is what the submission ZIP must contain.

# %% [markdown]
# ## Configuration
# * `NUM_THREADS = 2` — all timings use 2 threads (assignment rule).
# * `RUN_TUNING` — run the fixed MetaSchedule budget of T2.4 (ResNet-18: 512 trials, GPT-2: 224 trials).
#   Takes 1.5–3 h on Kaggle; tuning records are saved, so later runs rebuild with `tune_trials=0`.
# * `RUN_PERPLEXITY` — run the T8/T9 perplexity sweeps (≈ 1 h with all vCPUs).
# * `RUN_LLAMA_BENCH` — run the T7.2 / T9 `llama-bench` sweeps (≈ 30–45 min).

# %%
# ===================== Configuration =====================
import os
_flag = lambda name, default='1': os.environ.get(name, default) not in ('0', 'false', 'False')
SESSION = os.environ.get('AI624_SESSION') or 'tvm'   # 'tvm' | 'litert' | 'llamacpp'
NUM_THREADS = 2            # every reported timing uses 2 threads
WORK_DIR = os.environ.get('AI624_WORK') or None      # None = platform default
PIN_CPUS = None            # e.g. [0, 2] on a laptop
RUN_TUNING = _flag('AI624_RUN_TUNING')          # T2.4 MetaSchedule tuning (long, run once; records are reused)
RUN_PERPLEXITY = _flag('AI624_RUN_PERPLEXITY')  # T8.1 / T8.2 / T9 perplexity runs (long)
RUN_LLAMA_BENCH = _flag('AI624_RUN_LLAMA_BENCH')  # T7.2 / T9 llama-bench sweeps (long)
SEED = 0

PINS = {
    'apache-tvm': '0.25.0',
    'apache-tvm-ffi': '0.1.12',
    'ai-edge-litert': '2.2.0',
    'litert-torch': '0.9.4',
    'ai-edge-quantizer': '0.9.0',
    'ai-edge-model-explorer': '0.1.34',
}
LLAMA_CPP_TAG = 'b12223'
BENCHMARK_MODEL_URL = ('https://storage.googleapis.com/tensorflow-nightly-public/prod/'
                       'tensorflow/release/lite/tools/nightly/latest/linux_x86-64_benchmark_model')

# %% [markdown]
# ## Helpers (from the tutorial, plus result-saving helpers)
# * `sh(cmd)` runs a shell command and returns its output.
# * `check(id, ok, detail)` records a verification result.
# * `bench(fn)` = assignment timing rule: 10 warm-up runs, 20 timed runs, median in ms.
# * `save_result(task, dict)` / `save_table(name, rows, header)` write JSON and Markdown tables
#   that are pasted into `results.md`.

# %%
# ===================== Helpers =====================
import os, sys, subprocess, time, json, platform, statistics, collections, re, pathlib, shlex, tempfile

os.environ['OMP_NUM_THREADS'] = str(NUM_THREADS)     # must be set before torch / TVM start
os.environ['TVM_NUM_THREADS'] = str(NUM_THREADS)

ON_KAGGLE = os.path.isdir('/kaggle/working') or 'KAGGLE_KERNEL_RUN_TYPE' in os.environ
ON_COLAB = 'COLAB_RELEASE_TAG' in os.environ
PLATFORM = 'kaggle' if ON_KAGGLE else ('colab' if ON_COLAB else 'local')
if PIN_CPUS:
    os.sched_setaffinity(0, PIN_CPUS)
print('Platform: {}, session: {}, python: {}, CPUs usable: {}'.format(
    PLATFORM, SESSION, sys.executable, sorted(os.sched_getaffinity(0))))


def sh(cmd, quiet=False, tail=None, check=True):
    """Run a shell command; stream (or summarize) its output and return it as a string."""
    p = subprocess.Popen(cmd, shell=True, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, text=True)
    lines = []
    for line in p.stdout:
        lines.append(line)
        if not quiet and tail is None:
            print(line, end='')
    rc = p.wait()
    if not quiet and tail is not None:
        print(''.join(lines[-tail:]), end='')
    if check and rc != 0:
        raise RuntimeError('Command failed ({}): {}\n{}'.format(rc, cmd, ''.join(lines[-30:])))
    return ''.join(lines)


RESULTS = {}


def check(test_id, ok, detail=''):
    RESULTS[test_id] = {'pass': bool(ok), 'detail': str(detail)}
    print('[{}] {}: {}'.format('PASS' if ok else 'FAIL', test_id, detail))
    return ok


def bench(fn, warmup=10, runs=20):
    """Median latency of fn() in ms: 10 warm-up + 20 timed runs (assignment profiling rule)."""
    for _ in range(warmup):
        fn()
    ts = []
    for _ in range(runs):
        t0 = time.perf_counter()
        fn()
        ts.append(time.perf_counter() - t0)
    return {'median_ms': statistics.median(ts) * 1e3,
            'min_ms': min(ts) * 1e3, 'max_ms': max(ts) * 1e3, 'warmup': warmup, 'runs': runs}


def spec(name):
    v = PINS.get(name)
    return '{}=={}'.format(name, v) if v else name


def pip_install(*pkgs):
    sh('{} -m pip install -q {}'.format(sys.executable, ' '.join(pkgs)), tail=5)


def save_result(task, data):
    """Merge `data` into WORK/results/<task>.json (numbers quoted in results.md)."""
    path = WORK / 'results' / '{}.json'.format(task)
    old = json.loads(path.read_text()) if path.exists() else {}
    old.update(data)
    path.write_text(json.dumps(old, indent=2, default=str))
    return path


def md_table(header, rows):
    """Render a Markdown table (header: list of column names, rows: list of lists)."""
    fmt = lambda v: '{:,.4g}'.format(v) if isinstance(v, float) else str(v)
    out = ['| ' + ' | '.join(header) + ' |', '|' + '---|' * len(header)]
    out += ['| ' + ' | '.join(fmt(v) for v in r) + ' |' for r in rows]
    return '\n'.join(out)


def save_table(name, header, rows, show=True):
    """Write WORK/tables/<name>.md and print it."""
    text = md_table(header, rows)
    (WORK / 'tables' / '{}.md'.format(name)).write_text(text + '\n')
    if show:
        print(text)
    return text

# %% [markdown]
# ## Install (run before anything imports `torch`)

# %%
# ===================== Install =====================
import urllib.request
try:
    urllib.request.urlopen('https://pypi.org/simple/pip/', timeout=15)
except Exception as e:
    raise RuntimeError('No internet access ({}). On Kaggle: Settings -> Internet -> On.'.format(e))

import importlib.util
if importlib.util.find_spec('torch') is None or importlib.util.find_spec('torchvision') is None:
    pip_install("'torch<2.14'", 'torchvision', '--index-url https://download.pytorch.org/whl/cpu')
base = {'transformers': 'transformers', 'PIL': 'pillow', 'numpy': 'numpy', 'matplotlib': 'matplotlib'}
missing = [pkg for mod, pkg in base.items() if importlib.util.find_spec(mod) is None]
if missing:
    pip_install(*missing)

explorer = [] if ON_KAGGLE else [spec('ai-edge-model-explorer')]
if SESSION == 'tvm':
    pip_install(spec('apache-tvm'), spec('apache-tvm-ffi'), *explorer,
                'datasets', 'xgboost', 'psutil', 'cloudpickle')
    probe = sh('{} -c "import tvm, tvm_ffi; print(tvm.__version__, tvm_ffi.__version__)"'.format(
        sys.executable), quiet=True, check=False)
    print('fresh-process import:', probe.strip()[-300:])
    if 'undefined symbol' in probe:
        raise RuntimeError('apache-tvm and apache-tvm-ffi do not match; reinstall with the PINS above.')
elif SESSION == 'litert':
    pip_install(spec('ai-edge-litert'), spec('litert-torch'),
                spec('ai-edge-quantizer'), *explorer, 'datasets')
elif SESSION == 'llamacpp':
    pip_install('sentencepiece', 'datasets', 'huggingface_hub', 'cmake')
else:
    raise ValueError('SESSION must be tvm, litert, or llamacpp')

# %% [markdown]
# ## Working directory
# `WORK` keeps results (`data/ models/ ir/ logs/ tuning/ results/ tables/ figures/`);
# `SCRATCH` keeps large rebuildable files (llama.cpp build, Imagenette, Qwen GGUFs).

# %%
# ===================== Working directory =====================
if WORK_DIR:
    WORK = pathlib.Path(WORK_DIR)
elif ON_KAGGLE:
    WORK = pathlib.Path('/kaggle/working/ai624_a5')
elif ON_COLAB:
    WORK = pathlib.Path('/content/ai624_a5')
else:
    WORK = pathlib.Path.home() / 'ai624' / 'work'
SCRATCH = (pathlib.Path.home() / 'ai624' / 'scratch' if PLATFORM == 'local'
           else pathlib.Path(tempfile.gettempdir()) / 'ai624_scratch')
for sub in ['data', 'models', 'ir', 'logs', 'tuning', 'results', 'tables', 'figures']:
    (WORK / sub).mkdir(parents=True, exist_ok=True)
SCRATCH.mkdir(parents=True, exist_ok=True)
print('WORK:   ', WORK)
print('SCRATCH:', SCRATCH)

# %% [markdown]
# ## Environment report (C1)
# Saves `lscpu`, `free -h`, Python and package versions to `env_<session>.txt` — this is what the
# *Environment* section of `results.md` quotes. The `Flags` line (avx2 / avx512f / fma) is needed in
# T2.3 and the cache sizes (L1d, L2, L3) in T7.3.

# %%
def env_report():
    pattern = 'torch|transformers|tvm|litert|quantizer|model-explorer|numpy|gguf|jax|xgboost'
    parts = ['session: ' + SESSION,
             'python: ' + sys.version.split()[0],
             'platform: ' + platform.platform(),
             'vcpus: {}'.format(os.cpu_count()),
             'threads used: {}'.format(NUM_THREADS),
             sh('lscpu', quiet=True),
             sh('free -h', quiet=True),
             sh('{} -m pip list 2>/dev/null | grep -i -E {}'.format(sys.executable, shlex.quote(pattern)),
                quiet=True, check=False)]
    text = '\n'.join(parts)
    (WORK / 'env_{}.txt'.format(SESSION)).write_text(text)
    return text


report = env_report()
print(report[:1500])
CPU_MODEL = re.search(r'Model name:\s*(.*)', report).group(1).strip()
CACHES = dict(re.findall(r'^(L1d|L1i|L2|L3) cache:\s*(.*)$', report, re.M))
save_result('environment', {'cpu': CPU_MODEL, 'vcpus': os.cpu_count(), 'caches': CACHES,
                            'python': sys.version.split()[0], 'session': SESSION})
has_gpu = sh('nvidia-smi -L', quiet=True, check=False).strip().startswith('GPU')
check('C1 environment report', (not has_gpu) and os.cpu_count() >= 2,
      '{}, {} vCPUs, GPU present: {}'.format(PLATFORM, os.cpu_count(), has_gpu))

# %% [markdown]
# ## Evaluation data (C2)
# * `images_200.npy`: 200 Imagenette val images (20 per class), resize 256 → centre-crop 224, ImageNet normalisation.
# * `wikitext_windows.npy`: 50 non-overlapping windows of 128 GPT-2 tokens (WikiText-2 raw test).
# * `wiki.test.raw` for `llama-perplexity`; `calib.train.txt` (training split) for `llama-imatrix`.

# %%
import numpy as np

IMG_NPY = WORK / 'data' / 'images_200.npy'
LBL_NPY = WORK / 'data' / 'labels_200.npy'
TXT_NPY = WORK / 'data' / 'wikitext_windows.npy'
WIKI_RAW = WORK / 'data' / 'wiki.test.raw'
CALIB = WORK / 'data' / 'calib.train.txt'
IMAGENETTE_URL = 'https://s3.amazonaws.com/fast-ai-imageclas/imagenette2-320.tgz'


def prepare_images():
    if IMG_NPY.exists():
        return np.load(IMG_NPY)
    import tarfile
    from PIL import Image
    tgz = SCRATCH / 'imagenette2-320.tgz'
    if not tgz.exists():
        urllib.request.urlretrieve(IMAGENETTE_URL, tgz)
    with tarfile.open(tgz) as tf:
        try:
            tf.extractall(SCRATCH / 'imagenette', filter='data')
        except TypeError:
            tf.extractall(SCRATCH / 'imagenette')
    val = SCRATCH / 'imagenette' / 'imagenette2-320' / 'val'
    mean = np.array([0.485, 0.456, 0.406], np.float32)[:, None, None]
    std = np.array([0.229, 0.224, 0.225], np.float32)[:, None, None]
    arrays, labels = [], []
    for k, cls in enumerate(sorted(p for p in val.iterdir() if p.is_dir())):
        for f in sorted(cls.glob('*.JPEG'))[:20]:
            im = Image.open(f).convert('RGB')
            w, h = im.size
            s = 256 / min(w, h)
            im = im.resize((round(w * s), round(h * s)), Image.BILINEAR)
            w, h = im.size
            l, t = (w - 224) // 2, (h - 224) // 2
            im = im.crop((l, t, l + 224, t + 224))
            a = np.asarray(im, np.float32).transpose(2, 0, 1) / 255.0
            arrays.append((a - mean) / std)
            labels.append(k)
    x = np.stack(arrays).astype(np.float32)
    np.save(IMG_NPY, x)
    np.save(LBL_NPY, np.array(labels))
    return x


def prepare_text():
    if TXT_NPY.exists() and WIKI_RAW.exists() and CALIB.exists():
        return np.load(TXT_NPY)
    from datasets import load_dataset
    from transformers import AutoTokenizer
    test = load_dataset('Salesforce/wikitext', 'wikitext-2-raw-v1', split='test')
    train = load_dataset('Salesforce/wikitext', 'wikitext-2-raw-v1', split='train')
    test_text = ''.join(test['text'])
    WIKI_RAW.write_text(test_text)
    CALIB.write_text(''.join(train['text'][:5000]))       # calibration text never overlaps the test split
    tok = AutoTokenizer.from_pretrained('openai-community/gpt2')
    ids = tok(test_text)['input_ids']
    windows = np.array(ids[:50 * 128], dtype=np.int64).reshape(50, 128)
    np.save(TXT_NPY, windows)
    return windows


windows = prepare_text()
ok = windows.shape == (50, 128) and WIKI_RAW.exists() and CALIB.exists()
if SESSION in ('tvm', 'litert'):
    images = prepare_images()
    ok = ok and images.shape == (200, 3, 224, 224)
    check('C2 evaluation data', ok, 'images {}, windows {}'.format(images.shape, windows.shape))
else:
    check('C2 evaluation data', ok, 'windows {}, text files present'.format(windows.shape))

# %% [markdown]
# ## Exporting the models (C3, C4) — the starting point of Tasks 1–4
# `torch.export.export` traces one forward pass into an `ExportedProgram` (ATen graph, static shapes,
# weights lifted to graph inputs). GPT-2 is wrapped so that the export is a single forward pass over
# 128 tokens that returns only the logits, with `use_cache=False` and eager attention.

# %%
if SESSION in ('tvm', 'litert'):
    import torch, torchvision
    from transformers import GPT2LMHeadModel

    torch.manual_seed(SEED)
    torch.set_num_threads(NUM_THREADS)

    class GPT2Logits(torch.nn.Module):
        """GPT-2 small -> logits only. use_cache=False removes the KV-cache outputs and
        attn_implementation='eager' keeps matmul/scale/mask/softmax/matmul as separate ops."""
        def __init__(self):
            super().__init__()
            self.m = GPT2LMHeadModel.from_pretrained(
                'openai-community/gpt2', attn_implementation='eager').eval()

        def forward(self, input_ids):
            return self.m(input_ids=input_ids, use_cache=False).logits

    resnet = torchvision.models.resnet18(
        weights=torchvision.models.ResNet18_Weights.IMAGENET1K_V1).eval()
    gpt2 = GPT2Logits().eval()

    x_img = torch.from_numpy(images[:1].copy())          # fixed input 1 x 3 x 224 x 224
    x_ids = torch.from_numpy(windows[:1].copy())         # fixed input 1 x 128 tokens

    with torch.no_grad():
        ep_resnet = torch.export.export(resnet, (x_img,))
        ep_gpt2 = torch.export.export(gpt2, (x_ids,))
        d_r = (ep_resnet.module()(x_img) - resnet(x_img)).abs().max().item()
        d_g = (ep_gpt2.module()(x_ids) - gpt2(x_ids)).abs().max().item()

    check('C3 ResNet-18 export', d_r < 1e-4, 'max abs diff {:.2e}'.format(d_r))
    check('C4 GPT-2 export', d_g < 1e-3, 'max abs diff {:.2e}'.format(d_g))
