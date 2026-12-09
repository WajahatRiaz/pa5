| Hugging Face name | GGUF name | HF shape | GGUF NumPy shape | change |
|---|---|---|---|---|
| h.0.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.0.attn.c_attn.bias | blk.0.attn_qkv.bias | (2304,) | (2304,) | same |
| h.0.attn.c_attn.weight | blk.0.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.0.attn.c_proj.bias | blk.0.attn_output.bias | (768,) | (768,) | same |
| h.0.attn.c_proj.weight | blk.0.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.0.ln_1.bias | blk.0.attn_norm.bias | (768,) | (768,) | same |
| h.0.ln_1.weight | blk.0.attn_norm.weight | (768,) | (768,) | same |
| h.0.ln_2.bias | blk.0.ffn_norm.bias | (768,) | (768,) | same |
| h.0.ln_2.weight | blk.0.ffn_norm.weight | (768,) | (768,) | same |
| h.0.mlp.c_fc.bias | blk.0.ffn_up.bias | (3072,) | (3072,) | same |
| h.0.mlp.c_fc.weight | blk.0.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.0.mlp.c_proj.bias | blk.0.ffn_down.bias | (768,) | (768,) | same |
| h.0.mlp.c_proj.weight | blk.0.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| ln_f.bias | output_norm.bias | (768,) | (768,) | same |
| ln_f.weight | output_norm.weight | (768,) | (768,) | same |
| wpe.weight | position_embd.weight | (1024, 768) | (1024, 768) | same |
| wte.weight | token_embd.weight | (50257, 768) | (50257, 768) | same |
