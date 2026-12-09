| model | runtime | median latency (ms) | compilation / conversion time |
|---|---|---|---|
| ResNet-18 | PyTorch eager | 16.71 | - |
| ResNet-18 | TVM (tuned build) | 30.12 | tuning 711.4 s (one-off) + compile 6.0 s |
| ResNet-18 | LiteRT FP32 (XNNPACK) | 13.12 | convert 4.0 s |
| ResNet-18 | LiteRT FP32 (built-in) | 61.4 | - |
| ResNet-18 | LiteRT INT8 dyn-range (XNNPACK) | 3.333 | convert + quantize 0.1 s |
| GPT-2 | PyTorch eager | 105.7 | - |
| GPT-2 | TVM (tuned build) | 560.7 | tuning 288.0 s (one-off) + compile 1.7 s |
| GPT-2 | LiteRT FP32 (XNNPACK) | 146.1 | convert 21.3 s |
| GPT-2 | LiteRT FP32 (built-in) | 1,054 | - |
| GPT-2 | LiteRT INT8 dyn-range (XNNPACK) | 18.24 | convert + quantize 1.3 s |
