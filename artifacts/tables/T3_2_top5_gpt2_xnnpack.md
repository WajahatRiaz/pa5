| node type | count | avg ms | % |
|---|---|---|---|
| Fully Connected (NC, F32) GEMM | 5 | 136.3 | 93.02 |
| GELU | 12 | 5.195 | 3.546 |
| Batch Matrix Multiply (NC, F32) GEMM | 2 | 1.82 | 1.242 |
| Binary Elementwise (ND) | 18 | 1.281 | 0.874 |
| Slice (ND, X32) | 3 | 0.666 | 0.455 |
