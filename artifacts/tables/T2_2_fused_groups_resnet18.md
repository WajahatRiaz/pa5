| fused PrimFunc | original operators (in order) | their patterns |
|---|---|---|
| fused_batch_norm_relu | batch_norm → relu | Injective / ElemWise |
| fused_batch_norm1_relu1 | batch_norm1 → relu1 | Injective / ElemWise |
| fused_batch_norm1_add_relu1 | batch_norm1 → add → relu1 | Injective / ElemWise / ElemWise |
| fused_batch_norm2_relu2 | batch_norm2 → relu2 | Injective / ElemWise |
| fused_batch_norm2_batch_norm2_add1_relu2 | batch_norm2 → batch_norm2 → add1 → relu2 | Injective / Injective / ElemWise / ElemWise |
| fused_batch_norm2_add1_relu2 | batch_norm2 → add1 → relu2 | Injective / ElemWise / ElemWise |
| fused_batch_norm3_relu3 | batch_norm3 → relu3 | Injective / ElemWise |
| fused_batch_norm3_batch_norm3_add2_relu3 | batch_norm3 → batch_norm3 → add2 → relu3 | Injective / Injective / ElemWise / ElemWise |
| fused_batch_norm3_add2_relu3 | batch_norm3 → add2 → relu3 | Injective / ElemWise / ElemWise |
| fused_batch_norm4_relu4 | batch_norm4 → relu4 | Injective / ElemWise |
| fused_batch_norm4_batch_norm4_add3_relu4 | batch_norm4 → batch_norm4 → add3 → relu4 | Injective / Injective / ElemWise / ElemWise |
| fused_batch_norm4_add3_relu4 | batch_norm4 → add3 → relu4 | Injective / ElemWise / ElemWise |
| fused_matmul_add4 | matmul → add4 | OutEWiseFusable / ElemWise |
