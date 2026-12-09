fused_conv2d_subtract_divide_expand_dims_multiply_expand_dims_add1_relu_compute_:
.Lfunc_begin3:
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
.Ltmp382:
	movq	%r9, %r15
	movq	%r8, %r12
	movq	%rcx, %r13
	movq	%rdx, %r14
	movq	%rsi, %rbx
	movl	%edi, %ebp
.Ltmp383:
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	movl	$861184, %edx
.Ltmp384:
	movl	$1, %edi
.Ltmp385:
	movl	%ebp, %esi
.Ltmp386:
	movl	$2, %ecx
.Ltmp387:
	movl	$32, %r8d
.Ltmp388:
	callq	*(%rax)
.Ltmp389:
	movq	%rax, %rcx
.Ltmp390:
	movl	$-1, %eax
	testq	%rcx, %rcx
	jne	.LBB3_1
.Ltmp391:
.LBB3_39:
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
.Ltmp392:
	.cfi_def_cfa_offset 8
	retq
.Ltmp393:
.LBB3_1:
	.cfi_def_cfa_offset 400
	movq	%r14, 16(%rsp)
.Ltmp394:
	movq	%r13, 56(%rsp)
.Ltmp395:
	movq	%r12, 64(%rsp)
.Ltmp396:
	movq	%r15, 72(%rsp)
.Ltmp397:
	movq	%rcx, 32(%rsp)
.Ltmp398:
	movl	$802816, %edx
	movl	$1, %edi
	movl	%ebp, 12(%rsp)
.Ltmp399:
	movl	%ebp, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
.Ltmp400:
	movq	%rax, 24(%rsp)
.Ltmp401:
	testq	%rax, %rax
	jne	.LBB3_3
.Ltmp402:
	movl	$-1, %eax
	jmp	.LBB3_39
.Ltmp403:
.LBB3_3:
	movq	408(%rsp), %rcx
	addq	$-4, %rbx
.Ltmp404:
	xorl	%eax, %eax
	movb	$-2, %dl
	vxorps	%xmm0, %xmm0, %xmm0
	movq	32(%rsp), %rsi
	movq	%rsi, %rdi
.Ltmp405:
.LBB3_4:
	movq	%rbx, %r8
	xorl	%r9d, %r9d
	jmp	.LBB3_5
.Ltmp406:
	.p2align	4
.LBB3_14:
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
.Ltmp407:
	vmovss	(%r8), %xmm1
	vmovss	%xmm1, 224(%rdi,%r9)
.Ltmp408:
	movl	$0, 228(%rdi,%r9)
.Ltmp409:
.LBB3_15:
	addq	$232, %r9
.Ltmp410:
	addq	$224, %r8
	cmpq	$13456, %r9
	je	.LBB3_7
.Ltmp411:
.LBB3_5:
	cmpq	$13224, %r9
	setne	%r10b
	testq	%r9, %r9
	setne	%r11b
.Ltmp412:
	testb	%r10b, %r11b
	jne	.LBB3_14
.Ltmp413:
	vmovups	%ymm0, 192(%rdi,%r9)
	vmovups	%ymm0, 160(%rdi,%r9)
	vmovups	%ymm0, 128(%rdi,%r9)
	vmovups	%ymm0, 96(%rdi,%r9)
	vmovups	%ymm0, 64(%rdi,%r9)
	vmovups	%ymm0, 32(%rdi,%r9)
	vmovups	%ymm0, (%rdi,%r9)
	movq	$0, 224(%rdi,%r9)
.Ltmp414:
	jmp	.LBB3_15
.Ltmp415:
.LBB3_7:
	incq	%rax
.Ltmp416:
	addq	$13456, %rdi
	addq	$12544, %rbx
	cmpq	$64, %rax
	jne	.LBB3_4
.Ltmp417:
	movq	%rsi, %rax
.Ltmp418:
	addq	$27384, %rax
	movq	%rax, 48(%rsp)
	xorl	%edi, %edi
	vxorps	%xmm0, %xmm0, %xmm0
	movq	16(%rsp), %r9
.Ltmp419:
.LBB3_9:
	leaq	(%rdi,%rdi,8), %rax
	shlq	$8, %rax
	movq	16(%rsp), %rdx
	vmovss	(%rdx,%rax), %xmm1
	vmovss	4(%rdx,%rax), %xmm2
	movq	%rdi, 40(%rsp)
.Ltmp420:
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
	jmp	.LBB3_10
.Ltmp421:
	.p2align	4
.LBB3_41:
	addq	$232, %rbx
	cmpq	$56, %r14
	je	.LBB3_16
.Ltmp422:
.LBB3_10:
	imulq	$224, %r14, %rdx
	addq	%r10, %rdx
	imulq	$58, %r14, %rdi
	incq	%r14
.Ltmp423:
	leaq	58(%rdi), %rax
	leaq	116(%rdi), %r8
	movq	%rbx, %r15
	xorl	%r12d, %r12d
	jmp	.LBB3_11
.Ltmp424:
	.p2align	4
.LBB3_40:
	vmovss	%xmm10, (%rdx,%r12,4)
	incq	%r12
.Ltmp425:
	addq	$4, %r15
	cmpq	$56, %r12
	je	.LBB3_41
.Ltmp426:
.LBB3_11:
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
.Ltmp427:
	.p2align	4
.LBB3_12:
	vmovss	-13928(%r11), %xmm11
.Ltmp428:
	vmovss	-13924(%r11), %xmm12
	vfmadd132ss	-68(%r9,%r13), %xmm10, %xmm11
	vfmadd231ss	-64(%r9,%r13), %xmm12, %xmm11
.Ltmp429:
	vmovss	-13920(%r11), %xmm10
	vfmadd132ss	-60(%r9,%r13), %xmm11, %xmm10
.Ltmp430:
	vmovss	-13696(%r11), %xmm11
	vfmadd132ss	-56(%r9,%r13), %xmm10, %xmm11
.Ltmp431:
	vmovss	-13692(%r11), %xmm10
	vfmadd132ss	-52(%r9,%r13), %xmm11, %xmm10
.Ltmp432:
	vmovss	-13688(%r11), %xmm11
	vfmadd132ss	-48(%r9,%r13), %xmm10, %xmm11
.Ltmp433:
	vmovss	-13464(%r11), %xmm10
	vfmadd132ss	-44(%r9,%r13), %xmm11, %xmm10
.Ltmp434:
	vmovss	-13460(%r11), %xmm11
	vfmadd132ss	-40(%r9,%r13), %xmm10, %xmm11
.Ltmp435:
	vmovss	-13456(%r11), %xmm10
	vfmadd132ss	-36(%r9,%r13), %xmm11, %xmm10
.Ltmp436:
	cmpq	$2336, %r13
	je	.LBB3_40
.Ltmp437:
	vmovss	-472(%r11), %xmm11
.Ltmp438:
	vmovss	-468(%r11), %xmm12
	vfmadd231ss	-32(%r9,%r13), %xmm11, %xmm10
	vfmadd231ss	-28(%r9,%r13), %xmm12, %xmm10
.Ltmp439:
	vmovss	-464(%r11), %xmm11
	vfmadd132ss	-24(%r9,%r13), %xmm10, %xmm11
.Ltmp440:
	vmovss	-240(%r11), %xmm10
	vfmadd132ss	-20(%r9,%r13), %xmm11, %xmm10
.Ltmp441:
	vmovss	-236(%r11), %xmm11
	vfmadd132ss	-16(%r9,%r13), %xmm10, %xmm11
.Ltmp442:
	vmovss	-232(%r11), %xmm10
	vfmadd132ss	-12(%r9,%r13), %xmm11, %xmm10
.Ltmp443:
	vmovss	-8(%r11), %xmm11
	vfmadd132ss	-8(%r9,%r13), %xmm10, %xmm11
.Ltmp444:
	vmovss	-4(%r11), %xmm12
	vfmadd132ss	-4(%r9,%r13), %xmm11, %xmm12
.Ltmp445:
	vmovss	(%r11), %xmm10
	vfmadd132ss	(%r9,%r13), %xmm12, %xmm10
.Ltmp446:
	addq	$72, %r13
	addq	$26912, %r11
	jmp	.LBB3_12
.Ltmp447:
.LBB3_16:
	movq	40(%rsp), %rdi
	incq	%rdi
.Ltmp448:
	addq	$2304, %r9
.Ltmp449:
	cmpq	$64, %rdi
	jne	.LBB3_9
.Ltmp450:
	xorl	%eax, %eax
	movq	24(%rsp), %rdx
	movq	%rdx, %rdi
.Ltmp451:
.LBB3_18:
	movq	56(%rsp), %rsi
	vbroadcastss	(%rsi,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp452:
	.p2align	4
.LBB3_19:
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
.Ltmp453:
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
.Ltmp454:
	addq	$448, %rsi
.Ltmp455:
	cmpq	$12960, %rsi
	jne	.LBB3_19
.Ltmp456:
	incq	%rax
.Ltmp457:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB3_18
.Ltmp458:
	xorl	%eax, %eax
.Ltmp459:
	movq	%rdx, %rdi
.Ltmp460:
.LBB3_22:
	movq	64(%rsp), %rsi
	vbroadcastss	(%rsi,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp461:
	.p2align	4
.LBB3_23:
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
.Ltmp462:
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
.Ltmp463:
	addq	$448, %rsi
.Ltmp464:
	cmpq	$12960, %rsi
	jne	.LBB3_23
.Ltmp465:
	incq	%rax
.Ltmp466:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB3_22
.Ltmp467:
	movq	72(%rsp), %rax
.Ltmp468:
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
.Ltmp469:
	movq	%rdx, %rdi
.Ltmp470:
.LBB3_26:
	vbroadcastss	80(%rsp,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp471:
	.p2align	4
.LBB3_27:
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
.Ltmp472:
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
.Ltmp473:
	addq	$448, %rsi
.Ltmp474:
	cmpq	$12960, %rsi
	jne	.LBB3_27
.Ltmp475:
	incq	%rax
.Ltmp476:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB3_26
.Ltmp477:
	movq	400(%rsp), %rax
.Ltmp478:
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
.Ltmp479:
	movq	%rdx, %rdi
.Ltmp480:
.LBB3_30:
	vbroadcastss	80(%rsp,%rax,4), %ymm0
	movl	$416, %esi
.Ltmp481:
	.p2align	4
.LBB3_31:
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
.Ltmp482:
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
.Ltmp483:
	addq	$448, %rsi
.Ltmp484:
	cmpq	$12960, %rsi
	jne	.LBB3_31
.Ltmp485:
	incq	%rax
.Ltmp486:
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB3_30
.Ltmp487:
	xorl	%eax, %eax
.Ltmp488:
	vxorps	%xmm0, %xmm0, %xmm0
	movq	%rdx, %rdi
.Ltmp489:
.LBB3_34:
	movl	$192, %esi
.Ltmp490:
	.p2align	4
.LBB3_35:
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
.Ltmp491:
	addq	$224, %rsi
.Ltmp492:
	cmpq	$12736, %rsi
	jne	.LBB3_35
.Ltmp493:
	incq	%rax
.Ltmp494:
	addq	$12544, %rcx
	addq	$12544, %rdi
	cmpq	$64, %rax
	jne	.LBB3_34
.Ltmp495:
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rbx
	movl	$1, %edi
	movl	12(%rsp), %ebp
	movl	%ebp, %esi
	vzeroupper
	callq	*(%rbx)
.Ltmp496:
	testl	%eax, %eax
	movl	$-1, %eax
	jne	.LBB3_39
.Ltmp497:
	movl	$1, %edi
	movl	%ebp, %esi
	movq	32(%rsp), %rdx
	callq	*(%rbx)
	movl	%eax, %ecx
	xorl	%eax, %eax
	negl	%ecx
	sbbl	%eax, %eax
	jmp	.LBB3_39
.Ltmp498:
.Lfunc_end3:
	.size	fused_conv2d_subtract_divide_expand_dims_multiply_expand_dims_add1_relu_compute_, .Lfunc_end3-fused_conv2d_subtract_divide_expand_dims_multiply_expand_dims_add1_relu_compute_
	.cfi_endproc

	.weak	__tvm_ffi_main
	.p2align	4
	.type	__tvm_ffi_main,@function