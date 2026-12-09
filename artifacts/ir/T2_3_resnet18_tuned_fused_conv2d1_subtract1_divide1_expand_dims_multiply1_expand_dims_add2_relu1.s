fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_:
.Lfunc_begin26:
	.loc	1 0 0
	.cfi_startproc
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
.Ltmp6845:
	movq	80(%rsp), %rax
	movl	88(%rsp), %r10d
.Ltmp6846:
	movl	%r10d, 8(%rsp)
	movq	%rdi, 16(%rsp)
	movq	%rsi, 24(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rdx, 40(%rsp)
	movq	%rcx, 48(%rsp)
	movq	%r8, 56(%rsp)
	movq	%r9, 64(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.135(%rip), %rdi
.Ltmp6847:
	leaq	8(%rsp), %rsi
.Ltmp6848:
	xorl	%edx, %edx
.Ltmp6849:
	callq	*(%rax)
.Ltmp6850:
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6851:
.Lfunc_end26:
	.size	fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_, .Lfunc_end26-fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda.135,@function
.L__tvm_parallel_lambda.135:
.Lfunc_begin27:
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
	subq	$2680, %rsp
	.cfi_def_cfa_offset 2736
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
	movl	%esi, 44(%rsp)
	cmpl	%esi, %eax
	jge	.LBB27_38
	movl	(%rcx), %ebx
	movq	8(%rcx), %r12
	movq	16(%rcx), %rdx
	movq	%rdx, 152(%rsp)
	movq	24(%rcx), %rdx
	movq	32(%rcx), %rsi
	movq	%rsi, 144(%rsp)
	movq	40(%rcx), %rsi
	movq	%rsi, 136(%rsp)
	movq	48(%rcx), %rsi
	movq	%rsi, 128(%rsp)
	movq	56(%rcx), %rcx
	movq	%rcx, 120(%rsp)
	movabsq	$6734508720128, %rcx
	cltq
	movq	%rax, %rsi
	imulq	%rcx, %rsi
	movq	%rsi, 56(%rsp)
	movq	%rax, 24(%rsp)
	imulq	$6272, %rax, %rax
	leaq	6048(%rax,%rdx), %rax
	movq	%rax, 48(%rsp)
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movabsq	$13469017440256, %rbp
.LBB27_2:
	movl	$401408, %edx
	movl	$1, %edi
	movl	%ebx, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	movq	%rax, %r14
	callq	*(%rax)
	movl	$-1, 12(%rsp)
	movq	%rax, 16(%rsp)
	testq	%rax, %rax
	je	.LBB27_39
	.p2align	4
	movl	$7424, %edx
	movl	$1, %edi
	movl	%ebx, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%r14)
	testq	%rax, %rax
	je	.LBB27_39
	.p2align	4
	movq	24(%rsp), %rdx
	leal	(%rdx,%rdx,8), %ecx
	leal	(%rcx,%rcx,2), %ecx
	leal	(%rdx,%rcx), %esi
	movq	%rsi, 112(%rsp)
	leal	-1(%rdx,%rcx), %ecx
	movq	%rcx, 104(%rsp)
	movq	16(%rsp), %rcx
	addq	$416, %rcx
	movq	%rcx, 96(%rsp)
	movb	$1, %dl
	xorl	%ecx, %ecx
	vxorps	%xmm8, %xmm8, %xmm8
.LBB27_5:
	movl	%edx, 36(%rsp)
	movl	%ebx, 40(%rsp)
	imulq	$50176, %rcx, %rdx
	movq	%rdx, 88(%rsp)
	leaq	(%rcx,%rcx,8), %rdx
	shlq	$13, %rdx
	addq	152(%rsp), %rdx
	movq	%rdx, 80(%rsp)
	imulq	$200704, %rcx, %rcx
	addq	96(%rsp), %rcx
	movq	56(%rsp), %r11
	xorl	%r9d, %r9d
.LBB27_6:
	imulq	$112, %r9, %rdx
	addq	88(%rsp), %rdx
	movq	16(%rsp), %rsi
	vmovups	%ymm8, 416(%rsi,%rdx,4)
	vmovups	%ymm8, 384(%rsi,%rdx,4)
	vmovups	%ymm8, 352(%rsi,%rdx,4)
	vmovups	%ymm8, 320(%rsi,%rdx,4)
	vmovups	%ymm8, 288(%rsi,%rdx,4)
	vmovups	%ymm8, 256(%rsi,%rdx,4)
	vmovups	%ymm8, 224(%rsi,%rdx,4)
	vmovups	%ymm8, 192(%rsi,%rdx,4)
	vmovups	%ymm8, 160(%rsi,%rdx,4)
	vmovups	%ymm8, 128(%rsi,%rdx,4)
	vmovups	%ymm8, 96(%rsi,%rdx,4)
	vmovups	%ymm8, 64(%rsi,%rdx,4)
	vmovups	%ymm8, 32(%rsi,%rdx,4)
	vmovups	%ymm8, (%rsi,%rdx,4)
	vmovups	%ymm8, 6272(%rsi,%rdx,4)
	vmovups	%ymm8, 6304(%rsi,%rdx,4)
	vmovups	%ymm8, 6336(%rsi,%rdx,4)
	vmovups	%ymm8, 6368(%rsi,%rdx,4)
	vmovups	%ymm8, 6400(%rsi,%rdx,4)
	vmovups	%ymm8, 6432(%rsi,%rdx,4)
	vmovups	%ymm8, 6464(%rsi,%rdx,4)
	vmovups	%ymm8, 6496(%rsi,%rdx,4)
	vmovups	%ymm8, 6528(%rsi,%rdx,4)
	vmovups	%ymm8, 6560(%rsi,%rdx,4)
	vmovups	%ymm8, 6592(%rsi,%rdx,4)
	vmovups	%ymm8, 6624(%rsi,%rdx,4)
	vmovups	%ymm8, 6656(%rsi,%rdx,4)
	vmovups	%ymm8, 6688(%rsi,%rdx,4)
	vmovups	%ymm8, 12960(%rsi,%rdx,4)
	vmovups	%ymm8, 12928(%rsi,%rdx,4)
	vmovups	%ymm8, 12896(%rsi,%rdx,4)
	vmovups	%ymm8, 12864(%rsi,%rdx,4)
	vmovups	%ymm8, 12832(%rsi,%rdx,4)
	vmovups	%ymm8, 12800(%rsi,%rdx,4)
	vmovups	%ymm8, 12768(%rsi,%rdx,4)
	vmovups	%ymm8, 12736(%rsi,%rdx,4)
	vmovups	%ymm8, 12704(%rsi,%rdx,4)
	vmovups	%ymm8, 12672(%rsi,%rdx,4)
	vmovups	%ymm8, 12640(%rsi,%rdx,4)
	vmovups	%ymm8, 12608(%rsi,%rdx,4)
	vmovups	%ymm8, 12576(%rsi,%rdx,4)
	vmovups	%ymm8, 12544(%rsi,%rdx,4)
	vmovups	%ymm8, 19232(%rsi,%rdx,4)
	vmovups	%ymm8, 19200(%rsi,%rdx,4)
	vmovups	%ymm8, 19168(%rsi,%rdx,4)
	vmovups	%ymm8, 19136(%rsi,%rdx,4)
	vmovups	%ymm8, 19104(%rsi,%rdx,4)
	vmovups	%ymm8, 19072(%rsi,%rdx,4)
	vmovups	%ymm8, 19040(%rsi,%rdx,4)
	vmovups	%ymm8, 19008(%rsi,%rdx,4)
	vmovups	%ymm8, 18976(%rsi,%rdx,4)
	vmovups	%ymm8, 18944(%rsi,%rdx,4)
	vmovups	%ymm8, 18912(%rsi,%rdx,4)
	vmovups	%ymm8, 18880(%rsi,%rdx,4)
	vmovups	%ymm8, 18848(%rsi,%rdx,4)
	vmovups	%ymm8, 18816(%rsi,%rdx,4)
	vmovups	%ymm8, 25504(%rsi,%rdx,4)
	vmovups	%ymm8, 25472(%rsi,%rdx,4)
	vmovups	%ymm8, 25440(%rsi,%rdx,4)
	vmovups	%ymm8, 25408(%rsi,%rdx,4)
	vmovups	%ymm8, 25376(%rsi,%rdx,4)
	vmovups	%ymm8, 25344(%rsi,%rdx,4)
	vmovups	%ymm8, 25312(%rsi,%rdx,4)
	vmovups	%ymm8, 25280(%rsi,%rdx,4)
	vmovups	%ymm8, 25248(%rsi,%rdx,4)
	vmovups	%ymm8, 25216(%rsi,%rdx,4)
	vmovups	%ymm8, 25184(%rsi,%rdx,4)
	vmovups	%ymm8, 25152(%rsi,%rdx,4)
	vmovups	%ymm8, 25120(%rsi,%rdx,4)
	vmovups	%ymm8, 25088(%rsi,%rdx,4)
	vmovups	%ymm8, 31776(%rsi,%rdx,4)
	vmovups	%ymm8, 31744(%rsi,%rdx,4)
	vmovups	%ymm8, 31712(%rsi,%rdx,4)
	vmovups	%ymm8, 31680(%rsi,%rdx,4)
	vmovups	%ymm8, 31648(%rsi,%rdx,4)
	vmovups	%ymm8, 31616(%rsi,%rdx,4)
	vmovups	%ymm8, 31584(%rsi,%rdx,4)
	vmovups	%ymm8, 31552(%rsi,%rdx,4)
	vmovups	%ymm8, 31520(%rsi,%rdx,4)
	vmovups	%ymm8, 31488(%rsi,%rdx,4)
	vmovups	%ymm8, 31456(%rsi,%rdx,4)
	vmovups	%ymm8, 31424(%rsi,%rdx,4)
	vmovups	%ymm8, 31392(%rsi,%rdx,4)
	vmovups	%ymm8, 31360(%rsi,%rdx,4)
	vmovups	%ymm8, 38048(%rsi,%rdx,4)
	vmovups	%ymm8, 38016(%rsi,%rdx,4)
	vmovups	%ymm8, 37984(%rsi,%rdx,4)
	vmovups	%ymm8, 37952(%rsi,%rdx,4)
	vmovups	%ymm8, 37920(%rsi,%rdx,4)
	vmovups	%ymm8, 37888(%rsi,%rdx,4)
	vmovups	%ymm8, 37856(%rsi,%rdx,4)
	vmovups	%ymm8, 37824(%rsi,%rdx,4)
	vmovups	%ymm8, 37792(%rsi,%rdx,4)
	vmovups	%ymm8, 37760(%rsi,%rdx,4)
	vmovups	%ymm8, 37728(%rsi,%rdx,4)
	vmovups	%ymm8, 37696(%rsi,%rdx,4)
	vmovups	%ymm8, 37664(%rsi,%rdx,4)
	vmovups	%ymm8, 37632(%rsi,%rdx,4)
	vmovups	%ymm8, 44320(%rsi,%rdx,4)
	vmovups	%ymm8, 44288(%rsi,%rdx,4)
	vmovups	%ymm8, 44256(%rsi,%rdx,4)
	vmovups	%ymm8, 44224(%rsi,%rdx,4)
	vmovups	%ymm8, 44192(%rsi,%rdx,4)
	vmovups	%ymm8, 44160(%rsi,%rdx,4)
	vmovups	%ymm8, 44128(%rsi,%rdx,4)
	vmovups	%ymm8, 44096(%rsi,%rdx,4)
	vmovups	%ymm8, 44064(%rsi,%rdx,4)
	vmovups	%ymm8, 44032(%rsi,%rdx,4)
	vmovups	%ymm8, 44000(%rsi,%rdx,4)
	vmovups	%ymm8, 43968(%rsi,%rdx,4)
	vmovups	%ymm8, 43936(%rsi,%rdx,4)
	vmovups	%ymm8, 43904(%rsi,%rdx,4)
	vmovups	%ymm8, 50592(%rsi,%rdx,4)
	vmovups	%ymm8, 50560(%rsi,%rdx,4)
	vmovups	%ymm8, 50528(%rsi,%rdx,4)
	vmovups	%ymm8, 50496(%rsi,%rdx,4)
	vmovups	%ymm8, 50464(%rsi,%rdx,4)
	vmovups	%ymm8, 50432(%rsi,%rdx,4)
	vmovups	%ymm8, 50400(%rsi,%rdx,4)
	vmovups	%ymm8, 50368(%rsi,%rdx,4)
	vmovups	%ymm8, 50336(%rsi,%rdx,4)
	vmovups	%ymm8, 50304(%rsi,%rdx,4)
	vmovups	%ymm8, 50272(%rsi,%rdx,4)
	vmovups	%ymm8, 50240(%rsi,%rdx,4)
	vmovups	%ymm8, 50208(%rsi,%rdx,4)
	vmovups	%ymm8, 50176(%rsi,%rdx,4)
	vmovups	%ymm8, 56864(%rsi,%rdx,4)
	vmovups	%ymm8, 56832(%rsi,%rdx,4)
	vmovups	%ymm8, 56800(%rsi,%rdx,4)
	vmovups	%ymm8, 56768(%rsi,%rdx,4)
	vmovups	%ymm8, 56736(%rsi,%rdx,4)
	vmovups	%ymm8, 56704(%rsi,%rdx,4)
	vmovups	%ymm8, 56672(%rsi,%rdx,4)
	vmovups	%ymm8, 56640(%rsi,%rdx,4)
	vmovups	%ymm8, 56608(%rsi,%rdx,4)
	vmovups	%ymm8, 56576(%rsi,%rdx,4)
	vmovups	%ymm8, 56544(%rsi,%rdx,4)
	vmovups	%ymm8, 56512(%rsi,%rdx,4)
	vmovups	%ymm8, 56480(%rsi,%rdx,4)
	vmovups	%ymm8, 56448(%rsi,%rdx,4)
	vmovups	%ymm8, 63136(%rsi,%rdx,4)
	vmovups	%ymm8, 63104(%rsi,%rdx,4)
	vmovups	%ymm8, 63072(%rsi,%rdx,4)
	vmovups	%ymm8, 63040(%rsi,%rdx,4)
	vmovups	%ymm8, 63008(%rsi,%rdx,4)
	vmovups	%ymm8, 62976(%rsi,%rdx,4)
	vmovups	%ymm8, 62944(%rsi,%rdx,4)
	vmovups	%ymm8, 62912(%rsi,%rdx,4)
	vmovups	%ymm8, 62880(%rsi,%rdx,4)
	vmovups	%ymm8, 62848(%rsi,%rdx,4)
	vmovups	%ymm8, 62816(%rsi,%rdx,4)
	vmovups	%ymm8, 62784(%rsi,%rdx,4)
	vmovups	%ymm8, 62752(%rsi,%rdx,4)
	vmovups	%ymm8, 62720(%rsi,%rdx,4)
	vmovups	%ymm8, 69408(%rsi,%rdx,4)
	vmovups	%ymm8, 69376(%rsi,%rdx,4)
	vmovups	%ymm8, 69344(%rsi,%rdx,4)
	vmovups	%ymm8, 69312(%rsi,%rdx,4)
	vmovups	%ymm8, 69280(%rsi,%rdx,4)
	vmovups	%ymm8, 69248(%rsi,%rdx,4)
	vmovups	%ymm8, 69216(%rsi,%rdx,4)
	vmovups	%ymm8, 69184(%rsi,%rdx,4)
	vmovups	%ymm8, 69152(%rsi,%rdx,4)
	vmovups	%ymm8, 69120(%rsi,%rdx,4)
	vmovups	%ymm8, 69088(%rsi,%rdx,4)
	vmovups	%ymm8, 69056(%rsi,%rdx,4)
	vmovups	%ymm8, 69024(%rsi,%rdx,4)
	vmovups	%ymm8, 68992(%rsi,%rdx,4)
	vmovups	%ymm8, 75680(%rsi,%rdx,4)
	vmovups	%ymm8, 75648(%rsi,%rdx,4)
	vmovups	%ymm8, 75616(%rsi,%rdx,4)
	vmovups	%ymm8, 75584(%rsi,%rdx,4)
	vmovups	%ymm8, 75552(%rsi,%rdx,4)
	vmovups	%ymm8, 75520(%rsi,%rdx,4)
	vmovups	%ymm8, 75488(%rsi,%rdx,4)
	vmovups	%ymm8, 75456(%rsi,%rdx,4)
	vmovups	%ymm8, 75424(%rsi,%rdx,4)
	vmovups	%ymm8, 75392(%rsi,%rdx,4)
	vmovups	%ymm8, 75360(%rsi,%rdx,4)
	vmovups	%ymm8, 75328(%rsi,%rdx,4)
	vmovups	%ymm8, 75296(%rsi,%rdx,4)
	vmovups	%ymm8, 75264(%rsi,%rdx,4)
	vmovups	%ymm8, 81952(%rsi,%rdx,4)
	vmovups	%ymm8, 81920(%rsi,%rdx,4)
	vmovups	%ymm8, 81888(%rsi,%rdx,4)
	vmovups	%ymm8, 81856(%rsi,%rdx,4)
	vmovups	%ymm8, 81824(%rsi,%rdx,4)
	vmovups	%ymm8, 81792(%rsi,%rdx,4)
	vmovups	%ymm8, 81760(%rsi,%rdx,4)
	vmovups	%ymm8, 81728(%rsi,%rdx,4)
	vmovups	%ymm8, 81696(%rsi,%rdx,4)
	vmovups	%ymm8, 81664(%rsi,%rdx,4)
	vmovups	%ymm8, 81632(%rsi,%rdx,4)
	vmovups	%ymm8, 81600(%rsi,%rdx,4)
	vmovups	%ymm8, 81568(%rsi,%rdx,4)
	vmovups	%ymm8, 81536(%rsi,%rdx,4)
	vmovups	%ymm8, 88224(%rsi,%rdx,4)
	vmovups	%ymm8, 88192(%rsi,%rdx,4)
	vmovups	%ymm8, 88160(%rsi,%rdx,4)
	vmovups	%ymm8, 88128(%rsi,%rdx,4)
	vmovups	%ymm8, 88096(%rsi,%rdx,4)
	vmovups	%ymm8, 88064(%rsi,%rdx,4)
	vmovups	%ymm8, 88032(%rsi,%rdx,4)
	vmovups	%ymm8, 88000(%rsi,%rdx,4)
	vmovups	%ymm8, 87968(%rsi,%rdx,4)
	vmovups	%ymm8, 87936(%rsi,%rdx,4)
	vmovups	%ymm8, 87904(%rsi,%rdx,4)
	vmovups	%ymm8, 87872(%rsi,%rdx,4)
	vmovups	%ymm8, 87840(%rsi,%rdx,4)
	vmovups	%ymm8, 87808(%rsi,%rdx,4)
	vmovups	%ymm8, 94496(%rsi,%rdx,4)
	vmovups	%ymm8, 94464(%rsi,%rdx,4)
	vmovups	%ymm8, 94432(%rsi,%rdx,4)
	vmovups	%ymm8, 94400(%rsi,%rdx,4)
	vmovups	%ymm8, 94368(%rsi,%rdx,4)
	vmovups	%ymm8, 94336(%rsi,%rdx,4)
	vmovups	%ymm8, 94304(%rsi,%rdx,4)
	vmovups	%ymm8, 94272(%rsi,%rdx,4)
	vmovups	%ymm8, 94240(%rsi,%rdx,4)
	vmovups	%ymm8, 94208(%rsi,%rdx,4)
	vmovups	%ymm8, 94176(%rsi,%rdx,4)
	vmovups	%ymm8, 94144(%rsi,%rdx,4)
	vmovups	%ymm8, 94112(%rsi,%rdx,4)
	vmovups	%ymm8, 94080(%rsi,%rdx,4)
	vmovups	%ymm8, 100768(%rsi,%rdx,4)
	vmovups	%ymm8, 100736(%rsi,%rdx,4)
	vmovups	%ymm8, 100704(%rsi,%rdx,4)
	vmovups	%ymm8, 100672(%rsi,%rdx,4)
	vmovups	%ymm8, 100640(%rsi,%rdx,4)
	vmovups	%ymm8, 100608(%rsi,%rdx,4)
	vmovups	%ymm8, 100576(%rsi,%rdx,4)
	vmovups	%ymm8, 100544(%rsi,%rdx,4)
	vmovups	%ymm8, 100512(%rsi,%rdx,4)
	vmovups	%ymm8, 100480(%rsi,%rdx,4)
	vmovups	%ymm8, 100448(%rsi,%rdx,4)
	vmovups	%ymm8, 100416(%rsi,%rdx,4)
	vmovups	%ymm8, 100384(%rsi,%rdx,4)
	vmovups	%ymm8, 100352(%rsi,%rdx,4)
	vmovups	%ymm8, 107040(%rsi,%rdx,4)
	vmovups	%ymm8, 107008(%rsi,%rdx,4)
	vmovups	%ymm8, 106976(%rsi,%rdx,4)
	vmovups	%ymm8, 106944(%rsi,%rdx,4)
	vmovups	%ymm8, 106912(%rsi,%rdx,4)
	vmovups	%ymm8, 106880(%rsi,%rdx,4)
	vmovups	%ymm8, 106848(%rsi,%rdx,4)
	vmovups	%ymm8, 106816(%rsi,%rdx,4)
	vmovups	%ymm8, 106784(%rsi,%rdx,4)
	vmovups	%ymm8, 106752(%rsi,%rdx,4)
	vmovups	%ymm8, 106720(%rsi,%rdx,4)
	vmovups	%ymm8, 106688(%rsi,%rdx,4)
	vmovups	%ymm8, 106656(%rsi,%rdx,4)
	vmovups	%ymm8, 106624(%rsi,%rdx,4)
	vmovups	%ymm8, 113312(%rsi,%rdx,4)
	vmovups	%ymm8, 113280(%rsi,%rdx,4)
	vmovups	%ymm8, 113248(%rsi,%rdx,4)
	vmovups	%ymm8, 113216(%rsi,%rdx,4)
	vmovups	%ymm8, 113184(%rsi,%rdx,4)
	vmovups	%ymm8, 113152(%rsi,%rdx,4)
	vmovups	%ymm8, 113120(%rsi,%rdx,4)
	vmovups	%ymm8, 113088(%rsi,%rdx,4)
	vmovups	%ymm8, 113056(%rsi,%rdx,4)
	vmovups	%ymm8, 113024(%rsi,%rdx,4)
	vmovups	%ymm8, 112992(%rsi,%rdx,4)
	vmovups	%ymm8, 112960(%rsi,%rdx,4)
	vmovups	%ymm8, 112928(%rsi,%rdx,4)
	vmovups	%ymm8, 112896(%rsi,%rdx,4)
	vmovups	%ymm8, 119584(%rsi,%rdx,4)
	vmovups	%ymm8, 119552(%rsi,%rdx,4)
	vmovups	%ymm8, 119520(%rsi,%rdx,4)
	vmovups	%ymm8, 119488(%rsi,%rdx,4)
	vmovups	%ymm8, 119456(%rsi,%rdx,4)
	vmovups	%ymm8, 119424(%rsi,%rdx,4)
	vmovups	%ymm8, 119392(%rsi,%rdx,4)
	vmovups	%ymm8, 119360(%rsi,%rdx,4)
	vmovups	%ymm8, 119328(%rsi,%rdx,4)
	vmovups	%ymm8, 119296(%rsi,%rdx,4)
	vmovups	%ymm8, 119264(%rsi,%rdx,4)
	vmovups	%ymm8, 119232(%rsi,%rdx,4)
	vmovups	%ymm8, 119200(%rsi,%rdx,4)
	vmovups	%ymm8, 119168(%rsi,%rdx,4)
	vmovups	%ymm8, 125856(%rsi,%rdx,4)
	vmovups	%ymm8, 125824(%rsi,%rdx,4)
	vmovups	%ymm8, 125792(%rsi,%rdx,4)
	vmovups	%ymm8, 125760(%rsi,%rdx,4)
	vmovups	%ymm8, 125728(%rsi,%rdx,4)
	vmovups	%ymm8, 125696(%rsi,%rdx,4)
	vmovups	%ymm8, 125664(%rsi,%rdx,4)
	vmovups	%ymm8, 125632(%rsi,%rdx,4)
	vmovups	%ymm8, 125600(%rsi,%rdx,4)
	vmovups	%ymm8, 125568(%rsi,%rdx,4)
	vmovups	%ymm8, 125536(%rsi,%rdx,4)
	vmovups	%ymm8, 125504(%rsi,%rdx,4)
	vmovups	%ymm8, 125472(%rsi,%rdx,4)
	vmovups	%ymm8, 125440(%rsi,%rdx,4)
	vmovups	%ymm8, 132128(%rsi,%rdx,4)
	vmovups	%ymm8, 132096(%rsi,%rdx,4)
	vmovups	%ymm8, 132064(%rsi,%rdx,4)
	vmovups	%ymm8, 132032(%rsi,%rdx,4)
	vmovups	%ymm8, 132000(%rsi,%rdx,4)
	vmovups	%ymm8, 131968(%rsi,%rdx,4)
	vmovups	%ymm8, 131936(%rsi,%rdx,4)
	vmovups	%ymm8, 131904(%rsi,%rdx,4)
	vmovups	%ymm8, 131872(%rsi,%rdx,4)
	vmovups	%ymm8, 131840(%rsi,%rdx,4)
	vmovups	%ymm8, 131808(%rsi,%rdx,4)
	vmovups	%ymm8, 131776(%rsi,%rdx,4)
	vmovups	%ymm8, 131744(%rsi,%rdx,4)
	vmovups	%ymm8, 131712(%rsi,%rdx,4)
	vmovups	%ymm8, 138400(%rsi,%rdx,4)
	vmovups	%ymm8, 138368(%rsi,%rdx,4)
	vmovups	%ymm8, 138336(%rsi,%rdx,4)
	vmovups	%ymm8, 138304(%rsi,%rdx,4)
	vmovups	%ymm8, 138272(%rsi,%rdx,4)
	vmovups	%ymm8, 138240(%rsi,%rdx,4)
	vmovups	%ymm8, 138208(%rsi,%rdx,4)
	vmovups	%ymm8, 138176(%rsi,%rdx,4)
	vmovups	%ymm8, 138144(%rsi,%rdx,4)
	vmovups	%ymm8, 138112(%rsi,%rdx,4)
	vmovups	%ymm8, 138080(%rsi,%rdx,4)
	vmovups	%ymm8, 138048(%rsi,%rdx,4)
	vmovups	%ymm8, 138016(%rsi,%rdx,4)
	vmovups	%ymm8, 137984(%rsi,%rdx,4)
	vmovups	%ymm8, 144672(%rsi,%rdx,4)
	vmovups	%ymm8, 144640(%rsi,%rdx,4)
	vmovups	%ymm8, 144608(%rsi,%rdx,4)
	vmovups	%ymm8, 144576(%rsi,%rdx,4)
	vmovups	%ymm8, 144544(%rsi,%rdx,4)
	vmovups	%ymm8, 144512(%rsi,%rdx,4)
	vmovups	%ymm8, 144480(%rsi,%rdx,4)
	vmovups	%ymm8, 144448(%rsi,%rdx,4)
	vmovups	%ymm8, 144416(%rsi,%rdx,4)
	vmovups	%ymm8, 144384(%rsi,%rdx,4)
	vmovups	%ymm8, 144352(%rsi,%rdx,4)
	vmovups	%ymm8, 144320(%rsi,%rdx,4)
	vmovups	%ymm8, 144288(%rsi,%rdx,4)
	vmovups	%ymm8, 144256(%rsi,%rdx,4)
	vmovups	%ymm8, 150944(%rsi,%rdx,4)
	vmovups	%ymm8, 150912(%rsi,%rdx,4)
	vmovups	%ymm8, 150880(%rsi,%rdx,4)
	vmovups	%ymm8, 150848(%rsi,%rdx,4)
	vmovups	%ymm8, 150816(%rsi,%rdx,4)
	vmovups	%ymm8, 150784(%rsi,%rdx,4)
	vmovups	%ymm8, 150752(%rsi,%rdx,4)
	vmovups	%ymm8, 150720(%rsi,%rdx,4)
	vmovups	%ymm8, 150688(%rsi,%rdx,4)
	vmovups	%ymm8, 150656(%rsi,%rdx,4)
	vmovups	%ymm8, 150624(%rsi,%rdx,4)
	vmovups	%ymm8, 150592(%rsi,%rdx,4)
	vmovups	%ymm8, 150560(%rsi,%rdx,4)
	vmovups	%ymm8, 150528(%rsi,%rdx,4)
	vmovups	%ymm8, 157216(%rsi,%rdx,4)
	vmovups	%ymm8, 157184(%rsi,%rdx,4)
	vmovups	%ymm8, 157152(%rsi,%rdx,4)
	vmovups	%ymm8, 157120(%rsi,%rdx,4)
	vmovups	%ymm8, 157088(%rsi,%rdx,4)
	vmovups	%ymm8, 157056(%rsi,%rdx,4)
	vmovups	%ymm8, 157024(%rsi,%rdx,4)
	vmovups	%ymm8, 156992(%rsi,%rdx,4)
	vmovups	%ymm8, 156960(%rsi,%rdx,4)
	vmovups	%ymm8, 156928(%rsi,%rdx,4)
	vmovups	%ymm8, 156896(%rsi,%rdx,4)
	vmovups	%ymm8, 156864(%rsi,%rdx,4)
	vmovups	%ymm8, 156832(%rsi,%rdx,4)
	vmovups	%ymm8, 156800(%rsi,%rdx,4)
	vmovups	%ymm8, 163488(%rsi,%rdx,4)
	vmovups	%ymm8, 163456(%rsi,%rdx,4)
	vmovups	%ymm8, 163424(%rsi,%rdx,4)
	vmovups	%ymm8, 163392(%rsi,%rdx,4)
	vmovups	%ymm8, 163360(%rsi,%rdx,4)
	vmovups	%ymm8, 163328(%rsi,%rdx,4)
	vmovups	%ymm8, 163296(%rsi,%rdx,4)
	vmovups	%ymm8, 163264(%rsi,%rdx,4)
	vmovups	%ymm8, 163232(%rsi,%rdx,4)
	vmovups	%ymm8, 163200(%rsi,%rdx,4)
	vmovups	%ymm8, 163168(%rsi,%rdx,4)
	vmovups	%ymm8, 163136(%rsi,%rdx,4)
	vmovups	%ymm8, 163104(%rsi,%rdx,4)
	vmovups	%ymm8, 163072(%rsi,%rdx,4)
	vmovups	%ymm8, 169760(%rsi,%rdx,4)
	vmovups	%ymm8, 169728(%rsi,%rdx,4)
	vmovups	%ymm8, 169696(%rsi,%rdx,4)
	vmovups	%ymm8, 169664(%rsi,%rdx,4)
	vmovups	%ymm8, 169632(%rsi,%rdx,4)
	vmovups	%ymm8, 169600(%rsi,%rdx,4)
	vmovups	%ymm8, 169568(%rsi,%rdx,4)
	vmovups	%ymm8, 169536(%rsi,%rdx,4)
	vmovups	%ymm8, 169504(%rsi,%rdx,4)
	vmovups	%ymm8, 169472(%rsi,%rdx,4)
	vmovups	%ymm8, 169440(%rsi,%rdx,4)
	vmovups	%ymm8, 169408(%rsi,%rdx,4)
	vmovups	%ymm8, 169376(%rsi,%rdx,4)
	vmovups	%ymm8, 169344(%rsi,%rdx,4)
	vmovups	%ymm8, 176032(%rsi,%rdx,4)
	vmovups	%ymm8, 176000(%rsi,%rdx,4)
	vmovups	%ymm8, 175968(%rsi,%rdx,4)
	vmovups	%ymm8, 175936(%rsi,%rdx,4)
	vmovups	%ymm8, 175904(%rsi,%rdx,4)
	vmovups	%ymm8, 175872(%rsi,%rdx,4)
	vmovups	%ymm8, 175840(%rsi,%rdx,4)
	vmovups	%ymm8, 175808(%rsi,%rdx,4)
	vmovups	%ymm8, 175776(%rsi,%rdx,4)
	vmovups	%ymm8, 175744(%rsi,%rdx,4)
	vmovups	%ymm8, 175712(%rsi,%rdx,4)
	vmovups	%ymm8, 175680(%rsi,%rdx,4)
	vmovups	%ymm8, 175648(%rsi,%rdx,4)
	vmovups	%ymm8, 175616(%rsi,%rdx,4)
	vmovups	%ymm8, 182304(%rsi,%rdx,4)
	vmovups	%ymm8, 182272(%rsi,%rdx,4)
	vmovups	%ymm8, 182240(%rsi,%rdx,4)
	vmovups	%ymm8, 182208(%rsi,%rdx,4)
	vmovups	%ymm8, 182176(%rsi,%rdx,4)
	vmovups	%ymm8, 182144(%rsi,%rdx,4)
	vmovups	%ymm8, 182112(%rsi,%rdx,4)
	vmovups	%ymm8, 182080(%rsi,%rdx,4)
	vmovups	%ymm8, 182048(%rsi,%rdx,4)
	vmovups	%ymm8, 182016(%rsi,%rdx,4)
	vmovups	%ymm8, 181984(%rsi,%rdx,4)
	vmovups	%ymm8, 181952(%rsi,%rdx,4)
	vmovups	%ymm8, 181920(%rsi,%rdx,4)
	vmovups	%ymm8, 181888(%rsi,%rdx,4)
	vmovups	%ymm8, 188576(%rsi,%rdx,4)
	vmovups	%ymm8, 188544(%rsi,%rdx,4)
	vmovups	%ymm8, 188512(%rsi,%rdx,4)
	vmovups	%ymm8, 188480(%rsi,%rdx,4)
	vmovups	%ymm8, 188448(%rsi,%rdx,4)
	vmovups	%ymm8, 188416(%rsi,%rdx,4)
	vmovups	%ymm8, 188384(%rsi,%rdx,4)
	vmovups	%ymm8, 188352(%rsi,%rdx,4)
	vmovups	%ymm8, 188320(%rsi,%rdx,4)
	vmovups	%ymm8, 188288(%rsi,%rdx,4)
	vmovups	%ymm8, 188256(%rsi,%rdx,4)
	vmovups	%ymm8, 188224(%rsi,%rdx,4)
	vmovups	%ymm8, 188192(%rsi,%rdx,4)
	vmovups	%ymm8, 188160(%rsi,%rdx,4)
	vmovups	%ymm8, 194848(%rsi,%rdx,4)
	vmovups	%ymm8, 194816(%rsi,%rdx,4)
	vmovups	%ymm8, 194784(%rsi,%rdx,4)
	vmovups	%ymm8, 194752(%rsi,%rdx,4)
	vmovups	%ymm8, 194720(%rsi,%rdx,4)
	vmovups	%ymm8, 194688(%rsi,%rdx,4)
	vmovups	%ymm8, 194656(%rsi,%rdx,4)
	vmovups	%ymm8, 194624(%rsi,%rdx,4)
	vmovups	%ymm8, 194592(%rsi,%rdx,4)
	vmovups	%ymm8, 194560(%rsi,%rdx,4)
	vmovups	%ymm8, 194528(%rsi,%rdx,4)
	vmovups	%ymm8, 194496(%rsi,%rdx,4)
	vmovups	%ymm8, 194464(%rsi,%rdx,4)
	vmovups	%ymm8, 194432(%rsi,%rdx,4)
	movq	104(%rsp), %rdi
	leal	(%rdi,%r9,2), %r8d
	movq	112(%rsp), %rdx
	leal	(%rdx,%r9,2), %edx
	leal	2(%rdi,%r9,2), %esi
	movq	%r9, 64(%rsp)
	leal	3(%rdi,%r9,2), %edi
	movq	80(%rsp), %r14
	movq	%r11, 72(%rsp)
	xorl	%r10d, %r10d
	.p2align	4
.LBB27_7:
	movq	%r10, 160(%rsp)
	movl	$924, %r9d
	movq	%r11, %r10
	jmp	.LBB27_10
	.p2align	4
.LBB27_8:
	vmovaps	448(%r12,%rbx), %ymm0
	vmovups	%ymm0, -224(%rax,%r9)
	vmovaps	480(%r12,%rbx), %ymm0
	vmovups	%ymm0, -192(%rax,%r9)
	vmovaps	512(%r12,%rbx), %ymm0
	vmovups	%ymm0, -160(%rax,%r9)
	vmovaps	544(%r12,%rbx), %ymm0
	vmovups	%ymm0, -128(%rax,%r9)
	vmovaps	576(%r12,%rbx), %ymm0
	vmovups	%ymm0, -96(%rax,%r9)
	vmovaps	608(%r12,%rbx), %ymm0
	vmovups	%ymm0, -64(%rax,%r9)
	vmovaps	640(%r12,%rbx), %xmm0
	vmovups	%xmm0, -32(%rax,%r9)
	vmovss	656(%r12,%rbx), %xmm0
	vmovss	%xmm0, -16(%rax,%r9)
	vmovsd	660(%r12,%rbx), %xmm0
	vmovss	668(%r12,%rbx), %xmm1
.LBB27_9:
	vmovlps	%xmm0, -12(%rax,%r9)
	vmovss	%xmm1, -4(%rax,%r9)
	movl	$0, (%rax,%r9)
	addq	$928, %r9
	addq	%rbp, %r10
	cmpq	$8348, %r9
	je	.LBB27_21
.LBB27_10:
	movq	%r10, %rbx
	sarq	$30, %rbx
	movl	$0, -924(%rax,%r9)
	cmpl	$55, %r8d
	ja	.LBB27_12
	vmovaps	-224(%r12,%rbx), %ymm0
	vmovups	%ymm0, -920(%rax,%r9)
	vmovaps	-192(%r12,%rbx), %ymm0
	vmovups	%ymm0, -888(%rax,%r9)
	vmovaps	-160(%r12,%rbx), %ymm0
	vmovups	%ymm0, -856(%rax,%r9)
	vmovaps	-128(%r12,%rbx), %ymm0
	vmovups	%ymm0, -824(%rax,%r9)
	vmovaps	-96(%r12,%rbx), %ymm0
	vmovups	%ymm0, -792(%rax,%r9)
	vmovaps	-64(%r12,%rbx), %ymm0
	vmovups	%ymm0, -760(%rax,%r9)
	vmovaps	-32(%r12,%rbx), %xmm0
	vmovups	%xmm0, -728(%rax,%r9)
	vmovss	-16(%r12,%rbx), %xmm0
	vmovss	%xmm0, -712(%rax,%r9)
	vmovsd	-12(%r12,%rbx), %xmm0
	vmovss	-4(%r12,%rbx), %xmm1
	jmp	.LBB27_13
	.p2align	4
.LBB27_12:
	vmovups	%ymm8, -740(%rax,%r9)
	vmovups	%ymm8, -760(%rax,%r9)
	vmovups	%ymm8, -792(%rax,%r9)
	vmovups	%ymm8, -824(%rax,%r9)
	vmovups	%ymm8, -856(%rax,%r9)
	vmovups	%ymm8, -888(%rax,%r9)
	vmovups	%ymm8, -920(%rax,%r9)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
.LBB27_13:
	vmovlps	%xmm0, -708(%rax,%r9)
	vmovss	%xmm1, -700(%rax,%r9)
	movq	$0, -696(%rax,%r9)
	cmpl	$56, %edx
	jae	.LBB27_15
	vmovaps	(%r12,%rbx), %ymm0
	vmovups	%ymm0, -688(%rax,%r9)
	vmovaps	32(%r12,%rbx), %ymm0
	vmovups	%ymm0, -656(%rax,%r9)
	vmovaps	64(%r12,%rbx), %ymm0
	vmovups	%ymm0, -624(%rax,%r9)
	vmovaps	96(%r12,%rbx), %ymm0
	vmovups	%ymm0, -592(%rax,%r9)
	vmovaps	128(%r12,%rbx), %ymm0
	vmovups	%ymm0, -560(%rax,%r9)
	vmovaps	160(%r12,%rbx), %ymm0
	vmovups	%ymm0, -528(%rax,%r9)
	vmovaps	192(%r12,%rbx), %xmm0
	vmovups	%xmm0, -496(%rax,%r9)
	vmovss	208(%r12,%rbx), %xmm0
	vmovss	%xmm0, -480(%rax,%r9)
	vmovsd	212(%r12,%rbx), %xmm0
	vmovss	220(%r12,%rbx), %xmm1
	jmp	.LBB27_16
	.p2align	4
.LBB27_15:
	vmovups	%ymm8, -508(%rax,%r9)
	vmovups	%ymm8, -528(%rax,%r9)
	vmovups	%ymm8, -560(%rax,%r9)
	vmovups	%ymm8, -592(%rax,%r9)
	vmovups	%ymm8, -624(%rax,%r9)
	vmovups	%ymm8, -656(%rax,%r9)
	vmovups	%ymm8, -688(%rax,%r9)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
.LBB27_16:
	vmovlps	%xmm0, -476(%rax,%r9)
	vmovss	%xmm1, -468(%rax,%r9)
	movq	$0, -464(%rax,%r9)
	cmpl	$56, %esi
	jae	.LBB27_18
	vmovaps	224(%r12,%rbx), %ymm0
	vmovups	%ymm0, -456(%rax,%r9)
	vmovaps	256(%r12,%rbx), %ymm0
	vmovups	%ymm0, -424(%rax,%r9)
	vmovaps	288(%r12,%rbx), %ymm0
	vmovups	%ymm0, -392(%rax,%r9)
	vmovaps	320(%r12,%rbx), %ymm0
	vmovups	%ymm0, -360(%rax,%r9)
	vmovaps	352(%r12,%rbx), %ymm0
	vmovups	%ymm0, -328(%rax,%r9)
	vmovaps	384(%r12,%rbx), %ymm0
	vmovups	%ymm0, -296(%rax,%r9)
	vmovaps	416(%r12,%rbx), %xmm0
	vmovups	%xmm0, -264(%rax,%r9)
	vmovss	432(%r12,%rbx), %xmm0
	vmovss	%xmm0, -248(%rax,%r9)
	vmovsd	436(%r12,%rbx), %xmm0
	vmovss	444(%r12,%rbx), %xmm1
	jmp	.LBB27_19
	.p2align	4
.LBB27_18:
	vmovups	%ymm8, -276(%rax,%r9)
	vmovups	%ymm8, -296(%rax,%r9)
	vmovups	%ymm8, -328(%rax,%r9)
	vmovups	%ymm8, -360(%rax,%r9)
	vmovups	%ymm8, -392(%rax,%r9)
	vmovups	%ymm8, -424(%rax,%r9)
	vmovups	%ymm8, -456(%rax,%r9)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
.LBB27_19:
	vmovlps	%xmm0, -244(%rax,%r9)
	vmovss	%xmm1, -236(%rax,%r9)
	movq	$0, -232(%rax,%r9)
	cmpl	$56, %edi
	jb	.LBB27_8
	vmovups	%ymm8, -44(%rax,%r9)
	vmovups	%ymm8, -64(%rax,%r9)
	vmovups	%ymm8, -96(%rax,%r9)
	vmovups	%ymm8, -128(%rax,%r9)
	vmovups	%ymm8, -160(%rax,%r9)
	vmovups	%ymm8, -192(%rax,%r9)
	vmovups	%ymm8, -224(%rax,%r9)
	vxorps	%xmm0, %xmm0, %xmm0
	vxorps	%xmm1, %xmm1, %xmm1
	jmp	.LBB27_9
	.p2align	4
.LBB27_21:
	movq	%r14, 168(%rsp)
	movq	%r14, %r9
	xorl	%ebx, %ebx
	.p2align	4
.LBB27_22:
	imulq	$58, %rbx, %r15
	leaq	(%rax,%r15,4), %r14
	vmovups	(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2640(%rsp)
	vmovups	32(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2608(%rsp)
	vmovups	64(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2576(%rsp)
	vmovups	96(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2544(%rsp)
	vmovups	232(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2512(%rsp)
	vmovups	928(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2480(%rsp)
	vmovups	1160(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2448(%rsp)
	vmovups	1856(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2416(%rsp)
	vmovups	2088(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2384(%rsp)
	vmovups	2784(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2352(%rsp)
	vmovups	3016(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2320(%rsp)
	vmovups	3712(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2288(%rsp)
	vmovups	3944(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2256(%rsp)
	vmovups	4640(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2224(%rsp)
	vmovups	4872(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2192(%rsp)
	vmovups	5568(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2160(%rsp)
	vmovups	5800(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2128(%rsp)
	vmovups	6496(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2096(%rsp)
	vmovups	6728(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2064(%rsp)
	vmovups	264(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2032(%rsp)
	vmovups	960(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2000(%rsp)
	vmovups	1192(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1968(%rsp)
	vmovups	1888(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1936(%rsp)
	vmovups	2120(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1904(%rsp)
	vmovups	2816(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1872(%rsp)
	vmovups	3048(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1840(%rsp)
	vmovups	3744(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1808(%rsp)
	vmovups	3976(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1776(%rsp)
	vmovups	4672(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1744(%rsp)
	vmovups	4904(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1712(%rsp)
	vmovups	5600(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1680(%rsp)
	vmovups	5832(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1648(%rsp)
	movl	$252, %r13d
	movq	%rcx, %r10
	vmovups	6528(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1616(%rsp)
	vmovups	6760(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1584(%rsp)
	vmovups	296(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1552(%rsp)
	vmovups	992(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1520(%rsp)
	vmovups	1224(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1488(%rsp)
	vmovups	1920(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1456(%rsp)
	vmovups	2152(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1424(%rsp)
	vmovups	2848(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1392(%rsp)
	vmovups	3080(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1360(%rsp)
	vmovups	3776(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1328(%rsp)
	vmovups	4008(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1296(%rsp)
	vmovups	4704(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1264(%rsp)
	vmovups	4936(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1232(%rsp)
	vmovups	5632(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1200(%rsp)
	vmovups	5864(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1168(%rsp)
	vmovups	6560(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1136(%rsp)
	vmovups	6792(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1104(%rsp)
	vmovups	328(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1072(%rsp)
	vmovups	1024(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1040(%rsp)
	vmovups	1256(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1008(%rsp)
	vmovups	1952(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 976(%rsp)
	vmovups	2184(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 944(%rsp)
	vmovups	2880(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 912(%rsp)
	vmovups	3112(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 880(%rsp)
	vmovups	3808(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 848(%rsp)
	vmovups	4040(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 816(%rsp)
	vmovups	4736(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 784(%rsp)
	vmovups	4968(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 752(%rsp)
	vmovups	5664(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 720(%rsp)
	vmovups	5896(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 688(%rsp)
	vmovups	6592(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 656(%rsp)
	vmovups	6824(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 624(%rsp)
	vmovups	128(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 592(%rsp)
	vmovups	360(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 560(%rsp)
	vmovups	1056(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 528(%rsp)
	vmovups	1288(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 496(%rsp)
	vmovups	1984(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 464(%rsp)
	vmovups	2216(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 432(%rsp)
	vmovups	2912(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 400(%rsp)
	vmovups	3144(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 368(%rsp)
	vmovups	3840(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 336(%rsp)
	vmovups	4072(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	4768(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	5000(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	5696(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	5928(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 176(%rsp)
	vmovups	6624(%rax,%r15,4), %ymm14
	vmovups	6856(%rax,%r15,4), %ymm15
	vmovups	160(%rax,%r15,4), %ymm16
	vmovups	392(%rax,%r15,4), %ymm17
	vmovups	1088(%rax,%r15,4), %ymm18
	vmovups	1320(%rax,%r15,4), %ymm19
	vmovups	2016(%rax,%r15,4), %ymm20
	vmovups	2248(%rax,%r15,4), %ymm21
	vmovups	2944(%rax,%r15,4), %ymm22
	vmovups	3176(%rax,%r15,4), %ymm23
	vmovups	3872(%rax,%r15,4), %ymm24
	vmovups	4104(%rax,%r15,4), %ymm25
	vmovups	4800(%rax,%r15,4), %ymm26
	vmovups	5032(%rax,%r15,4), %ymm27
	vmovups	5728(%rax,%r15,4), %ymm28
	vmovups	5960(%rax,%r15,4), %ymm29
	vmovups	6656(%rax,%r15,4), %ymm30
	vmovups	6888(%rax,%r15,4), %ymm31
	vmovups	192(%rax,%r15,4), %ymm0
	vmovups	424(%rax,%r15,4), %ymm1
	vmovups	1120(%rax,%r15,4), %ymm2
	vmovups	1352(%rax,%r15,4), %ymm3
	.p2align	4
.LBB27_23:
	vbroadcastss	(%r9,%r13), %ymm4
	vbroadcastss	-36(%r9,%r13), %ymm5
	vbroadcastss	-72(%r9,%r13), %ymm7
	vbroadcastss	-108(%r9,%r13), %ymm8
	vbroadcastss	-144(%r9,%r13), %ymm9
	vbroadcastss	-180(%r9,%r13), %ymm10
	vbroadcastss	-216(%r9,%r13), %ymm11
	vbroadcastss	-252(%r9,%r13), %ymm6
	vmovups	-416(%r10), %ymm12
	vfmadd231ps	2640(%rsp), %ymm6, %ymm12
	vmovups	-192(%r10), %ymm13
	vfmadd231ps	2512(%rsp), %ymm6, %ymm13
	vfmadd231ps	2480(%rsp), %ymm11, %ymm12
	vfmadd231ps	2448(%rsp), %ymm11, %ymm13
	vfmadd231ps	2416(%rsp), %ymm10, %ymm12
	vfmadd231ps	2384(%rsp), %ymm10, %ymm13
	vfmadd231ps	2352(%rsp), %ymm9, %ymm12
	vfmadd231ps	2320(%rsp), %ymm9, %ymm13
	vfmadd231ps	2288(%rsp), %ymm8, %ymm12
	vfmadd231ps	2256(%rsp), %ymm8, %ymm13
	vfmadd231ps	2224(%rsp), %ymm7, %ymm12
	vfmadd231ps	2192(%rsp), %ymm7, %ymm13
	vfmadd231ps	2160(%rsp), %ymm5, %ymm12
	vfmadd231ps	2128(%rsp), %ymm5, %ymm13
	vfmadd231ps	2096(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -416(%r10)
	vfmadd231ps	2064(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -192(%r10)
	vmovups	-384(%r10), %ymm12
	vfmadd231ps	2608(%rsp), %ymm6, %ymm12
	vmovups	-160(%r10), %ymm13
	vfmadd231ps	2032(%rsp), %ymm6, %ymm13
	vfmadd231ps	2000(%rsp), %ymm11, %ymm12
	vfmadd231ps	1968(%rsp), %ymm11, %ymm13
	vfmadd231ps	1936(%rsp), %ymm10, %ymm12
	vfmadd231ps	1904(%rsp), %ymm10, %ymm13
	vfmadd231ps	1872(%rsp), %ymm9, %ymm12
	vfmadd231ps	1840(%rsp), %ymm9, %ymm13
	vfmadd231ps	1808(%rsp), %ymm8, %ymm12
	vfmadd231ps	1776(%rsp), %ymm8, %ymm13
	vfmadd231ps	1744(%rsp), %ymm7, %ymm12
	vfmadd231ps	1712(%rsp), %ymm7, %ymm13
	vfmadd231ps	1680(%rsp), %ymm5, %ymm12
	vfmadd231ps	1648(%rsp), %ymm5, %ymm13
	vfmadd231ps	1616(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -384(%r10)
	vfmadd231ps	1584(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -160(%r10)
	vmovups	-352(%r10), %ymm12
	vfmadd231ps	2576(%rsp), %ymm6, %ymm12
	vmovups	-128(%r10), %ymm13
	vfmadd231ps	1552(%rsp), %ymm6, %ymm13
	vfmadd231ps	1520(%rsp), %ymm11, %ymm12
	vfmadd231ps	1488(%rsp), %ymm11, %ymm13
	vfmadd231ps	1456(%rsp), %ymm10, %ymm12
	vfmadd231ps	1424(%rsp), %ymm10, %ymm13
	vfmadd231ps	1392(%rsp), %ymm9, %ymm12
	vfmadd231ps	1360(%rsp), %ymm9, %ymm13
	vfmadd231ps	1328(%rsp), %ymm8, %ymm12
	vfmadd231ps	1296(%rsp), %ymm8, %ymm13
	vfmadd231ps	1264(%rsp), %ymm7, %ymm12
	vfmadd231ps	1232(%rsp), %ymm7, %ymm13
	vfmadd231ps	1200(%rsp), %ymm5, %ymm12
	vfmadd231ps	1136(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -352(%r10)
	vfmadd231ps	1168(%rsp), %ymm5, %ymm13
	vfmadd231ps	1104(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -128(%r10)
	vmovups	-320(%r10), %ymm12
	vfmadd231ps	2544(%rsp), %ymm6, %ymm12
	vmovups	-96(%r10), %ymm13
	vfmadd231ps	1072(%rsp), %ymm6, %ymm13
	vfmadd231ps	1040(%rsp), %ymm11, %ymm12
	vfmadd231ps	1008(%rsp), %ymm11, %ymm13
	vfmadd231ps	976(%rsp), %ymm10, %ymm12
	vfmadd231ps	944(%rsp), %ymm10, %ymm13
	vfmadd231ps	912(%rsp), %ymm9, %ymm12
	vfmadd231ps	880(%rsp), %ymm9, %ymm13
	vfmadd231ps	848(%rsp), %ymm8, %ymm12
	vfmadd231ps	816(%rsp), %ymm8, %ymm13
	vfmadd231ps	784(%rsp), %ymm7, %ymm12
	vfmadd231ps	752(%rsp), %ymm7, %ymm13
	vfmadd231ps	720(%rsp), %ymm5, %ymm12
	vfmadd231ps	688(%rsp), %ymm5, %ymm13
	vfmadd231ps	656(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -320(%r10)
	vfmadd231ps	624(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -96(%r10)
	vmovups	-288(%r10), %ymm12
	vfmadd231ps	592(%rsp), %ymm6, %ymm12
	vmovups	-64(%r10), %ymm13
	vfmadd231ps	560(%rsp), %ymm6, %ymm13
	vfmadd231ps	528(%rsp), %ymm11, %ymm12
	vfmadd231ps	496(%rsp), %ymm11, %ymm13
	vfmadd231ps	464(%rsp), %ymm10, %ymm12
	vfmadd231ps	432(%rsp), %ymm10, %ymm13
	vfmadd231ps	400(%rsp), %ymm9, %ymm12
	vfmadd231ps	368(%rsp), %ymm9, %ymm13
	vfmadd231ps	336(%rsp), %ymm8, %ymm12
	vfmadd231ps	304(%rsp), %ymm8, %ymm13
	vfmadd231ps	272(%rsp), %ymm7, %ymm12
	vfmadd231ps	240(%rsp), %ymm7, %ymm13
	vfmadd231ps	208(%rsp), %ymm5, %ymm12
	vfmadd231ps	176(%rsp), %ymm5, %ymm13
	vfmadd231ps	%ymm4, %ymm14, %ymm12
	vmovups	%ymm12, -288(%r10)
	vfmadd231ps	%ymm4, %ymm15, %ymm13
	vmovups	%ymm13, -64(%r10)
	vmovups	-256(%r10), %ymm12
	vfmadd231ps	%ymm6, %ymm16, %ymm12
	vmovups	-32(%r10), %ymm13
	vfmadd231ps	%ymm11, %ymm18, %ymm12
	vfmadd231ps	%ymm10, %ymm20, %ymm12
	vfmadd231ps	%ymm9, %ymm22, %ymm12
	vfmadd231ps	%ymm8, %ymm24, %ymm12
	vfmadd231ps	%ymm7, %ymm26, %ymm12
	vfmadd231ps	%ymm5, %ymm28, %ymm12
	vfmadd231ps	%ymm4, %ymm30, %ymm12
	vmovups	%ymm12, -256(%r10)
	vfmadd231ps	%ymm6, %ymm17, %ymm13
	vfmadd231ps	%ymm11, %ymm19, %ymm13
	vfmadd231ps	%ymm10, %ymm21, %ymm13
	vfmadd231ps	%ymm9, %ymm23, %ymm13
	vfmadd231ps	%ymm8, %ymm25, %ymm13
	vfmadd231ps	%ymm7, %ymm27, %ymm13
	vfmadd231ps	%ymm5, %ymm29, %ymm13
	vfmadd231ps	%ymm4, %ymm31, %ymm13
	vmovups	%ymm13, -32(%r10)
	vmovups	-224(%r10), %ymm12
	vfmadd231ps	%ymm6, %ymm0, %ymm12
	vfmadd213ps	(%r10), %ymm1, %ymm6
	vfmadd231ps	%ymm11, %ymm2, %ymm12
	vfmadd231ps	%ymm11, %ymm3, %ymm6
	vfmadd231ps	2048(%r14), %ymm10, %ymm12
	vfmadd231ps	2280(%r14), %ymm10, %ymm6
	vfmadd231ps	2976(%r14), %ymm9, %ymm12
	vfmadd231ps	3208(%r14), %ymm9, %ymm6
	vfmadd231ps	3904(%r14), %ymm8, %ymm12
	vfmadd231ps	4136(%r14), %ymm8, %ymm6
	vfmadd231ps	4832(%r14), %ymm7, %ymm12
	vfmadd231ps	5064(%r14), %ymm7, %ymm6
	vfmadd231ps	5760(%r14), %ymm5, %ymm12
	vfmadd231ps	5992(%r14), %ymm5, %ymm6
	vfmadd231ps	6688(%r14), %ymm4, %ymm12
	vmovups	%ymm12, -224(%r10)
	vfmadd231ps	6920(%r14), %ymm4, %ymm6
	vmovups	%ymm6, (%r10)
	addq	$2304, %r13
	addq	$6272, %r10
	cmpq	$73980, %r13
	jne	.LBB27_23
	vmovups	4(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2640(%rsp)
	vmovups	36(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2608(%rsp)
	vmovups	68(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2576(%rsp)
	vmovups	100(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2544(%rsp)
	vmovups	236(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2512(%rsp)
	vmovups	932(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2480(%rsp)
	vmovups	1164(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2448(%rsp)
	vmovups	1860(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2416(%rsp)
	vmovups	2092(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2384(%rsp)
	vmovups	2788(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2352(%rsp)
	vmovups	3020(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2320(%rsp)
	vmovups	3716(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2288(%rsp)
	vmovups	3948(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2256(%rsp)
	vmovups	4644(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2224(%rsp)
	vmovups	4876(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2192(%rsp)
	vmovups	5572(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2160(%rsp)
	vmovups	5804(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2128(%rsp)
	vmovups	6500(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2096(%rsp)
	vmovups	6732(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2064(%rsp)
	vmovups	268(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2032(%rsp)
	vmovups	964(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2000(%rsp)
	vmovups	1196(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1968(%rsp)
	vmovups	1892(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1936(%rsp)
	vmovups	2124(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1904(%rsp)
	vmovups	2820(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1872(%rsp)
	vmovups	3052(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1840(%rsp)
	vmovups	3748(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1808(%rsp)
	vmovups	3980(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1776(%rsp)
	vmovups	4676(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1744(%rsp)
	vmovups	4908(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1712(%rsp)
	vmovups	5604(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1680(%rsp)
	vmovups	5836(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1648(%rsp)
	movl	$256, %r10d
	movq	%rcx, %r13
	vmovups	6532(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1616(%rsp)
	vmovups	6764(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1584(%rsp)
	vmovups	300(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1552(%rsp)
	vmovups	996(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1520(%rsp)
	vmovups	1228(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1488(%rsp)
	vmovups	1924(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1456(%rsp)
	vmovups	2156(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1424(%rsp)
	vmovups	2852(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1392(%rsp)
	vmovups	3084(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1360(%rsp)
	vmovups	3780(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1328(%rsp)
	vmovups	4012(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1296(%rsp)
	vmovups	4708(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1264(%rsp)
	vmovups	4940(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1232(%rsp)
	vmovups	5636(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1200(%rsp)
	vmovups	5868(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1168(%rsp)
	vmovups	6564(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1136(%rsp)
	vmovups	6796(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1104(%rsp)
	vmovups	332(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1072(%rsp)
	vmovups	1028(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1040(%rsp)
	vmovups	1260(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1008(%rsp)
	vmovups	1956(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 976(%rsp)
	vmovups	2188(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 944(%rsp)
	vmovups	2884(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 912(%rsp)
	vmovups	3116(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 880(%rsp)
	vmovups	3812(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 848(%rsp)
	vmovups	4044(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 816(%rsp)
	vmovups	4740(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 784(%rsp)
	vmovups	4972(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 752(%rsp)
	vmovups	5668(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 720(%rsp)
	vmovups	5900(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 688(%rsp)
	vmovups	6596(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 656(%rsp)
	vmovups	6828(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 624(%rsp)
	vmovups	132(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 592(%rsp)
	vmovups	364(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 560(%rsp)
	vmovups	1060(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 528(%rsp)
	vmovups	1292(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 496(%rsp)
	vmovups	1988(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 464(%rsp)
	vmovups	2220(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 432(%rsp)
	vmovups	2916(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 400(%rsp)
	vmovups	3148(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 368(%rsp)
	vmovups	3844(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 336(%rsp)
	vmovups	4076(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	4772(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	5004(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	5700(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	5932(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 176(%rsp)
	vmovups	6628(%rax,%r15,4), %ymm14
	vmovups	6860(%rax,%r15,4), %ymm15
	vmovups	164(%rax,%r15,4), %ymm16
	vmovups	396(%rax,%r15,4), %ymm17
	vmovups	1092(%rax,%r15,4), %ymm18
	vmovups	1324(%rax,%r15,4), %ymm19
	vmovups	2020(%rax,%r15,4), %ymm20
	vmovups	2252(%rax,%r15,4), %ymm21
	vmovups	2948(%rax,%r15,4), %ymm22
	vmovups	3180(%rax,%r15,4), %ymm23
	vmovups	3876(%rax,%r15,4), %ymm24
	vmovups	4108(%rax,%r15,4), %ymm25
	vmovups	4804(%rax,%r15,4), %ymm26
	vmovups	5036(%rax,%r15,4), %ymm27
	vmovups	5732(%rax,%r15,4), %ymm28
	vmovups	5964(%rax,%r15,4), %ymm29
	vmovups	6660(%rax,%r15,4), %ymm30
	vmovups	6892(%rax,%r15,4), %ymm31
	vmovups	196(%rax,%r15,4), %ymm0
	vmovups	428(%rax,%r15,4), %ymm1
	vmovups	1124(%rax,%r15,4), %ymm2
	vmovups	1356(%rax,%r15,4), %ymm3
	.p2align	4
.LBB27_25:
	vbroadcastss	(%r9,%r10), %ymm4
	vbroadcastss	-36(%r9,%r10), %ymm5
	vbroadcastss	-72(%r9,%r10), %ymm7
	vbroadcastss	-108(%r9,%r10), %ymm8
	vbroadcastss	-144(%r9,%r10), %ymm9
	vbroadcastss	-180(%r9,%r10), %ymm10
	vbroadcastss	-216(%r9,%r10), %ymm11
	vbroadcastss	-252(%r9,%r10), %ymm6
	vmovups	-416(%r13), %ymm12
	vfmadd231ps	2640(%rsp), %ymm6, %ymm12
	vmovups	-192(%r13), %ymm13
	vfmadd231ps	2512(%rsp), %ymm6, %ymm13
	vfmadd231ps	2480(%rsp), %ymm11, %ymm12
	vfmadd231ps	2448(%rsp), %ymm11, %ymm13
	vfmadd231ps	2416(%rsp), %ymm10, %ymm12
	vfmadd231ps	2384(%rsp), %ymm10, %ymm13
	vfmadd231ps	2352(%rsp), %ymm9, %ymm12
	vfmadd231ps	2320(%rsp), %ymm9, %ymm13
	vfmadd231ps	2288(%rsp), %ymm8, %ymm12
	vfmadd231ps	2256(%rsp), %ymm8, %ymm13
	vfmadd231ps	2224(%rsp), %ymm7, %ymm12
	vfmadd231ps	2192(%rsp), %ymm7, %ymm13
	vfmadd231ps	2160(%rsp), %ymm5, %ymm12
	vfmadd231ps	2128(%rsp), %ymm5, %ymm13
	vfmadd231ps	2096(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -416(%r13)
	vfmadd231ps	2064(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -192(%r13)
	vmovups	-384(%r13), %ymm12
	vfmadd231ps	2608(%rsp), %ymm6, %ymm12
	vmovups	-160(%r13), %ymm13
	vfmadd231ps	2032(%rsp), %ymm6, %ymm13
	vfmadd231ps	2000(%rsp), %ymm11, %ymm12
	vfmadd231ps	1968(%rsp), %ymm11, %ymm13
	vfmadd231ps	1936(%rsp), %ymm10, %ymm12
	vfmadd231ps	1904(%rsp), %ymm10, %ymm13
	vfmadd231ps	1872(%rsp), %ymm9, %ymm12
	vfmadd231ps	1840(%rsp), %ymm9, %ymm13
	vfmadd231ps	1808(%rsp), %ymm8, %ymm12
	vfmadd231ps	1776(%rsp), %ymm8, %ymm13
	vfmadd231ps	1744(%rsp), %ymm7, %ymm12
	vfmadd231ps	1712(%rsp), %ymm7, %ymm13
	vfmadd231ps	1680(%rsp), %ymm5, %ymm12
	vfmadd231ps	1648(%rsp), %ymm5, %ymm13
	vfmadd231ps	1616(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -384(%r13)
	vfmadd231ps	1584(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -160(%r13)
	vmovups	-352(%r13), %ymm12
	vfmadd231ps	2576(%rsp), %ymm6, %ymm12
	vmovups	-128(%r13), %ymm13
	vfmadd231ps	1552(%rsp), %ymm6, %ymm13
	vfmadd231ps	1520(%rsp), %ymm11, %ymm12
	vfmadd231ps	1488(%rsp), %ymm11, %ymm13
	vfmadd231ps	1456(%rsp), %ymm10, %ymm12
	vfmadd231ps	1424(%rsp), %ymm10, %ymm13
	vfmadd231ps	1392(%rsp), %ymm9, %ymm12
	vfmadd231ps	1360(%rsp), %ymm9, %ymm13
	vfmadd231ps	1328(%rsp), %ymm8, %ymm12
	vfmadd231ps	1296(%rsp), %ymm8, %ymm13
	vfmadd231ps	1264(%rsp), %ymm7, %ymm12
	vfmadd231ps	1232(%rsp), %ymm7, %ymm13
	vfmadd231ps	1200(%rsp), %ymm5, %ymm12
	vfmadd231ps	1136(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -352(%r13)
	vfmadd231ps	1168(%rsp), %ymm5, %ymm13
	vfmadd231ps	1104(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -128(%r13)
	vmovups	-320(%r13), %ymm12
	vfmadd231ps	2544(%rsp), %ymm6, %ymm12
	vmovups	-96(%r13), %ymm13
	vfmadd231ps	1072(%rsp), %ymm6, %ymm13
	vfmadd231ps	1040(%rsp), %ymm11, %ymm12
	vfmadd231ps	1008(%rsp), %ymm11, %ymm13
	vfmadd231ps	976(%rsp), %ymm10, %ymm12
	vfmadd231ps	944(%rsp), %ymm10, %ymm13
	vfmadd231ps	912(%rsp), %ymm9, %ymm12
	vfmadd231ps	880(%rsp), %ymm9, %ymm13
	vfmadd231ps	848(%rsp), %ymm8, %ymm12
	vfmadd231ps	816(%rsp), %ymm8, %ymm13
	vfmadd231ps	784(%rsp), %ymm7, %ymm12
	vfmadd231ps	752(%rsp), %ymm7, %ymm13
	vfmadd231ps	720(%rsp), %ymm5, %ymm12
	vfmadd231ps	688(%rsp), %ymm5, %ymm13
	vfmadd231ps	656(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -320(%r13)
	vfmadd231ps	624(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -96(%r13)
	vmovups	-288(%r13), %ymm12
	vfmadd231ps	592(%rsp), %ymm6, %ymm12
	vmovups	-64(%r13), %ymm13
	vfmadd231ps	560(%rsp), %ymm6, %ymm13
	vfmadd231ps	528(%rsp), %ymm11, %ymm12
	vfmadd231ps	496(%rsp), %ymm11, %ymm13
	vfmadd231ps	464(%rsp), %ymm10, %ymm12
	vfmadd231ps	432(%rsp), %ymm10, %ymm13
	vfmadd231ps	400(%rsp), %ymm9, %ymm12
	vfmadd231ps	368(%rsp), %ymm9, %ymm13
	vfmadd231ps	336(%rsp), %ymm8, %ymm12
	vfmadd231ps	304(%rsp), %ymm8, %ymm13
	vfmadd231ps	272(%rsp), %ymm7, %ymm12
	vfmadd231ps	240(%rsp), %ymm7, %ymm13
	vfmadd231ps	208(%rsp), %ymm5, %ymm12
	vfmadd231ps	176(%rsp), %ymm5, %ymm13
	vfmadd231ps	%ymm4, %ymm14, %ymm12
	vmovups	%ymm12, -288(%r13)
	vfmadd231ps	%ymm4, %ymm15, %ymm13
	vmovups	%ymm13, -64(%r13)
	vmovups	-256(%r13), %ymm12
	vfmadd231ps	%ymm6, %ymm16, %ymm12
	vmovups	-32(%r13), %ymm13
	vfmadd231ps	%ymm11, %ymm18, %ymm12
	vfmadd231ps	%ymm10, %ymm20, %ymm12
	vfmadd231ps	%ymm9, %ymm22, %ymm12
	vfmadd231ps	%ymm8, %ymm24, %ymm12
	vfmadd231ps	%ymm7, %ymm26, %ymm12
	vfmadd231ps	%ymm5, %ymm28, %ymm12
	vfmadd231ps	%ymm4, %ymm30, %ymm12
	vmovups	%ymm12, -256(%r13)
	vfmadd231ps	%ymm6, %ymm17, %ymm13
	vfmadd231ps	%ymm11, %ymm19, %ymm13
	vfmadd231ps	%ymm10, %ymm21, %ymm13
	vfmadd231ps	%ymm9, %ymm23, %ymm13
	vfmadd231ps	%ymm8, %ymm25, %ymm13
	vfmadd231ps	%ymm7, %ymm27, %ymm13
	vfmadd231ps	%ymm5, %ymm29, %ymm13
	vfmadd231ps	%ymm4, %ymm31, %ymm13
	vmovups	%ymm13, -32(%r13)
	vmovups	-224(%r13), %ymm12
	vfmadd231ps	%ymm6, %ymm0, %ymm12
	vfmadd213ps	(%r13), %ymm1, %ymm6
	vfmadd231ps	%ymm11, %ymm2, %ymm12
	vfmadd231ps	%ymm11, %ymm3, %ymm6
	vfmadd231ps	2052(%r14), %ymm10, %ymm12
	vfmadd231ps	2284(%r14), %ymm10, %ymm6
	vfmadd231ps	2980(%r14), %ymm9, %ymm12
	vfmadd231ps	3212(%r14), %ymm9, %ymm6
	vfmadd231ps	3908(%r14), %ymm8, %ymm12
	vfmadd231ps	4140(%r14), %ymm8, %ymm6
	vfmadd231ps	4836(%r14), %ymm7, %ymm12
	vfmadd231ps	5068(%r14), %ymm7, %ymm6
	vfmadd231ps	5764(%r14), %ymm5, %ymm12
	vfmadd231ps	5996(%r14), %ymm5, %ymm6
	vfmadd231ps	6692(%r14), %ymm4, %ymm12
	vmovups	%ymm12, -224(%r13)
	vfmadd231ps	6924(%r14), %ymm4, %ymm6
	vmovups	%ymm6, (%r13)
	addq	$2304, %r10
	addq	$6272, %r13
	cmpq	$73984, %r10
	jne	.LBB27_25
	vmovups	8(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2640(%rsp)
	vmovups	40(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2608(%rsp)
	vmovups	72(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2576(%rsp)
	vmovups	104(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2544(%rsp)
	vmovups	240(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2512(%rsp)
	vmovups	936(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2480(%rsp)
	vmovups	1168(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2448(%rsp)
	vmovups	1864(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2416(%rsp)
	vmovups	2096(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2384(%rsp)
	vmovups	2792(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2352(%rsp)
	vmovups	3024(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2320(%rsp)
	vmovups	3720(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2288(%rsp)
	vmovups	3952(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2256(%rsp)
	vmovups	4648(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2224(%rsp)
	vmovups	4880(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2192(%rsp)
	vmovups	5576(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2160(%rsp)
	vmovups	5808(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2128(%rsp)
	vmovups	6504(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2096(%rsp)
	vmovups	6736(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2064(%rsp)
	vmovups	272(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2032(%rsp)
	vmovups	968(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 2000(%rsp)
	vmovups	1200(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1968(%rsp)
	vmovups	1896(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1936(%rsp)
	vmovups	2128(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1904(%rsp)
	vmovups	2824(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1872(%rsp)
	vmovups	3056(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1840(%rsp)
	vmovups	3752(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1808(%rsp)
	vmovups	3984(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1776(%rsp)
	vmovups	4680(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1744(%rsp)
	vmovups	4912(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1712(%rsp)
	vmovups	5608(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1680(%rsp)
	vmovups	5840(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1648(%rsp)
	movl	$260, %r10d
	movq	%rcx, %r13
	vmovups	6536(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1616(%rsp)
	vmovups	6768(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1584(%rsp)
	vmovups	304(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1552(%rsp)
	vmovups	1000(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1520(%rsp)
	vmovups	1232(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1488(%rsp)
	vmovups	1928(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1456(%rsp)
	vmovups	2160(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1424(%rsp)
	vmovups	2856(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1392(%rsp)
	vmovups	3088(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1360(%rsp)
	vmovups	3784(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1328(%rsp)
	vmovups	4016(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1296(%rsp)
	vmovups	4712(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1264(%rsp)
	vmovups	4944(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1232(%rsp)
	vmovups	5640(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1200(%rsp)
	vmovups	5872(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1168(%rsp)
	vmovups	6568(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1136(%rsp)
	vmovups	6800(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1104(%rsp)
	vmovups	336(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1072(%rsp)
	vmovups	1032(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1040(%rsp)
	vmovups	1264(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 1008(%rsp)
	vmovups	1960(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 976(%rsp)
	vmovups	2192(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 944(%rsp)
	vmovups	2888(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 912(%rsp)
	vmovups	3120(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 880(%rsp)
	vmovups	3816(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 848(%rsp)
	vmovups	4048(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 816(%rsp)
	vmovups	4744(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 784(%rsp)
	vmovups	4976(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 752(%rsp)
	vmovups	5672(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 720(%rsp)
	vmovups	5904(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 688(%rsp)
	vmovups	6600(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 656(%rsp)
	vmovups	6832(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 624(%rsp)
	vmovups	136(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 592(%rsp)
	vmovups	368(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 560(%rsp)
	vmovups	1064(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 528(%rsp)
	vmovups	1296(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 496(%rsp)
	vmovups	1992(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 464(%rsp)
	vmovups	2224(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 432(%rsp)
	vmovups	2920(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 400(%rsp)
	vmovups	3152(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 368(%rsp)
	vmovups	3848(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 336(%rsp)
	vmovups	4080(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	4776(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	5008(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	5704(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	5936(%rax,%r15,4), %ymm0
	vmovups	%ymm0, 176(%rsp)
	vmovups	6632(%rax,%r15,4), %ymm14
	vmovups	6864(%rax,%r15,4), %ymm15
	vmovups	168(%rax,%r15,4), %ymm16
	vmovups	400(%rax,%r15,4), %ymm17
	vmovups	1096(%rax,%r15,4), %ymm18
	vmovups	1328(%rax,%r15,4), %ymm19
	vmovups	2024(%rax,%r15,4), %ymm20
	vmovups	2256(%rax,%r15,4), %ymm21
	vmovups	2952(%rax,%r15,4), %ymm22
	vmovups	3184(%rax,%r15,4), %ymm23
	vmovups	3880(%rax,%r15,4), %ymm24
	vmovups	4112(%rax,%r15,4), %ymm25
	vmovups	4808(%rax,%r15,4), %ymm26
	vmovups	5040(%rax,%r15,4), %ymm27
	vmovups	5736(%rax,%r15,4), %ymm28
	vmovups	5968(%rax,%r15,4), %ymm29
	vmovups	6664(%rax,%r15,4), %ymm30
	vmovups	6896(%rax,%r15,4), %ymm31
	vmovups	200(%rax,%r15,4), %ymm0
	vmovups	432(%rax,%r15,4), %ymm1
	vmovups	1128(%rax,%r15,4), %ymm2
	vmovups	1360(%rax,%r15,4), %ymm3
	.p2align	4
.LBB27_27:
	vbroadcastss	(%r9,%r10), %ymm4
	vbroadcastss	-36(%r9,%r10), %ymm5
	vbroadcastss	-72(%r9,%r10), %ymm7
	vbroadcastss	-108(%r9,%r10), %ymm8
	vbroadcastss	-144(%r9,%r10), %ymm9
	vbroadcastss	-180(%r9,%r10), %ymm10
	vbroadcastss	-216(%r9,%r10), %ymm11
	vbroadcastss	-252(%r9,%r10), %ymm6
	vmovups	-416(%r13), %ymm12
	vfmadd231ps	2640(%rsp), %ymm6, %ymm12
	vmovups	-192(%r13), %ymm13
	vfmadd231ps	2512(%rsp), %ymm6, %ymm13
	vfmadd231ps	2480(%rsp), %ymm11, %ymm12
	vfmadd231ps	2448(%rsp), %ymm11, %ymm13
	vfmadd231ps	2416(%rsp), %ymm10, %ymm12
	vfmadd231ps	2384(%rsp), %ymm10, %ymm13
	vfmadd231ps	2352(%rsp), %ymm9, %ymm12
	vfmadd231ps	2320(%rsp), %ymm9, %ymm13
	vfmadd231ps	2288(%rsp), %ymm8, %ymm12
	vfmadd231ps	2256(%rsp), %ymm8, %ymm13
	vfmadd231ps	2224(%rsp), %ymm7, %ymm12
	vfmadd231ps	2192(%rsp), %ymm7, %ymm13
	vfmadd231ps	2160(%rsp), %ymm5, %ymm12
	vfmadd231ps	2128(%rsp), %ymm5, %ymm13
	vfmadd231ps	2096(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -416(%r13)
	vfmadd231ps	2064(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -192(%r13)
	vmovups	-384(%r13), %ymm12
	vfmadd231ps	2608(%rsp), %ymm6, %ymm12
	vmovups	-160(%r13), %ymm13
	vfmadd231ps	2032(%rsp), %ymm6, %ymm13
	vfmadd231ps	2000(%rsp), %ymm11, %ymm12
	vfmadd231ps	1968(%rsp), %ymm11, %ymm13
	vfmadd231ps	1936(%rsp), %ymm10, %ymm12
	vfmadd231ps	1904(%rsp), %ymm10, %ymm13
	vfmadd231ps	1872(%rsp), %ymm9, %ymm12
	vfmadd231ps	1840(%rsp), %ymm9, %ymm13
	vfmadd231ps	1808(%rsp), %ymm8, %ymm12
	vfmadd231ps	1776(%rsp), %ymm8, %ymm13
	vfmadd231ps	1744(%rsp), %ymm7, %ymm12
	vfmadd231ps	1712(%rsp), %ymm7, %ymm13
	vfmadd231ps	1680(%rsp), %ymm5, %ymm12
	vfmadd231ps	1648(%rsp), %ymm5, %ymm13
	vfmadd231ps	1616(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -384(%r13)
	vfmadd231ps	1584(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -160(%r13)
	vmovups	-352(%r13), %ymm12
	vfmadd231ps	2576(%rsp), %ymm6, %ymm12
	vmovups	-128(%r13), %ymm13
	vfmadd231ps	1552(%rsp), %ymm6, %ymm13
	vfmadd231ps	1520(%rsp), %ymm11, %ymm12
	vfmadd231ps	1488(%rsp), %ymm11, %ymm13
	vfmadd231ps	1456(%rsp), %ymm10, %ymm12
	vfmadd231ps	1424(%rsp), %ymm10, %ymm13
	vfmadd231ps	1392(%rsp), %ymm9, %ymm12
	vfmadd231ps	1360(%rsp), %ymm9, %ymm13
	vfmadd231ps	1328(%rsp), %ymm8, %ymm12
	vfmadd231ps	1296(%rsp), %ymm8, %ymm13
	vfmadd231ps	1264(%rsp), %ymm7, %ymm12
	vfmadd231ps	1232(%rsp), %ymm7, %ymm13
	vfmadd231ps	1200(%rsp), %ymm5, %ymm12
	vfmadd231ps	1136(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -352(%r13)
	vfmadd231ps	1168(%rsp), %ymm5, %ymm13
	vfmadd231ps	1104(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -128(%r13)
	vmovups	-320(%r13), %ymm12
	vfmadd231ps	2544(%rsp), %ymm6, %ymm12
	vmovups	-96(%r13), %ymm13
	vfmadd231ps	1072(%rsp), %ymm6, %ymm13
	vfmadd231ps	1040(%rsp), %ymm11, %ymm12
	vfmadd231ps	1008(%rsp), %ymm11, %ymm13
	vfmadd231ps	976(%rsp), %ymm10, %ymm12
	vfmadd231ps	944(%rsp), %ymm10, %ymm13
	vfmadd231ps	912(%rsp), %ymm9, %ymm12
	vfmadd231ps	880(%rsp), %ymm9, %ymm13
	vfmadd231ps	848(%rsp), %ymm8, %ymm12
	vfmadd231ps	816(%rsp), %ymm8, %ymm13
	vfmadd231ps	784(%rsp), %ymm7, %ymm12
	vfmadd231ps	752(%rsp), %ymm7, %ymm13
	vfmadd231ps	720(%rsp), %ymm5, %ymm12
	vfmadd231ps	688(%rsp), %ymm5, %ymm13
	vfmadd231ps	656(%rsp), %ymm4, %ymm12
	vmovups	%ymm12, -320(%r13)
	vfmadd231ps	624(%rsp), %ymm4, %ymm13
	vmovups	%ymm13, -96(%r13)
	vmovups	-288(%r13), %ymm12
	vfmadd231ps	592(%rsp), %ymm6, %ymm12
	vmovups	-64(%r13), %ymm13
	vfmadd231ps	560(%rsp), %ymm6, %ymm13
	vfmadd231ps	528(%rsp), %ymm11, %ymm12
	vfmadd231ps	496(%rsp), %ymm11, %ymm13
	vfmadd231ps	464(%rsp), %ymm10, %ymm12
	vfmadd231ps	432(%rsp), %ymm10, %ymm13
	vfmadd231ps	400(%rsp), %ymm9, %ymm12
	vfmadd231ps	368(%rsp), %ymm9, %ymm13
	vfmadd231ps	336(%rsp), %ymm8, %ymm12
	vfmadd231ps	304(%rsp), %ymm8, %ymm13
	vfmadd231ps	272(%rsp), %ymm7, %ymm12
	vfmadd231ps	240(%rsp), %ymm7, %ymm13
	vfmadd231ps	208(%rsp), %ymm5, %ymm12
	vfmadd231ps	176(%rsp), %ymm5, %ymm13
	vfmadd231ps	%ymm4, %ymm14, %ymm12
	vmovups	%ymm12, -288(%r13)
	vfmadd231ps	%ymm4, %ymm15, %ymm13
	vmovups	%ymm13, -64(%r13)
	vmovups	-256(%r13), %ymm12
	vfmadd231ps	%ymm6, %ymm16, %ymm12
	vmovups	-32(%r13), %ymm13
	vfmadd231ps	%ymm11, %ymm18, %ymm12
	vfmadd231ps	%ymm10, %ymm20, %ymm12
	vfmadd231ps	%ymm9, %ymm22, %ymm12
	vfmadd231ps	%ymm8, %ymm24, %ymm12
	vfmadd231ps	%ymm7, %ymm26, %ymm12
	vfmadd231ps	%ymm5, %ymm28, %ymm12
	vfmadd231ps	%ymm4, %ymm30, %ymm12
	vmovups	%ymm12, -256(%r13)
	vfmadd231ps	%ymm6, %ymm17, %ymm13
	vfmadd231ps	%ymm11, %ymm19, %ymm13
	vfmadd231ps	%ymm10, %ymm21, %ymm13
	vfmadd231ps	%ymm9, %ymm23, %ymm13
	vfmadd231ps	%ymm8, %ymm25, %ymm13
	vfmadd231ps	%ymm7, %ymm27, %ymm13
	vfmadd231ps	%ymm5, %ymm29, %ymm13
	vfmadd231ps	%ymm4, %ymm31, %ymm13
	vmovups	%ymm13, -32(%r13)
	vmovups	-224(%r13), %ymm12
	vfmadd231ps	%ymm6, %ymm0, %ymm12
	vfmadd213ps	(%r13), %ymm1, %ymm6
	vfmadd231ps	%ymm11, %ymm2, %ymm12
	vfmadd231ps	%ymm11, %ymm3, %ymm6
	vfmadd231ps	2056(%r14), %ymm10, %ymm12
	vfmadd231ps	2288(%r14), %ymm10, %ymm6
	vfmadd231ps	2984(%r14), %ymm9, %ymm12
	vfmadd231ps	3216(%r14), %ymm9, %ymm6
	vfmadd231ps	3912(%r14), %ymm8, %ymm12
	vfmadd231ps	4144(%r14), %ymm8, %ymm6
	vfmadd231ps	4840(%r14), %ymm7, %ymm12
	vfmadd231ps	5072(%r14), %ymm7, %ymm6
	vfmadd231ps	5768(%r14), %ymm5, %ymm12
	vfmadd231ps	6000(%r14), %ymm5, %ymm6
	vfmadd231ps	6696(%r14), %ymm4, %ymm12
	vmovups	%ymm12, -224(%r13)
	vfmadd231ps	6928(%r14), %ymm4, %ymm6
	vmovups	%ymm6, (%r13)
	addq	$2304, %r10
	addq	$6272, %r13
	cmpq	$73988, %r10
	jne	.LBB27_27
	incq	%rbx
	addq	$12, %r9
	cmpq	$3, %rbx
	jne	.LBB27_22
	movq	160(%rsp), %r10
	incq	%r10
	movabsq	$107752139522048, %r9
	addq	%r9, %r11
	movq	168(%rsp), %r14
	addq	$288, %r14
	cmpq	$8, %r10
	vxorps	%xmm8, %xmm8, %xmm8
	jne	.LBB27_7
	.p2align	4
	movq	64(%rsp), %r9
	incq	%r9
	movabsq	$481036337152, %rdx
	movq	72(%rsp), %r11
	addq	%rdx, %r11
	addq	$448, %rcx
	cmpq	$14, %r9
	jne	.LBB27_6
	.p2align	4
	movl	$1, %ecx
	testb	$1, 36(%rsp)
	movl	$0, %edx
	movl	40(%rsp), %ebx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %r8
	jne	.LBB27_5
	.p2align	4
	xorl	%ecx, %ecx
	xorl	%edx, %edx
.LBB27_33:
	movq	144(%rsp), %rsi
	vbroadcastss	(%rsi,%rdx), %zmm0
	movq	16(%rsp), %rdi
	vmovups	(%rdi,%rcx), %zmm1
	vmovups	64(%rdi,%rcx), %zmm2
	vmovups	128(%rdi,%rcx), %zmm3
	vmovups	192(%rdi,%rcx), %ymm4
	vsubps	%zmm0, %zmm4, %zmm4
	vsubps	%zmm0, %zmm2, %zmm2
	vsubps	%zmm0, %zmm3, %zmm5
	vsubps	%zmm0, %zmm1, %zmm1
	movq	136(%rsp), %rsi
	vbroadcastss	(%rsi,%rdx), %zmm3
	vdivps	%zmm3, %zmm1, %zmm6
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm2, %zmm7
	vdivps	%zmm3, %zmm4, %zmm4
	movq	128(%rsp), %rsi
	vbroadcastss	(%rsi,%rdx), %zmm1
	movq	120(%rsp), %rsi
	vbroadcastss	(%rsi,%rdx), %zmm2
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vxorps	%xmm9, %xmm9, %xmm9
	vmaxps	%zmm9, %zmm6, %zmm6
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm7, %zmm7
	movq	48(%rsp), %rsi
	vmovaps	%zmm7, -5984(%rsi,%rcx,2)
	vmovaps	%zmm5, -5920(%rsi,%rcx,2)
	vmovaps	%zmm6, -6048(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm4, %ymm4
	vmovaps	%ymm4, -5856(%rsi,%rcx,2)
	vmovups	224(%rdi,%rcx), %zmm4
	vmovups	288(%rdi,%rcx), %zmm5
	vmovups	352(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	416(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -5696(%rsi,%rcx,2)
	vmovups	%zmm5, -5760(%rsi,%rcx,2)
	vmovups	%zmm4, -5824(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -5632(%rsi,%rcx,2)
	vmovups	448(%rdi,%rcx), %zmm4
	vmovups	512(%rdi,%rcx), %zmm5
	vmovups	576(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	640(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -5472(%rsi,%rcx,2)
	vmovaps	%zmm5, -5536(%rsi,%rcx,2)
	vmovaps	%zmm4, -5600(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -5408(%rsi,%rcx,2)
	vmovups	672(%rdi,%rcx), %zmm4
	vmovups	736(%rdi,%rcx), %zmm5
	vmovups	800(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	864(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -5248(%rsi,%rcx,2)
	vmovups	%zmm5, -5312(%rsi,%rcx,2)
	vmovups	%zmm4, -5376(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -5184(%rsi,%rcx,2)
	vmovups	896(%rdi,%rcx), %zmm4
	vmovups	960(%rdi,%rcx), %zmm5
	vmovups	1024(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	1088(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -5024(%rsi,%rcx,2)
	vmovaps	%zmm5, -5088(%rsi,%rcx,2)
	vmovaps	%zmm4, -5152(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -4960(%rsi,%rcx,2)
	vmovups	1120(%rdi,%rcx), %zmm4
	vmovups	1184(%rdi,%rcx), %zmm5
	vmovups	1248(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	1312(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -4800(%rsi,%rcx,2)
	vmovups	%zmm5, -4864(%rsi,%rcx,2)
	vmovups	%zmm4, -4928(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -4736(%rsi,%rcx,2)
	vmovups	1344(%rdi,%rcx), %zmm4
	vmovups	1408(%rdi,%rcx), %zmm5
	vmovups	1472(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	1536(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -4576(%rsi,%rcx,2)
	vmovaps	%zmm5, -4640(%rsi,%rcx,2)
	vmovaps	%zmm4, -4704(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -4512(%rsi,%rcx,2)
	vmovups	1568(%rdi,%rcx), %zmm4
	vmovups	1632(%rdi,%rcx), %zmm5
	vmovups	1696(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	1760(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -4352(%rsi,%rcx,2)
	vmovups	%zmm5, -4416(%rsi,%rcx,2)
	vmovups	%zmm4, -4480(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -4288(%rsi,%rcx,2)
	vmovups	1792(%rdi,%rcx), %zmm4
	vmovups	1856(%rdi,%rcx), %zmm5
	vmovups	1920(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	1984(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -4128(%rsi,%rcx,2)
	vmovaps	%zmm5, -4192(%rsi,%rcx,2)
	vmovaps	%zmm4, -4256(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -4064(%rsi,%rcx,2)
	vmovups	2016(%rdi,%rcx), %zmm4
	vmovups	2080(%rdi,%rcx), %zmm5
	vmovups	2144(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	2208(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -3904(%rsi,%rcx,2)
	vmovups	%zmm5, -3968(%rsi,%rcx,2)
	vmovups	%zmm4, -4032(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -3840(%rsi,%rcx,2)
	vmovups	2240(%rdi,%rcx), %zmm4
	vmovups	2304(%rdi,%rcx), %zmm5
	vmovups	2368(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	2432(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -3680(%rsi,%rcx,2)
	vmovaps	%zmm5, -3744(%rsi,%rcx,2)
	vmovaps	%zmm4, -3808(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -3616(%rsi,%rcx,2)
	vmovups	2464(%rdi,%rcx), %zmm4
	vmovups	2528(%rdi,%rcx), %zmm5
	vmovups	2592(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	2656(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -3456(%rsi,%rcx,2)
	vmovups	%zmm5, -3520(%rsi,%rcx,2)
	vmovups	%zmm4, -3584(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -3392(%rsi,%rcx,2)
	vmovups	2688(%rdi,%rcx), %zmm4
	vmovups	2752(%rdi,%rcx), %zmm5
	vmovups	2816(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	2880(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -3232(%rsi,%rcx,2)
	vmovaps	%zmm5, -3296(%rsi,%rcx,2)
	vmovaps	%zmm4, -3360(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -3168(%rsi,%rcx,2)
	vmovups	2912(%rdi,%rcx), %zmm4
	vmovups	2976(%rdi,%rcx), %zmm5
	vmovups	3040(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	3104(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -3008(%rsi,%rcx,2)
	vmovups	%zmm5, -3072(%rsi,%rcx,2)
	vmovups	%zmm4, -3136(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -2944(%rsi,%rcx,2)
	vmovups	3136(%rdi,%rcx), %zmm4
	vmovups	3200(%rdi,%rcx), %zmm5
	vmovups	3264(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	3328(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -2784(%rsi,%rcx,2)
	vmovaps	%zmm5, -2848(%rsi,%rcx,2)
	vmovaps	%zmm4, -2912(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -2720(%rsi,%rcx,2)
	vmovups	3360(%rdi,%rcx), %zmm4
	vmovups	3424(%rdi,%rcx), %zmm5
	vmovups	3488(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	3552(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -2560(%rsi,%rcx,2)
	vmovups	%zmm5, -2624(%rsi,%rcx,2)
	vmovups	%zmm4, -2688(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -2496(%rsi,%rcx,2)
	vmovups	3584(%rdi,%rcx), %zmm4
	vmovups	3648(%rdi,%rcx), %zmm5
	vmovups	3712(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	3776(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -2336(%rsi,%rcx,2)
	vmovaps	%zmm5, -2400(%rsi,%rcx,2)
	vmovaps	%zmm4, -2464(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -2272(%rsi,%rcx,2)
	vmovups	3808(%rdi,%rcx), %zmm4
	vmovups	3872(%rdi,%rcx), %zmm5
	vmovups	3936(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	4000(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -2112(%rsi,%rcx,2)
	vmovups	%zmm5, -2176(%rsi,%rcx,2)
	vmovups	%zmm4, -2240(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -2048(%rsi,%rcx,2)
	vmovups	4032(%rdi,%rcx), %zmm4
	vmovups	4096(%rdi,%rcx), %zmm5
	vmovups	4160(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	4224(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -1888(%rsi,%rcx,2)
	vmovaps	%zmm5, -1952(%rsi,%rcx,2)
	vmovaps	%zmm4, -2016(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -1824(%rsi,%rcx,2)
	vmovups	4256(%rdi,%rcx), %zmm4
	vmovups	4320(%rdi,%rcx), %zmm5
	vmovups	4384(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	4448(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -1664(%rsi,%rcx,2)
	vmovups	%zmm5, -1728(%rsi,%rcx,2)
	vmovups	%zmm4, -1792(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -1600(%rsi,%rcx,2)
	vmovups	4480(%rdi,%rcx), %zmm4
	vmovups	4544(%rdi,%rcx), %zmm5
	vmovups	4608(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	4672(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -1440(%rsi,%rcx,2)
	vmovaps	%zmm5, -1504(%rsi,%rcx,2)
	vmovaps	%zmm4, -1568(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -1376(%rsi,%rcx,2)
	vmovups	4704(%rdi,%rcx), %zmm4
	vmovups	4768(%rdi,%rcx), %zmm5
	vmovups	4832(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	4896(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -1216(%rsi,%rcx,2)
	vmovups	%zmm5, -1280(%rsi,%rcx,2)
	vmovups	%zmm4, -1344(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -1152(%rsi,%rcx,2)
	vmovups	4928(%rdi,%rcx), %zmm4
	vmovups	4992(%rdi,%rcx), %zmm5
	vmovups	5056(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	5120(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -992(%rsi,%rcx,2)
	vmovaps	%zmm5, -1056(%rsi,%rcx,2)
	vmovaps	%zmm4, -1120(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -928(%rsi,%rcx,2)
	vmovups	5152(%rdi,%rcx), %zmm4
	vmovups	5216(%rdi,%rcx), %zmm5
	vmovups	5280(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	5344(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -768(%rsi,%rcx,2)
	vmovups	%zmm5, -832(%rsi,%rcx,2)
	vmovups	%zmm4, -896(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -704(%rsi,%rcx,2)
	vmovups	5376(%rdi,%rcx), %zmm4
	vmovups	5440(%rdi,%rcx), %zmm5
	vmovups	5504(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	5568(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -544(%rsi,%rcx,2)
	vmovaps	%zmm5, -608(%rsi,%rcx,2)
	vmovaps	%zmm4, -672(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -480(%rsi,%rcx,2)
	vmovups	5600(%rdi,%rcx), %zmm4
	vmovups	5664(%rdi,%rcx), %zmm5
	vmovups	5728(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	5792(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovups	%zmm6, -320(%rsi,%rcx,2)
	vmovups	%zmm5, -384(%rsi,%rcx,2)
	vmovups	%zmm4, -448(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -256(%rsi,%rcx,2)
	vmovups	5824(%rdi,%rcx), %zmm4
	vmovups	5888(%rdi,%rcx), %zmm5
	vmovups	5952(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	6016(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm7
	vdivps	%zmm3, %zmm7, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm7
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm4
	vmaxps	%zmm9, %zmm5, %zmm5
	vmaxps	%zmm9, %zmm6, %zmm6
	vmovaps	%zmm6, -96(%rsi,%rcx,2)
	vmovaps	%zmm5, -160(%rsi,%rcx,2)
	vmovaps	%zmm4, -224(%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm7, %ymm4
	vmovaps	%ymm4, -32(%rsi,%rcx,2)
	vmovups	6048(%rdi,%rcx), %zmm4
	vmovups	6112(%rdi,%rcx), %zmm5
	vmovups	6176(%rdi,%rcx), %zmm6
	vsubps	%zmm0, %zmm6, %zmm6
	vsubps	%zmm0, %zmm5, %zmm5
	vsubps	%zmm0, %zmm4, %zmm4
	vdivps	%zmm3, %zmm4, %zmm4
	vdivps	%zmm3, %zmm5, %zmm5
	vdivps	%zmm3, %zmm6, %zmm6
	vmovups	6240(%rdi,%rcx), %ymm7
	vsubps	%zmm0, %zmm7, %zmm0
	vdivps	%zmm3, %zmm0, %zmm0
	vfmadd213ps	%zmm2, %zmm1, %zmm0
	vfmadd213ps	%zmm2, %zmm1, %zmm6
	vfmadd213ps	%zmm2, %zmm1, %zmm5
	vfmadd213ps	%zmm2, %zmm1, %zmm4
	vmaxps	%zmm9, %zmm4, %zmm1
	vmaxps	%zmm9, %zmm5, %zmm2
	vmaxps	%zmm9, %zmm6, %zmm3
	vmovups	%zmm3, 128(%rsi,%rcx,2)
	vmovups	%zmm2, 64(%rsi,%rcx,2)
	vmovups	%zmm1, (%rsi,%rcx,2)
	vmaxps	%ymm8, %ymm0, %ymm0
	vmovaps	%ymm0, 192(%rsi,%rcx,2)
	addq	$4, %rdx
	addq	$6272, %rcx
	cmpq	$256, %rdx
	jne	.LBB27_33
	.p2align	4
	movl	$1, %edi
	movl	%ebx, %esi
	movq	%rax, %rdx
	movq	%r8, %r14
	vzeroupper
	callq	*(%r8)
	testl	%eax, %eax
	jne	.LBB27_39
	.p2align	4
	movl	$1, %edi
	movl	%ebx, %esi
	movq	16(%rsp), %rdx
	callq	*(%r14)
	testl	%eax, %eax
	jne	.LBB27_39
	.p2align	4
	movq	24(%rsp), %rcx
	incq	%rcx
	movabsq	$6734508720128, %rax
	addq	%rax, 56(%rsp)
	addq	$6272, 48(%rsp)
	movq	%rcx, 24(%rsp)
	cmpl	%ecx, 44(%rsp)
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	jne	.LBB27_2
.LBB27_38:
	movl	$0, 12(%rsp)
.LBB27_39:
	movl	12(%rsp), %eax
	addq	$2680, %rsp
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
.Lfunc_end27:
	.size	.L__tvm_parallel_lambda.135, .Lfunc_end27-.L__tvm_parallel_lambda.135
	.cfi_endproc

	.p2align	4
	.type	fused_conv2d2_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2_compute_,@function