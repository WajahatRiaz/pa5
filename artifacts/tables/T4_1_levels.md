| model | level | TVM artifact | TVM count | LiteRT artifact | LiteRT count | how inspected |
|---|---|---|---|---|---|---|
| ResNet-18 | framework graph | ExportedProgram (.pt2), ATen ops | 91 | same .pt2 (litert-torch re-exports the module) | 91 | Model Explorer; Counter over graph nodes |
| ResNet-18 | high-level IR | Relax IRModule (TVMScript) | 72 | StableHLO → TFLite MLIR dialect (in memory, not saved) | not visible | mod.show(); converter stage log |
| ResNet-18 | lowered IR | TensorIR PrimFuncs after FuseTIR | 28 | .tflite FlatBuffer: built-in ops + weights | 37 | ir/*.py dumps; Model Explorer; tflite schema |
| ResNet-18 | kernels | generated LLVM → x86 code (one per PrimFunc) | 42 | XNNPACK microkernels / built-in kernels | see T3.2 | inspect_source("asm"); benchmark_model |
| ResNet-18 | dispatch / profile | Relax VM: call_tir launches per inference | 42 | Interpreter: delegate partitions + fallback ops | see T3.2 | profile_vm; benchmark_model --enable_op_profiling |
| GPT-2 | framework graph | ExportedProgram (.pt2), ATen ops | 763 | same .pt2 (litert-torch re-exports the module) | 763 | Model Explorer; Counter over graph nodes |
| GPT-2 | high-level IR | Relax IRModule (TVMScript) | 694 | StableHLO → TFLite MLIR dialect (in memory, not saved) | not visible | mod.show(); converter stage log |
| GPT-2 | lowered IR | TensorIR PrimFuncs after FuseTIR | 39 | .tflite FlatBuffer: built-in ops + weights | 645 | ir/*.py dumps; Model Explorer; tflite schema |
| GPT-2 | kernels | generated LLVM → x86 code (one per PrimFunc) | 274 | XNNPACK microkernels / built-in kernels | see T3.2 | inspect_source("asm"); benchmark_model |
| GPT-2 | dispatch / profile | Relax VM: call_tir launches per inference | 274 | Interpreter: delegate partitions + fallback ops | see T3.2 | profile_vm; benchmark_model --enable_op_profiling |
