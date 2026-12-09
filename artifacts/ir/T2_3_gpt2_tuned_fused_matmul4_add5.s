fused_matmul4_add5_compute_:
.Lfunc_begin41:
	.loc	1 0 0
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
.Ltmp6537:
	movl	%r8d, (%rsp)
	movq	%rdi, 8(%rsp)
	movq	%rsi, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%rdx, 32(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.139(%rip), %rdi
.Ltmp6538:
	movq	%rsp, %rsi
.Ltmp6539:
	xorl	%edx, %edx
.Ltmp6540:
	callq	*(%rax)
.Ltmp6541:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6542:
.Lfunc_end41:
	.size	fused_matmul4_add5_compute_, .Lfunc_end41-fused_matmul4_add5_compute_
	.cfi_endproc

	.p2align	4
	.type	.L__tvm_parallel_lambda.139,@function
.L__tvm_parallel_lambda.139:
.Lfunc_begin42:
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movl	8(%rsi), %esi
	leal	31(%rsi), %eax
	cltd
	idivl	%esi
	movl	%eax, %ebx
	leal	1(%rdi), %eax
	imull	%ebx, %eax
	cmpl	$32, %eax
	movl	$32, %r14d
	cmovll	%eax, %r14d
	imull	%edi, %ebx
	cmpl	%r14d, %ebx
	jge	.LBB42_1
	movl	(%rcx), %ebp
	movq	8(%rcx), %r15
	movq	16(%rcx), %rax
	movq	%rax, 24(%rsp)
	movq	24(%rcx), %r13
	movq	32(%rcx), %r12
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
.LBB42_4:
	movl	$49152, %edx
	movl	$1, %edi
	movl	%ebp, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%rax)
	movl	$-1, %ecx
	testq	%rax, %rax
	je	.LBB42_14
	movl	%ebx, %ecx
	andl	$15, %ecx
	shll	$6, %ecx
	leal	(%rcx,%rcx,2), %edx
	movl	%edx, 4(%rsp)
	movl	%ebx, %edx
	sarl	$4, %edx
	leal	(%rcx,%rcx,2), %esi
	movq	%rdx, 8(%rsp)
	movl	%edx, %ecx
	shll	$14, %ecx
	leal	(%rcx,%rcx,2), %edx
	movq	24(%rsp), %rcx
	movq	%rsi, 16(%rsp)
	leaq	(%rcx,%rsi,4), %rcx
	movq	%rcx, 32(%rsp)
	movq	%rax, %r9
	addq	$832, %r9
	xorl	%r10d, %r10d
	vxorps	%xmm22, %xmm22, %xmm22
	.p2align	4
.LBB42_6:
	movq	%r10, %rcx
	shlq	$5, %rcx
	leaq	(%rcx,%rcx,2), %r11
	vmovups	%ymm22, 64(%rax,%r11)
	vmovups	%ymm22, 32(%rax,%r11)
	vmovups	%ymm22, (%rax,%r11)
	vmovups	%ymm22, 768(%rax,%r11)
	vmovups	%ymm22, 800(%rax,%r11)
	vmovups	%ymm22, 832(%rax,%r11)
	vmovups	%ymm22, 1536(%rax,%r11)
	vmovups	%ymm22, 1568(%rax,%r11)
	vmovups	%ymm22, 1600(%rax,%r11)
	vmovups	%ymm22, 2304(%rax,%r11)
	vmovups	%ymm22, 2336(%rax,%r11)
	vmovups	%ymm22, 2368(%rax,%r11)
	vmovups	%ymm22, 3072(%rax,%r11)
	vmovups	%ymm22, 3104(%rax,%r11)
	vmovups	%ymm22, 3136(%rax,%r11)
	vmovups	%ymm22, 3904(%rax,%r11)
	vmovups	%ymm22, 3872(%rax,%r11)
	vmovups	%ymm22, 3840(%rax,%r11)
	vmovups	%ymm22, 4672(%rax,%r11)
	vmovups	%ymm22, 4640(%rax,%r11)
	vmovups	%ymm22, 4608(%rax,%r11)
	vmovups	%ymm22, 5440(%rax,%r11)
	vmovups	%ymm22, 5408(%rax,%r11)
	vmovups	%ymm22, 5376(%rax,%r11)
	vmovups	%ymm22, 6208(%rax,%r11)
	vmovups	%ymm22, 6176(%rax,%r11)
	vmovups	%ymm22, 6144(%rax,%r11)
	vmovups	%ymm22, 6976(%rax,%r11)
	vmovups	%ymm22, 6944(%rax,%r11)
	vmovups	%ymm22, 6912(%rax,%r11)
	vmovups	%ymm22, 7744(%rax,%r11)
	vmovups	%ymm22, 7712(%rax,%r11)
	vmovups	%ymm22, 7680(%rax,%r11)
	vmovups	%ymm22, 8448(%rax,%r11)
	vmovups	%ymm22, 8480(%rax,%r11)
	vmovups	%ymm22, 8512(%rax,%r11)
	vmovups	%ymm22, 9280(%rax,%r11)
	vmovups	%ymm22, 9248(%rax,%r11)
	vmovups	%ymm22, 9216(%rax,%r11)
	vmovups	%ymm22, 10048(%rax,%r11)
	vmovups	%ymm22, 10016(%rax,%r11)
	vmovups	%ymm22, 9984(%rax,%r11)
	vmovups	%ymm22, 10816(%rax,%r11)
	vmovups	%ymm22, 10784(%rax,%r11)
	vmovups	%ymm22, 10752(%rax,%r11)
	vmovups	%ymm22, 11584(%rax,%r11)
	vmovups	%ymm22, 11552(%rax,%r11)
	vmovups	%ymm22, 11520(%rax,%r11)
	vmovups	%ymm22, 12352(%rax,%r11)
	vmovups	%ymm22, 12320(%rax,%r11)
	vmovups	%ymm22, 12288(%rax,%r11)
	vmovups	%ymm22, 13120(%rax,%r11)
	vmovups	%ymm22, 13088(%rax,%r11)
	vmovups	%ymm22, 13056(%rax,%r11)
	vmovups	%ymm22, 13888(%rax,%r11)
	vmovups	%ymm22, 13856(%rax,%r11)
	vmovups	%ymm22, 13824(%rax,%r11)
	vmovups	%ymm22, 14656(%rax,%r11)
	vmovups	%ymm22, 14624(%rax,%r11)
	vmovups	%ymm22, 14592(%rax,%r11)
	vmovups	%ymm22, 15424(%rax,%r11)
	vmovups	%ymm22, 15392(%rax,%r11)
	vmovups	%ymm22, 15360(%rax,%r11)
	vmovups	%ymm22, 16192(%rax,%r11)
	vmovups	%ymm22, 16160(%rax,%r11)
	vmovups	%ymm22, 16128(%rax,%r11)
	vmovups	%ymm22, 16960(%rax,%r11)
	vmovups	%ymm22, 16928(%rax,%r11)
	vmovups	%ymm22, 16896(%rax,%r11)
	vmovups	%ymm22, 17728(%rax,%r11)
	vmovups	%ymm22, 17696(%rax,%r11)
	vmovups	%ymm22, 17664(%rax,%r11)
	vmovups	%ymm22, 18496(%rax,%r11)
	vmovups	%ymm22, 18464(%rax,%r11)
	vmovups	%ymm22, 18432(%rax,%r11)
	vmovups	%ymm22, 19264(%rax,%r11)
	vmovups	%ymm22, 19232(%rax,%r11)
	vmovups	%ymm22, 19200(%rax,%r11)
	vmovups	%ymm22, 20032(%rax,%r11)
	vmovups	%ymm22, 20000(%rax,%r11)
	vmovups	%ymm22, 19968(%rax,%r11)
	vmovups	%ymm22, 20800(%rax,%r11)
	vmovups	%ymm22, 20768(%rax,%r11)
	vmovups	%ymm22, 20736(%rax,%r11)
	vmovups	%ymm22, 21568(%rax,%r11)
	vmovups	%ymm22, 21536(%rax,%r11)
	vmovups	%ymm22, 21504(%rax,%r11)
	vmovups	%ymm22, 22336(%rax,%r11)
	vmovups	%ymm22, 22304(%rax,%r11)
	vmovups	%ymm22, 22272(%rax,%r11)
	vmovups	%ymm22, 23104(%rax,%r11)
	vmovups	%ymm22, 23072(%rax,%r11)
	vmovups	%ymm22, 23040(%rax,%r11)
	vmovups	%ymm22, 23872(%rax,%r11)
	vmovups	%ymm22, 23840(%rax,%r11)
	vmovups	%ymm22, 23808(%rax,%r11)
	vmovups	%ymm22, 24640(%rax,%r11)
	vmovups	%ymm22, 24608(%rax,%r11)
	vmovups	%ymm22, 24576(%rax,%r11)
	vmovups	%ymm22, 25408(%rax,%r11)
	vmovups	%ymm22, 25376(%rax,%r11)
	vmovups	%ymm22, 25344(%rax,%r11)
	vmovups	%ymm22, 26176(%rax,%r11)
	vmovups	%ymm22, 26144(%rax,%r11)
	vmovups	%ymm22, 26112(%rax,%r11)
	vmovups	%ymm22, 26944(%rax,%r11)
	vmovups	%ymm22, 26912(%rax,%r11)
	vmovups	%ymm22, 26880(%rax,%r11)
	vmovups	%ymm22, 27712(%rax,%r11)
	vmovups	%ymm22, 27680(%rax,%r11)
	vmovups	%ymm22, 27648(%rax,%r11)
	vmovups	%ymm22, 28480(%rax,%r11)
	vmovups	%ymm22, 28448(%rax,%r11)
	vmovups	%ymm22, 28416(%rax,%r11)
	vmovups	%ymm22, 29248(%rax,%r11)
	vmovups	%ymm22, 29216(%rax,%r11)
	vmovups	%ymm22, 29184(%rax,%r11)
	vmovups	%ymm22, 30016(%rax,%r11)
	vmovups	%ymm22, 29984(%rax,%r11)
	vmovups	%ymm22, 29952(%rax,%r11)
	vmovups	%ymm22, 30784(%rax,%r11)
	vmovups	%ymm22, 30752(%rax,%r11)
	vmovups	%ymm22, 30720(%rax,%r11)
	vmovups	%ymm22, 31552(%rax,%r11)
	vmovups	%ymm22, 31520(%rax,%r11)
	vmovups	%ymm22, 31488(%rax,%r11)
	vmovups	%ymm22, 32320(%rax,%r11)
	vmovups	%ymm22, 32288(%rax,%r11)
	vmovups	%ymm22, 32256(%rax,%r11)
	vmovups	%ymm22, 33088(%rax,%r11)
	vmovups	%ymm22, 33056(%rax,%r11)
	vmovups	%ymm22, 33024(%rax,%r11)
	vmovups	%ymm22, 33856(%rax,%r11)
	vmovups	%ymm22, 33824(%rax,%r11)
	vmovups	%ymm22, 33792(%rax,%r11)
	vmovups	%ymm22, 34624(%rax,%r11)
	vmovups	%ymm22, 34592(%rax,%r11)
	vmovups	%ymm22, 34560(%rax,%r11)
	vmovups	%ymm22, 35392(%rax,%r11)
	vmovups	%ymm22, 35360(%rax,%r11)
	vmovups	%ymm22, 35328(%rax,%r11)
	vmovups	%ymm22, 36160(%rax,%r11)
	vmovups	%ymm22, 36128(%rax,%r11)
	vmovups	%ymm22, 36096(%rax,%r11)
	vmovups	%ymm22, 36928(%rax,%r11)
	vmovups	%ymm22, 36896(%rax,%r11)
	vmovups	%ymm22, 36864(%rax,%r11)
	vmovups	%ymm22, 37696(%rax,%r11)
	vmovups	%ymm22, 37664(%rax,%r11)
	vmovups	%ymm22, 37632(%rax,%r11)
	vmovups	%ymm22, 38464(%rax,%r11)
	vmovups	%ymm22, 38432(%rax,%r11)
	vmovups	%ymm22, 38400(%rax,%r11)
	vmovups	%ymm22, 39232(%rax,%r11)
	vmovups	%ymm22, 39200(%rax,%r11)
	vmovups	%ymm22, 39168(%rax,%r11)
	vmovups	%ymm22, 40000(%rax,%r11)
	vmovups	%ymm22, 39968(%rax,%r11)
	vmovups	%ymm22, 39936(%rax,%r11)
	vmovups	%ymm22, 40768(%rax,%r11)
	vmovups	%ymm22, 40736(%rax,%r11)
	vmovups	%ymm22, 40704(%rax,%r11)
	vmovups	%ymm22, 41536(%rax,%r11)
	vmovups	%ymm22, 41504(%rax,%r11)
	vmovups	%ymm22, 41472(%rax,%r11)
	vmovups	%ymm22, 42304(%rax,%r11)
	vmovups	%ymm22, 42272(%rax,%r11)
	vmovups	%ymm22, 42240(%rax,%r11)
	vmovups	%ymm22, 43072(%rax,%r11)
	vmovups	%ymm22, 43040(%rax,%r11)
	vmovups	%ymm22, 43008(%rax,%r11)
	vmovups	%ymm22, 43840(%rax,%r11)
	vmovups	%ymm22, 43808(%rax,%r11)
	vmovups	%ymm22, 43776(%rax,%r11)
	vmovups	%ymm22, 44608(%rax,%r11)
	vmovups	%ymm22, 44576(%rax,%r11)
	vmovups	%ymm22, 44544(%rax,%r11)
	vmovups	%ymm22, 45376(%rax,%r11)
	vmovups	%ymm22, 45344(%rax,%r11)
	vmovups	%ymm22, 45312(%rax,%r11)
	vmovups	%ymm22, 46144(%rax,%r11)
	vmovups	%ymm22, 46112(%rax,%r11)
	vmovups	%ymm22, 46080(%rax,%r11)
	vmovups	%ymm22, 46912(%rax,%r11)
	vmovups	%ymm22, 46880(%rax,%r11)
	vmovups	%ymm22, 46848(%rax,%r11)
	vmovups	%ymm22, 47680(%rax,%r11)
	vmovups	%ymm22, 47648(%rax,%r11)
	vmovups	%ymm22, 47616(%rax,%r11)
	vmovups	%ymm22, 48448(%rax,%r11)
	vmovups	%ymm22, 48416(%rax,%r11)
	vmovups	%ymm22, 48384(%rax,%r11)
	addq	32(%rsp), %r11
	movq	%rdx, %rdi
	xorl	%esi, %esi
	.p2align	4
.LBB42_7:
	leaq	(%rsi,%rsi,2), %rcx
	shlq	$14, %rcx
	vmovups	(%r11,%rcx), %ymm0
	vmovups	32(%r11,%rcx), %ymm1
	vmovups	64(%r11,%rcx), %ymm2
	vmovups	12288(%r11,%rcx), %ymm3
	vmovups	24576(%r11,%rcx), %ymm4
	vmovups	36864(%r11,%rcx), %ymm5
	vmovups	12320(%r11,%rcx), %ymm6
	vmovups	24608(%r11,%rcx), %ymm7
	vmovups	36896(%r11,%rcx), %ymm8
	vmovups	12352(%r11,%rcx), %ymm9
	vmovups	24640(%r11,%rcx), %ymm10
	vmovups	36928(%r11,%rcx), %ymm11
	xorl	%ecx, %ecx
	.p2align	4
.LBB42_8:
	leal	(%rdi,%rcx), %r8d
	movslq	%r8d, %r8
	vbroadcastss	3084(%r15,%r8,4), %ymm12
	vbroadcastss	12(%r15,%r8,4), %ymm13
	vbroadcastss	3080(%r15,%r8,4), %ymm14
	vbroadcastss	8(%r15,%r8,4), %ymm15
	vbroadcastss	3076(%r15,%r8,4), %ymm16
	vbroadcastss	4(%r15,%r8,4), %ymm17
	vbroadcastss	3072(%r15,%r8,4), %ymm18
	vbroadcastss	(%r15,%r8,4), %ymm19
	vmovups	-832(%r9,%rcx), %ymm20
	vfmadd231ps	%ymm0, %ymm19, %ymm20
	vmovups	-64(%r9,%rcx), %ymm21
	vfmadd231ps	%ymm0, %ymm18, %ymm21
	vfmadd231ps	%ymm3, %ymm17, %ymm20
	vfmadd231ps	%ymm3, %ymm16, %ymm21
	vfmadd231ps	%ymm4, %ymm15, %ymm20
	vfmadd231ps	%ymm4, %ymm14, %ymm21
	vfmadd231ps	%ymm5, %ymm13, %ymm20
	vmovups	%ymm20, -832(%r9,%rcx)
	vfmadd231ps	%ymm5, %ymm12, %ymm21
	vmovups	%ymm21, -64(%r9,%rcx)
	vmovups	-800(%r9,%rcx), %ymm20
	vfmadd231ps	%ymm1, %ymm19, %ymm20
	vmovups	-32(%r9,%rcx), %ymm21
	vfmadd231ps	%ymm1, %ymm18, %ymm21
	vfmadd231ps	%ymm6, %ymm17, %ymm20
	vfmadd231ps	%ymm6, %ymm16, %ymm21
	vfmadd231ps	%ymm7, %ymm15, %ymm20
	vfmadd231ps	%ymm7, %ymm14, %ymm21
	vfmadd231ps	%ymm8, %ymm13, %ymm20
	vmovups	%ymm20, -800(%r9,%rcx)
	vfmadd231ps	%ymm8, %ymm12, %ymm21
	vmovups	%ymm21, -32(%r9,%rcx)
	vfmadd213ps	-768(%r9,%rcx), %ymm2, %ymm19
	vfmadd213ps	(%r9,%rcx), %ymm2, %ymm18
	vfmadd231ps	%ymm17, %ymm9, %ymm19
	vfmadd231ps	%ymm16, %ymm9, %ymm18
	vfmadd231ps	%ymm15, %ymm10, %ymm19
	vfmadd231ps	%ymm13, %ymm11, %ymm19
	vmovups	%ymm19, -768(%r9,%rcx)
	vfmadd231ps	%ymm14, %ymm10, %ymm18
	vfmadd231ps	%ymm12, %ymm11, %ymm18
	vmovups	%ymm18, (%r9,%rcx)
	addq	$1536, %rcx
	cmpq	$49152, %rcx
	jne	.LBB42_8
	incq	%rsi
	addq	$4, %rdi
	cmpq	$192, %rsi
	jne	.LBB42_7
	incq	%r10
	addq	$96, %r9
	cmpq	$8, %r10
	jne	.LBB42_6
	movq	8(%rsp), %rcx
	shll	$16, %ecx
	leal	(%rcx,%rcx,2), %edx
	addl	4(%rsp), %edx
	movq	16(%rsp), %rsi
	vmovups	(%r12,%rsi,4), %ymm0
	vmovups	32(%r12,%rsi,4), %ymm1
	vmovups	64(%r12,%rsi,4), %ymm2
	vmovups	96(%r12,%rsi,4), %ymm3
	vmovups	128(%r12,%rsi,4), %ymm4
	vmovups	160(%r12,%rsi,4), %ymm5
	vmovups	192(%r12,%rsi,4), %ymm6
	vmovups	224(%r12,%rsi,4), %ymm7
	vmovups	256(%r12,%rsi,4), %ymm8
	vmovups	288(%r12,%rsi,4), %ymm9
	vmovups	320(%r12,%rsi,4), %ymm10
	vmovups	352(%r12,%rsi,4), %ymm11
	vmovups	384(%r12,%rsi,4), %ymm12
	vmovups	416(%r12,%rsi,4), %ymm13
	vmovups	448(%r12,%rsi,4), %ymm14
	vmovups	480(%r12,%rsi,4), %ymm15
	vmovups	512(%r12,%rsi,4), %ymm16
	vmovups	544(%r12,%rsi,4), %ymm17
	vmovups	576(%r12,%rsi,4), %ymm18
	vmovups	608(%r12,%rsi,4), %ymm19
	vmovups	640(%r12,%rsi,4), %ymm20
	vmovups	672(%r12,%rsi,4), %ymm21
	vmovups	704(%r12,%rsi,4), %ymm22
	vmovups	736(%r12,%rsi,4), %ymm23
	movl	$736, %ecx
	.p2align	4
.LBB42_12:
	movslq	%edx, %rdx
	vaddps	-736(%rax,%rcx), %ymm0, %ymm24
	vaddps	-704(%rax,%rcx), %ymm1, %ymm25
	vaddps	-672(%rax,%rcx), %ymm2, %ymm26
	vaddps	-640(%rax,%rcx), %ymm3, %ymm27
	vmovups	%ymm24, (%r13,%rdx,4)
	vmovups	%ymm25, 32(%r13,%rdx,4)
	vmovups	%ymm26, 64(%r13,%rdx,4)
	vmovups	%ymm27, 96(%r13,%rdx,4)
	vaddps	-608(%rax,%rcx), %ymm4, %ymm24
	vaddps	-576(%rax,%rcx), %ymm5, %ymm25
	vaddps	-544(%rax,%rcx), %ymm6, %ymm26
	vaddps	-512(%rax,%rcx), %ymm7, %ymm27
	vmovups	%ymm24, 128(%r13,%rdx,4)
	vmovups	%ymm25, 160(%r13,%rdx,4)
	vmovups	%ymm26, 192(%r13,%rdx,4)
	vmovups	%ymm27, 224(%r13,%rdx,4)
	vaddps	-480(%rax,%rcx), %ymm8, %ymm24
	vaddps	-448(%rax,%rcx), %ymm9, %ymm25
	vaddps	-416(%rax,%rcx), %ymm10, %ymm26
	vaddps	-384(%rax,%rcx), %ymm11, %ymm27
	vmovups	%ymm24, 256(%r13,%rdx,4)
	vmovups	%ymm25, 288(%r13,%rdx,4)
	vmovups	%ymm26, 320(%r13,%rdx,4)
	vmovups	%ymm27, 352(%r13,%rdx,4)
	vaddps	-352(%rax,%rcx), %ymm12, %ymm24
	vaddps	-320(%rax,%rcx), %ymm13, %ymm25
	vaddps	-288(%rax,%rcx), %ymm14, %ymm26
	vaddps	-256(%rax,%rcx), %ymm15, %ymm27
	vmovups	%ymm24, 384(%r13,%rdx,4)
	vmovups	%ymm25, 416(%r13,%rdx,4)
	vmovups	%ymm26, 448(%r13,%rdx,4)
	vmovups	%ymm27, 480(%r13,%rdx,4)
	vaddps	-224(%rax,%rcx), %ymm16, %ymm24
	vaddps	-192(%rax,%rcx), %ymm17, %ymm25
	vaddps	-160(%rax,%rcx), %ymm18, %ymm26
	vaddps	-128(%rax,%rcx), %ymm19, %ymm27
	vmovups	%ymm24, 512(%r13,%rdx,4)
	vmovups	%ymm25, 544(%r13,%rdx,4)
	vmovups	%ymm26, 576(%r13,%rdx,4)
	vmovups	%ymm27, 608(%r13,%rdx,4)
	vaddps	-96(%rax,%rcx), %ymm20, %ymm24
	vaddps	-64(%rax,%rcx), %ymm21, %ymm25
	vaddps	-32(%rax,%rcx), %ymm22, %ymm26
	vaddps	(%rax,%rcx), %ymm23, %ymm27
	vmovups	%ymm24, 640(%r13,%rdx,4)
	vmovups	%ymm25, 672(%r13,%rdx,4)
	vmovups	%ymm26, 704(%r13,%rdx,4)
	vmovups	%ymm27, 736(%r13,%rdx,4)
	addq	$768, %rcx
	addl	$3072, %edx
	cmpq	$49888, %rcx
	jne	.LBB42_12
	movl	$1, %edi
	movl	%ebp, %esi
	movq	%rax, %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	vzeroupper
	callq	*(%rax)
	testl	%eax, %eax
	movl	$-1, %ecx
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	jne	.LBB42_14
	incl	%ebx
	xorl	%ecx, %ecx
	cmpl	%r14d, %ebx
	jne	.LBB42_4
	jmp	.LBB42_14
.LBB42_1:
	xorl	%ecx, %ecx
.LBB42_14:
	movl	%ecx, %eax
	addq	$40, %rsp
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
.Lfunc_end42:
	.size	.L__tvm_parallel_lambda.139, .Lfunc_end42-.L__tvm_parallel_lambda.139
	.cfi_endproc

	.p2align	4
	.type	fused_matmul5_add4_compute_,@function