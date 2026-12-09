fused_matmul_add_compute_:
.Lfunc_begin4:
	.loc	1 0 0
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%r8, %r15
	movq	%rcx, %r14
	movq	%rdx, %r13
	movq	%rsi, %rbp
	movl	%edi, %ebx
.Ltmp366:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$1572864, %edx
.Ltmp367:
	movl	$1, %edi
.Ltmp368:
	movl	%ebx, %esi
.Ltmp369:
	movl	$2, %ecx
.Ltmp370:
	movl	$32, %r8d
.Ltmp371:
	callq	*(%rax)
	movq	%rax, %rcx
.Ltmp372:
	movl	$-1, %eax
	testq	%rcx, %rcx
	jne	.LBB4_1
.Ltmp373:
.LBB4_4:
	addq	$56, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
.Ltmp374:
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
.Ltmp375:
	.cfi_def_cfa_offset 24
	popq	%r15
.Ltmp376:
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Ltmp377:
.LBB4_1:
	.cfi_def_cfa_offset 112
	movq	%rcx, %r12
	movq	%rcx, 8(%rsp)
	movq	%rbp, 16(%rsp)
	movq	%r13, 24(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %r13
.Ltmp378:
	leaq	.L__tvm_parallel_lambda(%rip), %rdi
	leaq	8(%rsp), %rsi
	xorl	%edx, %edx
	callq	*(%r13)
.Ltmp379:
	testl	%eax, %eax
	jne	.LBB4_4
.Ltmp380:
	movq	%r15, 32(%rsp)
	movq	%r14, 40(%rsp)
	movq	%r12, 48(%rsp)
	leaq	.L__tvm_parallel_lambda.51(%rip), %rdi
	leaq	32(%rsp), %rsi
	xorl	%ebp, %ebp
.Ltmp381:
	xorl	%edx, %edx
	callq	*(%r13)
	testl	%eax, %eax
	jne	.LBB4_4
.Ltmp382:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	movl	$1, %edi
	movl	%ebx, %esi
	movq	%r12, %rdx
	callq	*(%rax)
	negl	%eax
	sbbl	%ebp, %ebp
	movl	%ebp, %eax
	jmp	.LBB4_4
.Ltmp383:
.Lfunc_end4:
	.size	fused_matmul_add_compute_, .Lfunc_end4-fused_matmul_add_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda,@function
.L__tvm_parallel_lambda:
.Lfunc_begin5:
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
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	47(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %edx
	imull	%eax, %edx
	cmpl	$48, %edx
	movl	$48, %esi
	cmovll	%edx, %esi
	movl	%eax, %edx
	imull	%edi, %edx
	movl	%esi, 80(%rsp)
	cmpl	%esi, %edx
	jge	.LBB5_11
	movq	(%rcx), %rbx
	movq	8(%rcx), %r14
	movq	16(%rcx), %r15
	addq	$9220, %r14
	imull	%edi, %eax
	shll	$8, %eax
.LBB5_2:
	movl	%edx, %ecx
	shrl	%ecx
	andl	$1, %ecx
	leal	(%rcx,%rcx,2), %esi
	movl	%esi, %ecx
	shll	$13, %ecx
	movl	%ecx, 68(%rsp)
	movl	%eax, 84(%rsp)
	andl	$256, %eax
	movl	%eax, 72(%rsp)
	movl	%edx, %eax
	andl	$1, %eax
	shll	$8, %eax
	movq	%rax, %rdi
	movl	%edx, 76(%rsp)
	movslq	%edx, %rbp
	imulq	$715827883, %rbp, %rcx
	movq	%rcx, %rdx
	shrq	$63, %rdx
	sarq	$34, %rcx
	addl	%edx, %ecx
	leal	(,%rcx,8), %edx
	leal	(%rdx,%rdx,2), %edx
	subl	%edx, %ebp
	andl	$-4, %ebp
	shll	$7, %ebp
	shll	$15, %esi
	leal	(%rcx,%rcx,2), %eax
	movl	%eax, 64(%rsp)
	shll	$16, %eax
	addl	%esi, %eax
	addl	%ebp, %eax
	movq	%rdi, %rcx
	movq	%rdi, 56(%rsp)
	leal	(%rax,%rdi), %r12d
	movq	%rax, %rdx
	movq	%rax, 24(%rsp)
	movslq	%r12d, %rax
	leaq	(%rbx,%rax,4), %rdi
	leaq	12288(%rbx,%rax,4), %rsi
	movq	%rsi, 8(%rsp)
	leaq	24576(%rbx,%rax,4), %rsi
	movq	%rsi, 16(%rsp)
	leaq	36864(%rbx,%rax,4), %rax
	movq	%rax, 40(%rsp)
	leal	12288(%rcx,%rdx), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 48(%rsp)
	movl	$1024, %edx
	xorl	%esi, %esi
	vzeroupper
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	40(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 32(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 8(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 16(%rsp)
	movq	24(%rsp), %rax
	movq	56(%rsp), %rcx
	leal	24576(%rcx,%rax), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 40(%rsp)
	movl	$1024, %edx
	movq	48(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	32(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 32(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 8(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 16(%rsp)
	movq	24(%rsp), %rax
	movq	56(%rsp), %rcx
	leal	36864(%rcx,%rax), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 48(%rsp)
	movl	$1024, %edx
	movq	40(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	32(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 32(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 8(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 16(%rsp)
	movq	24(%rsp), %rax
	movq	56(%rsp), %rcx
	leal	49152(%rcx,%rax), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 40(%rsp)
	movl	$1024, %edx
	movq	48(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	32(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 32(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 8(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 16(%rsp)
	movq	24(%rsp), %rax
	movq	56(%rsp), %rcx
	leal	61440(%rcx,%rax), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 48(%rsp)
	movl	$1024, %edx
	movq	40(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	32(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 32(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 8(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 16(%rsp)
	movq	24(%rsp), %rax
	movq	56(%rsp), %rcx
	leal	73728(%rcx,%rax), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 40(%rsp)
	movl	$1024, %edx
	movq	48(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	32(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 8(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 16(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 48(%rsp)
	movq	24(%rsp), %rax
	movq	56(%rsp), %rcx
	leal	86016(%rcx,%rax), %eax
	movslq	%eax, %r13
	leaq	(%rbx,%r13,4), %rax
	movq	%rax, 24(%rsp)
	movl	$1024, %edx
	movq	40(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	8(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	16(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	48(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	leaq	12288(%rbx,%r13,4), %rax
	movq	%rax, 40(%rsp)
	leaq	24576(%rbx,%r13,4), %rax
	movq	%rax, 48(%rsp)
	leaq	36864(%rbx,%r13,4), %rax
	movq	%rax, 56(%rsp)
	movl	64(%rsp), %r13d
	shll	$14, %r13d
	addl	68(%rsp), %r13d
	movl	$1024, %edx
	movq	24(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	40(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	48(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	$1024, %edx
	movq	56(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	addl	72(%rsp), %ebp
	xorl	%eax, %eax
.LBB5_3:
	movl	%eax, 24(%rsp)
	movl	%r13d, 64(%rsp)
	movl	%r13d, %ecx
	xorl	%edx, %edx
	.p2align	4
.LBB5_4:
	movslq	%ecx, %rsi
	leaq	(%r14,%rsi,4), %rsi
	leal	(%rdx,%rdx,2), %edi
	shll	$12, %edi
	addl	%r12d, %edi
	movslq	%edi, %rdi
	leaq	(%rbx,%rdi,4), %rdi
	movl	%ebp, %r8d
	xorl	%r9d, %r9d
	.p2align	4
.LBB5_5:
	movq	%r9, %r10
	shlq	$5, %r10
	movq	%r9, %r11
	shlq	$7, %r11
	vmovups	(%rdi,%r11), %zmm3
	vmovups	64(%rdi,%r11), %zmm4
	vmovups	12352(%rdi,%r11), %zmm0
	vmovups	12288(%rdi,%r11), %zmm5
	vmovups	24640(%rdi,%r11), %zmm1
	vmovups	24576(%rdi,%r11), %zmm6
	vmovups	36928(%rdi,%r11), %zmm2
	vmovups	36864(%rdi,%r11), %zmm7
	movl	%r8d, %r11d
	xorl	%r13d, %r13d
	.p2align	4
.LBB5_6:
	vbroadcastss	-9220(%rsi,%r13,4), %zmm8
	movslq	%r11d, %r11
	vmovaps	(%r15,%r11,4), %zmm9
	vmovaps	64(%r15,%r11,4), %zmm10
	vfmadd231ps	%zmm9, %zmm8, %zmm3
	vfmadd231ps	%zmm8, %zmm10, %zmm4
	vbroadcastss	-6148(%rsi,%r13,4), %zmm8
	vfmadd231ps	%zmm9, %zmm8, %zmm5
	vfmadd231ps	%zmm8, %zmm10, %zmm0
	vbroadcastss	-3076(%rsi,%r13,4), %zmm8
	vfmadd231ps	%zmm9, %zmm8, %zmm6
	vfmadd231ps	%zmm8, %zmm10, %zmm1
	vbroadcastss	-4(%rsi,%r13,4), %zmm8
	vfmadd231ps	%zmm9, %zmm8, %zmm7
	vfmadd231ps	%zmm10, %zmm8, %zmm2
	leal	3072(%r11), %eax
	vbroadcastss	-9216(%rsi,%r13,4), %zmm8
	cltq
	vmovaps	(%r15,%rax,4), %zmm9
	vmovaps	64(%r15,%rax,4), %zmm10
	vfmadd231ps	%zmm10, %zmm8, %zmm4
	vfmadd231ps	%zmm8, %zmm9, %zmm3
	vbroadcastss	-6144(%rsi,%r13,4), %zmm8
	vfmadd231ps	%zmm10, %zmm8, %zmm0
	vfmadd231ps	%zmm8, %zmm9, %zmm5
	vbroadcastss	-3072(%rsi,%r13,4), %zmm8
	vfmadd231ps	%zmm10, %zmm8, %zmm1
	vfmadd231ps	%zmm8, %zmm9, %zmm6
	vbroadcastss	(%rsi,%r13,4), %zmm8
	vfmadd231ps	%zmm10, %zmm8, %zmm2
	vfmadd231ps	%zmm9, %zmm8, %zmm7
	addq	$2, %r13
	addl	$6144, %r11d
	cmpq	$64, %r13
	jne	.LBB5_6
	vmovups	%zmm3, (%rdi,%r10,4)
	vmovups	%zmm4, 64(%rdi,%r10,4)
	vmovups	%zmm5, 12288(%rdi,%r10,4)
	vmovups	%zmm0, 12352(%rdi,%r10,4)
	vmovups	%zmm6, 24576(%rdi,%r10,4)
	vmovups	%zmm1, 24640(%rdi,%r10,4)
	vmovups	%zmm7, 36864(%rdi,%r10,4)
	vmovups	%zmm2, 36928(%rdi,%r10,4)
	incq	%r9
	addl	$32, %r8d
	cmpq	$8, %r9
	jne	.LBB5_5
	incq	%rdx
	addl	$3072, %ecx
	cmpq	$8, %rdx
	jne	.LBB5_4
	.p2align	4
	movl	24(%rsp), %eax
	incl	%eax
	movl	64(%rsp), %r13d
	addl	$64, %r13d
	addl	$196608, %ebp
	cmpl	$12, %eax
	jne	.LBB5_3
	.p2align	4
	movl	76(%rsp), %edx
	incl	%edx
	movl	84(%rsp), %eax
	addl	$256, %eax
	cmpl	80(%rsp), %edx
	jne	.LBB5_2
.LBB5_11:
	xorl	%eax, %eax
	addq	$88, %rsp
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
	vzeroupper
	retq
.Lfunc_end5:
	.size	.L__tvm_parallel_lambda, .Lfunc_end5-.L__tvm_parallel_lambda
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda.51,@function
.L__tvm_parallel_lambda.51:
.Lfunc_begin6:
	.cfi_startproc
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	6143(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %esi
	imull	%eax, %esi
	cmpl	$6144, %esi
	movl	$6144, %edx
	cmovll	%esi, %edx
	imull	%edi, %eax
	movl	%eax, %r9d
	subl	%edx, %r9d
	jge	.LBB6_8
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	(%rcx), %rsi
	movq	8(%rcx), %rdi
	movq	16(%rcx), %rcx
	movslq	%eax, %r8
	movl	%edx, %r10d
	subl	%eax, %r10d
	testb	$3, %r10b
	jne	.LBB6_2
.LBB6_4:
	cmpl	$-4, %r9d
	ja	.LBB6_7
	movq	%r8, %rax
	shlq	$8, %rax
	addq	$768, %rax
	.p2align	4
.LBB6_6:
	movslq	%r8d, %r9
	imulq	$715827883, %r9, %r10
	movq	%r10, %r11
	shrq	$63, %r11
	shrq	$35, %r10
	addl	%r11d, %r10d
	leal	1(%r9), %r11d
	movslq	%r11d, %r11
	imulq	$715827883, %r11, %r11
	movq	%r11, %rbx
	shrq	$63, %rbx
	shrq	$35, %r11
	addl	%ebx, %r11d
	leal	2(%r9), %ebx
	movslq	%ebx, %rbx
	imulq	$715827883, %rbx, %rbx
	movq	%rbx, %r14
	shrq	$63, %r14
	shrq	$35, %rbx
	addl	%r14d, %ebx
	leal	3(%r9), %ebp
	movslq	%ebp, %r14
	imulq	$715827883, %r14, %r14
	movq	%r14, %r15
	shrq	$63, %r15
	shrq	$35, %r14
	addl	%r15d, %r14d
	shll	$4, %r10d
	leal	(%r10,%r10,2), %r15d
	shll	$4, %r11d
	leal	(%r11,%r11,2), %r10d
	negl	%r10d
	leal	1(%r9,%r10), %ebp
	shll	$4, %ebx
	leal	(%rbx,%rbx,2), %r10d
	negl	%r10d
	leal	2(%r9,%r10), %r11d
	shll	$4, %r14d
	leal	(%r14,%r14,2), %r10d
	negl	%r10d
	leal	3(%r9,%r10), %r10d
	subl	%r15d, %r9d
	vmovups	-768(%rcx,%rax), %zmm0
	vmovups	-704(%rcx,%rax), %zmm1
	vmovups	-640(%rcx,%rax), %zmm2
	vmovups	-576(%rcx,%rax), %zmm3
	shll	$6, %r9d
	movslq	%r9d, %r9
	vaddps	128(%rdi,%r9,4), %zmm2, %zmm2
	vaddps	64(%rdi,%r9,4), %zmm1, %zmm1
	vaddps	(%rdi,%r9,4), %zmm0, %zmm0
	vaddps	192(%rdi,%r9,4), %zmm3, %zmm3
	vmovaps	%zmm3, -576(%rsi,%rax)
	vmovaps	%zmm0, -768(%rsi,%rax)
	vmovaps	%zmm1, -704(%rsi,%rax)
	vmovaps	%zmm2, -640(%rsi,%rax)
	vmovups	-512(%rcx,%rax), %zmm0
	vmovups	-448(%rcx,%rax), %zmm1
	vmovups	-384(%rcx,%rax), %zmm2
	vmovups	-320(%rcx,%rax), %zmm3
	shll	$6, %ebp
	movslq	%ebp, %r9
	vaddps	128(%rdi,%r9,4), %zmm2, %zmm2
	vaddps	64(%rdi,%r9,4), %zmm1, %zmm1
	vaddps	(%rdi,%r9,4), %zmm0, %zmm0
	vaddps	192(%rdi,%r9,4), %zmm3, %zmm3
	vmovaps	%zmm3, -320(%rsi,%rax)
	vmovaps	%zmm0, -512(%rsi,%rax)
	vmovaps	%zmm1, -448(%rsi,%rax)
	vmovaps	%zmm2, -384(%rsi,%rax)
	vmovups	-256(%rcx,%rax), %zmm0
	vmovups	-192(%rcx,%rax), %zmm1
	vmovups	-128(%rcx,%rax), %zmm2
	vmovups	-64(%rcx,%rax), %zmm3
	shll	$6, %r11d
	movslq	%r11d, %r9
	vaddps	128(%rdi,%r9,4), %zmm2, %zmm2
	vaddps	64(%rdi,%r9,4), %zmm1, %zmm1
	vaddps	(%rdi,%r9,4), %zmm0, %zmm0
	vaddps	192(%rdi,%r9,4), %zmm3, %zmm3
	vmovaps	%zmm3, -64(%rsi,%rax)
	vmovaps	%zmm0, -256(%rsi,%rax)
	vmovaps	%zmm1, -192(%rsi,%rax)
	vmovaps	%zmm2, -128(%rsi,%rax)
	vmovups	(%rcx,%rax), %zmm0
	vmovups	64(%rcx,%rax), %zmm1
	vmovups	128(%rcx,%rax), %zmm2
	vmovups	192(%rcx,%rax), %zmm3
	shll	$6, %r10d
	movslq	%r10d, %r9
	vaddps	64(%rdi,%r9,4), %zmm1, %zmm1
	vaddps	(%rdi,%r9,4), %zmm0, %zmm0
	vaddps	192(%rdi,%r9,4), %zmm3, %zmm3
	vaddps	128(%rdi,%r9,4), %zmm2, %zmm2
	vmovaps	%zmm2, 128(%rsi,%rax)
	vmovaps	%zmm3, 192(%rsi,%rax)
	vmovaps	%zmm0, (%rsi,%rax)
	vmovaps	%zmm1, 64(%rsi,%rax)
	addq	$4, %r8
	addq	$1024, %rax
	cmpl	%r8d, %edx
	jne	.LBB6_6
.LBB6_7:
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	.cfi_restore %rbx
	.cfi_restore %r12
	.cfi_restore %r14
	.cfi_restore %r15
	.cfi_restore %rbp
.LBB6_8:
	xorl	%eax, %eax
	vzeroupper
	retq
.LBB6_2:
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -48
	.cfi_offset %rbp, -16
	.cfi_offset %r12, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	movq	%r8, %rax
	shlq	$8, %rax
	leaq	(%rsi,%rax), %r11
	addq	%rcx, %rax
	andl	$3, %r10d
	shll	$8, %r10d
	xorl	%ebx, %ebx
.LBB6_3:
	vmovups	(%rax,%rbx), %zmm0
	vmovups	64(%rax,%rbx), %zmm1
	vmovups	128(%rax,%rbx), %zmm2
	vmovups	192(%rax,%rbx), %zmm3
	movslq	%r8d, %r14
	imulq	$715827883, %r14, %r15
	movq	%r15, %r12
	shrq	$63, %r12
	shrq	$35, %r15
	addl	%r12d, %r15d
	shll	$4, %r15d
	leal	(%r15,%r15,2), %ebp
	subl	%ebp, %r14d
	shll	$6, %r14d
	movslq	%r14d, %r14
	vaddps	64(%rdi,%r14,4), %zmm1, %zmm1
	vaddps	(%rdi,%r14,4), %zmm0, %zmm0
	vaddps	192(%rdi,%r14,4), %zmm3, %zmm3
	vaddps	128(%rdi,%r14,4), %zmm2, %zmm2
	vmovaps	%zmm2, 128(%r11,%rbx)
	vmovaps	%zmm3, 192(%r11,%rbx)
	vmovaps	%zmm0, (%r11,%rbx)
	vmovaps	%zmm1, 64(%r11,%rbx)
	incq	%r8
	addq	$256, %rbx
	cmpl	%ebx, %r10d
	jne	.LBB6_3
	jmp	.LBB6_4
.Lfunc_end6:
	.size	.L__tvm_parallel_lambda.51, .Lfunc_end6-.L__tvm_parallel_lambda.51
	.cfi_endproc

	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
.LCPI7_0:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	6
	.quad	7
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI7_1:
	.quad	96
	.text
	.p2align	4
	.type	transpose_compute_,@function