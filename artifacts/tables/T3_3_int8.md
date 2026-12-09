| model | weights | size (MB) | latency XNNPACK 2 thr (ms) | ResNet: top-1 agreement / GPT-2: perplexity |
|---|---|---|---|---|
| resnet18 | fp32 | 46.78 | 13.17 | 1 |
| resnet18 | int8 | 11.81 | 3.333 | 0.985 |
| gpt2 | fp32 | 495.2 | 147.8 | 64.77 |
| gpt2 | int8 | 126.2 | 18.24 | 100.2 |
