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
| h.1.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.1.attn.c_attn.bias | blk.1.attn_qkv.bias | (2304,) | (2304,) | same |
| h.1.attn.c_attn.weight | blk.1.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.1.attn.c_proj.bias | blk.1.attn_output.bias | (768,) | (768,) | same |
| h.1.attn.c_proj.weight | blk.1.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.1.ln_1.bias | blk.1.attn_norm.bias | (768,) | (768,) | same |
| h.1.ln_1.weight | blk.1.attn_norm.weight | (768,) | (768,) | same |
| h.1.ln_2.bias | blk.1.ffn_norm.bias | (768,) | (768,) | same |
| h.1.ln_2.weight | blk.1.ffn_norm.weight | (768,) | (768,) | same |
| h.1.mlp.c_fc.bias | blk.1.ffn_up.bias | (3072,) | (3072,) | same |
| h.1.mlp.c_fc.weight | blk.1.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.1.mlp.c_proj.bias | blk.1.ffn_down.bias | (768,) | (768,) | same |
| h.1.mlp.c_proj.weight | blk.1.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.10.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.10.attn.c_attn.bias | blk.10.attn_qkv.bias | (2304,) | (2304,) | same |
| h.10.attn.c_attn.weight | blk.10.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.10.attn.c_proj.bias | blk.10.attn_output.bias | (768,) | (768,) | same |
| h.10.attn.c_proj.weight | blk.10.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.10.ln_1.bias | blk.10.attn_norm.bias | (768,) | (768,) | same |
| h.10.ln_1.weight | blk.10.attn_norm.weight | (768,) | (768,) | same |
| h.10.ln_2.bias | blk.10.ffn_norm.bias | (768,) | (768,) | same |
| h.10.ln_2.weight | blk.10.ffn_norm.weight | (768,) | (768,) | same |
| h.10.mlp.c_fc.bias | blk.10.ffn_up.bias | (3072,) | (3072,) | same |
| h.10.mlp.c_fc.weight | blk.10.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.10.mlp.c_proj.bias | blk.10.ffn_down.bias | (768,) | (768,) | same |
| h.10.mlp.c_proj.weight | blk.10.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.11.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.11.attn.c_attn.bias | blk.11.attn_qkv.bias | (2304,) | (2304,) | same |
| h.11.attn.c_attn.weight | blk.11.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.11.attn.c_proj.bias | blk.11.attn_output.bias | (768,) | (768,) | same |
| h.11.attn.c_proj.weight | blk.11.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.11.ln_1.bias | blk.11.attn_norm.bias | (768,) | (768,) | same |
| h.11.ln_1.weight | blk.11.attn_norm.weight | (768,) | (768,) | same |
| h.11.ln_2.bias | blk.11.ffn_norm.bias | (768,) | (768,) | same |
| h.11.ln_2.weight | blk.11.ffn_norm.weight | (768,) | (768,) | same |
| h.11.mlp.c_fc.bias | blk.11.ffn_up.bias | (3072,) | (3072,) | same |
| h.11.mlp.c_fc.weight | blk.11.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.11.mlp.c_proj.bias | blk.11.ffn_down.bias | (768,) | (768,) | same |
| h.11.mlp.c_proj.weight | blk.11.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.2.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.2.attn.c_attn.bias | blk.2.attn_qkv.bias | (2304,) | (2304,) | same |
| h.2.attn.c_attn.weight | blk.2.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.2.attn.c_proj.bias | blk.2.attn_output.bias | (768,) | (768,) | same |
| h.2.attn.c_proj.weight | blk.2.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.2.ln_1.bias | blk.2.attn_norm.bias | (768,) | (768,) | same |
| h.2.ln_1.weight | blk.2.attn_norm.weight | (768,) | (768,) | same |
| h.2.ln_2.bias | blk.2.ffn_norm.bias | (768,) | (768,) | same |
| h.2.ln_2.weight | blk.2.ffn_norm.weight | (768,) | (768,) | same |
| h.2.mlp.c_fc.bias | blk.2.ffn_up.bias | (3072,) | (3072,) | same |
| h.2.mlp.c_fc.weight | blk.2.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.2.mlp.c_proj.bias | blk.2.ffn_down.bias | (768,) | (768,) | same |
| h.2.mlp.c_proj.weight | blk.2.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.3.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.3.attn.c_attn.bias | blk.3.attn_qkv.bias | (2304,) | (2304,) | same |
| h.3.attn.c_attn.weight | blk.3.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.3.attn.c_proj.bias | blk.3.attn_output.bias | (768,) | (768,) | same |
| h.3.attn.c_proj.weight | blk.3.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.3.ln_1.bias | blk.3.attn_norm.bias | (768,) | (768,) | same |
| h.3.ln_1.weight | blk.3.attn_norm.weight | (768,) | (768,) | same |
| h.3.ln_2.bias | blk.3.ffn_norm.bias | (768,) | (768,) | same |
| h.3.ln_2.weight | blk.3.ffn_norm.weight | (768,) | (768,) | same |
| h.3.mlp.c_fc.bias | blk.3.ffn_up.bias | (3072,) | (3072,) | same |
| h.3.mlp.c_fc.weight | blk.3.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.3.mlp.c_proj.bias | blk.3.ffn_down.bias | (768,) | (768,) | same |
| h.3.mlp.c_proj.weight | blk.3.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.4.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.4.attn.c_attn.bias | blk.4.attn_qkv.bias | (2304,) | (2304,) | same |
| h.4.attn.c_attn.weight | blk.4.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.4.attn.c_proj.bias | blk.4.attn_output.bias | (768,) | (768,) | same |
| h.4.attn.c_proj.weight | blk.4.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.4.ln_1.bias | blk.4.attn_norm.bias | (768,) | (768,) | same |
| h.4.ln_1.weight | blk.4.attn_norm.weight | (768,) | (768,) | same |
| h.4.ln_2.bias | blk.4.ffn_norm.bias | (768,) | (768,) | same |
| h.4.ln_2.weight | blk.4.ffn_norm.weight | (768,) | (768,) | same |
| h.4.mlp.c_fc.bias | blk.4.ffn_up.bias | (3072,) | (3072,) | same |
| h.4.mlp.c_fc.weight | blk.4.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.4.mlp.c_proj.bias | blk.4.ffn_down.bias | (768,) | (768,) | same |
| h.4.mlp.c_proj.weight | blk.4.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.5.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.5.attn.c_attn.bias | blk.5.attn_qkv.bias | (2304,) | (2304,) | same |
| h.5.attn.c_attn.weight | blk.5.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.5.attn.c_proj.bias | blk.5.attn_output.bias | (768,) | (768,) | same |
| h.5.attn.c_proj.weight | blk.5.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.5.ln_1.bias | blk.5.attn_norm.bias | (768,) | (768,) | same |
| h.5.ln_1.weight | blk.5.attn_norm.weight | (768,) | (768,) | same |
| h.5.ln_2.bias | blk.5.ffn_norm.bias | (768,) | (768,) | same |
| h.5.ln_2.weight | blk.5.ffn_norm.weight | (768,) | (768,) | same |
| h.5.mlp.c_fc.bias | blk.5.ffn_up.bias | (3072,) | (3072,) | same |
| h.5.mlp.c_fc.weight | blk.5.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.5.mlp.c_proj.bias | blk.5.ffn_down.bias | (768,) | (768,) | same |
| h.5.mlp.c_proj.weight | blk.5.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.6.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.6.attn.c_attn.bias | blk.6.attn_qkv.bias | (2304,) | (2304,) | same |
| h.6.attn.c_attn.weight | blk.6.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.6.attn.c_proj.bias | blk.6.attn_output.bias | (768,) | (768,) | same |
| h.6.attn.c_proj.weight | blk.6.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.6.ln_1.bias | blk.6.attn_norm.bias | (768,) | (768,) | same |
| h.6.ln_1.weight | blk.6.attn_norm.weight | (768,) | (768,) | same |
| h.6.ln_2.bias | blk.6.ffn_norm.bias | (768,) | (768,) | same |
| h.6.ln_2.weight | blk.6.ffn_norm.weight | (768,) | (768,) | same |
| h.6.mlp.c_fc.bias | blk.6.ffn_up.bias | (3072,) | (3072,) | same |
| h.6.mlp.c_fc.weight | blk.6.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.6.mlp.c_proj.bias | blk.6.ffn_down.bias | (768,) | (768,) | same |
| h.6.mlp.c_proj.weight | blk.6.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.7.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.7.attn.c_attn.bias | blk.7.attn_qkv.bias | (2304,) | (2304,) | same |
| h.7.attn.c_attn.weight | blk.7.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.7.attn.c_proj.bias | blk.7.attn_output.bias | (768,) | (768,) | same |
| h.7.attn.c_proj.weight | blk.7.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.7.ln_1.bias | blk.7.attn_norm.bias | (768,) | (768,) | same |
| h.7.ln_1.weight | blk.7.attn_norm.weight | (768,) | (768,) | same |
| h.7.ln_2.bias | blk.7.ffn_norm.bias | (768,) | (768,) | same |
| h.7.ln_2.weight | blk.7.ffn_norm.weight | (768,) | (768,) | same |
| h.7.mlp.c_fc.bias | blk.7.ffn_up.bias | (3072,) | (3072,) | same |
| h.7.mlp.c_fc.weight | blk.7.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.7.mlp.c_proj.bias | blk.7.ffn_down.bias | (768,) | (768,) | same |
| h.7.mlp.c_proj.weight | blk.7.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.8.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.8.attn.c_attn.bias | blk.8.attn_qkv.bias | (2304,) | (2304,) | same |
| h.8.attn.c_attn.weight | blk.8.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.8.attn.c_proj.bias | blk.8.attn_output.bias | (768,) | (768,) | same |
| h.8.attn.c_proj.weight | blk.8.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.8.ln_1.bias | blk.8.attn_norm.bias | (768,) | (768,) | same |
| h.8.ln_1.weight | blk.8.attn_norm.weight | (768,) | (768,) | same |
| h.8.ln_2.bias | blk.8.ffn_norm.bias | (768,) | (768,) | same |
| h.8.ln_2.weight | blk.8.ffn_norm.weight | (768,) | (768,) | same |
| h.8.mlp.c_fc.bias | blk.8.ffn_up.bias | (3072,) | (3072,) | same |
| h.8.mlp.c_fc.weight | blk.8.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.8.mlp.c_proj.bias | blk.8.ffn_down.bias | (768,) | (768,) | same |
| h.8.mlp.c_proj.weight | blk.8.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| h.9.attn.bias | — (dropped: causal-mask buffer, rebuilt at run time) | (1, 1, 1024, 1024) | - | - |
| h.9.attn.c_attn.bias | blk.9.attn_qkv.bias | (2304,) | (2304,) | same |
| h.9.attn.c_attn.weight | blk.9.attn_qkv.weight | (768, 2304) | (2304, 768) | transposed |
| h.9.attn.c_proj.bias | blk.9.attn_output.bias | (768,) | (768,) | same |
| h.9.attn.c_proj.weight | blk.9.attn_output.weight | (768, 768) | (768, 768) | transposed |
| h.9.ln_1.bias | blk.9.attn_norm.bias | (768,) | (768,) | same |
| h.9.ln_1.weight | blk.9.attn_norm.weight | (768,) | (768,) | same |
| h.9.ln_2.bias | blk.9.ffn_norm.bias | (768,) | (768,) | same |
| h.9.ln_2.weight | blk.9.ffn_norm.weight | (768,) | (768,) | same |
| h.9.mlp.c_fc.bias | blk.9.ffn_up.bias | (3072,) | (3072,) | same |
| h.9.mlp.c_fc.weight | blk.9.ffn_up.weight | (768, 3072) | (3072, 768) | transposed |
| h.9.mlp.c_proj.bias | blk.9.ffn_down.bias | (768,) | (768,) | same |
| h.9.mlp.c_proj.weight | blk.9.ffn_down.weight | (3072, 768) | (768, 3072) | transposed |
| ln_f.bias | output_norm.bias | (768,) | (768,) | same |
| ln_f.weight | output_norm.weight | (768,) | (768,) | same |
| wpe.weight | position_embd.weight | (1024, 768) | (1024, 768) | same |
| wte.weight | token_embd.weight | (50257, 768) | (50257, 768) | same |
