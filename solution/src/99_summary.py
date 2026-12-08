# %% [markdown]
# ## Verification summary and submission files
# Writes `verification_<session>.json` next to `env_<session>.txt` and lists everything produced in `WORK`
# (figures, tables, IR / code dumps, logs) — these, plus this notebook with outputs, go into the ZIP.
# Files larger than 50 MB (`.gguf`, `.tflite`, compiled libraries) are excluded; the README lists the commands
# that recreate them.

# %%
for k, v in RESULTS.items():
    status = 'MANUAL' if v['pass'] is None else ('PASS' if v['pass'] else 'FAIL')
    print('{:6s} {}: {}'.format(status, k, v['detail'][:120]))
(WORK / 'verification_{}.json'.format(SESSION)).write_text(json.dumps(RESULTS, indent=2))
failed = [k for k, v in RESULTS.items() if v['pass'] is False]
print('\nAll automated checks passed.' if not failed else '\nFailed: {}'.format(failed))

small = [p for p in WORK.rglob('*') if p.is_file() and p.stat().st_size <= 50e6 and 'tuning' not in p.parts]
print('\n{} files <= 50 MB in {} (zip these):'.format(len(small), WORK))
for sub in ['tables', 'figures', 'results', 'ir', 'logs']:
    print('  {:8s} {} files'.format(sub, sum(1 for p in small if sub in p.parts)))
sh('cd {} && zip -q -r submission_{}.zip . -x "models/*.gguf" "models/*.tflite" "models/*.pt2" "*.so" '
   '"tuning/*/logs/*" "*.zip"'.format(WORK, SESSION), check=False)
print('created', WORK / 'submission_{}.zip'.format(SESSION))
