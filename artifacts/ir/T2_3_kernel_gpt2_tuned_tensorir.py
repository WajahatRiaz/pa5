# from tvm.script import tirx as T
# from tvm.tirx.layout import Axis

@T.prim_func(private=True, s_tir=True)
def main(input: T.Buffer((T.int64(128), T.int64(768)), "float32"), lv: T.Buffer((T.int64(768), T.int64(3072)), "float32"), p_bias: T.Buffer((T.int64(3072),), "float32"), T_add_intermediate: T.Buffer((T.int64(128), T.int64(3072)), "float32")):
    T.func_attr({"tirx.is_scheduled": True, "tirx.noalias": True})
    # with T.sblock("root"):
    matmul_intermediate = T.sblock_alloc_buffer((T.int64(128), T.int64(3072)))
    for i0_0_i1_0_i0_1_i1_1_fused in T.parallel(T.int64(48), annotations={"pragma_auto_unroll_max_step": 64, "pragma_unroll_explicit": 1}):
        for i0_2_init, i1_2_init, i0_3_init in T.grid(T.int64(8), T.int64(8), T.int64(4)):
            for i1_3_fused_init in T.vectorized(T.int64(32)):
                with T.sblock("matmul_init"):
                    v_i0 = T.axis.spatial(T.int64(128), i0_0_i1_0_i0_1_i1_1_fused // T.int64(24) * T.int64(64) + i0_0_i1_0_i0_1_i1_1_fused % T.int64(4) // T.int64(2) * T.int64(32) + i0_2_init * T.int64(4) + i0_3_init)
                    v_i1 = T.axis.spatial(T.int64(3072), i0_0_i1_0_i0_1_i1_1_fused % T.int64(24) // T.int64(4) * T.int64(512) + i0_0_i1_0_i0_1_i1_1_fused % T.int64(2) * T.int64(256) + i1_2_init * T.int64(32) + i1_3_fused_init)
                    T.reads()
                    T.writes(matmul_intermediate[v_i0, v_i1])
                    T.sblock_attr({"meta_schedule.tiling_structure": "SSRSRS"})
                    matmul_intermediate[v_i0, v_i1] = T.float32(0.0)
        for k_0, i0_2, i1_2, k_1, i0_3 in T.grid(T.int64(12), T.int64(8), T.int64(8), T.int64(64), T.int64(4)):
            for i1_3_fused in T.vectorized(T.int64(32)):
                with T.sblock("matmul_update"):
                    v_i0 = T.axis.spatial(T.int64(128), i0_0_i1_0_i0_1_i1_1_fused // T.int64(24) * T.int64(64) + i0_0_i1_0_i0_1_i1_1_fused % T.int64(4) // T.int64(2) * T.int64(32) + i0_2 * T.int64(4) + i0_3)
                    v_i1 = T.axis.spatial(T.int64(3072), i0_0_i1_0_i0_1_i1_1_fused % T.int64(24) // T.int64(4) * T.int64(512) + i0_0_i1_0_i0_1_i1_1_fused % T.int64(2) * T.int64(256) + i1_2 * T.int64(32) + i1_3_fused)
                    v_k = T.axis.reduce(T.int64(768), k_0 * T.int64(64) + k_1)
                    T.reads(matmul_intermediate[v_i0, v_i1], input[v_i0, v_k], lv[v_k, v_i1])
                    T.writes(matmul_intermediate[v_i0, v_i1])
                    T.sblock_attr({"meta_schedule.tiling_structure": "SSRSRS"})
                    matmul_intermediate[v_i0, v_i1] = matmul_intermediate[v_i0, v_i1] + input[v_i0, v_k] * lv[v_k, v_i1]
    for ax0_ax1_fused_0 in T.parallel(T.int64(6144)):
        for ax0_ax1_fused_1 in T.vectorized(T.int64(64)):
            with T.sblock("T_add"):
                v_ax0 = T.axis.spatial(T.int64(128), (ax0_ax1_fused_0 * T.int64(64) + ax0_ax1_fused_1) // T.int64(3072))
                v_ax1 = T.axis.spatial(T.int64(3072), (ax0_ax1_fused_0 * T.int64(64) + ax0_ax1_fused_1) % T.int64(3072))
                T.reads(p_bias[v_ax1], matmul_intermediate[v_ax0, v_ax1])
                T.writes(T_add_intermediate[v_ax0, v_ax1])
                T_add_intermediate[v_ax0, v_ax1] = p_bias[v_ax1] + matmul_intermediate[v_ax0, v_ax1]