| kernel | ms / run | calls / run | % of kernel time |
|---|---|---|---|
| transpose3 | 206.3 | 1 | 35.38 |
| matmul6 | 124.2 | 1 | 21.31 |
| fused_matmul4_add5 | 83.82 | 12 | 14.38 |
| fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13 | 56.07 | 12 | 9.619 |
| fused_matmul5_add4 | 50.39 | 12 | 8.645 |
