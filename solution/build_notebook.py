"""
Assemble PA5_Solution.ipynb from the cell files in src/ (jupytext "percent" format: '# %%' starts a code
cell, '# %% [markdown]' a Markdown cell). The two helper modules (pa5_llm_analysis.py, pa5_dequant.py are
importable on their own) are inlined as code cells so the notebook is self-contained on Kaggle.

    python build_notebook.py            ->  PA5_Solution.ipynb
"""
import json
import pathlib
import re

HERE = pathlib.Path(__file__).parent
SRC = HERE / 'src'
ORDER = ['00_setup.py', 't1_export.py', 't2_tvm.py', 't3_litert.py', 't4_compare.py',
         '@pa5_llm_analysis.py', 't5_gguf.py', 't6_ggml_graph.py', 't7_roofline.py',
         't8_t9_accuracy_budget.py', '99_summary.py']


def percent_cells(text):
    parts = re.split(r'^# %%(.*)$', text, flags=re.M)
    cells = []
    for i in range(1, len(parts), 2):
        body = parts[i + 1].strip('\n')
        if '[markdown]' in parts[i]:
            body = '\n'.join(re.sub(r'^# ?', '', l) for l in body.splitlines())
            cells.append(('markdown', body))
        elif body.strip():
            cells.append(('code', body))
    return cells


def module_cell(path):
    """Inline a helper module: drop its `if __name__ == '__main__':` block."""
    text = path.read_text()
    text = text.split("\nif __name__ == '__main__':")[0].rstrip() + '\n'
    title = '### Helper module `{}` (calculations used in Part B)\nPure functions: block formats and bits/weight, ' \
            'reading tensor types with gguf-py, bytes per token, KV cache, roofline, and a re-implementation of ' \
            "llama-quantize's tensor-type mix rules used for the size predictions.".format(path.name)
    return [('markdown', title), ('code', text)]


def to_nb(cells):
    nb_cells = []
    for i, (kind, src) in enumerate(cells):
        lines = src.splitlines(keepends=True)
        c = {'cell_type': kind, 'id': 'cell-{:03d}'.format(i), 'metadata': {}, 'source': lines}
        if kind == 'code':
            c.update({'execution_count': None, 'outputs': []})
        nb_cells.append(c)
    return {'cells': nb_cells, 'metadata': {
        'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'name': 'python3'},
        'language_info': {'name': 'python', 'pygments_lexer': 'ipython3'}},
        'nbformat': 4, 'nbformat_minor': 5}


cells = []
for name in ORDER:
    if name.startswith('@'):
        cells += module_cell(SRC / name[1:])
    else:
        cells += percent_cells((SRC / name).read_text())
out = HERE / 'PA5_Solution.ipynb'
out.write_text(json.dumps(to_nb(cells), indent=1, ensure_ascii=False))
print('wrote', out, len(cells), 'cells')
