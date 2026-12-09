| system | ops (kernels) per GPT-2 block | notes |
|---|---|---|
| ggml (llama.cpp) | 20 compute + 12 view | hand-written kernels; FLASH_ATTN_EXT, NORM, GELU are single fused ops |
| TVM Relax after FuseTIR | 21 | compiler-fused PrimFuncs |
| LiteRT | 52 | built-in ops; XNNPACK may fuse further |
