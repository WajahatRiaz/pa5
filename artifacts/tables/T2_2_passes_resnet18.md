| stage | Relax ops in main | R.call_tir sites | fused-function calls | PrimFuncs |
|---|---|---|---|---|
| import | 72 | 0 | 0 | 0 |
| LegalizeOps | 0 | 72 | 0 | 32 |
| AnnotateTIROpPattern | 0 | 72 | 0 | 32 |
| FuseOps | 0 | 25 | 18 | 32 |
| FuseTIR | 0 | 42 | 0 | 28 |
| DeadCodeElimination | 0 | 42 | 0 | 28 |
