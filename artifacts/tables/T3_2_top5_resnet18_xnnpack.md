| node type | count | avg ms | % |
|---|---|---|---|
| Convolution (NHWC, F32) IGEMM | 19 | 14.12 | 96.16 |
| PADV2 | 1 | 0.296 | 2.016 |
| Max Pooling (NHWC, F32) | 1 | 0.08 | 0.545 |
| Unary Elementwise (NC) | 8 | 0.061 | 0.415 |
| Transpose (ND, X32) Transpose | 1 | 0.052 | 0.354 |
