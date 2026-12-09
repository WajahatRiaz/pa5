fused_matmul_add_compute_:
.Lfunc_begin4:
	.loc	1 0 0
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%r13
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r13, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	movq	%r8, %r14
	movq	%rcx, %r15
	movq	%rdx, %r12
	movq	%rsi, %r13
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
.Ltmp372:
	movl	$-1, %ecx
	testq	%rax, %rax
	jne	.LBB4_1
.Ltmp373:
.LBB4_12:
	movl	%ecx, %eax
	popq	%rbx
.Ltmp374:
	.cfi_def_cfa_offset 40
	popq	%r12
.Ltmp375:
	.cfi_def_cfa_offset 32
	popq	%r13
.Ltmp376:
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
.Ltmp377:
	.cfi_def_cfa_offset 8
	retq
.Ltmp378:
.LBB4_1:
	.cfi_def_cfa_offset 48
	leaq	12288(%r12), %rcx
	xorl	%edx, %edx
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%r13, %rsi
.Ltmp379:
	.p2align	4
.LBB4_2:
	leaq	(%rdx,%rdx,2), %rdi
	movq	%rdi, %r8
	shlq	$10, %r8
	vmovss	(%r13,%r8), %xmm1
	shlq	$12, %rdi
	addq	%rax, %rdi
	movq	%rcx, %r8
	xorl	%r9d, %r9d
.Ltmp380:
	.p2align	4
.LBB4_3:
	vmovss	(%r12,%r9,4), %xmm2
	vfmadd213ss	%xmm0, %xmm1, %xmm2
	movl	$13, %r10d
	movq	%r8, %r11
.Ltmp381:
	.p2align	4
.LBB4_4:
	vmovss	-48(%rsi,%r10,4), %xmm3
.Ltmp382:
	vmovss	-44(%rsi,%r10,4), %xmm4
	vfmadd132ss	(%r11), %xmm2, %xmm3
	vfmadd231ss	12288(%r11), %xmm4, %xmm3
.Ltmp383:
	vmovss	-40(%rsi,%r10,4), %xmm2
	vfmadd132ss	24576(%r11), %xmm3, %xmm2
.Ltmp384:
	vmovss	-36(%rsi,%r10,4), %xmm3
	vfmadd132ss	36864(%r11), %xmm2, %xmm3
.Ltmp385:
	vmovss	-32(%rsi,%r10,4), %xmm2
	vfmadd132ss	49152(%r11), %xmm3, %xmm2
.Ltmp386:
	vmovss	-28(%rsi,%r10,4), %xmm3
	vfmadd132ss	61440(%r11), %xmm2, %xmm3
.Ltmp387:
	vmovss	-24(%rsi,%r10,4), %xmm2
	vfmadd132ss	73728(%r11), %xmm3, %xmm2
.Ltmp388:
	vmovss	-20(%rsi,%r10,4), %xmm3
	vfmadd132ss	86016(%r11), %xmm2, %xmm3
.Ltmp389:
	vmovss	-16(%rsi,%r10,4), %xmm2
	vfmadd132ss	98304(%r11), %xmm3, %xmm2
.Ltmp390:
	vmovss	-12(%rsi,%r10,4), %xmm3
	vfmadd132ss	110592(%r11), %xmm2, %xmm3
.Ltmp391:
	vmovss	-8(%rsi,%r10,4), %xmm2
	vfmadd132ss	122880(%r11), %xmm3, %xmm2
.Ltmp392:
	vmovss	-4(%rsi,%r10,4), %xmm3
	vfmadd132ss	135168(%r11), %xmm2, %xmm3
.Ltmp393:
	vmovss	(%rsi,%r10,4), %xmm2
	vfmadd132ss	147456(%r11), %xmm3, %xmm2
.Ltmp394:
	addq	$13, %r10
.Ltmp395:
	addq	$159744, %r11
	cmpq	$780, %r10
	jne	.LBB4_4
.Ltmp396:
	vmovss	%xmm2, (%rdi,%r9,4)
	incq	%r9
.Ltmp397:
	addq	$4, %r8
	cmpq	$3072, %r9
	jne	.LBB4_3
.Ltmp398:
	incq	%rdx
.Ltmp399:
	addq	$3072, %rsi
	cmpq	$128, %rdx
	jne	.LBB4_2
.Ltmp400:
	xorl	%ecx, %ecx
	movq	%rax, %rdx
.Ltmp401:
	.p2align	4
.LBB4_8:
	movl	$88, %esi
.Ltmp402:
	.p2align	4
.LBB4_9:
	vmovups	-352(%rdx,%rsi,4), %ymm0
	vmovups	-320(%rdx,%rsi,4), %ymm1
	vmovups	-288(%rdx,%rsi,4), %ymm2
	vmovups	-256(%rdx,%rsi,4), %ymm3
	vaddps	-352(%r15,%rsi,4), %ymm0, %ymm0
	vaddps	-320(%r15,%rsi,4), %ymm1, %ymm1
	vaddps	-288(%r15,%rsi,4), %ymm2, %ymm2
	vaddps	-256(%r15,%rsi,4), %ymm3, %ymm3
	vmovaps	%ymm0, -352(%r14,%rsi,4)
	vmovaps	%ymm1, -320(%r14,%rsi,4)
	vmovaps	%ymm2, -288(%r14,%rsi,4)
	vmovaps	%ymm3, -256(%r14,%rsi,4)
	vmovups	-224(%rdx,%rsi,4), %ymm0
	vmovups	-192(%rdx,%rsi,4), %ymm1
	vmovups	-160(%rdx,%rsi,4), %ymm2
	vmovups	-128(%rdx,%rsi,4), %ymm3
	vaddps	-224(%r15,%rsi,4), %ymm0, %ymm0
	vaddps	-192(%r15,%rsi,4), %ymm1, %ymm1
	vaddps	-160(%r15,%rsi,4), %ymm2, %ymm2
	vaddps	-128(%r15,%rsi,4), %ymm3, %ymm3
	vmovaps	%ymm0, -224(%r14,%rsi,4)
	vmovaps	%ymm1, -192(%r14,%rsi,4)
	vmovaps	%ymm2, -160(%r14,%rsi,4)
	vmovaps	%ymm3, -128(%r14,%rsi,4)
	vmovups	-96(%rdx,%rsi,4), %ymm0
	vmovups	-64(%rdx,%rsi,4), %ymm1
	vmovups	-32(%rdx,%rsi,4), %ymm2
	vmovups	(%rdx,%rsi,4), %ymm3
	vaddps	-96(%r15,%rsi,4), %ymm0, %ymm0
	vaddps	-64(%r15,%rsi,4), %ymm1, %ymm1
	vaddps	-32(%r15,%rsi,4), %ymm2, %ymm2
	vaddps	(%r15,%rsi,4), %ymm3, %ymm3
	vmovaps	%ymm0, -96(%r14,%rsi,4)
	vmovaps	%ymm1, -64(%r14,%rsi,4)
	vmovaps	%ymm2, -32(%r14,%rsi,4)
	vmovaps	%ymm3, (%r14,%rsi,4)
	addq	$96, %rsi
	cmpq	$3160, %rsi
	jne	.LBB4_9
.Ltmp403:
	incq	%rcx
.Ltmp404:
	addq	$12288, %r14
	addq	$12288, %rdx
	cmpq	$128, %rcx
	jne	.LBB4_8
.Ltmp405:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rcx
.Ltmp406:
	movl	$1, %edi
	movl	%ebx, %esi
	movq	%rax, %rdx
	vzeroupper
	callq	*(%rcx)
.Ltmp407:
	xorl	%ecx, %ecx
	negl	%eax
	sbbl	%ecx, %ecx
	jmp	.LBB4_12
.Ltmp408:
.Lfunc_end4:
	.size	fused_matmul_add_compute_, .Lfunc_end4-fused_matmul_add_compute_
	.cfi_endproc

	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
.LCPI5_0:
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
.LCPI5_1:
	.quad	96
	.text
	.p2align	4
	.type	transpose_compute_,@function