| candidate | calculated (MB) | measured peak RSS (MB) | calc error (%) | decode tg64 @ d2048, 2 thr (tok/s) | WikiText-2 PPL | meets all constraints |
|---|---|---|---|---|---|---|
| Q4_K_M, f16 KV, ub512, repack | 1,615 | 2,179 | 25.87 | 14.1 | 9.557 | no |
| Q4_K_M, q8_0 KV, ub128, no repack | 1,299 | 1,265 | -2.686 | 10.5 | 9.571 | no |
| Q3_K_M+imat, q8_0 KV, ub128, repack | 1,106 | 1,452 | 23.83 | 12.12 | 10.16 | no |
| Q3_K_M+imat, q8_0 KV, ub128, no repack | 1,106 | 1,072 | -3.172 | 11.07 | 10.15 | no |
| Q2_K+imat, q8_0 KV, ub128, no repack | 934.4 | 900.4 | -3.77 | 13.11 | 12.97 | yes |
| 0.5B Q8_0, q8_0 KV, ub128, no repack | 831.1 | 775.3 | -7.207 | 22.91 | 14.37 | yes |
