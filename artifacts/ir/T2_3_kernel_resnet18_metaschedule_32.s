fused_conv2d_subtract_divide_expand_dims_multiply_expand_dims_add1_relu_compute_:
.Lfunc_begin3:
	.loc	1 0 0
	.cfi_startproc
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
.Ltmp340:
	movq	80(%rsp), %rax
	movl	88(%rsp), %r10d
.Ltmp341:
	movl	%r10d, 8(%rsp)
	movq	%rdi, 16(%rsp)
	movq	%rsi, 24(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rdx, 40(%rsp)
	movq	%rcx, 48(%rsp)
	movq	%r8, 56(%rsp)
	movq	%r9, 64(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda(%rip), %rdi
.Ltmp342:
	leaq	8(%rsp), %rsi
.Ltmp343:
	xorl	%edx, %edx
.Ltmp344:
	callq	*(%rax)
.Ltmp345:
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp346:
.Lfunc_end3:
	.size	fused_conv2d_subtract_divide_expand_dims_multiply_expand_dims_add1_relu_compute_, .Lfunc_end3-fused_conv2d_subtract_divide_expand_dims_multiply_expand_dims_add1_relu_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda,@function
.L__tvm_parallel_lambda:
.Lfunc_begin4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$2152, %rsp
	.cfi_def_cfa_offset 2208
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	1(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %edx
	imull	%eax, %edx
	cmpl	$2, %edx
	movl	$2, %esi
	cmovll	%edx, %esi
	imull	%edi, %eax
	movl	%esi, 20(%rsp)
	cmpl	%esi, %eax
	jge	.LBB4_190
	movl	(%rcx), %r14d
	movq	8(%rcx), %rdx
	movq	16(%rcx), %rsi
	movq	%rsi, 208(%rsp)
	movq	24(%rcx), %rsi
	movq	%rsi, 200(%rsp)
	movq	32(%rcx), %rsi
	movq	%rsi, 192(%rsp)
	movq	40(%rcx), %rsi
	movq	%rsi, 184(%rsp)
	movq	48(%rcx), %rsi
	movq	%rsi, 24(%rsp)
	movq	56(%rcx), %rbp
	movslq	%eax, %r12
	addq	$-4, %rdx
	movq	%rdx, 216(%rsp)
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %r15
.LBB4_2:
	movl	$861184, %edx
	movl	$1, %edi
	movl	%r14d, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%r15)
	movl	$-1, %r13d
	movq	%rax, (%rsp)
	testq	%rax, %rax
	je	.LBB4_191
	.p2align	4
	movl	$14336, %edx
	movl	$1, %edi
	movl	%r14d, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%r15)
	testq	%rax, %rax
	je	.LBB4_191
	.p2align	4
	movq	%rax, %r15
	movl	%r14d, 16(%rsp)
	movq	(%rsp), %rax
	addq	$228, %rax
	movq	216(%rsp), %rcx
	xorl	%edx, %edx
.LBB4_5:
	movq	%rax, %rsi
	movq	%rcx, %rdi
	xorl	%r8d, %r8d
.LBB4_6:
	movl	$0, -228(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_9
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_9
	.p2align	4
	vmovss	-220(%rdi), %xmm1
.LBB4_9:
	vmovss	%xmm1, -224(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_12
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_12
	.p2align	4
	vmovss	-216(%rdi), %xmm0
.LBB4_12:
	vmovss	%xmm0, -220(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_15
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_15
	.p2align	4
	vmovss	-212(%rdi), %xmm1
.LBB4_15:
	vmovss	%xmm1, -216(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_18
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_18
	.p2align	4
	vmovss	-208(%rdi), %xmm0
.LBB4_18:
	vmovss	%xmm0, -212(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_21
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_21
	.p2align	4
	vmovss	-204(%rdi), %xmm1
.LBB4_21:
	vmovss	%xmm1, -208(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_24
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_24
	.p2align	4
	vmovss	-200(%rdi), %xmm0
.LBB4_24:
	vmovss	%xmm0, -204(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_27
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_27
	.p2align	4
	vmovss	-196(%rdi), %xmm1
.LBB4_27:
	vmovss	%xmm1, -200(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_30
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_30
	.p2align	4
	vmovss	-192(%rdi), %xmm0
.LBB4_30:
	vmovss	%xmm0, -196(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_33
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_33
	.p2align	4
	vmovss	-188(%rdi), %xmm1
.LBB4_33:
	vmovss	%xmm1, -192(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_36
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_36
	.p2align	4
	vmovss	-184(%rdi), %xmm0
.LBB4_36:
	vmovss	%xmm0, -188(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_39
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_39
	.p2align	4
	vmovss	-180(%rdi), %xmm1
.LBB4_39:
	vmovss	%xmm1, -184(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_42
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_42
	.p2align	4
	vmovss	-176(%rdi), %xmm0
.LBB4_42:
	vmovss	%xmm0, -180(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_45
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_45
	.p2align	4
	vmovss	-172(%rdi), %xmm1
.LBB4_45:
	vmovss	%xmm1, -176(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_48
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_48
	.p2align	4
	vmovss	-168(%rdi), %xmm0
.LBB4_48:
	vmovss	%xmm0, -172(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_51
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_51
	.p2align	4
	vmovss	-164(%rdi), %xmm1
.LBB4_51:
	vmovss	%xmm1, -168(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_54
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_54
	.p2align	4
	vmovss	-160(%rdi), %xmm0
.LBB4_54:
	vmovss	%xmm0, -164(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_57
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_57
	.p2align	4
	vmovss	-156(%rdi), %xmm1
.LBB4_57:
	vmovss	%xmm1, -160(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_60
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_60
	.p2align	4
	vmovss	-152(%rdi), %xmm0
.LBB4_60:
	vmovss	%xmm0, -156(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_63
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_63
	.p2align	4
	vmovss	-148(%rdi), %xmm1
.LBB4_63:
	vmovss	%xmm1, -152(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_66
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_66
	.p2align	4
	vmovss	-144(%rdi), %xmm0
.LBB4_66:
	vmovss	%xmm0, -148(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_69
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_69
	.p2align	4
	vmovss	-140(%rdi), %xmm1
.LBB4_69:
	vmovss	%xmm1, -144(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_72
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_72
	.p2align	4
	vmovss	-136(%rdi), %xmm0
.LBB4_72:
	vmovss	%xmm0, -140(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_75
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_75
	.p2align	4
	vmovss	-132(%rdi), %xmm1
.LBB4_75:
	vmovss	%xmm1, -136(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_78
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_78
	.p2align	4
	vmovss	-128(%rdi), %xmm0
.LBB4_78:
	vmovss	%xmm0, -132(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_81
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_81
	.p2align	4
	vmovss	-124(%rdi), %xmm1
.LBB4_81:
	vmovss	%xmm1, -128(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_84
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_84
	.p2align	4
	vmovss	-120(%rdi), %xmm0
.LBB4_84:
	vmovss	%xmm0, -124(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_87
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_87
	.p2align	4
	vmovss	-116(%rdi), %xmm1
.LBB4_87:
	vmovss	%xmm1, -120(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_90
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_90
	.p2align	4
	vmovss	-112(%rdi), %xmm0
.LBB4_90:
	vmovss	%xmm0, -116(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_93
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_93
	.p2align	4
	vmovss	-108(%rdi), %xmm1
.LBB4_93:
	vmovss	%xmm1, -112(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_96
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_96
	.p2align	4
	vmovss	-104(%rdi), %xmm0
.LBB4_96:
	vmovss	%xmm0, -108(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_99
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_99
	.p2align	4
	vmovss	-100(%rdi), %xmm1
.LBB4_99:
	vmovss	%xmm1, -104(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_102
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_102
	.p2align	4
	vmovss	-96(%rdi), %xmm0
.LBB4_102:
	vmovss	%xmm0, -100(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_105
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_105
	.p2align	4
	vmovss	-92(%rdi), %xmm1
.LBB4_105:
	vmovss	%xmm1, -96(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_108
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_108
	.p2align	4
	vmovss	-88(%rdi), %xmm0
.LBB4_108:
	vmovss	%xmm0, -92(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_111
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_111
	.p2align	4
	vmovss	-84(%rdi), %xmm1
.LBB4_111:
	vmovss	%xmm1, -88(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_114
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_114
	.p2align	4
	vmovss	-80(%rdi), %xmm0
.LBB4_114:
	vmovss	%xmm0, -84(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_117
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_117
	.p2align	4
	vmovss	-76(%rdi), %xmm1
.LBB4_117:
	vmovss	%xmm1, -80(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_120
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_120
	.p2align	4
	vmovss	-72(%rdi), %xmm0
.LBB4_120:
	vmovss	%xmm0, -76(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_123
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_123
	.p2align	4
	vmovss	-68(%rdi), %xmm1
.LBB4_123:
	vmovss	%xmm1, -72(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_126
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_126
	.p2align	4
	vmovss	-64(%rdi), %xmm0
.LBB4_126:
	vmovss	%xmm0, -68(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_129
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_129
	.p2align	4
	vmovss	-60(%rdi), %xmm1
.LBB4_129:
	vmovss	%xmm1, -64(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_132
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_132
	.p2align	4
	vmovss	-56(%rdi), %xmm0
.LBB4_132:
	vmovss	%xmm0, -60(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_135
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_135
	.p2align	4
	vmovss	-52(%rdi), %xmm1
.LBB4_135:
	vmovss	%xmm1, -56(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_138
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_138
	.p2align	4
	vmovss	-48(%rdi), %xmm0
.LBB4_138:
	vmovss	%xmm0, -52(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_141
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_141
	.p2align	4
	vmovss	-44(%rdi), %xmm1
.LBB4_141:
	vmovss	%xmm1, -48(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_144
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_144
	.p2align	4
	vmovss	-40(%rdi), %xmm0
.LBB4_144:
	vmovss	%xmm0, -44(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_147
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_147
	.p2align	4
	vmovss	-36(%rdi), %xmm1
.LBB4_147:
	vmovss	%xmm1, -40(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_150
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_150
	.p2align	4
	vmovss	-32(%rdi), %xmm0
.LBB4_150:
	vmovss	%xmm0, -36(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_153
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_153
	.p2align	4
	vmovss	-28(%rdi), %xmm1
.LBB4_153:
	vmovss	%xmm1, -32(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_156
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_156
	.p2align	4
	vmovss	-24(%rdi), %xmm0
.LBB4_156:
	vmovss	%xmm0, -28(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_159
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_159
	.p2align	4
	vmovss	-20(%rdi), %xmm1
.LBB4_159:
	vmovss	%xmm1, -24(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_162
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_162
	.p2align	4
	vmovss	-16(%rdi), %xmm0
.LBB4_162:
	vmovss	%xmm0, -20(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_165
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_165
	.p2align	4
	vmovss	-12(%rdi), %xmm1
.LBB4_165:
	vmovss	%xmm1, -16(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_168
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_168
	.p2align	4
	vmovss	-8(%rdi), %xmm0
.LBB4_168:
	vmovss	%xmm0, -12(%rsi)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	testl	%r8d, %r8d
	je	.LBB4_171
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_171
	.p2align	4
	vmovss	-4(%rdi), %xmm1
.LBB4_171:
	vmovss	%xmm1, -8(%rsi)
	testl	%r8d, %r8d
	je	.LBB4_174
	.p2align	4
	cmpl	$57, %r8d
	je	.LBB4_174
	.p2align	4
	vmovss	(%rdi), %xmm0
.LBB4_174:
	vmovss	%xmm0, -4(%rsi)
	movl	$0, (%rsi)
	incq	%r8
	addq	$224, %rdi
	addq	$232, %rsi
	cmpq	$58, %r8
	jne	.LBB4_6
	.p2align	4
	incq	%rdx
	addq	$12544, %rcx
	addq	$13456, %rax
	cmpq	$64, %rdx
	jne	.LBB4_5
	.p2align	4
	movq	%r12, %r14
	shlq	$5, %r14
	leaq	(%r12,%r12,8), %rax
	shlq	$13, %rax
	addq	208(%rsp), %rax
	movq	%rax, 168(%rsp)
	movq	%r12, 176(%rsp)
	imulq	$401408, %r12, %rax
	addq	200(%rsp), %rax
	movq	%rax, 160(%rsp)
	movb	$1, %cl
	xorl	%eax, %eax
.LBB4_177:
	movl	%ecx, 12(%rsp)
	movq	%rax, %rcx
	shlq	$4, %rcx
	leaq	1(%rcx,%r14), %rdx
	movq	%rdx, 152(%rsp)
	leaq	2(%rcx,%r14), %rdx
	movq	%rdx, 144(%rsp)
	leaq	3(%rcx,%r14), %rdx
	movq	%rdx, 136(%rsp)
	leaq	4(%rcx,%r14), %rdx
	movq	%rdx, 128(%rsp)
	leaq	5(%rcx,%r14), %rdx
	movq	%rdx, 120(%rsp)
	leaq	6(%rcx,%r14), %rdx
	movq	%rdx, 112(%rsp)
	leaq	7(%rcx,%r14), %rdx
	movq	%rdx, 104(%rsp)
	leaq	8(%rcx,%r14), %rdx
	movq	%rdx, 96(%rsp)
	leaq	9(%rcx,%r14), %rdx
	movq	%rdx, 88(%rsp)
	leaq	10(%rcx,%r14), %rdx
	movq	%rdx, 80(%rsp)
	leaq	11(%rcx,%r14), %rdx
	movq	%rdx, 72(%rsp)
	leaq	12(%rcx,%r14), %rdx
	movq	%rdx, 64(%rsp)
	leaq	13(%rcx,%r14), %rdx
	movq	%rdx, 56(%rsp)
	leaq	14(%rcx,%r14), %rdx
	movq	%rdx, 48(%rsp)
	leaq	15(%rcx,%r14), %rdx
	movq	%rdx, 40(%rsp)
	orq	%r14, %rcx
	movq	%rcx, 32(%rsp)
	leaq	(%rax,%rax,8), %r13
	shlq	$12, %r13
	addq	168(%rsp), %r13
	imulq	$200704, %rax, %r12
	addq	160(%rsp), %r12
	xorl	%ebx, %ebx
.LBB4_178:
	movl	$14336, %edx
	movq	%r15, %rdi
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	imulq	$928, %rbx, %rax
	addq	(%rsp), %rax
	xorl	%ecx, %ecx
	.p2align	4
.LBB4_179:
	imulq	$107648, %rcx, %rdx
	addq	%rax, %rdx
	leaq	(%rcx,%rcx,8), %rsi
	shlq	$5, %rsi
	addq	%r13, %rsi
	xorl	%edi, %edi
	.p2align	4
.LBB4_180:
	imulq	$232, %rdi, %r8
	addq	%rdx, %r8
	leaq	(%rdi,%rdi,2), %r9
	leaq	(%rsi,%r9,4), %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB4_181:
	vmovups	(%r8,%r10,4), %zmm10
	vmovups	64(%r8,%r10,4), %zmm8
	vmovups	128(%r8,%r10,4), %zmm6
	vmovups	192(%r8,%r10,4), %ymm13
	vbroadcastss	(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1888(%rsp)
	vmovups	192(%r15), %ymm29
	vfmadd231ps	%zmm0, %zmm13, %zmm29
	vmovups	128(%r15), %zmm5
	vfmadd231ps	%zmm0, %zmm6, %zmm5
	vmovups	64(%r15), %zmm4
	vmovups	(%r15), %zmm3
	vfmadd231ps	%zmm0, %zmm8, %zmm4
	vfmadd231ps	%zmm0, %zmm10, %zmm3
	vbroadcastss	2304(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1760(%rsp)
	vmovups	1088(%r15), %ymm30
	vfmadd231ps	%zmm0, %zmm13, %zmm30
	vmovups	1024(%r15), %zmm7
	vfmadd231ps	%zmm0, %zmm6, %zmm7
	vmovups	960(%r15), %zmm9
	vfmadd231ps	%zmm0, %zmm8, %zmm9
	vmovups	896(%r15), %zmm11
	vbroadcastss	4608(%r9,%r10,4), %zmm1
	vmovups	1984(%r15), %ymm31
	vfmadd231ps	%zmm0, %zmm10, %zmm11
	vmovups	%zmm1, 2080(%rsp)
	vfmadd231ps	%zmm1, %zmm13, %zmm31
	vmovups	1920(%r15), %zmm19
	vfmadd231ps	%zmm1, %zmm6, %zmm19
	vmovups	1856(%r15), %zmm18
	vmovups	1792(%r15), %zmm12
	vfmadd231ps	%zmm1, %zmm8, %zmm18
	vfmadd231ps	%zmm1, %zmm10, %zmm12
	vbroadcastss	6912(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 2016(%rsp)
	vmovups	2880(%r15), %ymm20
	vfmadd231ps	%zmm13, %zmm0, %zmm20
	vfmadd213ps	2816(%r15), %zmm0, %zmm6
	vfmadd213ps	2752(%r15), %zmm0, %zmm8
	vmovups	13584(%r8,%r10,4), %zmm13
	vmovups	13520(%r8,%r10,4), %zmm14
	vfmadd213ps	2688(%r15), %zmm0, %zmm10
	vmovups	13456(%r8,%r10,4), %zmm15
	vmovups	13648(%r8,%r10,4), %ymm16
	vbroadcastss	36(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 672(%rsp)
	vfmadd231ps	%zmm0, %zmm16, %zmm29
	vfmadd231ps	%zmm0, %zmm15, %zmm3
	vfmadd231ps	%zmm0, %zmm14, %zmm4
	vfmadd231ps	%zmm0, %zmm13, %zmm5
	vbroadcastss	2340(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 480(%rsp)
	vfmadd231ps	%zmm0, %zmm16, %zmm30
	vfmadd231ps	%zmm0, %zmm15, %zmm11
	vfmadd231ps	%zmm0, %zmm14, %zmm9
	vfmadd231ps	%zmm0, %zmm13, %zmm7
	vbroadcastss	4644(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 416(%rsp)
	vfmadd231ps	%zmm0, %zmm16, %zmm31
	vfmadd231ps	%zmm0, %zmm15, %zmm12
	vfmadd231ps	%zmm0, %zmm14, %zmm18
	vbroadcastss	6948(%r9,%r10,4), %zmm1
	vfmadd231ps	%zmm0, %zmm13, %zmm19
	vfmadd231ps	%zmm16, %zmm1, %zmm20
	vmovups	%zmm1, 1504(%rsp)
	vmovups	26912(%r8,%r10,4), %zmm16
	vmovups	26976(%r8,%r10,4), %zmm17
	vmovups	27040(%r8,%r10,4), %zmm22
	vmovups	27104(%r8,%r10,4), %ymm23
	vfmadd231ps	%zmm15, %zmm1, %zmm10
	vbroadcastss	72(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1440(%rsp)
	vfmadd231ps	%zmm0, %zmm23, %zmm29
	vfmadd231ps	%zmm0, %zmm22, %zmm5
	vfmadd231ps	%zmm0, %zmm17, %zmm4
	vfmadd231ps	%zmm0, %zmm16, %zmm3
	vfmadd231ps	%zmm14, %zmm1, %zmm8
	vbroadcastss	2376(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1376(%rsp)
	vfmadd231ps	%zmm0, %zmm23, %zmm30
	vfmadd231ps	%zmm0, %zmm22, %zmm7
	vfmadd231ps	%zmm0, %zmm17, %zmm9
	vfmadd231ps	%zmm0, %zmm16, %zmm11
	vfmadd231ps	%zmm13, %zmm1, %zmm6
	vbroadcastss	4680(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1312(%rsp)
	vfmadd231ps	%zmm0, %zmm23, %zmm31
	vfmadd231ps	%zmm0, %zmm22, %zmm19
	vfmadd231ps	%zmm0, %zmm17, %zmm18
	vbroadcastss	6984(%r9,%r10,4), %zmm1
	vfmadd231ps	%zmm0, %zmm16, %zmm12
	vfmadd231ps	%zmm23, %zmm1, %zmm20
	vfmadd231ps	%zmm22, %zmm1, %zmm6
	vfmadd231ps	%zmm17, %zmm1, %zmm8
	vmovaps	%zmm1, %zmm0
	vmovups	%zmm1, 1184(%rsp)
	vmovups	40560(%r8,%r10,4), %ymm13
	vbroadcastss	108(%r9,%r10,4), %zmm1
	vfmadd231ps	%zmm16, %zmm0, %zmm10
	vfmadd231ps	%zmm1, %zmm13, %zmm29
	vbroadcastss	2412(%r9,%r10,4), %zmm14
	vfmadd231ps	%zmm14, %zmm13, %zmm30
	vmovups	%zmm14, 928(%rsp)
	vbroadcastss	4716(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1056(%rsp)
	vfmadd231ps	%zmm0, %zmm13, %zmm31
	vbroadcastss	7020(%r9,%r10,4), %zmm2
	vmovups	%zmm2, 1248(%rsp)
	vfmadd231ps	%zmm13, %zmm2, %zmm20
	vmovups	40368(%r8,%r10,4), %zmm13
	vmovups	%zmm1, 608(%rsp)
	vfmadd231ps	%zmm1, %zmm13, %zmm3
	vfmadd231ps	%zmm14, %zmm13, %zmm11
	vfmadd231ps	%zmm0, %zmm13, %zmm12
	vfmadd231ps	%zmm13, %zmm2, %zmm10
	vmovups	40432(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm1, %zmm13, %zmm4
	vfmadd231ps	%zmm14, %zmm13, %zmm9
	vfmadd231ps	%zmm0, %zmm13, %zmm18
	vfmadd231ps	%zmm13, %zmm2, %zmm8
	vmovups	40496(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm1, %zmm13, %zmm5
	vfmadd231ps	%zmm14, %zmm13, %zmm7
	vfmadd231ps	%zmm0, %zmm13, %zmm19
	vfmadd231ps	%zmm13, %zmm2, %zmm6
	vmovups	54016(%r8,%r10,4), %ymm13
	vbroadcastss	144(%r9,%r10,4), %zmm1
	vfmadd231ps	%zmm1, %zmm13, %zmm29
	vbroadcastss	2448(%r9,%r10,4), %zmm14
	vfmadd231ps	%zmm14, %zmm13, %zmm30
	vmovups	%zmm14, 736(%rsp)
	vbroadcastss	4752(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 992(%rsp)
	vfmadd231ps	%zmm0, %zmm13, %zmm31
	vbroadcastss	7056(%r9,%r10,4), %zmm2
	vmovups	%zmm2, 1120(%rsp)
	vfmadd231ps	%zmm13, %zmm2, %zmm20
	vmovups	53952(%r8,%r10,4), %zmm13
	vmovups	%zmm1, 352(%rsp)
	vfmadd231ps	%zmm1, %zmm13, %zmm5
	vfmadd231ps	%zmm14, %zmm13, %zmm7
	vfmadd231ps	%zmm0, %zmm13, %zmm19
	vfmadd231ps	%zmm13, %zmm2, %zmm6
	vmovups	53888(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm1, %zmm13, %zmm4
	vfmadd231ps	%zmm14, %zmm13, %zmm9
	vfmadd231ps	%zmm0, %zmm13, %zmm18
	vfmadd231ps	%zmm13, %zmm2, %zmm8
	vmovups	53824(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm1, %zmm13, %zmm3
	vfmadd231ps	%zmm14, %zmm13, %zmm11
	vfmadd231ps	%zmm0, %zmm13, %zmm12
	vfmadd231ps	%zmm13, %zmm2, %zmm10
	vmovups	67472(%r8,%r10,4), %ymm13
	vbroadcastss	180(%r9,%r10,4), %zmm1
	vfmadd231ps	%zmm1, %zmm13, %zmm29
	vbroadcastss	2484(%r9,%r10,4), %zmm27
	vfmadd231ps	%zmm27, %zmm13, %zmm30
	vbroadcastss	4788(%r9,%r10,4), %zmm26
	vfmadd231ps	%zmm26, %zmm13, %zmm31
	vbroadcastss	7092(%r9,%r10,4), %zmm25
	vfmadd231ps	%zmm13, %zmm25, %zmm20
	vmovups	67280(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm1, %zmm13, %zmm3
	vfmadd231ps	%zmm27, %zmm13, %zmm11
	vfmadd231ps	%zmm26, %zmm13, %zmm12
	vfmadd231ps	%zmm13, %zmm25, %zmm10
	vmovups	67344(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm1, %zmm13, %zmm4
	vmovups	%zmm1, 224(%rsp)
	vfmadd231ps	%zmm27, %zmm13, %zmm9
	vmovups	%zmm27, 288(%rsp)
	vfmadd231ps	%zmm26, %zmm13, %zmm18
	vmovups	%zmm26, 544(%rsp)
	vfmadd231ps	%zmm13, %zmm25, %zmm8
	vmovups	%zmm25, 864(%rsp)
	vmovups	80928(%r8,%r10,4), %ymm13
	vbroadcastss	216(%r9,%r10,4), %zmm28
	vfmadd231ps	%zmm28, %zmm13, %zmm29
	vbroadcastss	2520(%r9,%r10,4), %zmm23
	vfmadd231ps	%zmm23, %zmm13, %zmm30
	vbroadcastss	4824(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm21, %zmm13, %zmm31
	vbroadcastss	7128(%r9,%r10,4), %zmm22
	vfmadd231ps	%zmm13, %zmm22, %zmm20
	vmovups	67408(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm1, %zmm15, %zmm5
	vmovups	80864(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm28, %zmm16, %zmm5
	vmovups	94320(%r8,%r10,4), %zmm13
	vbroadcastss	252(%r9,%r10,4), %zmm24
	vmovups	%zmm24, 1696(%rsp)
	vfmadd231ps	%zmm24, %zmm13, %zmm5
	vmovups	80736(%r8,%r10,4), %zmm17
	vmovups	80800(%r8,%r10,4), %zmm0
	vmovups	94256(%r8,%r10,4), %zmm14
	vmovups	94192(%r8,%r10,4), %zmm2
	vmovups	94384(%r8,%r10,4), %ymm1
	vmovups	%zmm5, 128(%r15)
	vfmadd231ps	%zmm28, %zmm0, %zmm4
	vfmadd231ps	%zmm24, %zmm14, %zmm4
	vmovups	%zmm4, 64(%r15)
	vfmadd231ps	%zmm28, %zmm17, %zmm3
	vfmadd231ps	%zmm24, %zmm2, %zmm3
	vmovups	%zmm3, (%r15)
	vfmadd231ps	%zmm24, %zmm1, %zmm29
	vmovups	%ymm29, 192(%r15)
	vfmadd231ps	%zmm27, %zmm15, %zmm7
	vfmadd231ps	%zmm26, %zmm15, %zmm19
	vfmadd231ps	%zmm15, %zmm25, %zmm6
	vmovups	%zmm23, 1568(%rsp)
	vfmadd231ps	%zmm23, %zmm16, %zmm7
	vbroadcastss	2556(%r9,%r10,4), %zmm3
	vmovups	%zmm3, 1632(%rsp)
	vfmadd231ps	%zmm3, %zmm13, %zmm7
	vmovups	%zmm7, 1024(%r15)
	vmovups	%zmm21, 800(%rsp)
	vfmadd231ps	%zmm21, %zmm16, %zmm19
	vmovups	%zmm22, 1824(%rsp)
	vfmadd231ps	%zmm16, %zmm22, %zmm6
	vfmadd231ps	%zmm23, %zmm0, %zmm9
	vfmadd231ps	%zmm3, %zmm14, %zmm9
	vmovups	%zmm9, 960(%r15)
	vfmadd231ps	%zmm21, %zmm0, %zmm18
	vfmadd231ps	%zmm0, %zmm22, %zmm8
	vfmadd231ps	%zmm23, %zmm17, %zmm11
	vfmadd231ps	%zmm3, %zmm2, %zmm11
	vmovups	%zmm11, 896(%r15)
	vfmadd231ps	%zmm21, %zmm17, %zmm12
	vfmadd231ps	%zmm17, %zmm22, %zmm10
	vfmadd231ps	%zmm3, %zmm1, %zmm30
	vmovups	%ymm30, 1088(%r15)
	vbroadcastss	4860(%r9,%r10,4), %zmm30
	vfmadd231ps	%zmm30, %zmm13, %zmm19
	vmovups	%zmm19, 1920(%r15)
	vfmadd231ps	%zmm30, %zmm14, %zmm18
	vmovups	%zmm18, 1856(%r15)
	vfmadd231ps	%zmm30, %zmm2, %zmm12
	vmovups	%zmm12, 1792(%r15)
	vfmadd231ps	%zmm30, %zmm1, %zmm31
	vmovups	%ymm31, 1984(%r15)
	vbroadcastss	7164(%r9,%r10,4), %zmm31
	vfmadd231ps	%zmm1, %zmm31, %zmm20
	vfmadd231ps	%zmm2, %zmm31, %zmm10
	vfmadd231ps	%zmm14, %zmm31, %zmm8
	vfmadd231ps	%zmm13, %zmm31, %zmm6
	vmovups	%zmm6, 2816(%r15)
	vmovups	%zmm8, 2752(%r15)
	vmovups	%zmm10, 2688(%r15)
	vmovups	%ymm20, 2880(%r15)
	vmovups	424(%r8,%r10,4), %ymm0
	vmovups	416(%r15), %ymm21
	vmovups	1888(%rsp), %zmm25
	vfmadd231ps	%zmm25, %zmm0, %zmm21
	vmovups	1312(%r15), %ymm22
	vmovups	1760(%rsp), %zmm26
	vfmadd231ps	%zmm26, %zmm0, %zmm22
	vmovups	2208(%r15), %ymm23
	vmovups	2080(%rsp), %zmm27
	vfmadd231ps	%zmm27, %zmm0, %zmm23
	vmovups	3104(%r15), %ymm24
	vmovups	2016(%rsp), %zmm29
	vfmadd231ps	%zmm0, %zmm29, %zmm24
	vmovups	13880(%r8,%r10,4), %ymm0
	vmovups	672(%rsp), %zmm1
	vfmadd231ps	%zmm1, %zmm0, %zmm21
	vmovups	480(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm0, %zmm22
	vmovups	416(%rsp), %zmm2
	vfmadd231ps	%zmm2, %zmm0, %zmm23
	vmovups	1504(%rsp), %zmm3
	vfmadd231ps	%zmm0, %zmm3, %zmm24
	vmovups	296(%r8,%r10,4), %zmm4
	vmovups	288(%r15), %zmm13
	vfmadd231ps	%zmm25, %zmm4, %zmm13
	vmovups	232(%r8,%r10,4), %zmm5
	vmovups	224(%r15), %zmm12
	vfmadd231ps	%zmm25, %zmm5, %zmm12
	vmovups	1184(%r15), %zmm10
	vfmadd231ps	%zmm26, %zmm4, %zmm10
	vmovups	1120(%r15), %zmm9
	vfmadd231ps	%zmm26, %zmm5, %zmm9
	vmovups	2080(%r15), %zmm7
	vfmadd231ps	%zmm27, %zmm4, %zmm7
	vmovups	2016(%r15), %zmm6
	vfmadd231ps	%zmm27, %zmm5, %zmm6
	vfmadd213ps	2976(%r15), %zmm29, %zmm4
	vfmadd213ps	2912(%r15), %zmm29, %zmm5
	vmovups	13688(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm1, %zmm0, %zmm12
	vfmadd231ps	%zmm16, %zmm0, %zmm9
	vfmadd231ps	%zmm2, %zmm0, %zmm6
	vfmadd231ps	%zmm0, %zmm3, %zmm5
	vmovups	13752(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm1, %zmm0, %zmm13
	vfmadd231ps	%zmm16, %zmm0, %zmm10
	vfmadd231ps	%zmm2, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm3, %zmm4
	vmovups	360(%r8,%r10,4), %zmm8
	vmovups	352(%r15), %zmm15
	vfmadd231ps	%zmm25, %zmm8, %zmm15
	vmovups	1248(%r15), %zmm14
	vfmadd231ps	%zmm26, %zmm8, %zmm14
	vmovups	2144(%r15), %zmm11
	vfmadd231ps	%zmm27, %zmm8, %zmm11
	vfmadd213ps	3040(%r15), %zmm29, %zmm8
	vmovups	13816(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm1, %zmm0, %zmm15
	vfmadd231ps	%zmm16, %zmm0, %zmm14
	vfmadd231ps	%zmm2, %zmm0, %zmm11
	vfmadd231ps	%zmm0, %zmm3, %zmm8
	vmovups	27336(%r8,%r10,4), %ymm0
	vmovups	1440(%rsp), %zmm1
	vfmadd231ps	%zmm1, %zmm0, %zmm21
	vmovups	1376(%rsp), %zmm2
	vfmadd231ps	%zmm2, %zmm0, %zmm22
	vmovups	1312(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm0, %zmm23
	vmovups	1184(%rsp), %zmm3
	vfmadd231ps	%zmm0, %zmm3, %zmm24
	vmovups	27272(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm1, %zmm0, %zmm15
	vfmadd231ps	%zmm2, %zmm0, %zmm14
	vfmadd231ps	%zmm16, %zmm0, %zmm11
	vfmadd231ps	%zmm0, %zmm3, %zmm8
	vmovups	27208(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm1, %zmm0, %zmm13
	vfmadd231ps	%zmm2, %zmm0, %zmm10
	vfmadd231ps	%zmm16, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm3, %zmm4
	vmovups	27144(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm1, %zmm0, %zmm12
	vfmadd231ps	%zmm2, %zmm0, %zmm9
	vfmadd231ps	%zmm16, %zmm0, %zmm6
	vfmadd231ps	%zmm0, %zmm3, %zmm5
	vmovups	40792(%r8,%r10,4), %ymm0
	vmovups	608(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm0, %zmm21
	vmovups	928(%rsp), %zmm1
	vfmadd231ps	%zmm1, %zmm0, %zmm22
	vmovups	1056(%rsp), %zmm2
	vfmadd231ps	%zmm2, %zmm0, %zmm23
	vmovups	1248(%rsp), %zmm3
	vfmadd231ps	%zmm0, %zmm3, %zmm24
	vmovups	40600(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm12
	vfmadd231ps	%zmm1, %zmm0, %zmm9
	vfmadd231ps	%zmm2, %zmm0, %zmm6
	vfmadd231ps	%zmm0, %zmm3, %zmm5
	vmovups	40664(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm13
	vfmadd231ps	%zmm1, %zmm0, %zmm10
	vfmadd231ps	%zmm2, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm3, %zmm4
	vmovups	40728(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm15
	vfmadd231ps	%zmm1, %zmm0, %zmm14
	vfmadd231ps	%zmm2, %zmm0, %zmm11
	vfmadd231ps	%zmm0, %zmm3, %zmm8
	vmovups	54248(%r8,%r10,4), %ymm0
	vmovups	352(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm0, %zmm21
	vmovups	736(%rsp), %zmm3
	vfmadd231ps	%zmm3, %zmm0, %zmm22
	vmovups	992(%rsp), %zmm1
	vfmadd231ps	%zmm1, %zmm0, %zmm23
	vmovups	1120(%rsp), %zmm2
	vfmadd231ps	%zmm0, %zmm2, %zmm24
	vmovups	54184(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm15
	vfmadd231ps	%zmm3, %zmm0, %zmm14
	vfmadd231ps	%zmm1, %zmm0, %zmm11
	vfmadd231ps	%zmm0, %zmm2, %zmm8
	vmovups	54120(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm13
	vfmadd231ps	%zmm3, %zmm0, %zmm10
	vfmadd231ps	%zmm1, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm2, %zmm4
	vmovups	54056(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm12
	vfmadd231ps	%zmm3, %zmm0, %zmm9
	vfmadd231ps	%zmm1, %zmm0, %zmm6
	vfmadd231ps	%zmm0, %zmm2, %zmm5
	vmovups	67704(%r8,%r10,4), %ymm0
	vmovups	224(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm0, %zmm21
	vmovups	288(%rsp), %zmm3
	vfmadd231ps	%zmm3, %zmm0, %zmm22
	vmovups	544(%rsp), %zmm1
	vfmadd231ps	%zmm1, %zmm0, %zmm23
	vmovups	864(%rsp), %zmm2
	vfmadd231ps	%zmm0, %zmm2, %zmm24
	vmovups	67512(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm12
	vfmadd231ps	%zmm3, %zmm0, %zmm9
	vfmadd231ps	%zmm1, %zmm0, %zmm6
	vfmadd231ps	%zmm0, %zmm2, %zmm5
	vmovups	67576(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm13
	vfmadd231ps	%zmm3, %zmm0, %zmm10
	vfmadd231ps	%zmm1, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm2, %zmm4
	vmovups	67640(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm16, %zmm0, %zmm15
	vfmadd231ps	%zmm3, %zmm0, %zmm14
	vfmadd231ps	%zmm1, %zmm0, %zmm11
	vfmadd231ps	%zmm0, %zmm2, %zmm8
	vmovups	81096(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm28, %zmm16, %zmm15
	vmovups	94552(%r8,%r10,4), %zmm17
	vmovups	1696(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm17, %zmm15
	vmovups	80968(%r8,%r10,4), %zmm18
	vmovups	81032(%r8,%r10,4), %zmm19
	vmovups	81160(%r8,%r10,4), %ymm20
	vmovups	94488(%r8,%r10,4), %zmm3
	vmovups	94424(%r8,%r10,4), %zmm2
	vmovups	94616(%r8,%r10,4), %ymm1
	vmovups	%zmm15, 352(%r15)
	vmovups	%zmm28, 1952(%rsp)
	vfmadd231ps	%zmm28, %zmm19, %zmm13
	vfmadd231ps	%zmm0, %zmm3, %zmm13
	vmovups	%zmm13, 288(%r15)
	vfmadd231ps	%zmm28, %zmm18, %zmm12
	vfmadd231ps	%zmm0, %zmm2, %zmm12
	vmovups	%zmm12, 224(%r15)
	vfmadd231ps	%zmm28, %zmm20, %zmm21
	vfmadd231ps	%zmm0, %zmm1, %zmm21
	vmovups	%ymm21, 416(%r15)
	vmovups	1568(%rsp), %zmm15
	vfmadd231ps	%zmm15, %zmm20, %zmm22
	vmovups	800(%rsp), %zmm13
	vfmadd231ps	%zmm13, %zmm20, %zmm23
	vmovups	1824(%rsp), %zmm28
	vfmadd231ps	%zmm20, %zmm28, %zmm24
	vfmadd231ps	%zmm15, %zmm16, %zmm14
	vmovups	1632(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm17, %zmm14
	vmovups	%zmm14, 1248(%r15)
	vfmadd231ps	%zmm13, %zmm16, %zmm11
	vfmadd231ps	%zmm16, %zmm28, %zmm8
	vfmadd231ps	%zmm15, %zmm19, %zmm10
	vfmadd231ps	%zmm0, %zmm3, %zmm10
	vmovups	%zmm10, 1184(%r15)
	vfmadd231ps	%zmm13, %zmm19, %zmm7
	vfmadd231ps	%zmm19, %zmm28, %zmm4
	vfmadd231ps	%zmm15, %zmm18, %zmm9
	vfmadd231ps	%zmm0, %zmm2, %zmm9
	vmovups	%zmm9, 1120(%r15)
	vfmadd231ps	%zmm0, %zmm1, %zmm22
	vmovups	%ymm22, 1312(%r15)
	vfmadd231ps	%zmm30, %zmm17, %zmm11
	vmovups	%zmm11, 2144(%r15)
	vfmadd231ps	%zmm30, %zmm3, %zmm7
	vmovups	%zmm7, 2080(%r15)
	vfmadd231ps	%zmm13, %zmm18, %zmm6
	vfmadd231ps	%zmm30, %zmm2, %zmm6
	vmovups	%zmm6, 2016(%r15)
	vfmadd231ps	%zmm18, %zmm28, %zmm5
	vfmadd231ps	%zmm30, %zmm1, %zmm23
	vmovups	%ymm23, 2208(%r15)
	vfmadd231ps	%zmm1, %zmm31, %zmm24
	vfmadd231ps	%zmm2, %zmm31, %zmm5
	vfmadd231ps	%zmm3, %zmm31, %zmm4
	vfmadd231ps	%zmm17, %zmm31, %zmm8
	vmovups	%zmm8, 3040(%r15)
	vmovups	%zmm4, 2976(%r15)
	vmovups	%zmm5, 2912(%r15)
	vmovups	%ymm24, 3104(%r15)
	vmovups	656(%r8,%r10,4), %ymm0
	vmovups	640(%r15), %ymm3
	vfmadd231ps	%zmm25, %zmm0, %zmm3
	vmovups	1536(%r15), %ymm13
	vfmadd231ps	%zmm26, %zmm0, %zmm13
	vmovups	2432(%r15), %ymm15
	vfmadd231ps	%zmm27, %zmm0, %zmm15
	vmovups	3328(%r15), %ymm14
	vfmadd231ps	%zmm0, %zmm29, %zmm14
	vmovups	14112(%r8,%r10,4), %ymm0
	vmovups	672(%rsp), %zmm17
	vfmadd231ps	%zmm17, %zmm0, %zmm3
	vmovups	480(%rsp), %zmm19
	vfmadd231ps	%zmm19, %zmm0, %zmm13
	vmovups	416(%rsp), %zmm18
	vfmadd231ps	%zmm18, %zmm0, %zmm15
	vmovups	1504(%rsp), %zmm20
	vfmadd231ps	%zmm0, %zmm20, %zmm14
	vmovups	464(%r8,%r10,4), %zmm4
	vmovups	448(%r15), %zmm11
	vfmadd231ps	%zmm25, %zmm4, %zmm11
	vmovups	1344(%r15), %zmm8
	vfmadd231ps	%zmm26, %zmm4, %zmm8
	vmovups	2240(%r15), %zmm7
	vfmadd231ps	%zmm27, %zmm4, %zmm7
	vfmadd213ps	3136(%r15), %zmm29, %zmm4
	vmovups	13920(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm17, %zmm0, %zmm11
	vfmadd231ps	%zmm19, %zmm0, %zmm8
	vfmadd231ps	%zmm18, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm20, %zmm4
	vmovups	592(%r8,%r10,4), %zmm5
	vmovups	576(%r15), %zmm1
	vfmadd231ps	%zmm25, %zmm5, %zmm1
	vmovups	528(%r8,%r10,4), %zmm6
	vmovups	512(%r15), %zmm0
	vfmadd231ps	%zmm25, %zmm6, %zmm0
	vmovups	1472(%r15), %zmm2
	vfmadd231ps	%zmm26, %zmm5, %zmm2
	vmovups	1408(%r15), %zmm12
	vfmadd231ps	%zmm26, %zmm6, %zmm12
	vmovups	2368(%r15), %zmm10
	vfmadd231ps	%zmm27, %zmm5, %zmm10
	vmovups	2304(%r15), %zmm9
	vfmadd231ps	%zmm27, %zmm6, %zmm9
	vfmadd213ps	3264(%r15), %zmm29, %zmm5
	vfmadd213ps	3200(%r15), %zmm29, %zmm6
	vmovups	13984(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm17, %zmm16, %zmm0
	vfmadd231ps	%zmm19, %zmm16, %zmm12
	vfmadd231ps	%zmm18, %zmm16, %zmm9
	vfmadd231ps	%zmm16, %zmm20, %zmm6
	vmovups	14048(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm17, %zmm16, %zmm1
	vfmadd231ps	%zmm19, %zmm16, %zmm2
	vfmadd231ps	%zmm18, %zmm16, %zmm10
	vfmadd231ps	%zmm16, %zmm20, %zmm5
	vmovups	27568(%r8,%r10,4), %ymm16
	vmovups	1440(%rsp), %zmm17
	vfmadd231ps	%zmm17, %zmm16, %zmm3
	vmovups	1376(%rsp), %zmm21
	vfmadd231ps	%zmm21, %zmm16, %zmm13
	vmovups	1312(%rsp), %zmm19
	vfmadd231ps	%zmm19, %zmm16, %zmm15
	vmovups	1184(%rsp), %zmm18
	vfmadd231ps	%zmm16, %zmm18, %zmm14
	vmovups	27504(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm17, %zmm16, %zmm1
	vfmadd231ps	%zmm21, %zmm16, %zmm2
	vfmadd231ps	%zmm19, %zmm16, %zmm10
	vfmadd231ps	%zmm16, %zmm18, %zmm5
	vmovups	27440(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm17, %zmm16, %zmm0
	vfmadd231ps	%zmm21, %zmm16, %zmm12
	vfmadd231ps	%zmm19, %zmm16, %zmm9
	vfmadd231ps	%zmm16, %zmm18, %zmm6
	vmovups	27376(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm17, %zmm16, %zmm11
	vfmadd231ps	%zmm21, %zmm16, %zmm8
	vfmadd231ps	%zmm19, %zmm16, %zmm7
	vfmadd231ps	%zmm16, %zmm18, %zmm4
	vmovups	41024(%r8,%r10,4), %ymm16
	vmovups	608(%rsp), %zmm21
	vfmadd231ps	%zmm21, %zmm16, %zmm3
	vmovups	928(%rsp), %zmm17
	vfmadd231ps	%zmm17, %zmm16, %zmm13
	vmovups	1056(%rsp), %zmm19
	vfmadd231ps	%zmm19, %zmm16, %zmm15
	vmovups	1248(%rsp), %zmm18
	vfmadd231ps	%zmm16, %zmm18, %zmm14
	vmovups	40832(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm11
	vfmadd231ps	%zmm17, %zmm16, %zmm8
	vfmadd231ps	%zmm19, %zmm16, %zmm7
	vfmadd231ps	%zmm16, %zmm18, %zmm4
	vmovups	40896(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm0
	vfmadd231ps	%zmm17, %zmm16, %zmm12
	vfmadd231ps	%zmm19, %zmm16, %zmm9
	vfmadd231ps	%zmm16, %zmm18, %zmm6
	vmovups	40960(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm1
	vfmadd231ps	%zmm17, %zmm16, %zmm2
	vfmadd231ps	%zmm19, %zmm16, %zmm10
	vfmadd231ps	%zmm16, %zmm18, %zmm5
	vmovups	54480(%r8,%r10,4), %ymm16
	vmovups	352(%rsp), %zmm21
	vfmadd231ps	%zmm21, %zmm16, %zmm3
	vmovups	736(%rsp), %zmm19
	vfmadd231ps	%zmm19, %zmm16, %zmm13
	vmovups	992(%rsp), %zmm18
	vfmadd231ps	%zmm18, %zmm16, %zmm15
	vmovups	1120(%rsp), %zmm17
	vfmadd231ps	%zmm16, %zmm17, %zmm14
	vmovups	54416(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm1
	vfmadd231ps	%zmm19, %zmm16, %zmm2
	vfmadd231ps	%zmm18, %zmm16, %zmm10
	vfmadd231ps	%zmm16, %zmm17, %zmm5
	vmovups	54352(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm0
	vfmadd231ps	%zmm19, %zmm16, %zmm12
	vfmadd231ps	%zmm18, %zmm16, %zmm9
	vfmadd231ps	%zmm16, %zmm17, %zmm6
	vmovups	54288(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm11
	vfmadd231ps	%zmm19, %zmm16, %zmm8
	vfmadd231ps	%zmm18, %zmm16, %zmm7
	vfmadd231ps	%zmm16, %zmm17, %zmm4
	vmovups	67936(%r8,%r10,4), %ymm16
	vmovups	224(%rsp), %zmm21
	vfmadd231ps	%zmm21, %zmm16, %zmm3
	vmovups	288(%rsp), %zmm19
	vfmadd231ps	%zmm19, %zmm16, %zmm13
	vmovups	544(%rsp), %zmm18
	vfmadd231ps	%zmm18, %zmm16, %zmm15
	vmovups	864(%rsp), %zmm17
	vfmadd231ps	%zmm16, %zmm17, %zmm14
	vmovups	67744(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm11
	vfmadd231ps	%zmm19, %zmm16, %zmm8
	vfmadd231ps	%zmm18, %zmm16, %zmm7
	vfmadd231ps	%zmm16, %zmm17, %zmm4
	vmovups	67808(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm0
	vfmadd231ps	%zmm19, %zmm16, %zmm12
	vfmadd231ps	%zmm18, %zmm16, %zmm9
	vfmadd231ps	%zmm16, %zmm17, %zmm6
	vmovups	67872(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm21, %zmm16, %zmm1
	vfmadd231ps	%zmm19, %zmm16, %zmm2
	vfmadd231ps	%zmm18, %zmm16, %zmm10
	vfmadd231ps	%zmm16, %zmm17, %zmm5
	vmovups	81392(%r8,%r10,4), %ymm16
	vmovups	1952(%rsp), %zmm23
	vfmadd231ps	%zmm23, %zmm16, %zmm3
	vmovups	1568(%rsp), %zmm22
	vfmadd231ps	%zmm22, %zmm16, %zmm13
	vmovups	800(%rsp), %zmm17
	vfmadd231ps	%zmm17, %zmm16, %zmm15
	vfmadd231ps	%zmm16, %zmm28, %zmm14
	vmovups	81328(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm23, %zmm16, %zmm1
	vfmadd231ps	%zmm22, %zmm16, %zmm2
	vfmadd231ps	%zmm17, %zmm16, %zmm10
	vfmadd231ps	%zmm16, %zmm28, %zmm5
	vmovups	81264(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm23, %zmm16, %zmm0
	vfmadd231ps	%zmm22, %zmm16, %zmm12
	vfmadd231ps	%zmm17, %zmm16, %zmm9
	vfmadd231ps	%zmm16, %zmm28, %zmm6
	vmovups	81200(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm23, %zmm16, %zmm11
	vfmadd231ps	%zmm22, %zmm16, %zmm8
	vfmadd231ps	%zmm17, %zmm16, %zmm7
	vfmadd231ps	%zmm16, %zmm28, %zmm4
	vmovaps	%zmm28, %zmm21
	vmovups	94784(%r8,%r10,4), %zmm16
	vmovups	1696(%rsp), %zmm28
	vfmadd231ps	%zmm28, %zmm16, %zmm1
	vmovups	94720(%r8,%r10,4), %zmm17
	vmovups	94656(%r8,%r10,4), %zmm18
	vmovups	94848(%r8,%r10,4), %ymm19
	vmovups	%zmm1, 576(%r15)
	vfmadd231ps	%zmm28, %zmm17, %zmm0
	vmovups	%zmm0, 512(%r15)
	vfmadd231ps	%zmm28, %zmm18, %zmm11
	vmovups	%zmm11, 448(%r15)
	vfmadd231ps	%zmm28, %zmm19, %zmm3
	vmovups	%ymm3, 640(%r15)
	vmovups	1632(%rsp), %zmm24
	vfmadd231ps	%zmm24, %zmm16, %zmm2
	vmovups	%zmm2, 1472(%r15)
	vfmadd231ps	%zmm24, %zmm17, %zmm12
	vmovups	%zmm12, 1408(%r15)
	vfmadd231ps	%zmm24, %zmm18, %zmm8
	vmovups	%zmm8, 1344(%r15)
	vfmadd231ps	%zmm24, %zmm19, %zmm13
	vmovups	%ymm13, 1536(%r15)
	vfmadd231ps	%zmm30, %zmm16, %zmm10
	vmovups	%zmm10, 2368(%r15)
	vfmadd231ps	%zmm30, %zmm17, %zmm9
	vmovups	%zmm9, 2304(%r15)
	vfmadd231ps	%zmm30, %zmm18, %zmm7
	vmovups	%zmm7, 2240(%r15)
	vfmadd231ps	%zmm30, %zmm19, %zmm15
	vfmadd231ps	%zmm19, %zmm31, %zmm14
	vfmadd231ps	%zmm18, %zmm31, %zmm4
	vfmadd231ps	%zmm17, %zmm31, %zmm6
	vfmadd231ps	%zmm16, %zmm31, %zmm5
	vmovups	%ymm15, 2432(%r15)
	vmovups	%zmm5, 3264(%r15)
	vmovups	%zmm6, 3200(%r15)
	vmovups	%zmm4, 3136(%r15)
	vmovups	%ymm14, 3328(%r15)
	vmovups	888(%r8,%r10,4), %ymm4
	vmovups	864(%r15), %ymm3
	vfmadd231ps	%zmm25, %zmm4, %zmm3
	vmovups	1760(%r15), %ymm2
	vfmadd231ps	%zmm26, %zmm4, %zmm2
	vmovups	2656(%r15), %ymm1
	vfmadd231ps	%zmm27, %zmm4, %zmm1
	vmovups	3552(%r15), %ymm0
	vfmadd231ps	%zmm4, %zmm29, %zmm0
	vmovups	824(%r8,%r10,4), %zmm4
	vmovups	800(%r15), %zmm10
	vfmadd231ps	%zmm25, %zmm4, %zmm10
	vmovups	760(%r8,%r10,4), %zmm5
	vmovups	736(%r15), %zmm11
	vfmadd231ps	%zmm25, %zmm5, %zmm11
	vmovups	696(%r8,%r10,4), %zmm12
	vfmadd213ps	672(%r15), %zmm12, %zmm25
	vmovups	1696(%r15), %zmm8
	vfmadd231ps	%zmm26, %zmm4, %zmm8
	vmovups	1632(%r15), %zmm9
	vfmadd231ps	%zmm26, %zmm5, %zmm9
	vfmadd213ps	1568(%r15), %zmm12, %zmm26
	vmovups	2592(%r15), %zmm6
	vfmadd231ps	%zmm27, %zmm4, %zmm6
	vmovups	2528(%r15), %zmm7
	vfmadd231ps	%zmm27, %zmm5, %zmm7
	vfmadd213ps	2464(%r15), %zmm12, %zmm27
	vfmadd213ps	3488(%r15), %zmm29, %zmm4
	vfmadd213ps	3424(%r15), %zmm29, %zmm5
	vfmadd213ps	3360(%r15), %zmm12, %zmm29
	vmovups	14344(%r8,%r10,4), %ymm12
	vmovups	672(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm3
	vmovups	14152(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm16, %zmm13, %zmm25
	vmovups	14216(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vmovups	14280(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm15, %zmm10
	vmovups	480(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm2
	vfmadd231ps	%zmm16, %zmm13, %zmm26
	vfmadd231ps	%zmm16, %zmm14, %zmm9
	vfmadd231ps	%zmm16, %zmm15, %zmm8
	vmovups	416(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm1
	vfmadd231ps	%zmm16, %zmm14, %zmm7
	vfmadd231ps	%zmm16, %zmm15, %zmm6
	vfmadd231ps	%zmm16, %zmm13, %zmm27
	vfmadd231ps	%zmm12, %zmm20, %zmm0
	vfmadd231ps	%zmm13, %zmm20, %zmm29
	vfmadd231ps	%zmm14, %zmm20, %zmm5
	vfmadd231ps	%zmm20, %zmm15, %zmm4
	vmovups	27800(%r8,%r10,4), %ymm12
	vmovups	1440(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm3
	vmovups	27736(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm16, %zmm13, %zmm10
	vmovups	27672(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vmovups	27608(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm15, %zmm25
	vmovups	1376(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm2
	vfmadd231ps	%zmm16, %zmm13, %zmm8
	vfmadd231ps	%zmm16, %zmm14, %zmm9
	vfmadd231ps	%zmm16, %zmm15, %zmm26
	vmovups	1312(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm1
	vfmadd231ps	%zmm16, %zmm13, %zmm6
	vfmadd231ps	%zmm16, %zmm14, %zmm7
	vfmadd231ps	%zmm16, %zmm15, %zmm27
	vmovups	1184(%rsp), %zmm16
	vfmadd231ps	%zmm12, %zmm16, %zmm0
	vfmadd231ps	%zmm13, %zmm16, %zmm4
	vfmadd231ps	%zmm14, %zmm16, %zmm5
	vfmadd231ps	%zmm16, %zmm15, %zmm29
	vmovups	41256(%r8,%r10,4), %ymm12
	vmovups	608(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm3
	vmovups	41128(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm16, %zmm13, %zmm11
	vmovups	41064(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm16, %zmm14, %zmm25
	vmovups	41192(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm15, %zmm10
	vmovups	928(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm2
	vfmadd231ps	%zmm16, %zmm13, %zmm9
	vfmadd231ps	%zmm16, %zmm15, %zmm8
	vfmadd231ps	%zmm16, %zmm14, %zmm26
	vmovups	1056(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm1
	vfmadd231ps	%zmm16, %zmm14, %zmm27
	vfmadd231ps	%zmm16, %zmm13, %zmm7
	vfmadd231ps	%zmm16, %zmm15, %zmm6
	vmovups	1248(%rsp), %zmm16
	vfmadd231ps	%zmm12, %zmm16, %zmm0
	vfmadd231ps	%zmm14, %zmm16, %zmm29
	vfmadd231ps	%zmm13, %zmm16, %zmm5
	vfmadd231ps	%zmm16, %zmm15, %zmm4
	vmovups	54712(%r8,%r10,4), %ymm12
	vmovups	352(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm3
	vmovups	54648(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm16, %zmm13, %zmm10
	vmovups	54584(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vmovups	54520(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm15, %zmm25
	vmovups	736(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm2
	vfmadd231ps	%zmm16, %zmm13, %zmm8
	vfmadd231ps	%zmm16, %zmm14, %zmm9
	vfmadd231ps	%zmm16, %zmm15, %zmm26
	vmovups	992(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm1
	vfmadd231ps	%zmm16, %zmm13, %zmm6
	vfmadd231ps	%zmm16, %zmm14, %zmm7
	vfmadd231ps	%zmm16, %zmm15, %zmm27
	vmovups	1120(%rsp), %zmm16
	vfmadd231ps	%zmm12, %zmm16, %zmm0
	vfmadd231ps	%zmm13, %zmm16, %zmm4
	vfmadd231ps	%zmm14, %zmm16, %zmm5
	vmovups	68104(%r8,%r10,4), %zmm12
	vmovups	68040(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm16, %zmm15, %zmm29
	vmovups	67976(%r8,%r10,4), %zmm14
	vmovups	68168(%r8,%r10,4), %ymm15
	vmovups	224(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm15, %zmm3
	vfmadd231ps	%zmm16, %zmm13, %zmm11
	vfmadd231ps	%zmm16, %zmm12, %zmm10
	vfmadd231ps	%zmm16, %zmm14, %zmm25
	vmovups	288(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm15, %zmm2
	vfmadd231ps	%zmm16, %zmm14, %zmm26
	vfmadd231ps	%zmm16, %zmm13, %zmm9
	vfmadd231ps	%zmm16, %zmm12, %zmm8
	vmovups	544(%rsp), %zmm16
	vfmadd231ps	%zmm16, %zmm15, %zmm1
	vfmadd231ps	%zmm16, %zmm14, %zmm27
	vfmadd231ps	%zmm16, %zmm13, %zmm7
	vfmadd231ps	%zmm16, %zmm12, %zmm6
	vmovups	864(%rsp), %zmm17
	vfmadd231ps	%zmm15, %zmm17, %zmm0
	vfmadd231ps	%zmm14, %zmm17, %zmm29
	vmovups	81432(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm13, %zmm17, %zmm5
	vmovups	81496(%r8,%r10,4), %zmm13
	vmovups	81560(%r8,%r10,4), %zmm15
	vmovups	81624(%r8,%r10,4), %ymm16
	vfmadd231ps	%zmm23, %zmm16, %zmm3
	vfmadd231ps	%zmm23, %zmm15, %zmm10
	vfmadd231ps	%zmm17, %zmm12, %zmm4
	vfmadd231ps	%zmm23, %zmm13, %zmm11
	vfmadd231ps	%zmm23, %zmm14, %zmm25
	vfmadd231ps	%zmm22, %zmm16, %zmm2
	vfmadd231ps	%zmm22, %zmm15, %zmm8
	vfmadd231ps	%zmm22, %zmm13, %zmm9
	vfmadd231ps	%zmm22, %zmm14, %zmm26
	vmovups	800(%rsp), %zmm12
	vfmadd231ps	%zmm12, %zmm16, %zmm1
	vfmadd231ps	%zmm12, %zmm15, %zmm6
	vfmadd231ps	%zmm12, %zmm13, %zmm7
	vfmadd231ps	%zmm12, %zmm14, %zmm27
	vfmadd231ps	%zmm16, %zmm21, %zmm0
	vfmadd231ps	%zmm15, %zmm21, %zmm4
	vfmadd231ps	%zmm13, %zmm21, %zmm5
	vmovups	95016(%r8,%r10,4), %zmm12
	vmovups	94952(%r8,%r10,4), %zmm13
	vmovups	94888(%r8,%r10,4), %zmm15
	vmovups	95080(%r8,%r10,4), %ymm16
	vfmadd231ps	%zmm21, %zmm14, %zmm29
	vfmadd231ps	%zmm28, %zmm16, %zmm3
	vfmadd231ps	%zmm28, %zmm13, %zmm11
	vfmadd231ps	%zmm28, %zmm12, %zmm10
	vmovups	%zmm10, 800(%r15)
	vfmadd231ps	%zmm28, %zmm15, %zmm25
	vmovups	%zmm11, 736(%r15)
	vmovups	%ymm3, 864(%r15)
	vmovups	%zmm25, 672(%r15)
	vfmadd231ps	%zmm24, %zmm16, %zmm2
	vfmadd231ps	%zmm24, %zmm15, %zmm26
	vfmadd231ps	%zmm24, %zmm13, %zmm9
	vfmadd231ps	%zmm24, %zmm12, %zmm8
	vmovups	%zmm8, 1696(%r15)
	vmovups	%zmm9, 1632(%r15)
	vmovups	%zmm26, 1568(%r15)
	vmovups	%ymm2, 1760(%r15)
	vfmadd231ps	%zmm30, %zmm16, %zmm1
	vfmadd231ps	%zmm30, %zmm15, %zmm27
	vfmadd231ps	%zmm30, %zmm13, %zmm7
	vfmadd231ps	%zmm30, %zmm12, %zmm6
	vmovups	%zmm6, 2592(%r15)
	vmovups	%zmm7, 2528(%r15)
	vmovups	%zmm27, 2464(%r15)
	vmovups	%ymm1, 2656(%r15)
	vfmadd231ps	%zmm16, %zmm31, %zmm0
	vfmadd231ps	%zmm15, %zmm31, %zmm29
	vfmadd231ps	%zmm13, %zmm31, %zmm5
	vfmadd231ps	%zmm31, %zmm12, %zmm4
	vmovups	%zmm4, 3488(%r15)
	vmovups	%zmm5, 3424(%r15)
	vmovups	%zmm29, 3360(%r15)
	vmovups	%ymm0, 3552(%r15)
	vmovups	(%r8,%r10,4), %zmm23
	vmovups	64(%r8,%r10,4), %zmm25
	vmovups	128(%r8,%r10,4), %zmm26
	vmovups	192(%r8,%r10,4), %ymm0
	vbroadcastss	9216(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 864(%rsp)
	vmovups	3776(%r15), %ymm14
	vfmadd231ps	%zmm1, %zmm0, %zmm14
	vmovups	3712(%r15), %zmm8
	vfmadd231ps	%zmm1, %zmm26, %zmm8
	vmovups	3648(%r15), %zmm10
	vmovups	3584(%r15), %zmm18
	vfmadd231ps	%zmm1, %zmm25, %zmm10
	vfmadd231ps	%zmm1, %zmm23, %zmm18
	vbroadcastss	11520(%r9,%r10,4), %zmm2
	vmovups	%zmm2, 416(%rsp)
	vmovups	4672(%r15), %ymm19
	vfmadd231ps	%zmm2, %zmm0, %zmm19
	vmovups	4608(%r15), %zmm11
	vfmadd231ps	%zmm2, %zmm26, %zmm11
	vmovups	4544(%r15), %zmm12
	vfmadd231ps	%zmm2, %zmm25, %zmm12
	vmovups	4480(%r15), %zmm13
	vbroadcastss	13824(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 608(%rsp)
	vmovups	5568(%r15), %ymm29
	vfmadd231ps	%zmm2, %zmm23, %zmm13
	vfmadd231ps	%zmm1, %zmm0, %zmm29
	vmovups	5504(%r15), %zmm17
	vfmadd231ps	%zmm1, %zmm26, %zmm17
	vmovups	5440(%r15), %zmm16
	vmovups	5376(%r15), %zmm15
	vfmadd231ps	%zmm1, %zmm25, %zmm16
	vfmadd231ps	%zmm1, %zmm23, %zmm15
	vbroadcastss	16128(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 288(%rsp)
	vmovups	6464(%r15), %ymm28
	vfmadd231ps	%zmm0, %zmm1, %zmm28
	vfmadd213ps	6400(%r15), %zmm1, %zmm26
	vfmadd213ps	6336(%r15), %zmm1, %zmm25
	vmovups	13584(%r8,%r10,4), %zmm9
	vmovups	13520(%r8,%r10,4), %zmm0
	vfmadd213ps	6272(%r15), %zmm1, %zmm23
	vmovups	13456(%r8,%r10,4), %zmm20
	vmovups	13648(%r8,%r10,4), %ymm21
	vbroadcastss	9252(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 1440(%rsp)
	vfmadd231ps	%zmm1, %zmm21, %zmm14
	vfmadd231ps	%zmm1, %zmm20, %zmm18
	vfmadd231ps	%zmm1, %zmm0, %zmm10
	vfmadd231ps	%zmm1, %zmm9, %zmm8
	vbroadcastss	11556(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 1248(%rsp)
	vfmadd231ps	%zmm1, %zmm21, %zmm19
	vfmadd231ps	%zmm1, %zmm20, %zmm13
	vfmadd231ps	%zmm1, %zmm0, %zmm12
	vfmadd231ps	%zmm1, %zmm9, %zmm11
	vbroadcastss	13860(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 928(%rsp)
	vfmadd231ps	%zmm1, %zmm21, %zmm29
	vfmadd231ps	%zmm1, %zmm20, %zmm15
	vfmadd231ps	%zmm1, %zmm0, %zmm16
	vbroadcastss	16164(%r9,%r10,4), %zmm2
	vfmadd231ps	%zmm1, %zmm9, %zmm17
	vfmadd231ps	%zmm21, %zmm2, %zmm28
	vmovups	26912(%r8,%r10,4), %zmm21
	vmovups	26976(%r8,%r10,4), %zmm22
	vmovups	27040(%r8,%r10,4), %zmm24
	vmovups	27104(%r8,%r10,4), %ymm27
	vfmadd231ps	%zmm20, %zmm2, %zmm23
	vbroadcastss	9288(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 1312(%rsp)
	vfmadd231ps	%zmm1, %zmm27, %zmm14
	vfmadd231ps	%zmm1, %zmm24, %zmm8
	vfmadd231ps	%zmm1, %zmm22, %zmm10
	vfmadd231ps	%zmm1, %zmm21, %zmm18
	vmovups	%zmm2, 352(%rsp)
	vfmadd231ps	%zmm0, %zmm2, %zmm25
	vbroadcastss	11592(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1376(%rsp)
	vfmadd231ps	%zmm0, %zmm27, %zmm19
	vfmadd231ps	%zmm0, %zmm24, %zmm11
	vfmadd231ps	%zmm0, %zmm22, %zmm12
	vfmadd231ps	%zmm0, %zmm21, %zmm13
	vfmadd231ps	%zmm9, %zmm2, %zmm26
	vbroadcastss	13896(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1184(%rsp)
	vfmadd231ps	%zmm0, %zmm27, %zmm29
	vfmadd231ps	%zmm0, %zmm24, %zmm17
	vfmadd231ps	%zmm0, %zmm22, %zmm16
	vbroadcastss	16200(%r9,%r10,4), %zmm1
	vfmadd231ps	%zmm0, %zmm21, %zmm15
	vfmadd231ps	%zmm27, %zmm1, %zmm28
	vfmadd231ps	%zmm24, %zmm1, %zmm26
	vfmadd231ps	%zmm22, %zmm1, %zmm25
	vmovups	%zmm1, 1120(%rsp)
	vmovups	40560(%r8,%r10,4), %ymm0
	vbroadcastss	9324(%r9,%r10,4), %zmm2
	vfmadd231ps	%zmm21, %zmm1, %zmm23
	vfmadd231ps	%zmm2, %zmm0, %zmm14
	vbroadcastss	11628(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm0, %zmm19
	vmovups	%zmm4, 800(%rsp)
	vbroadcastss	13932(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 992(%rsp)
	vfmadd231ps	%zmm1, %zmm0, %zmm29
	vbroadcastss	16236(%r9,%r10,4), %zmm3
	vmovups	%zmm3, 1056(%rsp)
	vfmadd231ps	%zmm0, %zmm3, %zmm28
	vmovups	40368(%r8,%r10,4), %zmm0
	vmovups	%zmm2, 544(%rsp)
	vfmadd231ps	%zmm2, %zmm0, %zmm18
	vfmadd231ps	%zmm4, %zmm0, %zmm13
	vfmadd231ps	%zmm1, %zmm0, %zmm15
	vfmadd231ps	%zmm0, %zmm3, %zmm23
	vmovups	40432(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm2, %zmm0, %zmm10
	vfmadd231ps	%zmm4, %zmm0, %zmm12
	vfmadd231ps	%zmm1, %zmm0, %zmm16
	vfmadd231ps	%zmm0, %zmm3, %zmm25
	vmovups	40496(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm2, %zmm0, %zmm8
	vfmadd231ps	%zmm4, %zmm0, %zmm11
	vfmadd231ps	%zmm1, %zmm0, %zmm17
	vfmadd231ps	%zmm0, %zmm3, %zmm26
	vmovups	54016(%r8,%r10,4), %ymm0
	vbroadcastss	9360(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm0, %zmm14
	vmovups	%zmm4, 224(%rsp)
	vbroadcastss	11664(%r9,%r10,4), %zmm3
	vfmadd231ps	%zmm3, %zmm0, %zmm19
	vmovups	%zmm3, 480(%rsp)
	vbroadcastss	13968(%r9,%r10,4), %zmm1
	vmovups	%zmm1, 672(%rsp)
	vfmadd231ps	%zmm1, %zmm0, %zmm29
	vbroadcastss	16272(%r9,%r10,4), %zmm2
	vmovups	%zmm2, 736(%rsp)
	vfmadd231ps	%zmm0, %zmm2, %zmm28
	vmovups	53952(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm4, %zmm0, %zmm8
	vfmadd231ps	%zmm3, %zmm0, %zmm11
	vfmadd231ps	%zmm1, %zmm0, %zmm17
	vfmadd231ps	%zmm0, %zmm2, %zmm26
	vmovups	53888(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm4, %zmm0, %zmm10
	vfmadd231ps	%zmm3, %zmm0, %zmm12
	vfmadd231ps	%zmm1, %zmm0, %zmm16
	vfmadd231ps	%zmm0, %zmm2, %zmm25
	vmovups	53824(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm4, %zmm0, %zmm18
	vfmadd231ps	%zmm3, %zmm0, %zmm13
	vfmadd231ps	%zmm1, %zmm0, %zmm15
	vfmadd231ps	%zmm0, %zmm2, %zmm23
	vmovups	67472(%r8,%r10,4), %ymm0
	vbroadcastss	9396(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm0, %zmm14
	vbroadcastss	11700(%r9,%r10,4), %zmm31
	vfmadd231ps	%zmm31, %zmm0, %zmm19
	vbroadcastss	14004(%r9,%r10,4), %zmm30
	vfmadd231ps	%zmm30, %zmm0, %zmm29
	vbroadcastss	16308(%r9,%r10,4), %zmm27
	vfmadd231ps	%zmm0, %zmm27, %zmm28
	vmovups	67280(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm4, %zmm0, %zmm18
	vfmadd231ps	%zmm31, %zmm0, %zmm13
	vfmadd231ps	%zmm30, %zmm0, %zmm15
	vfmadd231ps	%zmm0, %zmm27, %zmm23
	vmovups	67344(%r8,%r10,4), %zmm0
	vfmadd231ps	%zmm4, %zmm0, %zmm10
	vmovups	%zmm4, 1568(%rsp)
	vfmadd231ps	%zmm31, %zmm0, %zmm12
	vmovups	%zmm31, 1760(%rsp)
	vfmadd231ps	%zmm30, %zmm0, %zmm16
	vmovups	%zmm30, 1824(%rsp)
	vfmadd231ps	%zmm0, %zmm27, %zmm25
	vmovups	%zmm27, 1504(%rsp)
	vmovups	80928(%r8,%r10,4), %ymm0
	vbroadcastss	9432(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm0, %zmm14
	vmovups	%zmm20, 1632(%rsp)
	vbroadcastss	11736(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm21, %zmm0, %zmm19
	vbroadcastss	14040(%r9,%r10,4), %zmm22
	vfmadd231ps	%zmm22, %zmm0, %zmm29
	vbroadcastss	16344(%r9,%r10,4), %zmm24
	vfmadd231ps	%zmm0, %zmm24, %zmm28
	vmovups	67408(%r8,%r10,4), %zmm3
	vfmadd231ps	%zmm4, %zmm3, %zmm8
	vmovups	80864(%r8,%r10,4), %zmm4
	vfmadd231ps	%zmm20, %zmm4, %zmm8
	vmovups	94320(%r8,%r10,4), %zmm9
	vbroadcastss	9468(%r9,%r10,4), %zmm0
	vmovups	%zmm0, 1696(%rsp)
	vfmadd231ps	%zmm0, %zmm9, %zmm8
	vmovups	80736(%r8,%r10,4), %zmm2
	vmovups	80800(%r8,%r10,4), %zmm1
	vmovups	94256(%r8,%r10,4), %zmm7
	vmovups	94192(%r8,%r10,4), %zmm6
	vmovups	94384(%r8,%r10,4), %ymm5
	vmovups	%zmm8, 3712(%r15)
	vfmadd231ps	%zmm20, %zmm1, %zmm10
	vfmadd231ps	%zmm0, %zmm7, %zmm10
	vmovups	%zmm10, 3648(%r15)
	vfmadd231ps	%zmm20, %zmm2, %zmm18
	vfmadd231ps	%zmm0, %zmm6, %zmm18
	vmovups	%zmm18, 3584(%r15)
	vfmadd231ps	%zmm0, %zmm5, %zmm14
	vmovups	%ymm14, 3776(%r15)
	vfmadd231ps	%zmm31, %zmm3, %zmm11
	vfmadd231ps	%zmm30, %zmm3, %zmm17
	vfmadd231ps	%zmm3, %zmm27, %zmm26
	vfmadd231ps	%zmm21, %zmm4, %zmm11
	vbroadcastss	11772(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm9, %zmm11
	vmovups	%zmm11, 4608(%r15)
	vfmadd231ps	%zmm22, %zmm4, %zmm17
	vmovups	%zmm24, 1888(%rsp)
	vfmadd231ps	%zmm4, %zmm24, %zmm26
	vfmadd231ps	%zmm21, %zmm1, %zmm12
	vfmadd231ps	%zmm20, %zmm7, %zmm12
	vmovups	%zmm12, 4544(%r15)
	vfmadd231ps	%zmm22, %zmm1, %zmm16
	vfmadd231ps	%zmm1, %zmm24, %zmm25
	vfmadd231ps	%zmm21, %zmm2, %zmm13
	vfmadd231ps	%zmm20, %zmm6, %zmm13
	vmovups	%zmm13, 4480(%r15)
	vfmadd231ps	%zmm22, %zmm2, %zmm15
	vfmadd231ps	%zmm2, %zmm24, %zmm23
	vfmadd231ps	%zmm20, %zmm5, %zmm19
	vmovups	%ymm19, 4672(%r15)
	vbroadcastss	14076(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm9, %zmm17
	vmovups	%zmm17, 5504(%r15)
	vfmadd231ps	%zmm18, %zmm7, %zmm16
	vmovups	%zmm16, 5440(%r15)
	vfmadd231ps	%zmm18, %zmm6, %zmm15
	vmovups	%zmm15, 5376(%r15)
	vfmadd231ps	%zmm18, %zmm5, %zmm29
	vmovups	%ymm29, 5568(%r15)
	vbroadcastss	16380(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm5, %zmm17, %zmm28
	vfmadd231ps	%zmm6, %zmm17, %zmm23
	vfmadd231ps	%zmm7, %zmm17, %zmm25
	vfmadd231ps	%zmm9, %zmm17, %zmm26
	vmovups	%zmm26, 6400(%r15)
	vmovups	%zmm25, 6336(%r15)
	vmovups	%zmm23, 6272(%r15)
	vmovups	%ymm28, 6464(%r15)
	vmovups	424(%r8,%r10,4), %ymm0
	vmovups	4000(%r15), %ymm5
	vmovups	864(%rsp), %zmm28
	vfmadd231ps	%zmm28, %zmm0, %zmm5
	vmovups	4896(%r15), %ymm10
	vmovups	416(%rsp), %zmm29
	vfmadd231ps	%zmm29, %zmm0, %zmm10
	vmovups	5792(%r15), %ymm3
	vmovups	608(%rsp), %zmm27
	vfmadd231ps	%zmm27, %zmm0, %zmm3
	vmovups	6688(%r15), %ymm4
	vmovups	288(%rsp), %zmm30
	vfmadd231ps	%zmm0, %zmm30, %zmm4
	vmovups	360(%r8,%r10,4), %zmm6
	vmovups	5728(%r15), %zmm9
	vfmadd231ps	%zmm27, %zmm6, %zmm9
	vmovups	296(%r8,%r10,4), %zmm7
	vmovups	5664(%r15), %zmm11
	vfmadd231ps	%zmm27, %zmm7, %zmm11
	vmovups	232(%r8,%r10,4), %zmm8
	vmovups	5600(%r15), %zmm12
	vfmadd231ps	%zmm27, %zmm8, %zmm12
	vmovups	13880(%r8,%r10,4), %ymm0
	vmovups	928(%rsp), %zmm2
	vfmadd231ps	%zmm2, %zmm0, %zmm3
	vmovups	13688(%r8,%r10,4), %zmm1
	vfmadd231ps	%zmm2, %zmm1, %zmm12
	vmovups	13752(%r8,%r10,4), %zmm13
	vfmadd231ps	%zmm2, %zmm13, %zmm11
	vmovups	13816(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm2, %zmm14, %zmm9
	vmovups	1440(%rsp), %zmm24
	vfmadd231ps	%zmm24, %zmm0, %zmm5
	vmovups	1248(%rsp), %zmm31
	vfmadd231ps	%zmm31, %zmm0, %zmm10
	vmovups	352(%rsp), %zmm26
	vfmadd231ps	%zmm0, %zmm26, %zmm4
	vmovups	3808(%r15), %zmm25
	vfmadd231ps	%zmm28, %zmm8, %zmm25
	vmovups	4704(%r15), %zmm19
	vfmadd231ps	%zmm29, %zmm8, %zmm19
	vfmadd213ps	6496(%r15), %zmm30, %zmm8
	vfmadd231ps	%zmm24, %zmm1, %zmm25
	vfmadd231ps	%zmm31, %zmm1, %zmm19
	vfmadd231ps	%zmm1, %zmm26, %zmm8
	vmovups	3872(%r15), %zmm2
	vfmadd231ps	%zmm28, %zmm7, %zmm2
	vmovups	4768(%r15), %zmm23
	vfmadd231ps	%zmm29, %zmm7, %zmm23
	vfmadd213ps	6560(%r15), %zmm30, %zmm7
	vfmadd231ps	%zmm24, %zmm13, %zmm2
	vfmadd231ps	%zmm31, %zmm13, %zmm23
	vfmadd231ps	%zmm13, %zmm26, %zmm7
	vmovaps	%zmm26, %zmm13
	vmovups	3936(%r15), %zmm1
	vfmadd231ps	%zmm28, %zmm6, %zmm1
	vmovups	4832(%r15), %zmm26
	vfmadd231ps	%zmm29, %zmm6, %zmm26
	vfmadd213ps	6624(%r15), %zmm30, %zmm6
	vfmadd231ps	%zmm13, %zmm14, %zmm6
	vfmadd231ps	%zmm24, %zmm14, %zmm1
	vfmadd231ps	%zmm31, %zmm14, %zmm26
	vmovups	27336(%r8,%r10,4), %ymm13
	vmovups	1312(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm5
	vmovups	27272(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm0, %zmm14, %zmm1
	vmovups	27208(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm0, %zmm15, %zmm2
	vmovups	27144(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm0, %zmm16, %zmm25
	vmovups	1376(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm10
	vfmadd231ps	%zmm0, %zmm14, %zmm26
	vfmadd231ps	%zmm0, %zmm15, %zmm23
	vfmadd231ps	%zmm0, %zmm16, %zmm19
	vmovups	1184(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm3
	vfmadd231ps	%zmm0, %zmm14, %zmm9
	vfmadd231ps	%zmm0, %zmm15, %zmm11
	vfmadd231ps	%zmm0, %zmm16, %zmm12
	vmovups	1120(%rsp), %zmm0
	vfmadd231ps	%zmm13, %zmm0, %zmm4
	vfmadd231ps	%zmm14, %zmm0, %zmm6
	vfmadd231ps	%zmm15, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm16, %zmm8
	vmovups	40792(%r8,%r10,4), %ymm13
	vmovups	544(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm5
	vmovups	40600(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm0, %zmm14, %zmm25
	vmovups	40664(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm0, %zmm15, %zmm2
	vmovups	40728(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm0, %zmm16, %zmm1
	vmovups	800(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm10
	vfmadd231ps	%zmm0, %zmm14, %zmm19
	vfmadd231ps	%zmm0, %zmm15, %zmm23
	vfmadd231ps	%zmm0, %zmm16, %zmm26
	vmovups	992(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm3
	vfmadd231ps	%zmm0, %zmm14, %zmm12
	vfmadd231ps	%zmm0, %zmm15, %zmm11
	vfmadd231ps	%zmm0, %zmm16, %zmm9
	vmovups	1056(%rsp), %zmm0
	vfmadd231ps	%zmm13, %zmm0, %zmm4
	vfmadd231ps	%zmm14, %zmm0, %zmm8
	vfmadd231ps	%zmm15, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm16, %zmm6
	vmovups	54248(%r8,%r10,4), %ymm13
	vmovups	224(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm5
	vmovups	54184(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm0, %zmm14, %zmm1
	vmovups	54120(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm0, %zmm15, %zmm2
	vmovups	54056(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm0, %zmm16, %zmm25
	vmovups	480(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm10
	vfmadd231ps	%zmm0, %zmm14, %zmm26
	vfmadd231ps	%zmm0, %zmm15, %zmm23
	vfmadd231ps	%zmm0, %zmm16, %zmm19
	vmovups	672(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm3
	vfmadd231ps	%zmm0, %zmm14, %zmm9
	vfmadd231ps	%zmm0, %zmm15, %zmm11
	vfmadd231ps	%zmm0, %zmm16, %zmm12
	vmovups	736(%rsp), %zmm0
	vfmadd231ps	%zmm13, %zmm0, %zmm4
	vfmadd231ps	%zmm14, %zmm0, %zmm6
	vfmadd231ps	%zmm15, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm16, %zmm8
	vmovups	67704(%r8,%r10,4), %ymm13
	vmovups	1568(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm5
	vmovups	67512(%r8,%r10,4), %zmm14
	vfmadd231ps	%zmm0, %zmm14, %zmm25
	vmovups	67576(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm0, %zmm15, %zmm2
	vmovups	67640(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm0, %zmm16, %zmm1
	vmovups	1760(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm10
	vfmadd231ps	%zmm0, %zmm14, %zmm19
	vfmadd231ps	%zmm0, %zmm15, %zmm23
	vfmadd231ps	%zmm0, %zmm16, %zmm26
	vmovups	1824(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm13, %zmm3
	vfmadd231ps	%zmm0, %zmm14, %zmm12
	vfmadd231ps	%zmm0, %zmm15, %zmm11
	vfmadd231ps	%zmm0, %zmm16, %zmm9
	vmovups	1504(%rsp), %zmm0
	vfmadd231ps	%zmm13, %zmm0, %zmm4
	vfmadd231ps	%zmm14, %zmm0, %zmm8
	vfmadd231ps	%zmm15, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm16, %zmm6
	vmovups	81096(%r8,%r10,4), %zmm13
	vmovups	81160(%r8,%r10,4), %ymm14
	vmovups	1632(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm14, %zmm5
	vfmadd231ps	%zmm0, %zmm13, %zmm1
	vmovups	81032(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm0, %zmm15, %zmm2
	vmovups	80968(%r8,%r10,4), %zmm16
	vfmadd231ps	%zmm0, %zmm16, %zmm25
	vfmadd231ps	%zmm21, %zmm14, %zmm10
	vfmadd231ps	%zmm21, %zmm13, %zmm26
	vfmadd231ps	%zmm21, %zmm15, %zmm23
	vfmadd231ps	%zmm21, %zmm16, %zmm19
	vfmadd231ps	%zmm22, %zmm14, %zmm3
	vfmadd231ps	%zmm22, %zmm13, %zmm9
	vfmadd231ps	%zmm22, %zmm15, %zmm11
	vfmadd231ps	%zmm22, %zmm16, %zmm12
	vmovups	1888(%rsp), %zmm0
	vfmadd231ps	%zmm14, %zmm0, %zmm4
	vfmadd231ps	%zmm13, %zmm0, %zmm6
	vfmadd231ps	%zmm15, %zmm0, %zmm7
	vfmadd231ps	%zmm0, %zmm16, %zmm8
	vmovups	94552(%r8,%r10,4), %zmm13
	vmovups	94488(%r8,%r10,4), %zmm14
	vmovups	94424(%r8,%r10,4), %zmm15
	vmovups	94616(%r8,%r10,4), %ymm16
	vmovups	1696(%rsp), %zmm0
	vfmadd231ps	%zmm0, %zmm16, %zmm5
	vfmadd231ps	%zmm0, %zmm15, %zmm25
	vfmadd231ps	%zmm0, %zmm14, %zmm2
	vfmadd231ps	%zmm0, %zmm13, %zmm1
	vmovups	%zmm1, 3936(%r15)
	vmovups	%zmm2, 3872(%r15)
	vmovups	%zmm25, 3808(%r15)
	vmovups	%ymm5, 4000(%r15)
	vfmadd231ps	%zmm20, %zmm16, %zmm10
	vfmadd231ps	%zmm20, %zmm15, %zmm19
	vfmadd231ps	%zmm20, %zmm14, %zmm23
	vfmadd231ps	%zmm20, %zmm13, %zmm26
	vmovups	%zmm26, 4832(%r15)
	vmovups	%zmm23, 4768(%r15)
	vmovups	%zmm19, 4704(%r15)
	vfmadd231ps	%zmm18, %zmm16, %zmm3
	vfmadd231ps	%zmm18, %zmm15, %zmm12
	vmovups	%ymm10, 4896(%r15)
	vfmadd231ps	%zmm18, %zmm14, %zmm11
	vfmadd231ps	%zmm18, %zmm13, %zmm9
	vmovups	%zmm9, 5728(%r15)
	vmovups	%zmm11, 5664(%r15)
	vmovups	%zmm12, 5600(%r15)
	vmovups	%ymm3, 5792(%r15)
	vfmadd231ps	%zmm16, %zmm17, %zmm4
	vfmadd231ps	%zmm15, %zmm17, %zmm8
	vfmadd231ps	%zmm14, %zmm17, %zmm7
	vfmadd231ps	%zmm17, %zmm13, %zmm6
	vmovups	%zmm6, 6624(%r15)
	vmovups	%zmm7, 6560(%r15)
	vmovups	%zmm8, 6496(%r15)
	vmovups	%ymm4, 6688(%r15)
	vmovups	464(%r8,%r10,4), %zmm12
	vmovups	528(%r8,%r10,4), %zmm0
	vmovups	592(%r8,%r10,4), %zmm1
	vmovups	656(%r8,%r10,4), %ymm13
	vmovups	4224(%r15), %ymm5
	vmovaps	%zmm28, %zmm19
	vfmadd231ps	%zmm28, %zmm13, %zmm5
	vmovups	4160(%r15), %zmm9
	vfmadd231ps	%zmm28, %zmm1, %zmm9
	vmovups	4096(%r15), %zmm11
	vfmadd231ps	%zmm28, %zmm0, %zmm11
	vfmadd213ps	4032(%r15), %zmm12, %zmm19
	vmovups	5120(%r15), %ymm4
	vmovaps	%zmm29, %zmm21
	vfmadd231ps	%zmm29, %zmm13, %zmm4
	vmovups	5056(%r15), %zmm8
	vfmadd231ps	%zmm29, %zmm1, %zmm8
	vmovups	4992(%r15), %zmm10
	vfmadd231ps	%zmm29, %zmm0, %zmm10
	vfmadd213ps	4928(%r15), %zmm12, %zmm21
	vmovups	6016(%r15), %ymm3
	vmovaps	%zmm27, %zmm20
	vfmadd231ps	%zmm27, %zmm13, %zmm3
	vmovups	5952(%r15), %zmm6
	vmovups	5888(%r15), %zmm7
	vfmadd231ps	%zmm27, %zmm1, %zmm6
	vfmadd231ps	%zmm27, %zmm0, %zmm7
	vfmadd213ps	5824(%r15), %zmm12, %zmm20
	vmovups	6912(%r15), %ymm2
	vmovaps	%zmm30, %zmm22
	vfmadd213ps	6848(%r15), %zmm30, %zmm1
	vfmadd231ps	%zmm13, %zmm30, %zmm2
	vfmadd213ps	6784(%r15), %zmm30, %zmm0
	vmovups	14048(%r8,%r10,4), %zmm13
	vfmadd213ps	6720(%r15), %zmm12, %zmm22
	vmovups	13984(%r8,%r10,4), %zmm12
	vmovups	13920(%r8,%r10,4), %zmm14
	vmovups	14112(%r8,%r10,4), %ymm15
	vfmadd231ps	%zmm24, %zmm15, %zmm5
	vfmadd231ps	%zmm24, %zmm12, %zmm11
	vfmadd231ps	%zmm24, %zmm14, %zmm19
	vfmadd231ps	%zmm24, %zmm13, %zmm9
	vfmadd231ps	%zmm31, %zmm15, %zmm4
	vfmadd231ps	%zmm31, %zmm12, %zmm10
	vfmadd231ps	%zmm31, %zmm13, %zmm8
	vbroadcastss	13860(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm31, %zmm14, %zmm21
	vfmadd231ps	%zmm16, %zmm15, %zmm3
	vfmadd231ps	%zmm16, %zmm12, %zmm7
	vfmadd231ps	%zmm16, %zmm13, %zmm6
	vbroadcastss	16164(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm15, %zmm17, %zmm2
	vfmadd231ps	%zmm16, %zmm14, %zmm20
	vfmadd231ps	%zmm14, %zmm17, %zmm22
	vfmadd231ps	%zmm12, %zmm17, %zmm0
	vmovups	27376(%r8,%r10,4), %zmm12
	vmovups	27440(%r8,%r10,4), %zmm14
	vmovups	27504(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm17, %zmm13, %zmm1
	vmovups	27568(%r8,%r10,4), %ymm13
	vbroadcastss	9288(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm13, %zmm5
	vfmadd231ps	%zmm16, %zmm15, %zmm9
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vfmadd231ps	%zmm16, %zmm12, %zmm19
	vbroadcastss	11592(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm13, %zmm4
	vfmadd231ps	%zmm16, %zmm15, %zmm8
	vfmadd231ps	%zmm16, %zmm14, %zmm10
	vbroadcastss	13896(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm16, %zmm12, %zmm21
	vfmadd231ps	%zmm17, %zmm13, %zmm3
	vfmadd231ps	%zmm17, %zmm15, %zmm6
	vfmadd231ps	%zmm17, %zmm14, %zmm7
	vbroadcastss	16200(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm13, %zmm16, %zmm2
	vfmadd231ps	%zmm17, %zmm12, %zmm20
	vfmadd231ps	%zmm15, %zmm16, %zmm1
	vfmadd231ps	%zmm14, %zmm16, %zmm0
	vmovups	40960(%r8,%r10,4), %zmm13
	vmovups	40896(%r8,%r10,4), %zmm14
	vmovups	40832(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm12, %zmm22
	vmovups	41024(%r8,%r10,4), %ymm12
	vbroadcastss	9324(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm5
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vfmadd231ps	%zmm16, %zmm13, %zmm9
	vfmadd231ps	%zmm16, %zmm15, %zmm19
	vbroadcastss	11628(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm4
	vfmadd231ps	%zmm16, %zmm14, %zmm10
	vfmadd231ps	%zmm16, %zmm13, %zmm8
	vbroadcastss	13932(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm16, %zmm15, %zmm21
	vfmadd231ps	%zmm17, %zmm12, %zmm3
	vfmadd231ps	%zmm17, %zmm14, %zmm7
	vfmadd231ps	%zmm17, %zmm13, %zmm6
	vbroadcastss	16236(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm12, %zmm16, %zmm2
	vfmadd231ps	%zmm17, %zmm15, %zmm20
	vfmadd231ps	%zmm15, %zmm16, %zmm22
	vfmadd231ps	%zmm14, %zmm16, %zmm0
	vmovups	54288(%r8,%r10,4), %zmm12
	vmovups	54352(%r8,%r10,4), %zmm14
	vmovups	54416(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm13, %zmm1
	vmovups	54480(%r8,%r10,4), %ymm13
	vbroadcastss	9360(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm13, %zmm5
	vfmadd231ps	%zmm16, %zmm15, %zmm9
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vfmadd231ps	%zmm16, %zmm12, %zmm19
	vbroadcastss	11664(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm13, %zmm4
	vfmadd231ps	%zmm16, %zmm15, %zmm8
	vfmadd231ps	%zmm16, %zmm14, %zmm10
	vbroadcastss	13968(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm16, %zmm12, %zmm21
	vfmadd231ps	%zmm17, %zmm13, %zmm3
	vfmadd231ps	%zmm17, %zmm15, %zmm6
	vfmadd231ps	%zmm17, %zmm14, %zmm7
	vbroadcastss	16272(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm13, %zmm16, %zmm2
	vfmadd231ps	%zmm17, %zmm12, %zmm20
	vfmadd231ps	%zmm15, %zmm16, %zmm1
	vfmadd231ps	%zmm14, %zmm16, %zmm0
	vmovups	67872(%r8,%r10,4), %zmm13
	vmovups	67808(%r8,%r10,4), %zmm14
	vmovups	67744(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm12, %zmm22
	vmovups	67936(%r8,%r10,4), %ymm12
	vbroadcastss	9396(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm5
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vfmadd231ps	%zmm16, %zmm13, %zmm9
	vfmadd231ps	%zmm16, %zmm15, %zmm19
	vbroadcastss	11700(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm12, %zmm4
	vfmadd231ps	%zmm16, %zmm14, %zmm10
	vfmadd231ps	%zmm16, %zmm13, %zmm8
	vbroadcastss	14004(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm16, %zmm15, %zmm21
	vfmadd231ps	%zmm17, %zmm12, %zmm3
	vfmadd231ps	%zmm17, %zmm14, %zmm7
	vfmadd231ps	%zmm17, %zmm13, %zmm6
	vbroadcastss	16308(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm12, %zmm16, %zmm2
	vfmadd231ps	%zmm17, %zmm15, %zmm20
	vfmadd231ps	%zmm15, %zmm16, %zmm22
	vfmadd231ps	%zmm14, %zmm16, %zmm0
	vmovups	81200(%r8,%r10,4), %zmm12
	vmovups	81264(%r8,%r10,4), %zmm14
	vmovups	81328(%r8,%r10,4), %zmm15
	vfmadd231ps	%zmm16, %zmm13, %zmm1
	vmovups	81392(%r8,%r10,4), %ymm13
	vbroadcastss	9432(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm13, %zmm5
	vfmadd231ps	%zmm16, %zmm15, %zmm9
	vfmadd231ps	%zmm16, %zmm14, %zmm11
	vfmadd231ps	%zmm16, %zmm12, %zmm19
	vbroadcastss	11736(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm16, %zmm13, %zmm4
	vfmadd231ps	%zmm16, %zmm15, %zmm8
	vfmadd231ps	%zmm16, %zmm14, %zmm10
	vbroadcastss	14040(%r9,%r10,4), %zmm17
	vfmadd231ps	%zmm16, %zmm12, %zmm21
	vfmadd231ps	%zmm17, %zmm13, %zmm3
	vfmadd231ps	%zmm17, %zmm15, %zmm6
	vfmadd231ps	%zmm17, %zmm14, %zmm7
	vbroadcastss	16344(%r9,%r10,4), %zmm16
	vfmadd231ps	%zmm13, %zmm16, %zmm2
	vfmadd231ps	%zmm17, %zmm12, %zmm20
	vfmadd231ps	%zmm15, %zmm16, %zmm1
	vmovups	94784(%r8,%r10,4), %zmm13
	vmovups	94720(%r8,%r10,4), %zmm15
	vmovups	94656(%r8,%r10,4), %zmm17
	vmovups	94848(%r8,%r10,4), %ymm18
	vfmadd231ps	%zmm14, %zmm16, %zmm0
	vbroadcastss	9468(%r9,%r10,4), %zmm14
	vfmadd231ps	%zmm14, %zmm18, %zmm5
	vfmadd231ps	%zmm14, %zmm17, %zmm19
	vfmadd231ps	%zmm14, %zmm15, %zmm11
	vfmadd231ps	%zmm14, %zmm13, %zmm9
	vfmadd231ps	%zmm16, %zmm12, %zmm22
	vmovups	%zmm9, 4160(%r15)
	vmovups	%zmm11, 4096(%r15)
	vmovups	%zmm19, 4032(%r15)
	vmovups	%ymm5, 4224(%r15)
	vbroadcastss	11772(%r9,%r10,4), %zmm5
	vfmadd231ps	%zmm5, %zmm17, %zmm21
	vfmadd231ps	%zmm5, %zmm15, %zmm10
	vfmadd231ps	%zmm5, %zmm13, %zmm8
	vmovups	%zmm8, 5056(%r15)
	vmovups	%zmm10, 4992(%r15)
	vmovups	%zmm21, 4928(%r15)
	vfmadd231ps	%zmm5, %zmm18, %zmm4
	vmovups	%ymm4, 5120(%r15)
	vbroadcastss	14076(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm18, %zmm3
	vfmadd231ps	%zmm4, %zmm17, %zmm20
	vfmadd231ps	%zmm4, %zmm15, %zmm7
	vfmadd231ps	%zmm4, %zmm13, %zmm6
	vmovups	%zmm6, 5952(%r15)
	vmovups	%zmm7, 5888(%r15)
	vmovups	%zmm20, 5824(%r15)
	vmovups	%ymm3, 6016(%r15)
	vbroadcastss	16380(%r9,%r10,4), %zmm3
	vfmadd231ps	%zmm18, %zmm3, %zmm2
	vfmadd231ps	%zmm15, %zmm3, %zmm0
	vfmadd231ps	%zmm3, %zmm13, %zmm1
	vmovups	%zmm1, 6848(%r15)
	vmovups	%zmm0, 6784(%r15)
	vfmadd231ps	%zmm17, %zmm3, %zmm22
	vmovups	%zmm22, 6720(%r15)
	vmovups	%ymm2, 6912(%r15)
	vmovups	696(%r8,%r10,4), %zmm16
	vmovups	760(%r8,%r10,4), %zmm0
	vmovups	824(%r8,%r10,4), %zmm1
	vmovups	888(%r8,%r10,4), %ymm17
	vbroadcastss	9216(%r9,%r10,4), %zmm9
	vmovups	4448(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	4384(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	4320(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	4256(%r15), %zmm16, %zmm9
	vbroadcastss	11520(%r9,%r10,4), %zmm8
	vmovups	5344(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	5280(%r15), %zmm11
	vmovups	5216(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	5152(%r15), %zmm16, %zmm8
	vbroadcastss	13824(%r9,%r10,4), %zmm6
	vmovups	6240(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	6176(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	6112(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	6048(%r15), %zmm16, %zmm6
	vbroadcastss	16128(%r9,%r10,4), %zmm3
	vmovups	7136(%r15), %ymm2
	vfmadd213ps	7072(%r15), %zmm3, %zmm1
	vfmadd213ps	7008(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	14280(%r8,%r10,4), %zmm17
	vmovups	14216(%r8,%r10,4), %zmm18
	vmovups	14152(%r8,%r10,4), %zmm19
	vfmadd213ps	6944(%r15), %zmm16, %zmm3
	vmovups	14344(%r8,%r10,4), %ymm16
	vbroadcastss	9252(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	11556(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	13860(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	16164(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27608(%r8,%r10,4), %zmm16
	vmovups	27672(%r8,%r10,4), %zmm18
	vmovups	27736(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27800(%r8,%r10,4), %ymm17
	vbroadcastss	9288(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	11592(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	13896(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	16200(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	41192(%r8,%r10,4), %zmm17
	vmovups	41128(%r8,%r10,4), %zmm18
	vmovups	41064(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	41256(%r8,%r10,4), %ymm16
	vbroadcastss	9324(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	11628(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	13932(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	16236(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54520(%r8,%r10,4), %zmm16
	vmovups	54584(%r8,%r10,4), %zmm18
	vmovups	54648(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54712(%r8,%r10,4), %ymm17
	vbroadcastss	9360(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	11664(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	13968(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	16272(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	68104(%r8,%r10,4), %zmm17
	vmovups	68040(%r8,%r10,4), %zmm18
	vmovups	67976(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	68168(%r8,%r10,4), %ymm16
	vbroadcastss	9396(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	11700(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	14004(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	16308(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	81432(%r8,%r10,4), %zmm16
	vmovups	81496(%r8,%r10,4), %zmm18
	vmovups	81560(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81624(%r8,%r10,4), %ymm17
	vbroadcastss	9432(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	11736(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	14040(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	16344(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	95016(%r8,%r10,4), %zmm17
	vmovups	94952(%r8,%r10,4), %zmm19
	vmovups	94888(%r8,%r10,4), %zmm21
	vmovups	95080(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	9468(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 4384(%r15)
	vmovups	%zmm15, 4320(%r15)
	vmovups	%zmm9, 4256(%r15)
	vmovups	%ymm7, 4448(%r15)
	vbroadcastss	11772(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 5280(%r15)
	vmovups	%zmm14, 5216(%r15)
	vmovups	%zmm8, 5152(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 5344(%r15)
	vbroadcastss	14076(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 6176(%r15)
	vmovups	%zmm13, 6112(%r15)
	vmovups	%zmm6, 6048(%r15)
	vmovups	%ymm5, 6240(%r15)
	vbroadcastss	16380(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 7072(%r15)
	vmovups	%zmm0, 7008(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 6944(%r15)
	vmovups	%ymm2, 7136(%r15)
	vmovups	(%r8,%r10,4), %zmm16
	vmovups	64(%r8,%r10,4), %zmm0
	vmovups	128(%r8,%r10,4), %zmm1
	vmovups	192(%r8,%r10,4), %ymm17
	vbroadcastss	18432(%r9,%r10,4), %zmm9
	vmovups	7360(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	7296(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	7232(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	7168(%r15), %zmm16, %zmm9
	vbroadcastss	20736(%r9,%r10,4), %zmm8
	vmovups	8256(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	8192(%r15), %zmm11
	vmovups	8128(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	8064(%r15), %zmm16, %zmm8
	vbroadcastss	23040(%r9,%r10,4), %zmm6
	vmovups	9152(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	9088(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	9024(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	8960(%r15), %zmm16, %zmm6
	vbroadcastss	25344(%r9,%r10,4), %zmm3
	vmovups	10048(%r15), %ymm2
	vfmadd213ps	9984(%r15), %zmm3, %zmm1
	vfmadd213ps	9920(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	13584(%r8,%r10,4), %zmm17
	vmovups	13520(%r8,%r10,4), %zmm18
	vmovups	13456(%r8,%r10,4), %zmm19
	vfmadd213ps	9856(%r15), %zmm16, %zmm3
	vmovups	13648(%r8,%r10,4), %ymm16
	vbroadcastss	18468(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20772(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23076(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25380(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	26912(%r8,%r10,4), %zmm16
	vmovups	26976(%r8,%r10,4), %zmm18
	vmovups	27040(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27104(%r8,%r10,4), %ymm17
	vbroadcastss	18504(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20808(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23112(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25416(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	40496(%r8,%r10,4), %zmm17
	vmovups	40432(%r8,%r10,4), %zmm18
	vmovups	40368(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	40560(%r8,%r10,4), %ymm16
	vbroadcastss	18540(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20844(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23148(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25452(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	53824(%r8,%r10,4), %zmm16
	vmovups	53888(%r8,%r10,4), %zmm18
	vmovups	53952(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54016(%r8,%r10,4), %ymm17
	vbroadcastss	18576(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20880(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23184(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25488(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	67408(%r8,%r10,4), %zmm17
	vmovups	67344(%r8,%r10,4), %zmm18
	vmovups	67280(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	67472(%r8,%r10,4), %ymm16
	vbroadcastss	18612(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20916(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23220(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25524(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	80736(%r8,%r10,4), %zmm16
	vmovups	80800(%r8,%r10,4), %zmm18
	vmovups	80864(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	80928(%r8,%r10,4), %ymm17
	vbroadcastss	18648(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20952(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23256(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25560(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	94320(%r8,%r10,4), %zmm17
	vmovups	94256(%r8,%r10,4), %zmm19
	vmovups	94192(%r8,%r10,4), %zmm21
	vmovups	94384(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	18684(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 7296(%r15)
	vmovups	%zmm15, 7232(%r15)
	vmovups	%zmm9, 7168(%r15)
	vmovups	%ymm7, 7360(%r15)
	vbroadcastss	20988(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 8192(%r15)
	vmovups	%zmm14, 8128(%r15)
	vmovups	%zmm8, 8064(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 8256(%r15)
	vbroadcastss	23292(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 9088(%r15)
	vmovups	%zmm13, 9024(%r15)
	vmovups	%zmm6, 8960(%r15)
	vmovups	%ymm5, 9152(%r15)
	vbroadcastss	25596(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 9984(%r15)
	vmovups	%zmm0, 9920(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 9856(%r15)
	vmovups	%ymm2, 10048(%r15)
	vmovups	232(%r8,%r10,4), %zmm16
	vmovups	296(%r8,%r10,4), %zmm0
	vmovups	360(%r8,%r10,4), %zmm1
	vmovups	424(%r8,%r10,4), %ymm17
	vbroadcastss	18432(%r9,%r10,4), %zmm9
	vmovups	7584(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	7520(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	7456(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	7392(%r15), %zmm16, %zmm9
	vbroadcastss	20736(%r9,%r10,4), %zmm8
	vmovups	8480(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	8416(%r15), %zmm11
	vmovups	8352(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	8288(%r15), %zmm16, %zmm8
	vbroadcastss	23040(%r9,%r10,4), %zmm6
	vmovups	9376(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	9312(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	9248(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	9184(%r15), %zmm16, %zmm6
	vbroadcastss	25344(%r9,%r10,4), %zmm3
	vmovups	10272(%r15), %ymm2
	vfmadd213ps	10208(%r15), %zmm3, %zmm1
	vfmadd213ps	10144(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	13816(%r8,%r10,4), %zmm17
	vmovups	13752(%r8,%r10,4), %zmm18
	vmovups	13688(%r8,%r10,4), %zmm19
	vfmadd213ps	10080(%r15), %zmm16, %zmm3
	vmovups	13880(%r8,%r10,4), %ymm16
	vbroadcastss	18468(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20772(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23076(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25380(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27144(%r8,%r10,4), %zmm16
	vmovups	27208(%r8,%r10,4), %zmm18
	vmovups	27272(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27336(%r8,%r10,4), %ymm17
	vbroadcastss	18504(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20808(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23112(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25416(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	40728(%r8,%r10,4), %zmm17
	vmovups	40664(%r8,%r10,4), %zmm18
	vmovups	40600(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	40792(%r8,%r10,4), %ymm16
	vbroadcastss	18540(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20844(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23148(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25452(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54056(%r8,%r10,4), %zmm16
	vmovups	54120(%r8,%r10,4), %zmm18
	vmovups	54184(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54248(%r8,%r10,4), %ymm17
	vbroadcastss	18576(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20880(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23184(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25488(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	67640(%r8,%r10,4), %zmm17
	vmovups	67576(%r8,%r10,4), %zmm18
	vmovups	67512(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	67704(%r8,%r10,4), %ymm16
	vbroadcastss	18612(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20916(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23220(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25524(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	80968(%r8,%r10,4), %zmm16
	vmovups	81032(%r8,%r10,4), %zmm18
	vmovups	81096(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81160(%r8,%r10,4), %ymm17
	vbroadcastss	18648(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20952(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23256(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25560(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	94552(%r8,%r10,4), %zmm17
	vmovups	94488(%r8,%r10,4), %zmm19
	vmovups	94424(%r8,%r10,4), %zmm21
	vmovups	94616(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	18684(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 7520(%r15)
	vmovups	%zmm15, 7456(%r15)
	vmovups	%zmm9, 7392(%r15)
	vmovups	%ymm7, 7584(%r15)
	vbroadcastss	20988(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 8416(%r15)
	vmovups	%zmm14, 8352(%r15)
	vmovups	%zmm8, 8288(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 8480(%r15)
	vbroadcastss	23292(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 9312(%r15)
	vmovups	%zmm13, 9248(%r15)
	vmovups	%zmm6, 9184(%r15)
	vmovups	%ymm5, 9376(%r15)
	vbroadcastss	25596(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 10208(%r15)
	vmovups	%zmm0, 10144(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 10080(%r15)
	vmovups	%ymm2, 10272(%r15)
	vmovups	464(%r8,%r10,4), %zmm16
	vmovups	528(%r8,%r10,4), %zmm0
	vmovups	592(%r8,%r10,4), %zmm1
	vmovups	656(%r8,%r10,4), %ymm17
	vbroadcastss	18432(%r9,%r10,4), %zmm9
	vmovups	7808(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	7744(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	7680(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	7616(%r15), %zmm16, %zmm9
	vbroadcastss	20736(%r9,%r10,4), %zmm8
	vmovups	8704(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	8640(%r15), %zmm11
	vmovups	8576(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	8512(%r15), %zmm16, %zmm8
	vbroadcastss	23040(%r9,%r10,4), %zmm6
	vmovups	9600(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	9536(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	9472(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	9408(%r15), %zmm16, %zmm6
	vbroadcastss	25344(%r9,%r10,4), %zmm3
	vmovups	10496(%r15), %ymm2
	vfmadd213ps	10432(%r15), %zmm3, %zmm1
	vfmadd213ps	10368(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	14048(%r8,%r10,4), %zmm17
	vmovups	13984(%r8,%r10,4), %zmm18
	vmovups	13920(%r8,%r10,4), %zmm19
	vfmadd213ps	10304(%r15), %zmm16, %zmm3
	vmovups	14112(%r8,%r10,4), %ymm16
	vbroadcastss	18468(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20772(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23076(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25380(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27376(%r8,%r10,4), %zmm16
	vmovups	27440(%r8,%r10,4), %zmm18
	vmovups	27504(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27568(%r8,%r10,4), %ymm17
	vbroadcastss	18504(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20808(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23112(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25416(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	40960(%r8,%r10,4), %zmm17
	vmovups	40896(%r8,%r10,4), %zmm18
	vmovups	40832(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	41024(%r8,%r10,4), %ymm16
	vbroadcastss	18540(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20844(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23148(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25452(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54288(%r8,%r10,4), %zmm16
	vmovups	54352(%r8,%r10,4), %zmm18
	vmovups	54416(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54480(%r8,%r10,4), %ymm17
	vbroadcastss	18576(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20880(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23184(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25488(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	67872(%r8,%r10,4), %zmm17
	vmovups	67808(%r8,%r10,4), %zmm18
	vmovups	67744(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	67936(%r8,%r10,4), %ymm16
	vbroadcastss	18612(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20916(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23220(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25524(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	81200(%r8,%r10,4), %zmm16
	vmovups	81264(%r8,%r10,4), %zmm18
	vmovups	81328(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81392(%r8,%r10,4), %ymm17
	vbroadcastss	18648(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20952(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23256(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25560(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	94784(%r8,%r10,4), %zmm17
	vmovups	94720(%r8,%r10,4), %zmm19
	vmovups	94656(%r8,%r10,4), %zmm21
	vmovups	94848(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	18684(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 7744(%r15)
	vmovups	%zmm15, 7680(%r15)
	vmovups	%zmm9, 7616(%r15)
	vmovups	%ymm7, 7808(%r15)
	vbroadcastss	20988(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 8640(%r15)
	vmovups	%zmm14, 8576(%r15)
	vmovups	%zmm8, 8512(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 8704(%r15)
	vbroadcastss	23292(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 9536(%r15)
	vmovups	%zmm13, 9472(%r15)
	vmovups	%zmm6, 9408(%r15)
	vmovups	%ymm5, 9600(%r15)
	vbroadcastss	25596(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 10432(%r15)
	vmovups	%zmm0, 10368(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 10304(%r15)
	vmovups	%ymm2, 10496(%r15)
	vmovups	696(%r8,%r10,4), %zmm16
	vmovups	760(%r8,%r10,4), %zmm0
	vmovups	824(%r8,%r10,4), %zmm1
	vmovups	888(%r8,%r10,4), %ymm17
	vbroadcastss	18432(%r9,%r10,4), %zmm9
	vmovups	8032(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	7968(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	7904(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	7840(%r15), %zmm16, %zmm9
	vbroadcastss	20736(%r9,%r10,4), %zmm8
	vmovups	8928(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	8864(%r15), %zmm11
	vmovups	8800(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	8736(%r15), %zmm16, %zmm8
	vbroadcastss	23040(%r9,%r10,4), %zmm6
	vmovups	9824(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	9760(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	9696(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	9632(%r15), %zmm16, %zmm6
	vbroadcastss	25344(%r9,%r10,4), %zmm3
	vmovups	10720(%r15), %ymm2
	vfmadd213ps	10656(%r15), %zmm3, %zmm1
	vfmadd213ps	10592(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	14280(%r8,%r10,4), %zmm17
	vmovups	14216(%r8,%r10,4), %zmm18
	vmovups	14152(%r8,%r10,4), %zmm19
	vfmadd213ps	10528(%r15), %zmm16, %zmm3
	vmovups	14344(%r8,%r10,4), %ymm16
	vbroadcastss	18468(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20772(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23076(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25380(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27608(%r8,%r10,4), %zmm16
	vmovups	27672(%r8,%r10,4), %zmm18
	vmovups	27736(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27800(%r8,%r10,4), %ymm17
	vbroadcastss	18504(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20808(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23112(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25416(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	41192(%r8,%r10,4), %zmm17
	vmovups	41128(%r8,%r10,4), %zmm18
	vmovups	41064(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	41256(%r8,%r10,4), %ymm16
	vbroadcastss	18540(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20844(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23148(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25452(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54520(%r8,%r10,4), %zmm16
	vmovups	54584(%r8,%r10,4), %zmm18
	vmovups	54648(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54712(%r8,%r10,4), %ymm17
	vbroadcastss	18576(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20880(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23184(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25488(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	68104(%r8,%r10,4), %zmm17
	vmovups	68040(%r8,%r10,4), %zmm18
	vmovups	67976(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	68168(%r8,%r10,4), %ymm16
	vbroadcastss	18612(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	20916(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	23220(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	25524(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	81432(%r8,%r10,4), %zmm16
	vmovups	81496(%r8,%r10,4), %zmm18
	vmovups	81560(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81624(%r8,%r10,4), %ymm17
	vbroadcastss	18648(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	20952(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	23256(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	25560(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	95016(%r8,%r10,4), %zmm17
	vmovups	94952(%r8,%r10,4), %zmm19
	vmovups	94888(%r8,%r10,4), %zmm21
	vmovups	95080(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	18684(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 7968(%r15)
	vmovups	%zmm15, 7904(%r15)
	vmovups	%zmm9, 7840(%r15)
	vmovups	%ymm7, 8032(%r15)
	vbroadcastss	20988(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 8864(%r15)
	vmovups	%zmm14, 8800(%r15)
	vmovups	%zmm8, 8736(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 8928(%r15)
	vbroadcastss	23292(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 9760(%r15)
	vmovups	%zmm13, 9696(%r15)
	vmovups	%zmm6, 9632(%r15)
	vmovups	%ymm5, 9824(%r15)
	vbroadcastss	25596(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 10656(%r15)
	vmovups	%zmm0, 10592(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 10528(%r15)
	vmovups	%ymm2, 10720(%r15)
	vmovups	(%r8,%r10,4), %zmm16
	vmovups	64(%r8,%r10,4), %zmm0
	vmovups	128(%r8,%r10,4), %zmm1
	vmovups	192(%r8,%r10,4), %ymm17
	vbroadcastss	27648(%r9,%r10,4), %zmm9
	vmovups	10944(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	10880(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	10816(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	10752(%r15), %zmm16, %zmm9
	vbroadcastss	29952(%r9,%r10,4), %zmm8
	vmovups	11840(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	11776(%r15), %zmm11
	vmovups	11712(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	11648(%r15), %zmm16, %zmm8
	vbroadcastss	32256(%r9,%r10,4), %zmm6
	vmovups	12736(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	12672(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	12608(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	12544(%r15), %zmm16, %zmm6
	vbroadcastss	34560(%r9,%r10,4), %zmm3
	vmovups	13632(%r15), %ymm2
	vfmadd213ps	13568(%r15), %zmm3, %zmm1
	vfmadd213ps	13504(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	13584(%r8,%r10,4), %zmm17
	vmovups	13520(%r8,%r10,4), %zmm18
	vmovups	13456(%r8,%r10,4), %zmm19
	vfmadd213ps	13440(%r15), %zmm16, %zmm3
	vmovups	13648(%r8,%r10,4), %ymm16
	vbroadcastss	27684(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	29988(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32292(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34596(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	26912(%r8,%r10,4), %zmm16
	vmovups	26976(%r8,%r10,4), %zmm18
	vmovups	27040(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27104(%r8,%r10,4), %ymm17
	vbroadcastss	27720(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30024(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32328(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34632(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	40496(%r8,%r10,4), %zmm17
	vmovups	40432(%r8,%r10,4), %zmm18
	vmovups	40368(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	40560(%r8,%r10,4), %ymm16
	vbroadcastss	27756(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30060(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32364(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34668(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	53824(%r8,%r10,4), %zmm16
	vmovups	53888(%r8,%r10,4), %zmm18
	vmovups	53952(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54016(%r8,%r10,4), %ymm17
	vbroadcastss	27792(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30096(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32400(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34704(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	67408(%r8,%r10,4), %zmm17
	vmovups	67344(%r8,%r10,4), %zmm18
	vmovups	67280(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	67472(%r8,%r10,4), %ymm16
	vbroadcastss	27828(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30132(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32436(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34740(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	80736(%r8,%r10,4), %zmm16
	vmovups	80800(%r8,%r10,4), %zmm18
	vmovups	80864(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	80928(%r8,%r10,4), %ymm17
	vbroadcastss	27864(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30168(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32472(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34776(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	94320(%r8,%r10,4), %zmm17
	vmovups	94256(%r8,%r10,4), %zmm19
	vmovups	94192(%r8,%r10,4), %zmm21
	vmovups	94384(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	27900(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 10880(%r15)
	vmovups	%zmm15, 10816(%r15)
	vmovups	%zmm9, 10752(%r15)
	vmovups	%ymm7, 10944(%r15)
	vbroadcastss	30204(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 11776(%r15)
	vmovups	%zmm14, 11712(%r15)
	vmovups	%zmm8, 11648(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 11840(%r15)
	vbroadcastss	32508(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 12672(%r15)
	vmovups	%zmm13, 12608(%r15)
	vmovups	%zmm6, 12544(%r15)
	vmovups	%ymm5, 12736(%r15)
	vbroadcastss	34812(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 13568(%r15)
	vmovups	%zmm0, 13504(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 13440(%r15)
	vmovups	%ymm2, 13632(%r15)
	vmovups	232(%r8,%r10,4), %zmm16
	vmovups	296(%r8,%r10,4), %zmm0
	vmovups	360(%r8,%r10,4), %zmm1
	vmovups	424(%r8,%r10,4), %ymm17
	vbroadcastss	27648(%r9,%r10,4), %zmm9
	vmovups	11168(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	11104(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	11040(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	10976(%r15), %zmm16, %zmm9
	vbroadcastss	29952(%r9,%r10,4), %zmm8
	vmovups	12064(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	12000(%r15), %zmm11
	vmovups	11936(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	11872(%r15), %zmm16, %zmm8
	vbroadcastss	32256(%r9,%r10,4), %zmm6
	vmovups	12960(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	12896(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	12832(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	12768(%r15), %zmm16, %zmm6
	vbroadcastss	34560(%r9,%r10,4), %zmm3
	vmovups	13856(%r15), %ymm2
	vfmadd213ps	13792(%r15), %zmm3, %zmm1
	vfmadd213ps	13728(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	13816(%r8,%r10,4), %zmm17
	vmovups	13752(%r8,%r10,4), %zmm18
	vmovups	13688(%r8,%r10,4), %zmm19
	vfmadd213ps	13664(%r15), %zmm16, %zmm3
	vmovups	13880(%r8,%r10,4), %ymm16
	vbroadcastss	27684(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	29988(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32292(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34596(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27144(%r8,%r10,4), %zmm16
	vmovups	27208(%r8,%r10,4), %zmm18
	vmovups	27272(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27336(%r8,%r10,4), %ymm17
	vbroadcastss	27720(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30024(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32328(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34632(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	40728(%r8,%r10,4), %zmm17
	vmovups	40664(%r8,%r10,4), %zmm18
	vmovups	40600(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	40792(%r8,%r10,4), %ymm16
	vbroadcastss	27756(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30060(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32364(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34668(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54056(%r8,%r10,4), %zmm16
	vmovups	54120(%r8,%r10,4), %zmm18
	vmovups	54184(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54248(%r8,%r10,4), %ymm17
	vbroadcastss	27792(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30096(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32400(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34704(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	67640(%r8,%r10,4), %zmm17
	vmovups	67576(%r8,%r10,4), %zmm18
	vmovups	67512(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	67704(%r8,%r10,4), %ymm16
	vbroadcastss	27828(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30132(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32436(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34740(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	80968(%r8,%r10,4), %zmm16
	vmovups	81032(%r8,%r10,4), %zmm18
	vmovups	81096(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81160(%r8,%r10,4), %ymm17
	vbroadcastss	27864(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30168(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32472(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34776(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	94552(%r8,%r10,4), %zmm17
	vmovups	94488(%r8,%r10,4), %zmm19
	vmovups	94424(%r8,%r10,4), %zmm21
	vmovups	94616(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	27900(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 11104(%r15)
	vmovups	%zmm15, 11040(%r15)
	vmovups	%zmm9, 10976(%r15)
	vmovups	%ymm7, 11168(%r15)
	vbroadcastss	30204(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 12000(%r15)
	vmovups	%zmm14, 11936(%r15)
	vmovups	%zmm8, 11872(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 12064(%r15)
	vbroadcastss	32508(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 12896(%r15)
	vmovups	%zmm13, 12832(%r15)
	vmovups	%zmm6, 12768(%r15)
	vmovups	%ymm5, 12960(%r15)
	vbroadcastss	34812(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 13792(%r15)
	vmovups	%zmm0, 13728(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 13664(%r15)
	vmovups	%ymm2, 13856(%r15)
	vmovups	464(%r8,%r10,4), %zmm16
	vmovups	528(%r8,%r10,4), %zmm0
	vmovups	592(%r8,%r10,4), %zmm1
	vmovups	656(%r8,%r10,4), %ymm17
	vbroadcastss	27648(%r9,%r10,4), %zmm9
	vmovups	11392(%r15), %ymm7
	vfmadd231ps	%zmm9, %zmm17, %zmm7
	vmovups	11328(%r15), %zmm12
	vfmadd231ps	%zmm9, %zmm1, %zmm12
	vmovups	11264(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	11200(%r15), %zmm16, %zmm9
	vbroadcastss	29952(%r9,%r10,4), %zmm8
	vmovups	12288(%r15), %ymm4
	vfmadd231ps	%zmm8, %zmm17, %zmm4
	vmovups	12224(%r15), %zmm11
	vmovups	12160(%r15), %zmm14
	vfmadd231ps	%zmm8, %zmm1, %zmm11
	vfmadd231ps	%zmm8, %zmm0, %zmm14
	vfmadd213ps	12096(%r15), %zmm16, %zmm8
	vbroadcastss	32256(%r9,%r10,4), %zmm6
	vmovups	13184(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	13120(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	13056(%r15), %zmm13
	vfmadd231ps	%zmm6, %zmm0, %zmm13
	vfmadd213ps	12992(%r15), %zmm16, %zmm6
	vbroadcastss	34560(%r9,%r10,4), %zmm3
	vmovups	14080(%r15), %ymm2
	vfmadd213ps	14016(%r15), %zmm3, %zmm1
	vfmadd213ps	13952(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	14048(%r8,%r10,4), %zmm17
	vmovups	13984(%r8,%r10,4), %zmm18
	vmovups	13920(%r8,%r10,4), %zmm19
	vfmadd213ps	13888(%r15), %zmm16, %zmm3
	vmovups	14112(%r8,%r10,4), %ymm16
	vbroadcastss	27684(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	29988(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32292(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34596(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27376(%r8,%r10,4), %zmm16
	vmovups	27440(%r8,%r10,4), %zmm18
	vmovups	27504(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27568(%r8,%r10,4), %ymm17
	vbroadcastss	27720(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30024(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32328(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34632(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	40960(%r8,%r10,4), %zmm17
	vmovups	40896(%r8,%r10,4), %zmm18
	vmovups	40832(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	41024(%r8,%r10,4), %ymm16
	vbroadcastss	27756(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30060(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32364(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34668(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54288(%r8,%r10,4), %zmm16
	vmovups	54352(%r8,%r10,4), %zmm18
	vmovups	54416(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54480(%r8,%r10,4), %ymm17
	vbroadcastss	27792(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30096(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32400(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34704(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	67872(%r8,%r10,4), %zmm17
	vmovups	67808(%r8,%r10,4), %zmm18
	vmovups	67744(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	67936(%r8,%r10,4), %ymm16
	vbroadcastss	27828(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30132(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm11
	vbroadcastss	32436(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm8
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34740(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	81200(%r8,%r10,4), %zmm16
	vmovups	81264(%r8,%r10,4), %zmm18
	vmovups	81328(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81392(%r8,%r10,4), %ymm17
	vbroadcastss	27864(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm7
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30168(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm11
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32472(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm13
	vbroadcastss	34776(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vmovups	94784(%r8,%r10,4), %zmm17
	vmovups	94720(%r8,%r10,4), %zmm19
	vmovups	94656(%r8,%r10,4), %zmm21
	vmovups	94848(%r8,%r10,4), %ymm22
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vbroadcastss	27900(%r9,%r10,4), %zmm18
	vfmadd231ps	%zmm18, %zmm22, %zmm7
	vfmadd231ps	%zmm18, %zmm21, %zmm9
	vfmadd231ps	%zmm18, %zmm19, %zmm15
	vfmadd231ps	%zmm18, %zmm17, %zmm12
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	%zmm12, 11328(%r15)
	vmovups	%zmm15, 11264(%r15)
	vmovups	%zmm9, 11200(%r15)
	vmovups	%ymm7, 11392(%r15)
	vbroadcastss	30204(%r9,%r10,4), %zmm7
	vfmadd231ps	%zmm7, %zmm21, %zmm8
	vfmadd231ps	%zmm7, %zmm19, %zmm14
	vfmadd231ps	%zmm7, %zmm17, %zmm11
	vmovups	%zmm11, 12224(%r15)
	vmovups	%zmm14, 12160(%r15)
	vmovups	%zmm8, 12096(%r15)
	vfmadd231ps	%zmm7, %zmm22, %zmm4
	vmovups	%ymm4, 12288(%r15)
	vbroadcastss	32508(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm22, %zmm5
	vfmadd231ps	%zmm4, %zmm21, %zmm6
	vfmadd231ps	%zmm4, %zmm19, %zmm13
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 13120(%r15)
	vmovups	%zmm13, 13056(%r15)
	vmovups	%zmm6, 12992(%r15)
	vmovups	%ymm5, 13184(%r15)
	vbroadcastss	34812(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm22, %zmm4, %zmm2
	vfmadd231ps	%zmm19, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 14016(%r15)
	vmovups	%zmm0, 13952(%r15)
	vfmadd231ps	%zmm21, %zmm4, %zmm3
	vmovups	%zmm3, 13888(%r15)
	vmovups	%ymm2, 14080(%r15)
	vmovups	696(%r8,%r10,4), %zmm16
	vmovups	760(%r8,%r10,4), %zmm0
	vmovups	824(%r8,%r10,4), %zmm1
	vmovups	888(%r8,%r10,4), %ymm17
	vbroadcastss	27648(%r9,%r10,4), %zmm9
	vmovups	11616(%r15), %ymm8
	vfmadd231ps	%zmm9, %zmm17, %zmm8
	vmovups	11552(%r15), %zmm13
	vfmadd231ps	%zmm9, %zmm1, %zmm13
	vmovups	11488(%r15), %zmm15
	vfmadd231ps	%zmm9, %zmm0, %zmm15
	vfmadd213ps	11424(%r15), %zmm16, %zmm9
	vbroadcastss	29952(%r9,%r10,4), %zmm7
	vmovups	12512(%r15), %ymm4
	vfmadd231ps	%zmm7, %zmm17, %zmm4
	vmovups	12448(%r15), %zmm12
	vmovups	12384(%r15), %zmm14
	vfmadd231ps	%zmm7, %zmm1, %zmm12
	vfmadd231ps	%zmm7, %zmm0, %zmm14
	vfmadd213ps	12320(%r15), %zmm16, %zmm7
	vbroadcastss	32256(%r9,%r10,4), %zmm6
	vmovups	13408(%r15), %ymm5
	vfmadd231ps	%zmm6, %zmm17, %zmm5
	vmovups	13344(%r15), %zmm10
	vfmadd231ps	%zmm6, %zmm1, %zmm10
	vmovups	13280(%r15), %zmm11
	vfmadd231ps	%zmm6, %zmm0, %zmm11
	vfmadd213ps	13216(%r15), %zmm16, %zmm6
	vbroadcastss	34560(%r9,%r10,4), %zmm3
	vmovups	14304(%r15), %ymm2
	vfmadd213ps	14240(%r15), %zmm3, %zmm1
	vfmadd213ps	14176(%r15), %zmm3, %zmm0
	vfmadd231ps	%zmm17, %zmm3, %zmm2
	vmovups	14280(%r8,%r10,4), %zmm17
	vmovups	14216(%r8,%r10,4), %zmm18
	vmovups	14152(%r8,%r10,4), %zmm19
	vfmadd213ps	14112(%r15), %zmm16, %zmm3
	vmovups	14344(%r8,%r10,4), %ymm16
	vbroadcastss	27684(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm13
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	29988(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vbroadcastss	32292(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm7
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm11
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34596(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	27608(%r8,%r10,4), %zmm16
	vmovups	27672(%r8,%r10,4), %zmm18
	vmovups	27736(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	27800(%r8,%r10,4), %ymm17
	vbroadcastss	27720(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm8
	vfmadd231ps	%zmm20, %zmm19, %zmm13
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30024(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32328(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm11
	vbroadcastss	34632(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	41192(%r8,%r10,4), %zmm17
	vmovups	41128(%r8,%r10,4), %zmm18
	vmovups	41064(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	41256(%r8,%r10,4), %ymm16
	vbroadcastss	27756(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm13
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30060(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vbroadcastss	32364(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm7
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm11
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34668(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	54520(%r8,%r10,4), %zmm16
	vmovups	54584(%r8,%r10,4), %zmm18
	vmovups	54648(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	54712(%r8,%r10,4), %ymm17
	vbroadcastss	27792(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm8
	vfmadd231ps	%zmm20, %zmm19, %zmm13
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30096(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32400(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm11
	vbroadcastss	34704(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	68104(%r8,%r10,4), %zmm17
	vmovups	68040(%r8,%r10,4), %zmm18
	vmovups	67976(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	68168(%r8,%r10,4), %ymm16
	vbroadcastss	27828(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm13
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vbroadcastss	30132(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm4
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vfmadd231ps	%zmm20, %zmm17, %zmm12
	vbroadcastss	32436(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm19, %zmm7
	vfmadd231ps	%zmm21, %zmm16, %zmm5
	vfmadd231ps	%zmm21, %zmm18, %zmm11
	vfmadd231ps	%zmm21, %zmm17, %zmm10
	vbroadcastss	34740(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm16, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm3
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	81432(%r8,%r10,4), %zmm16
	vmovups	81496(%r8,%r10,4), %zmm18
	vmovups	81560(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm17, %zmm1
	vmovups	81624(%r8,%r10,4), %ymm17
	vbroadcastss	27864(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm8
	vfmadd231ps	%zmm20, %zmm19, %zmm13
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm16, %zmm9
	vbroadcastss	30168(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm17, %zmm4
	vfmadd231ps	%zmm20, %zmm19, %zmm12
	vfmadd231ps	%zmm20, %zmm18, %zmm14
	vbroadcastss	32472(%r9,%r10,4), %zmm21
	vfmadd231ps	%zmm20, %zmm16, %zmm7
	vfmadd231ps	%zmm21, %zmm17, %zmm5
	vbroadcastss	34776(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm17, %zmm20, %zmm2
	vfmadd231ps	%zmm21, %zmm19, %zmm10
	vfmadd231ps	%zmm21, %zmm18, %zmm11
	vfmadd231ps	%zmm21, %zmm16, %zmm6
	vfmadd231ps	%zmm19, %zmm20, %zmm1
	vfmadd231ps	%zmm18, %zmm20, %zmm0
	vmovups	95016(%r8,%r10,4), %zmm17
	vmovups	94952(%r8,%r10,4), %zmm18
	vmovups	94888(%r8,%r10,4), %zmm19
	vfmadd231ps	%zmm20, %zmm16, %zmm3
	vmovups	95080(%r8,%r10,4), %ymm16
	vbroadcastss	27900(%r9,%r10,4), %zmm20
	vfmadd231ps	%zmm20, %zmm16, %zmm8
	vfmadd231ps	%zmm20, %zmm18, %zmm15
	vfmadd231ps	%zmm20, %zmm17, %zmm13
	vfmadd231ps	%zmm20, %zmm19, %zmm9
	vmovups	%zmm13, 11552(%r15)
	vmovups	%zmm15, 11488(%r15)
	vmovups	%zmm9, 11424(%r15)
	vmovups	%ymm8, 11616(%r15)
	vbroadcastss	30204(%r9,%r10,4), %zmm8
	vfmadd231ps	%zmm8, %zmm17, %zmm12
	vmovups	%zmm12, 12448(%r15)
	vfmadd231ps	%zmm8, %zmm18, %zmm14
	vmovups	%zmm14, 12384(%r15)
	vfmadd231ps	%zmm8, %zmm19, %zmm7
	vmovups	%zmm7, 12320(%r15)
	vfmadd231ps	%zmm8, %zmm16, %zmm4
	vmovups	%ymm4, 12512(%r15)
	vbroadcastss	32508(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm4, %zmm16, %zmm5
	vfmadd231ps	%zmm4, %zmm19, %zmm6
	vfmadd231ps	%zmm4, %zmm18, %zmm11
	vfmadd231ps	%zmm4, %zmm17, %zmm10
	vmovups	%zmm10, 13344(%r15)
	vmovups	%zmm11, 13280(%r15)
	vmovups	%zmm6, 13216(%r15)
	vmovups	%ymm5, 13408(%r15)
	vbroadcastss	34812(%r9,%r10,4), %zmm4
	vfmadd231ps	%zmm16, %zmm4, %zmm2
	vfmadd231ps	%zmm18, %zmm4, %zmm0
	vfmadd231ps	%zmm4, %zmm17, %zmm1
	vmovups	%zmm1, 14240(%r15)
	vmovups	%zmm0, 14176(%r15)
	vfmadd231ps	%zmm19, %zmm4, %zmm3
	vmovups	%zmm3, 14112(%r15)
	vmovups	%ymm2, 14304(%r15)
	incq	%r10
	cmpq	$3, %r10
	jne	.LBB4_181
	incq	%rdi
	cmpq	$3, %rdi
	jne	.LBB4_180
	incq	%rcx
	cmpq	$8, %rcx
	jne	.LBB4_179
	.p2align	4
	movq	192(%rsp), %rcx
	movq	32(%rsp), %rax
	vbroadcastss	(%rcx,%rax,4), %zmm0
	vmovups	192(%r15), %ymm1
	vmovups	(%r15), %zmm2
	vmovups	64(%r15), %zmm3
	vmovups	128(%r15), %zmm4
	vsubps	%zmm0, %zmm1, %zmm1
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	movq	184(%rsp), %rdx
	vbroadcastss	(%rdx,%rax,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm1, %zmm7
	movq	24(%rsp), %rdi
	vbroadcastss	(%rdi,%rax,4), %zmm1
	vbroadcastss	(%rbp,%rax,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vxorps	%xmm8, %xmm8, %xmm8
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	imulq	$896, %rbx, %rax
	vmovaps	%zmm5, 64(%r12,%rax)
	vmovaps	%zmm4, 128(%r12,%rax)
	vmovaps	%zmm6, (%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vxorps	%xmm9, %xmm9, %xmm9
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 192(%r12,%rax)
	vmovups	416(%r15), %ymm4
	vmovups	224(%r15), %zmm5
	vmovups	288(%r15), %zmm6
	vmovups	352(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 352(%r12,%rax)
	vmovups	%zmm6, 288(%r12,%rax)
	vmovups	%zmm5, 224(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 416(%r12,%rax)
	vmovups	640(%r15), %ymm4
	vmovups	448(%r15), %zmm5
	vmovups	512(%r15), %zmm6
	vmovups	576(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 576(%r12,%rax)
	vmovaps	%zmm6, 512(%r12,%rax)
	vmovaps	%zmm5, 448(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 640(%r12,%rax)
	vmovups	864(%r15), %ymm4
	vmovups	672(%r15), %zmm5
	vmovups	736(%r15), %zmm6
	vmovups	800(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 800(%r12,%rax)
	vmovups	%zmm1, 736(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 672(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 864(%r12,%rax)
	movq	152(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	1088(%r15), %ymm1
	vmovups	896(%r15), %zmm2
	vmovups	960(%r15), %zmm3
	vmovups	1024(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 12608(%r12,%rax)
	vmovaps	%zmm4, 12672(%r12,%rax)
	vmovaps	%zmm6, 12544(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 12736(%r12,%rax)
	vmovups	1312(%r15), %ymm4
	vmovups	1120(%r15), %zmm5
	vmovups	1184(%r15), %zmm6
	vmovups	1248(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 12896(%r12,%rax)
	vmovups	%zmm6, 12832(%r12,%rax)
	vmovups	%zmm5, 12768(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 12960(%r12,%rax)
	vmovups	1536(%r15), %ymm4
	vmovups	1344(%r15), %zmm5
	vmovups	1408(%r15), %zmm6
	vmovups	1472(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 13120(%r12,%rax)
	vmovaps	%zmm6, 13056(%r12,%rax)
	vmovaps	%zmm5, 12992(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 13184(%r12,%rax)
	vmovups	1760(%r15), %ymm4
	vmovups	1568(%r15), %zmm5
	vmovups	1632(%r15), %zmm6
	vmovups	1696(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 13344(%r12,%rax)
	vmovups	%zmm1, 13280(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 13216(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 13408(%r12,%rax)
	movq	144(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	1984(%r15), %ymm1
	vmovups	1792(%r15), %zmm2
	vmovups	1856(%r15), %zmm3
	vmovups	1920(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 25152(%r12,%rax)
	vmovaps	%zmm4, 25216(%r12,%rax)
	vmovaps	%zmm6, 25088(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 25280(%r12,%rax)
	vmovups	2208(%r15), %ymm4
	vmovups	2016(%r15), %zmm5
	vmovups	2080(%r15), %zmm6
	vmovups	2144(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 25440(%r12,%rax)
	vmovups	%zmm6, 25376(%r12,%rax)
	vmovups	%zmm5, 25312(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 25504(%r12,%rax)
	vmovups	2432(%r15), %ymm4
	vmovups	2240(%r15), %zmm5
	vmovups	2304(%r15), %zmm6
	vmovups	2368(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 25664(%r12,%rax)
	vmovaps	%zmm6, 25600(%r12,%rax)
	vmovaps	%zmm5, 25536(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 25728(%r12,%rax)
	vmovups	2656(%r15), %ymm4
	vmovups	2464(%r15), %zmm5
	vmovups	2528(%r15), %zmm6
	vmovups	2592(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 25888(%r12,%rax)
	vmovups	%zmm1, 25824(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 25760(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 25952(%r12,%rax)
	movq	136(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	2880(%r15), %ymm1
	vmovups	2688(%r15), %zmm2
	vmovups	2752(%r15), %zmm3
	vmovups	2816(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 37696(%r12,%rax)
	vmovaps	%zmm4, 37760(%r12,%rax)
	vmovaps	%zmm6, 37632(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 37824(%r12,%rax)
	vmovups	3104(%r15), %ymm4
	vmovups	2912(%r15), %zmm5
	vmovups	2976(%r15), %zmm6
	vmovups	3040(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 37984(%r12,%rax)
	vmovups	%zmm6, 37920(%r12,%rax)
	vmovups	%zmm5, 37856(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 38048(%r12,%rax)
	vmovups	3328(%r15), %ymm4
	vmovups	3136(%r15), %zmm5
	vmovups	3200(%r15), %zmm6
	vmovups	3264(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 38208(%r12,%rax)
	vmovaps	%zmm6, 38144(%r12,%rax)
	vmovaps	%zmm5, 38080(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 38272(%r12,%rax)
	vmovups	3552(%r15), %ymm4
	vmovups	3360(%r15), %zmm5
	vmovups	3424(%r15), %zmm6
	vmovups	3488(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 38432(%r12,%rax)
	vmovups	%zmm1, 38368(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 38304(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 38496(%r12,%rax)
	movq	128(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	3776(%r15), %ymm1
	vmovups	3584(%r15), %zmm2
	vmovups	3648(%r15), %zmm3
	vmovups	3712(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 50240(%r12,%rax)
	vmovaps	%zmm4, 50304(%r12,%rax)
	vmovaps	%zmm6, 50176(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 50368(%r12,%rax)
	vmovups	4000(%r15), %ymm4
	vmovups	3808(%r15), %zmm5
	vmovups	3872(%r15), %zmm6
	vmovups	3936(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 50528(%r12,%rax)
	vmovups	%zmm6, 50464(%r12,%rax)
	vmovups	%zmm5, 50400(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 50592(%r12,%rax)
	vmovups	4224(%r15), %ymm4
	vmovups	4032(%r15), %zmm5
	vmovups	4096(%r15), %zmm6
	vmovups	4160(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 50752(%r12,%rax)
	vmovaps	%zmm6, 50688(%r12,%rax)
	vmovaps	%zmm5, 50624(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 50816(%r12,%rax)
	vmovups	4448(%r15), %ymm4
	vmovups	4256(%r15), %zmm5
	vmovups	4320(%r15), %zmm6
	vmovups	4384(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 50976(%r12,%rax)
	vmovups	%zmm1, 50912(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 50848(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 51040(%r12,%rax)
	movq	120(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	4672(%r15), %ymm1
	vmovups	4480(%r15), %zmm2
	vmovups	4544(%r15), %zmm3
	vmovups	4608(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 62784(%r12,%rax)
	vmovaps	%zmm4, 62848(%r12,%rax)
	vmovaps	%zmm6, 62720(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 62912(%r12,%rax)
	vmovups	4896(%r15), %ymm4
	vmovups	4704(%r15), %zmm5
	vmovups	4768(%r15), %zmm6
	vmovups	4832(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 63072(%r12,%rax)
	vmovups	%zmm6, 63008(%r12,%rax)
	vmovups	%zmm5, 62944(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 63136(%r12,%rax)
	vmovups	5120(%r15), %ymm4
	vmovups	4928(%r15), %zmm5
	vmovups	4992(%r15), %zmm6
	vmovups	5056(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 63296(%r12,%rax)
	vmovaps	%zmm6, 63232(%r12,%rax)
	vmovaps	%zmm5, 63168(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 63360(%r12,%rax)
	vmovups	5344(%r15), %ymm4
	vmovups	5152(%r15), %zmm5
	vmovups	5216(%r15), %zmm6
	vmovups	5280(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 63520(%r12,%rax)
	vmovups	%zmm1, 63456(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 63392(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 63584(%r12,%rax)
	movq	112(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	5568(%r15), %ymm1
	vmovups	5376(%r15), %zmm2
	vmovups	5440(%r15), %zmm3
	vmovups	5504(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 75328(%r12,%rax)
	vmovaps	%zmm4, 75392(%r12,%rax)
	vmovaps	%zmm6, 75264(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 75456(%r12,%rax)
	vmovups	5792(%r15), %ymm4
	vmovups	5600(%r15), %zmm5
	vmovups	5664(%r15), %zmm6
	vmovups	5728(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 75616(%r12,%rax)
	vmovups	%zmm6, 75552(%r12,%rax)
	vmovups	%zmm5, 75488(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 75680(%r12,%rax)
	vmovups	6016(%r15), %ymm4
	vmovups	5824(%r15), %zmm5
	vmovups	5888(%r15), %zmm6
	vmovups	5952(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 75840(%r12,%rax)
	vmovaps	%zmm6, 75776(%r12,%rax)
	vmovaps	%zmm5, 75712(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 75904(%r12,%rax)
	vmovups	6240(%r15), %ymm4
	vmovups	6048(%r15), %zmm5
	vmovups	6112(%r15), %zmm6
	vmovups	6176(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 76064(%r12,%rax)
	vmovups	%zmm1, 76000(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 75936(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 76128(%r12,%rax)
	movq	104(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	6464(%r15), %ymm1
	vmovups	6272(%r15), %zmm2
	vmovups	6336(%r15), %zmm3
	vmovups	6400(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 87872(%r12,%rax)
	vmovaps	%zmm4, 87936(%r12,%rax)
	vmovaps	%zmm6, 87808(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 88000(%r12,%rax)
	vmovups	6688(%r15), %ymm4
	vmovups	6496(%r15), %zmm5
	vmovups	6560(%r15), %zmm6
	vmovups	6624(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 88160(%r12,%rax)
	vmovups	%zmm6, 88096(%r12,%rax)
	vmovups	%zmm5, 88032(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 88224(%r12,%rax)
	vmovups	6912(%r15), %ymm4
	vmovups	6720(%r15), %zmm5
	vmovups	6784(%r15), %zmm6
	vmovups	6848(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 88384(%r12,%rax)
	vmovaps	%zmm6, 88320(%r12,%rax)
	vmovaps	%zmm5, 88256(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 88448(%r12,%rax)
	vmovups	7136(%r15), %ymm4
	vmovups	6944(%r15), %zmm5
	vmovups	7008(%r15), %zmm6
	vmovups	7072(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 88608(%r12,%rax)
	vmovups	%zmm1, 88544(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 88480(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 88672(%r12,%rax)
	movq	96(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	7360(%r15), %ymm1
	vmovups	7168(%r15), %zmm2
	vmovups	7232(%r15), %zmm3
	vmovups	7296(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 100416(%r12,%rax)
	vmovaps	%zmm4, 100480(%r12,%rax)
	vmovaps	%zmm6, 100352(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 100544(%r12,%rax)
	vmovups	7584(%r15), %ymm4
	vmovups	7392(%r15), %zmm5
	vmovups	7456(%r15), %zmm6
	vmovups	7520(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 100704(%r12,%rax)
	vmovups	%zmm6, 100640(%r12,%rax)
	vmovups	%zmm5, 100576(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 100768(%r12,%rax)
	vmovups	7808(%r15), %ymm4
	vmovups	7616(%r15), %zmm5
	vmovups	7680(%r15), %zmm6
	vmovups	7744(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 100928(%r12,%rax)
	vmovaps	%zmm6, 100864(%r12,%rax)
	vmovaps	%zmm5, 100800(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 100992(%r12,%rax)
	vmovups	8032(%r15), %ymm4
	vmovups	7840(%r15), %zmm5
	vmovups	7904(%r15), %zmm6
	vmovups	7968(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 101152(%r12,%rax)
	vmovups	%zmm1, 101088(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 101024(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 101216(%r12,%rax)
	movq	88(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	8256(%r15), %ymm1
	vmovups	8064(%r15), %zmm2
	vmovups	8128(%r15), %zmm3
	vmovups	8192(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 112960(%r12,%rax)
	vmovaps	%zmm4, 113024(%r12,%rax)
	vmovaps	%zmm6, 112896(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 113088(%r12,%rax)
	vmovups	8480(%r15), %ymm4
	vmovups	8288(%r15), %zmm5
	vmovups	8352(%r15), %zmm6
	vmovups	8416(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 113248(%r12,%rax)
	vmovups	%zmm6, 113184(%r12,%rax)
	vmovups	%zmm5, 113120(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 113312(%r12,%rax)
	vmovups	8704(%r15), %ymm4
	vmovups	8512(%r15), %zmm5
	vmovups	8576(%r15), %zmm6
	vmovups	8640(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 113472(%r12,%rax)
	vmovaps	%zmm6, 113408(%r12,%rax)
	vmovaps	%zmm5, 113344(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 113536(%r12,%rax)
	vmovups	8928(%r15), %ymm4
	vmovups	8736(%r15), %zmm5
	vmovups	8800(%r15), %zmm6
	vmovups	8864(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 113696(%r12,%rax)
	vmovups	%zmm1, 113632(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 113568(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 113760(%r12,%rax)
	movq	80(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	9152(%r15), %ymm1
	vmovups	8960(%r15), %zmm2
	vmovups	9024(%r15), %zmm3
	vmovups	9088(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 125504(%r12,%rax)
	vmovaps	%zmm4, 125568(%r12,%rax)
	vmovaps	%zmm6, 125440(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 125632(%r12,%rax)
	vmovups	9376(%r15), %ymm4
	vmovups	9184(%r15), %zmm5
	vmovups	9248(%r15), %zmm6
	vmovups	9312(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 125792(%r12,%rax)
	vmovups	%zmm6, 125728(%r12,%rax)
	vmovups	%zmm5, 125664(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 125856(%r12,%rax)
	vmovups	9600(%r15), %ymm4
	vmovups	9408(%r15), %zmm5
	vmovups	9472(%r15), %zmm6
	vmovups	9536(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 126016(%r12,%rax)
	vmovaps	%zmm6, 125952(%r12,%rax)
	vmovaps	%zmm5, 125888(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 126080(%r12,%rax)
	vmovups	9824(%r15), %ymm4
	vmovups	9632(%r15), %zmm5
	vmovups	9696(%r15), %zmm6
	vmovups	9760(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 126240(%r12,%rax)
	vmovups	%zmm1, 126176(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 126112(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 126304(%r12,%rax)
	movq	72(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	10048(%r15), %ymm1
	vmovups	9856(%r15), %zmm2
	vmovups	9920(%r15), %zmm3
	vmovups	9984(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 138048(%r12,%rax)
	vmovaps	%zmm4, 138112(%r12,%rax)
	vmovaps	%zmm6, 137984(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 138176(%r12,%rax)
	vmovups	10272(%r15), %ymm4
	vmovups	10080(%r15), %zmm5
	vmovups	10144(%r15), %zmm6
	vmovups	10208(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 138336(%r12,%rax)
	vmovups	%zmm6, 138272(%r12,%rax)
	vmovups	%zmm5, 138208(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 138400(%r12,%rax)
	vmovups	10496(%r15), %ymm4
	vmovups	10304(%r15), %zmm5
	vmovups	10368(%r15), %zmm6
	vmovups	10432(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 138560(%r12,%rax)
	vmovaps	%zmm6, 138496(%r12,%rax)
	vmovaps	%zmm5, 138432(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 138624(%r12,%rax)
	vmovups	10720(%r15), %ymm4
	vmovups	10528(%r15), %zmm5
	vmovups	10592(%r15), %zmm6
	vmovups	10656(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 138784(%r12,%rax)
	vmovups	%zmm1, 138720(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 138656(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 138848(%r12,%rax)
	movq	64(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	10944(%r15), %ymm1
	vmovups	10752(%r15), %zmm2
	vmovups	10816(%r15), %zmm3
	vmovups	10880(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 150592(%r12,%rax)
	vmovaps	%zmm4, 150656(%r12,%rax)
	vmovaps	%zmm6, 150528(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 150720(%r12,%rax)
	vmovups	11168(%r15), %ymm4
	vmovups	10976(%r15), %zmm5
	vmovups	11040(%r15), %zmm6
	vmovups	11104(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 150880(%r12,%rax)
	vmovups	%zmm6, 150816(%r12,%rax)
	vmovups	%zmm5, 150752(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 150944(%r12,%rax)
	vmovups	11392(%r15), %ymm4
	vmovups	11200(%r15), %zmm5
	vmovups	11264(%r15), %zmm6
	vmovups	11328(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 151104(%r12,%rax)
	vmovaps	%zmm6, 151040(%r12,%rax)
	vmovaps	%zmm5, 150976(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 151168(%r12,%rax)
	vmovups	11616(%r15), %ymm4
	vmovups	11424(%r15), %zmm5
	vmovups	11488(%r15), %zmm6
	vmovups	11552(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 151328(%r12,%rax)
	vmovups	%zmm1, 151264(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 151200(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 151392(%r12,%rax)
	movq	56(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	11840(%r15), %ymm1
	vmovups	11648(%r15), %zmm2
	vmovups	11712(%r15), %zmm3
	vmovups	11776(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 163136(%r12,%rax)
	vmovaps	%zmm4, 163200(%r12,%rax)
	vmovaps	%zmm6, 163072(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 163264(%r12,%rax)
	vmovups	12064(%r15), %ymm4
	vmovups	11872(%r15), %zmm5
	vmovups	11936(%r15), %zmm6
	vmovups	12000(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 163424(%r12,%rax)
	vmovups	%zmm6, 163360(%r12,%rax)
	vmovups	%zmm5, 163296(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 163488(%r12,%rax)
	vmovups	12288(%r15), %ymm4
	vmovups	12096(%r15), %zmm5
	vmovups	12160(%r15), %zmm6
	vmovups	12224(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 163648(%r12,%rax)
	vmovaps	%zmm6, 163584(%r12,%rax)
	vmovaps	%zmm5, 163520(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 163712(%r12,%rax)
	vmovups	12512(%r15), %ymm4
	vmovups	12320(%r15), %zmm5
	vmovups	12384(%r15), %zmm6
	vmovups	12448(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 163872(%r12,%rax)
	vmovups	%zmm1, 163808(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 163744(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 163936(%r12,%rax)
	movq	48(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	12736(%r15), %ymm1
	vmovups	12544(%r15), %zmm2
	vmovups	12608(%r15), %zmm3
	vmovups	12672(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 175680(%r12,%rax)
	vmovaps	%zmm4, 175744(%r12,%rax)
	vmovaps	%zmm6, 175616(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 175808(%r12,%rax)
	vmovups	12960(%r15), %ymm4
	vmovups	12768(%r15), %zmm5
	vmovups	12832(%r15), %zmm6
	vmovups	12896(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 175968(%r12,%rax)
	vmovups	%zmm6, 175904(%r12,%rax)
	vmovups	%zmm5, 175840(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 176032(%r12,%rax)
	vmovups	13184(%r15), %ymm4
	vmovups	12992(%r15), %zmm5
	vmovups	13056(%r15), %zmm6
	vmovups	13120(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 176192(%r12,%rax)
	vmovaps	%zmm6, 176128(%r12,%rax)
	vmovaps	%zmm5, 176064(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 176256(%r12,%rax)
	vmovups	13408(%r15), %ymm4
	vmovups	13216(%r15), %zmm5
	vmovups	13280(%r15), %zmm6
	vmovups	13344(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 176416(%r12,%rax)
	vmovups	%zmm1, 176352(%r12,%rax)
	vmaxps	%zmm8, %zmm0, %zmm0
	vmovups	%zmm0, 176288(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 176480(%r12,%rax)
	movq	40(%rsp), %rsi
	vbroadcastss	(%rcx,%rsi,4), %zmm0
	vmovups	13632(%r15), %ymm1
	vmovups	13440(%r15), %zmm2
	vmovups	13504(%r15), %zmm3
	vmovups	13568(%r15), %zmm4
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vbroadcastss	(%rdx,%rsi,4), %zmm3
	vdivps	%zmm3, %zmm2, %zmm6
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	vdivps	%zmm3, %zmm1, %zmm7
	vbroadcastss	(%rdi,%rsi,4), %zmm1
	vbroadcastss	(%rbp,%rsi,4), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm4, %zmm4
	vmaxps	%zmm8, %zmm5, %zmm5
	vmovaps	%zmm5, 188224(%r12,%rax)
	vmovaps	%zmm4, 188288(%r12,%rax)
	vmovaps	%zmm6, 188160(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vmaxps	%ymm9, %ymm7, %ymm4
	vmovaps	%ymm4, 188352(%r12,%rax)
	vmovups	13856(%r15), %ymm4
	vmovups	13664(%r15), %zmm5
	vmovups	13728(%r15), %zmm6
	vmovups	13792(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovups	%zmm7, 188512(%r12,%rax)
	vmovups	%zmm6, 188448(%r12,%rax)
	vmovups	%zmm5, 188384(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 188576(%r12,%rax)
	vmovups	14080(%r15), %ymm4
	vmovups	13888(%r15), %zmm5
	vmovups	13952(%r15), %zmm6
	vmovups	14016(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vdivps	%zmm3, %zmm7, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vmaxps	%zmm8, %zmm5, %zmm5
	vmaxps	%zmm8, %zmm6, %zmm6
	vmaxps	%zmm8, %zmm7, %zmm7
	vmovaps	%zmm7, 188736(%r12,%rax)
	vmovaps	%zmm6, 188672(%r12,%rax)
	vmovaps	%zmm5, 188608(%r12,%rax)
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%ymm9, %ymm4, %ymm4
	vmovaps	%ymm4, 188800(%r12,%rax)
	vmovups	14304(%r15), %ymm4
	vmovups	14112(%r15), %zmm5
	vmovups	14176(%r15), %zmm6
	vmovups	14240(%r15), %zmm7
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm7, %zmm7
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vdivps	%zmm3, %zmm6, %zmm5
	vdivps	%zmm3, %zmm7, %zmm6
	vdivps	%zmm3, %zmm4, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm3
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vmaxps	%zmm8, %zmm0, %zmm0
	vmaxps	%zmm8, %zmm5, %zmm1
	vmaxps	%zmm8, %zmm6, %zmm2
	vmovups	%zmm2, 188960(%r12,%rax)
	vmovups	%zmm1, 188896(%r12,%rax)
	vmovups	%zmm0, 188832(%r12,%rax)
	vmaxps	%ymm9, %ymm3, %ymm0
	vmovaps	%ymm0, 189024(%r12,%rax)
	incq	%rbx
	cmpq	$14, %rbx
	jne	.LBB4_178
	.p2align	4
	movl	$1, %eax
	testb	$1, 12(%rsp)
	movl	$0, %ecx
	jne	.LBB4_177
	.p2align	4
	movl	$1, %edi
	movl	16(%rsp), %r14d
	movl	%r14d, %esi
	movq	%r15, %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %r15
	vzeroupper
	callq	*(%r15)
	testl	%eax, %eax
	movq	176(%rsp), %r12
	movl	$-1, %r13d
	jne	.LBB4_191
	.p2align	4
	movl	$1, %edi
	movl	%r14d, %esi
	movq	(%rsp), %rdx
	callq	*(%r15)
	testl	%eax, %eax
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %r15
	jne	.LBB4_191
	.p2align	4
	incq	%r12
	cmpl	%r12d, 20(%rsp)
	jne	.LBB4_2
.LBB4_190:
	xorl	%r13d, %r13d
.LBB4_191:
	movl	%r13d, %eax
	addq	$2152, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	.L__tvm_parallel_lambda, .Lfunc_end4-.L__tvm_parallel_lambda
	.cfi_endproc

	.weak	__tvm_ffi_main
	.p2align	4
	.type	__tvm_ffi_main,@function