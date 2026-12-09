| candidate | weights (MB) | KV cache 2048 (MB) | overhead (MB) | total (MB) | vs 1 GB |
|---|---|---|---|---|---|
| Q4_K_M, f16 KV, ub512, repack | 1,111 | 58.72 | 445.1 | 1,615 | over |
| Q4_K_M, q8_0 KV, ub128, no repack | 1,111 | 31.2 | 156.3 | 1,299 | over |
| Q3_K_M+imat, q8_0 KV, ub128, repack | 918.5 | 31.2 | 156.3 | 1,106 | over |
| Q3_K_M+imat, q8_0 KV, ub128, no repack | 918.5 | 31.2 | 156.3 | 1,106 | over |
| Q2_K+imat, q8_0 KV, ub128, no repack | 746.9 | 31.2 | 156.3 | 934.4 | fits |
| 0.5B Q8_0, q8_0 KV, ub128, no repack | 669.8 | 13.37 | 148 | 831.1 | fits |
