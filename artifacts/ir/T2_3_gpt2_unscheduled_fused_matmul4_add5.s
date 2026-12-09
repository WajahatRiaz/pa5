fused_matmul4_add5_compute_:
.Lfunc_begin39:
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
.Ltmp6544:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$1572864, %edx
.Ltmp6545:
	movl	$1, %edi
.Ltmp6546:
	movl	%ebx, %esi
.Ltmp6547:
	movl	$2, %ecx
.Ltmp6548:
	movl	$32, %r8d
.Ltmp6549:
	callq	*(%rax)
.Ltmp6550:
	movl	$-1, %ecx
	testq	%rax, %rax
	jne	.LBB39_1
.Ltmp6551:
.LBB39_12:
	movl	%ecx, %eax
	popq	%rbx
.Ltmp6552:
	.cfi_def_cfa_offset 40
	popq	%r12
.Ltmp6553:
	.cfi_def_cfa_offset 32
	popq	%r13
.Ltmp6554:
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
.Ltmp6555:
	.cfi_def_cfa_offset 8
	retq
.Ltmp6556:
.LBB39_1:
	.cfi_def_cfa_offset 48
	leaq	12288(%r12), %rcx
	xorl	%edx, %edx
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%r13, %rsi
.Ltmp6557:
	.p2align	4
.LBB39_2:
	leaq	(%rdx,%rdx,2), %rdi
	movq	%rdi, %r8
	shlq	$10, %r8
	vmovss	(%r13,%r8), %xmm1
	shlq	$12, %rdi
	addq	%rax, %rdi
	movq	%rcx, %r8
	xorl	%r9d, %r9d
.Ltmp6558:
	.p2align	4
.LBB39_3:
	vmovss	(%r12,%r9,4), %xmm2
	vfmadd213ss	%xmm0, %xmm1, %xmm2
	movl	$13, %r10d
	movq	%r8, %r11
.Ltmp6559:
	.p2align	4
.LBB39_4:
	vmovss	-48(%rsi,%r10,4), %xmm3
.Ltmp6560:
	vmovss	-44(%rsi,%r10,4), %xmm4
	vfmadd132ss	(%r11), %xmm2, %xmm3
	vfmadd231ss	12288(%r11), %xmm4, %xmm3
.Ltmp6561:
	vmovss	-40(%rsi,%r10,4), %xmm2
	vfmadd132ss	24576(%r11), %xmm3, %xmm2
.Ltmp6562:
	vmovss	-36(%rsi,%r10,4), %xmm3
	vfmadd132ss	36864(%r11), %xmm2, %xmm3
.Ltmp6563:
	vmovss	-32(%rsi,%r10,4), %xmm2
	vfmadd132ss	49152(%r11), %xmm3, %xmm2
.Ltmp6564:
	vmovss	-28(%rsi,%r10,4), %xmm3
	vfmadd132ss	61440(%r11), %xmm2, %xmm3
.Ltmp6565:
	vmovss	-24(%rsi,%r10,4), %xmm2
	vfmadd132ss	73728(%r11), %xmm3, %xmm2
.Ltmp6566:
	vmovss	-20(%rsi,%r10,4), %xmm3
	vfmadd132ss	86016(%r11), %xmm2, %xmm3
.Ltmp6567:
	vmovss	-16(%rsi,%r10,4), %xmm2
	vfmadd132ss	98304(%r11), %xmm3, %xmm2
.Ltmp6568:
	vmovss	-12(%rsi,%r10,4), %xmm3
	vfmadd132ss	110592(%r11), %xmm2, %xmm3
.Ltmp6569:
	vmovss	-8(%rsi,%r10,4), %xmm2
	vfmadd132ss	122880(%r11), %xmm3, %xmm2
.Ltmp6570:
	vmovss	-4(%rsi,%r10,4), %xmm3
	vfmadd132ss	135168(%r11), %xmm2, %xmm3
.Ltmp6571:
	vmovss	(%rsi,%r10,4), %xmm2
	vfmadd132ss	147456(%r11), %xmm3, %xmm2
.Ltmp6572:
	addq	$13, %r10
.Ltmp6573:
	addq	$159744, %r11
	cmpq	$780, %r10
	jne	.LBB39_4
.Ltmp6574:
	vmovss	%xmm2, (%rdi,%r9,4)
	incq	%r9
.Ltmp6575:
	addq	$4, %r8
	cmpq	$3072, %r9
	jne	.LBB39_3
.Ltmp6576:
	incq	%rdx
.Ltmp6577:
	addq	$3072, %rsi
	cmpq	$128, %rdx
	jne	.LBB39_2
.Ltmp6578:
	xorl	%ecx, %ecx
	movq	%rax, %rdx
.Ltmp6579:
	.p2align	4
.LBB39_8:
	movl	$88, %esi
.Ltmp6580:
	.p2align	4
.LBB39_9:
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
	jne	.LBB39_9
.Ltmp6581:
	incq	%rcx
.Ltmp6582:
	addq	$12288, %r14
	addq	$12288, %rdx
	cmpq	$128, %rcx
	jne	.LBB39_8
.Ltmp6583:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rcx
.Ltmp6584:
	movl	$1, %edi
	movl	%ebx, %esi
	movq	%rax, %rdx
	vzeroupper
	callq	*(%rcx)
.Ltmp6585:
	xorl	%ecx, %ecx
	negl	%eax
	sbbl	%ecx, %ecx
	jmp	.LBB39_12
.Ltmp6586:
.Lfunc_end39:
	.size	fused_matmul4_add5_compute_, .Lfunc_end39-fused_matmul4_add5_compute_
	.cfi_endproc

	.p2align	4
	.type	fused_matmul5_add4_compute_,@function