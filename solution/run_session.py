"""
Run one session of the solution headlessly, without Jupyter.

The cell files in src/ are concatenated in the same order build_notebook.py uses (helper modules
marked '@' are inlined, as in the notebook) and executed in a single namespace, so a headless run
and a notebook run see exactly the same code.

    AI624_SESSION=tvm python run_session.py

Environment variables: AI624_SESSION (tvm|litert|llamacpp), AI624_WORK (output directory),
AI624_RUN_TUNING / AI624_RUN_PERPLEXITY / AI624_RUN_LLAMA_BENCH ('0' switches a long job off).
"""
import os
import pathlib
import sys
import traceback

HERE = pathlib.Path(__file__).parent
sys.path.insert(0, str(HERE / 'src'))

from build_notebook import ORDER, SRC


def source_text():
    parts = []
    for name in ORDER:
        if name.startswith('@'):
            text = (SRC / name[1:]).read_text().split("\nif __name__ == '__main__':")[0]
        else:
            text = (SRC / name).read_text()
        parts.append('# ===== {} =====\n{}'.format(name, text))
    return '\n\n'.join(parts)


def main():
    session = os.environ.get('AI624_SESSION', 'tvm')
    script = HERE / '_session_{}.py'.format(session)
    script.write_text(source_text())
    ns = {'__name__': '__main__', '__file__': str(script)}
    try:
        exec(compile(script.read_text(), str(script), 'exec'), ns)
    except Exception:
        traceback.print_exc()
        return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
