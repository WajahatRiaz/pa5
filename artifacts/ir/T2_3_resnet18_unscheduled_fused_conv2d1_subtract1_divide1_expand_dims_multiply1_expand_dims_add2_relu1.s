fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_:
.Lfunc_begin24:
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
	subq	$344, %rsp
	.cfi_def_cfa_offset 400
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
.Ltmp7350:
	movq	%r9, %r15
	movq	%r8, %r12
	movq	%rcx, %r13
	movq	%rdx, %r14
	movq	%rsi, %rbx
	movl	%edi, %ebp
.Ltmp7351:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$861184, %edx
.Ltmp7352:
	movl	$1, %edi
.Ltmp7353:
	movl	%ebp, %esi
.Ltmp7354:
	movl	$2, %ecx
.Ltmp7355:
	movl	$32, %r8d
.Ltmp7356:
	callq	*(%rax)
.Ltmp7357:
	movq	%rax, %rcx
.Ltmp7358:
	movl	$-1, %eax
	testq	%rcx, %rcx
	jne	.LBB24_1
.Ltmp7359:
.LBB24_39:
	addq	$344, %rsp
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
.Ltmp7360:
	.cfi_def_cfa_offset 8
	retq
.Ltmp7361:
.LBB24_1:
	.cfi_def_cfa_offset 400
	movq	%r14, 16(%rsp)
.Ltmp7362:
	movq	%r13, 56(%rsp)
.Ltmp7363:
	movq	%r12, 64(%rsp)
.Ltmp7364:
	movq	%r15, 72(%rsp)
.Ltmp7365:
	movq	%rcx, 32(%rsp)
.Ltmp7366:
	movl	$802816, %edx
	movl	$1, %edi
	movl	%ebp, 12(%rsp)
.Ltmp7367:
	movl	%ebp, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
.Ltmp7368:
	movq	%rax, 24(%rsp)
.Ltmp7369:
	testq	%rax, %rax
	jne	.LBB24_3
.Ltmp7370:
	movl	$-1, %eax
	jmp	.LBB24_39
.Ltmp7371:
.LBB24_3:
	movq	408(%rsp), %rcx
	addq	$-4, %rbx
.Ltmp7372:
	xorl	%eax, %eax
	movb	$-2, %dl
	vxorps	%xmm0, %xmm0, %xmm0
	movq	32(%rsp), %rsi
	movq	%rsi, %rdi
.Ltmp7373:
.LBB24_4:
	movq	%rbx, %r8
	xorl	%r9d, %r9d
	jmp	.LBB24_5
.Ltmp7374:
	.p2align	4
.LBB24_14:
	kmovd	%edx, %k1
	vmovups	-224(%r8), %ymm1 {%k1} {z}
	vmovups	-192(%r8), %ymm2
	vmovups	%ymm1, (%rdi,%r9)
	vmovups	%ymm2, 32(%rdi,%r9)
	vmovups	-160(%r8), %ymm1
	vmovups	-128(%r8), %ymm2
	vmovups	%ymm1, 64(%rdi,%r9)
	vmovups	%ymm2, 96(%rdi,%r9)
	vmovups	-96(%r8), %ymm1
	vmovups	-64(%r8), %ymm2
	vmovups	%ymm1, 128(%rdi,%r9)
	vmovups	%ymm2, 160(%rdi,%r9)
	vmovups	-32(%r8), %ymm1
	vmovups	%ymm1, 192(%rdi,%r9)
.Ltmp7375:
	vmovss	(%r8), %xmm1
	vmovss	%xmm1, 224(%rdi,%r9)
.Ltmp7376:
	movl	$0, 228(%rdi,%r9)
.Ltmp7377:
.LBB24_15:
	addq	$232, %r9
.Ltmp7378:
	addq	$224, %r8
	cmpq	$13456, %r9
	je	.LBB24_7
.Ltmp7379:
.LBB24_5:
	cmpq	$13224, %r9
	setne	%r10b
	testq	%r9, %r9
	setne	%r11b
.Ltmp7380:
	testb	%r10b, %r11b
	jne	.LBB24_14
.Ltmp7381:
	vmovups	%ymm0, 192(%rdi,%r9)
	vmovups	%ymm0, 160(%rdi,%r9)
	vmovups	%ymm0, 128(%rdi,%r9)
	vmovups	%ymm0, 96(%rdi,%r9)
	vmovups	%ymm0, 64(%rdi,%r9)
	vmovups	%ymm0, 32(%rdi,%r9)
	vmovups	%ymm0, (%rdi,%r9)
	movq	$0, 224(%rdi,%r9)
.Ltmp7382:
	jmp	.LBB24_15
.Ltmp7383:
.LBB24_7:
	incq	%rax
.Ltmp7384:
	addq	$13456, %rdi
	addq	$12544, %rbx
	cmpq	$64, %rax
	jne	.LBB24_4
.Ltmp7385:
	movq	%rsi, %rax
.Ltmp7386:
	addq	$27384, %rax
	movq	%rax, 48(%rsp)
	xorl	%edi, %edi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	16(%rsp), %r9
.Ltmp7387:
.LBB24_9:
	leaq	(%rdi,%rdi,8), %rax
	shlq	$8, %rax
	movq	16(%rsp), %rdx
	vmovss	(%rdx,%rax), %xmm1
	vmovss	4(%rdx,%rax), %xmm2
	movq	%rdi, 40(%rsp)
.Ltmp7388:
	imulq	$12544, %rdi, %r10
	addq	24(%rsp), %r10
	vmovss	32(%rdx,%rax), %xmm3
	vmovss	28(%rdx,%rax), %xmm4
	vmovss	24(%rdx,%rax), %xmm5
	vmovss	20(%rdx,%rax), %xmm6
	vmovss	16(%rdx,%rax), %xmm7
	vmovss	12(%rdx,%rax), %xmm8
	vmovss	8(%rdx,%rax), %xmm9
	movq	48(%rsp), %rbx
	xorl	%r14d, %r14d
	jmp	.LBB24_10
.Ltmp7389:
	.p2align	4
.LBB24_41:
	addq	$232, %rbx
	cmpq	$56, %r14
	je	.LBB24_16
.Ltmp7390:
.LBB24_10:
	imulq	$224, %r14, %rdx
	addq	%r10, %rdx
	imulq	$58, %r14, %rdi
	incq	%r14
.Ltmp7391:
	leaq	58(%rdi), %rax
	leaq	116(%rdi), %r8
	movq	%rbx, %r15
	xorl	%r12d, %r12d
	jmp	.LBB24_11
.Ltmp7392:
	.p2align	4
.LBB24_40:
	vmovss	%xmm10, (%rdx,%r12,4)
	incq	%r12
.Ltmp7393:
	addq	$4, %r15
	cmpq	$56, %r12
	je	.LBB24_41
.Ltmp7394:
.LBB24_11:
	leaq	(%r12,%r8), %r11
	leaq	(%r12,%rax), %r13
	leaq	(%r12,%rdi), %rbp
	vmovss	(%rsi,%rbp,4), %xmm10
	vfmadd132ss	%xmm1, %xmm0, %xmm10
	vfmadd231ss	4(%rsi,%rbp,4), %xmm2, %xmm10
	vfmadd231ss	8(%rsi,%rbp,4), %xmm9, %xmm10
	vfmadd231ss	(%rsi,%r13,4), %xmm8, %xmm10
	vfmadd231ss	4(%rsi,%r13,4), %xmm7, %xmm10
	vfmadd231ss	8(%rsi,%r13,4), %xmm6, %xmm10
	vfmadd231ss	(%rsi,%r11,4), %xmm5, %xmm10
	vfmadd231ss	4(%rsi,%r11,4), %xmm4, %xmm10
	vfmadd231ss	8(%rsi,%r11,4), %xmm3, %xmm10
	movl	$104, %r13d
	movq	%r15, %r11
.Ltmp7395:
	.p2align	4
.LBB24_12:
	vmovss	-13928(%r11), %xmm11
.Ltmp7396:
	vmovss	-13924(%r11), %xmm12
	vfmadd132ss	-68(%r9,%r13), %xmm10, %xmm11
	vfmadd231ss	-64(%r9,%r13), %xmm12, %xmm11
.Ltmp7397:
	vmovss	-13920(%r11), %xmm10
	vfmadd132ss	-60(%r9,%r13), %xmm11, %xmm10
.Ltmp7398:
	vmovss	-13696(%r11), %xmm11
	vfmadd132ss	-56(%r9,%r13), %xmm10, %xmm11
.Ltmp7399:
	vmovss	-13692(%r11), %xmm10
	vfmadd132ss	-52(%r9,%r13), %xmm11, %xmm10
.Ltmp7400:
	vmovss	-13688(%r11), %xmm11
	vfmadd132ss	-48(%r9,%r13), %xmm10, %xmm11
.Ltmp7401:
	vmovss	-13464(%r11), %xmm10
	vfmadd132ss	-44(%r9,%r13), %xmm11, %xmm10
.Ltmp7402:
	vmovss	-13460(%r11), %xmm11
	vfmadd132ss	-40(%r9,%r13), %xmm10, %xmm11
.Ltmp7403:
	vmovss	-13456(%r11), %xmm10
	vfmadd132ss	-36(%r9,%r13), %xmm11, %xmm10
.Ltmp7404:
	cmpq	$2336, %r13
	je	.LBB24_40
.Ltmp7405:
	vmovss	-472(%r11), %xmm11
.Ltmp7406:
	vmovss	-468(%r11), %xmm12
	vfmadd231ss	-32(%r9,%r13), %xmm11, %xmm10
	vfmadd231ss	-28(%r9,%r13), %xmm12, %xmm10
.Ltmp7407:
	vmovss	-464(%r11), %xmm11
	vfmadd132ss	-24(%r9,%r13), %xmm10, %xmm11
.Ltmp7408:
	vmovss	-240(%r11), %xmm10
	vfmadd132ss	-20(%r9,%r13), %xmm11, %xmm10
.Ltmp7409:
	vmovss	-236(%r11), %xmm11
	vfmadd132ss	-16(%r9,%r13), %xmm10, %xmm11
.Ltmp7410:
	vmovss	-232(%r11), %xmm10
	vfmadd132ss	-12(%r9,%r13), %xmm11, %xmm10
.Ltmp7411:
	vmovss	-8(%r11), %xmm11
	vfmadd132ss	-8(%r9,%r13), %xmm10, %xmm11
.Ltmp7412:
	vmovss	-4(%r11), %xmm12
	vfmadd132ss	-4(%r9,%r13), %xmm11, %xmm12
.Ltmp7413:
	vmovss	(%r11), %xmm10
	vfmadd132ss	(%r9,%r13), %xmm12, %xmm10
.Ltmp7414:
	addq	$72, %r13
	addq	$26912, %r11
	jmp	.LBB24_12
.Ltmp7415:
.LBB24_16:
	movq	40(%rsp), %rdi
	incq	%rdi
.Ltmp7416:
	addq	$2304, %r9
.Ltmp7417:
	cmpq	$64, %rdi
	jne	.LBB24_9
.Ltmp7418:
	xorl	%eax, %eax
	movq	24(%rsp), %rdx
	movq	%rdx, %rdi
.Ltmp7419:
.LBB24_18:
	movq	56(%rsp), %rsi
	vbroadcastss	(%rsi,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp7420:
	.p2align	4
.LBB24_19:
	vmovups	-416(%rdi,%rsi), %ymm1
	vmovups	-384(%rdi,%rsi), %ymm2
	vmovups	-352(%rdi,%rsi), %ymm3
	vmovups	-320(%rdi,%rsi), %ymm4
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -416(%rdi,%rsi)
	vmovups	%ymm2, -384(%rdi,%rsi)
	vsubps	%ymm0, %ymm3, %ymm1
	vsubps	%ymm0, %ymm4, %ymm2
	vmovups	%ymm1, -352(%rdi,%rsi)
	vmovups	%ymm2, -320(%rdi,%rsi)
	vmovups	-288(%rdi,%rsi), %ymm1
	vmovups	-256(%rdi,%rsi), %ymm2
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -288(%rdi,%rsi)
	vmovups	%ymm2, -256(%rdi,%rsi)
	vmovups	-224(%rdi,%rsi), %ymm1
	vsubps	%ymm0, %ymm1, %ymm1
	vmovups	%ymm1, -224(%rdi,%rsi)
.Ltmp7421:
	vmovups	-192(%rdi,%rsi), %ymm1
	vmovups	-160(%rdi,%rsi), %ymm2
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vmovups	-128(%rdi,%rsi), %ymm1
	vmovups	-96(%rdi,%rsi), %ymm2
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vmovups	-64(%rdi,%rsi), %ymm1
	vmovups	-32(%rdi,%rsi), %ymm2
	vsubps	%ymm0, %ymm1, %ymm1
	vsubps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vmovups	(%rdi,%rsi), %ymm1
	vsubps	%ymm0, %ymm1, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7422:
	addq	$448, %rsi
.Ltmp7423:
	cmpq	$12960, %rsi
	jne	.LBB24_19
.Ltmp7424:
	incq	%rax
.Ltmp7425:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_18
.Ltmp7426:
	xorl	%eax, %eax
.Ltmp7427:
	movq	%rdx, %rdi
.Ltmp7428:
.LBB24_22:
	movq	64(%rsp), %rsi
	vbroadcastss	(%rsi,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp7429:
	.p2align	4
.LBB24_23:
	vmovups	-416(%rdi,%rsi), %ymm1
	vmovups	-384(%rdi,%rsi), %ymm2
	vmovups	-352(%rdi,%rsi), %ymm3
	vmovups	-320(%rdi,%rsi), %ymm4
	vdivps	%ymm0, %ymm1, %ymm1
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -416(%rdi,%rsi)
	vmovups	%ymm2, -384(%rdi,%rsi)
	vdivps	%ymm0, %ymm3, %ymm1
	vdivps	%ymm0, %ymm4, %ymm2
	vmovups	%ymm1, -352(%rdi,%rsi)
	vmovups	%ymm2, -320(%rdi,%rsi)
	vmovups	-288(%rdi,%rsi), %ymm1
	vmovups	-256(%rdi,%rsi), %ymm2
	vdivps	%ymm0, %ymm1, %ymm1
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -288(%rdi,%rsi)
	vmovups	%ymm2, -256(%rdi,%rsi)
	vmovups	-224(%rdi,%rsi), %ymm1
	vdivps	%ymm0, %ymm1, %ymm1
	vmovups	%ymm1, -224(%rdi,%rsi)
.Ltmp7430:
	vmovups	-192(%rdi,%rsi), %ymm1
	vmovups	-160(%rdi,%rsi), %ymm2
	vdivps	%ymm0, %ymm1, %ymm1
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vmovups	-128(%rdi,%rsi), %ymm1
	vmovups	-96(%rdi,%rsi), %ymm2
	vdivps	%ymm0, %ymm1, %ymm1
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vmovups	-64(%rdi,%rsi), %ymm1
	vmovups	-32(%rdi,%rsi), %ymm2
	vdivps	%ymm0, %ymm1, %ymm1
	vdivps	%ymm0, %ymm2, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vmovups	(%rdi,%rsi), %ymm1
	vdivps	%ymm0, %ymm1, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7431:
	addq	$448, %rsi
.Ltmp7432:
	cmpq	$12960, %rsi
	jne	.LBB24_23
.Ltmp7433:
	incq	%rax
.Ltmp7434:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_22
.Ltmp7435:
	movq	72(%rsp), %rax
.Ltmp7436:
	vmovups	224(%rax), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	192(%rax), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	160(%rax), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	128(%rax), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	(%rax), %ymm0
	vmovups	64(%rax), %ymm1
	vmovups	96(%rax), %ymm2
	vmovups	%ymm2, 176(%rsp)
	vmovups	%ymm1, 144(%rsp)
	vmovups	32(%rax), %ymm1
	vmovups	%ymm1, 112(%rsp)
	vmovups	%ymm0, 80(%rsp)
	xorl	%eax, %eax
.Ltmp7437:
	movq	%rdx, %rdi
.Ltmp7438:
.LBB24_26:
	vbroadcastss	80(%rsp,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp7439:
	.p2align	4
.LBB24_27:
	vmulps	-416(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-384(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -416(%rdi,%rsi)
	vmovups	%ymm2, -384(%rdi,%rsi)
	vmulps	-352(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-320(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -352(%rdi,%rsi)
	vmovups	%ymm2, -320(%rdi,%rsi)
	vmulps	-288(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-256(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -288(%rdi,%rsi)
	vmovups	%ymm2, -256(%rdi,%rsi)
	vmulps	-224(%rdi,%rsi), %ymm0, %ymm1
	vmovups	%ymm1, -224(%rdi,%rsi)
.Ltmp7440:
	vmulps	-192(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-160(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vmulps	-128(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-96(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vmulps	-64(%rdi,%rsi), %ymm0, %ymm1
	vmulps	-32(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vmulps	(%rdi,%rsi), %ymm0, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7441:
	addq	$448, %rsi
.Ltmp7442:
	cmpq	$12960, %rsi
	jne	.LBB24_27
.Ltmp7443:
	incq	%rax
.Ltmp7444:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_26
.Ltmp7445:
	movq	400(%rsp), %rax
.Ltmp7446:
	vmovups	224(%rax), %ymm0
	vmovups	%ymm0, 304(%rsp)
	vmovups	192(%rax), %ymm0
	vmovups	%ymm0, 272(%rsp)
	vmovups	160(%rax), %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	128(%rax), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	(%rax), %ymm0
	vmovups	64(%rax), %ymm1
	vmovups	96(%rax), %ymm2
	vmovups	%ymm2, 176(%rsp)
	vmovups	%ymm1, 144(%rsp)
	vmovups	32(%rax), %ymm1
	vmovups	%ymm1, 112(%rsp)
	vmovups	%ymm0, 80(%rsp)
	xorl	%eax, %eax
.Ltmp7447:
	movq	%rdx, %rdi
.Ltmp7448:
.LBB24_30:
	vbroadcastss	80(%rsp,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp7449:
	.p2align	4
.LBB24_31:
	vaddps	-416(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-384(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -416(%rdi,%rsi)
	vmovups	%ymm2, -384(%rdi,%rsi)
	vaddps	-352(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-320(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -352(%rdi,%rsi)
	vmovups	%ymm2, -320(%rdi,%rsi)
	vaddps	-288(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-256(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -288(%rdi,%rsi)
	vmovups	%ymm2, -256(%rdi,%rsi)
	vaddps	-224(%rdi,%rsi), %ymm0, %ymm1
	vmovups	%ymm1, -224(%rdi,%rsi)
.Ltmp7450:
	vaddps	-192(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-160(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -192(%rdi,%rsi)
	vmovups	%ymm2, -160(%rdi,%rsi)
	vaddps	-128(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-96(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -128(%rdi,%rsi)
	vmovups	%ymm2, -96(%rdi,%rsi)
	vaddps	-64(%rdi,%rsi), %ymm0, %ymm1
	vaddps	-32(%rdi,%rsi), %ymm0, %ymm2
	vmovups	%ymm1, -64(%rdi,%rsi)
	vmovups	%ymm2, -32(%rdi,%rsi)
	vaddps	(%rdi,%rsi), %ymm0, %ymm1
	vmovups	%ymm1, (%rdi,%rsi)
.Ltmp7451:
	addq	$448, %rsi
.Ltmp7452:
	cmpq	$12960, %rsi
	jne	.LBB24_31
.Ltmp7453:
	incq	%rax
.Ltmp7454:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_30
.Ltmp7455:
	xorl	%eax, %eax
.Ltmp7456:
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdx, %rdi
.Ltmp7457:
.LBB24_34:
	movl	$192, %esi
.Ltmp7458:
	.p2align	4
.LBB24_35:
	vmovups	-192(%rdi,%rsi), %ymm1
	vmovups	-160(%rdi,%rsi), %ymm2
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmovaps	%ymm1, -192(%rcx,%rsi)
	vmovaps	%ymm2, -160(%rcx,%rsi)
	vmovups	-128(%rdi,%rsi), %ymm1
	vmovups	-96(%rdi,%rsi), %ymm2
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmovaps	%ymm1, -128(%rcx,%rsi)
	vmovaps	%ymm2, -96(%rcx,%rsi)
	vmovups	-64(%rdi,%rsi), %ymm1
	vmovups	-32(%rdi,%rsi), %ymm2
	vmaxps	%ymm0, %ymm1, %ymm1
	vmaxps	%ymm0, %ymm2, %ymm2
	vmovaps	%ymm1, -64(%rcx,%rsi)
	vmovaps	%ymm2, -32(%rcx,%rsi)
	vmovups	(%rdi,%rsi), %ymm1
	vmaxps	%ymm0, %ymm1, %ymm1
	vmovaps	%ymm1, (%rcx,%rsi)
.Ltmp7459:
	addq	$224, %rsi
.Ltmp7460:
	cmpq	$12736, %rsi
	jne	.LBB24_35
.Ltmp7461:
	incq	%rax
.Ltmp7462:
	addq	$12544, %rcx
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB24_34
.Ltmp7463:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rbx
	movl	$1, %edi
	movl	12(%rsp), %ebp
	movl	%ebp, %esi
	vzeroupper
	callq	*(%rbx)
.Ltmp7464:
	testl	%eax, %eax
	movl	$-1, %eax
	jne	.LBB24_39
.Ltmp7465:
	movl	$1, %edi
	movl	%ebp, %esi
	movq	32(%rsp), %rdx
	callq	*(%rbx)
	movl	%eax, %ecx
	xorl	%eax, %eax
	negl	%ecx
	sbbl	%eax, %eax
	jmp	.LBB24_39
.Ltmp7466:
.Lfunc_end24:
	.size	fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_, .Lfunc_end24-fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_
	.cfi_endproc

	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
.LCPI25_0:
	.quad	0
	.quad	28
	.quad	56
	.quad	84
	.quad	112
	.quad	140
	.quad	168
	.quad	196
.LCPI25_1:
	.quad	224
	.quad	252
	.quad	280
	.quad	308
	.quad	336
	.quad	364
	.quad	392
	.quad	420
.LCPI25_2:
	.quad	448
	.quad	476
	.quad	504
	.quad	532
	.quad	560
	.quad	588
	.quad	616
	.quad	644
.LCPI25_3:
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
.LCPI25_4:
	.quad	1
.LCPI25_5:
	.quad	2
.LCPI25_6:
	.quad	3
.LCPI25_7:
	.quad	8
	.text
	.p2align	4
	.type	fused_conv2d2_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2_compute_,@function