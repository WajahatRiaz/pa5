| fused PrimFunc | original operators (in order) | their patterns |
|---|---|---|
| fused_reshape_cast_reshape1 | reshape → cast → reshape1 | Injective / ElemWise / Injective |
| fused_add_expand_dims | add → expand_dims | ElemWise / Broadcast |
| fused_cast_reshape1 | cast → reshape1 | ElemWise / Injective |
| fused_reshape2_reshape2_add1 | reshape2 → reshape2 → add1 | Injective / Injective / ElemWise |
| fused_strided_slice_subtract_concatenate_strided_slice1_strided_slice2_subtract1_not_equal_cast1 | strided_slice → subtract → concatenate → strided_slice1 → strided_slice2 → subtract1 → not_equal → cast1 | ElemWise / ElemWise / Injective / ElemWise / Injective / ElemWise / ElemWise / ElemWise |
| fused_add_expand_dims_expand_dims4_expand_dims5 | add → expand_dims → expand_dims4 → expand_dims5 | ElemWise / Broadcast / Broadcast / Broadcast |
| fused_add_expand_dims_expand_dims4_expand_dims6 | add → expand_dims → expand_dims4 → expand_dims6 | ElemWise / Broadcast / Broadcast / Broadcast |
| fused_expand_dims1_expand_dims2_expand_dims3 | expand_dims1 → expand_dims2 → expand_dims3 | Broadcast / Broadcast / Broadcast |
| fused_full_less_equal_bitwise_and_cast3_cast4_equal_bitwise_and1_broadcast_to1_full1_where | full → less_equal → bitwise_and → cast3 → cast4 → equal → bitwise_and1 → broadcast_to1 → full1 → where | ElemWise / Broadcast / ElemWise / ElemWise / ElemWise / Broadcast / ElemWise / ElemWise / ElemWise / ElemWise |
| fused_matmul_add2 | matmul → add2 | OutEWiseFusable / ElemWise |
| fused_reshape4_split | reshape4 → split | Injective / Injective |
| fused_reshape5_transpose_broadcast_to2_reshape6 | reshape5 → transpose → broadcast_to2 → reshape6 | Injective / Injective / ElemWise / Injective |
| fused_reshape5_transpose_transpose1_broadcast_to3_reshape7 | reshape5 → transpose → transpose1 → broadcast_to3 → reshape7 | Injective / Injective / Injective / ElemWise / Injective |
| fused_reshape8_multiply_add3 | reshape8 → multiply → add3 | Injective / ElemWise / ElemWise |
| fused_softmax_broadcast_to4 | softmax → broadcast_to4 | OutEWiseFusable / ElemWise |
| fused_reshape10_transpose2_reshape11_reshape3 | reshape10 → transpose2 → reshape11 → reshape3 | Injective / Injective / Injective / Injective |
| fused_matmul3_add4 | matmul3 → add4 | OutEWiseFusable / ElemWise |
| fused_reshape2_add1 | reshape2 → add1 | Injective / ElemWise |
| fused_matmul4_add5 | matmul4 → add5 | OutEWiseFusable / ElemWise |
| fused_reshape12_multiply1_power_multiply2_add6_multiply3_tir_tanh_add7_multiply4_reshape13 | reshape12 → multiply1 → power → multiply2 → add6 → multiply3 → tir_tanh → add7 → multiply4 → reshape13 | Injective / ElemWise / ElemWise / ElemWise / ElemWise / ElemWise / ElemWise / ElemWise / ElemWise / Injective |
| fused_matmul5_add4 | matmul5 → add4 | OutEWiseFusable / ElemWise |
| fused_reshape2_add11 | reshape2 → add1 | Injective / ElemWise |
| fused_reshape14_reshape3 | reshape14 → reshape3 | Injective / Injective |
