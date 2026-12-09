| layer | build | kernel ms | ymm | zmm | vfmadd | packed ps | scalar ss | ParallelLaunch |
|---|---|---|---|---|---|---|---|---|
| resnet18 | unscheduled | 110.3 | 316 | 0 | 27 | 217 | 62 | 0 |
| resnet18 | dlight | 56.64 | 1178 | 488 | 27 | 926 | 186 | 1 |
| resnet18 | metaschedule_32 | 1.303 | 576 | 10628 | 2304 | 4750 | 554 | 1 |
| gpt2 | unscheduled | 970.2 | 48 | 0 | 14 | 37 | 30 | 0 |
| gpt2 | dlight | 312.6 | 0 | 0 | 32 | 1 | 66 | 1 |
| gpt2 | metaschedule_32 | 2.478 | 0 | 156 | 16 | 96 | 8 | 1 |
