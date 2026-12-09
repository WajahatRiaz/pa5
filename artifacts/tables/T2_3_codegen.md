| model | build | kernel | ymm | zmm | vfmadd | ParallelLaunch | kernel ms |
|---|---|---|---|---|---|---|---|
| resnet18 | unscheduled | fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1 | 316 | 0 | 27 | 0 | 208.2 |
| resnet18 | dlight | fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1 | 1178 | 488 | 27 | 1 | 107.5 |
| resnet18 | tuned | fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1 | 2038 | 1432 | 448 | 1 | 2.531 |
| gpt2 | unscheduled | fused_matmul4_add5 | 48 | 0 | 14 | 0 | nan |
| gpt2 | dlight | fused_matmul4_add5 | 0 | 0 | 32 | 1 | 3,514 |
| gpt2 | tuned | fused_matmul4_add5 | 388 | 0 | 24 | 1 | 85.6 |
