fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_:
.Lfunc_begin26:
	.loc	1 0 0
	.cfi_startproc
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
.Ltmp6687:
	movl	88(%rsp), %eax
.Ltmp6688:
	movl	%eax, 8(%rsp)
	movq	%r9, 16(%rsp)
	movq	%r8, 24(%rsp)
	movq	%rdi, 32(%rsp)
	movq	%rsi, 40(%rsp)
	movq	%rdx, 48(%rsp)
	movq	80(%rsp), %rax
	movq	%rcx, 56(%rsp)
	movq	%rax, 64(%rsp)
	movq	__TVMBackendParallelLaunch@GOTPCREL(%rip), %rax
	leaq	.L__tvm_parallel_lambda.135(%rip), %rdi
.Ltmp6689:
	leaq	8(%rsp), %rsi
.Ltmp6690:
	xorl	%edx, %edx
.Ltmp6691:
	callq	*(%rax)
.Ltmp6692:
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Ltmp6693:
.Lfunc_end26:
	.size	fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_, .Lfunc_end26-fused_conv2d1_subtract1_divide1_expand_dims_multiply1_expand_dims_add2_relu1_compute_
	.cfi_endproc

	.section	.rodata,"a",@progbits
	.p2align	6, 0x0
.LCPI27_0:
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
.LCPI27_1:
	.quad	8
	.text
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
	leal	63(%rsi), %eax
	cltd
	idivl	%esi
	leal	1(%rdi), %edx
	imull	%eax, %edx
	cmpl	$64, %edx
	movl	$64, %ebp
	cmovll	%edx, %ebp
	imull	%edi, %eax
	cmpl	%ebp, %eax
	jge	.LBB27_32
	movl	(%rcx), %r14d
	movq	8(%rcx), %rdx
	movq	%rdx, 72(%rsp)
	movq	16(%rcx), %rdx
	movq	%rdx, 64(%rsp)
	movq	24(%rcx), %rdi
	movq	32(%rcx), %rdx
	movq	40(%rcx), %rsi
	movq	%rsi, 40(%rsp)
	movq	48(%rcx), %rsi
	movq	%rsi, 32(%rsp)
	movq	56(%rcx), %rcx
	movq	%rcx, 80(%rsp)
	movabsq	$13469017440256, %rcx
	movslq	%eax, %rbx
	addq	$-4, %rdi
	movq	%rdi, 48(%rsp)
	leaq	(%rbx,%rbx,8), %r15
	shlq	$8, %r15
	movq	%rdx, 56(%rsp)
	addq	%rdx, %r15
	movq	%rbx, %r12
	imulq	%rcx, %r12
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %r13
.LBB27_2:
	movl	$861184, %edx
	movl	$1, %edi
	movl	%r14d, %esi
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%r13)
	movl	%r14d, %esi
	movq	%rax, %r14
	movl	$-1, %eax
	testq	%r14, %r14
	je	.LBB27_33
	movq	%r14, 16(%rsp)
	movl	$12544, %edx
	movl	$1, %edi
	movl	%esi, 12(%rsp)
	movl	$2, %ecx
	movl	$32, %r8d
	callq	*(%r13)
	movq	%rax, (%rsp)
	testq	%rax, %rax
	je	.LBB27_35
	movq	72(%rsp), %rax
	vmovss	(%rax,%rbx,4), %xmm0
	movq	64(%rsp), %rax
	vmovss	(%rax,%rbx,4), %xmm1
	movq	48(%rsp), %rcx
	movq	16(%rsp), %rdx
	xorl	%esi, %esi
	jmp	.LBB27_6
.LBB27_5:
	incq	%rsi
	addq	$13456, %rdx
	addq	$12544, %rcx
	cmpq	$64, %rsi
	je	.LBB27_12
.LBB27_6:
	movq	%rcx, %rdi
	movq	%rdx, %r8
	xorl	%r9d, %r9d
	vxorps	%xmm3, %xmm3, %xmm3
	jmp	.LBB27_9
	.p2align	4
.LBB27_7:
	vmovups	%ymm3, 192(%r8)
	vmovups	%ymm3, 160(%r8)
	vmovups	%ymm3, 128(%r8)
	vmovups	%ymm3, 96(%r8)
	vmovups	%ymm3, 64(%r8)
	vmovups	%ymm3, 32(%r8)
	vmovups	%ymm3, (%r8)
	movq	$0, 224(%r8)
.LBB27_8:
	incq	%r9
	addq	$232, %r8
	addq	$224, %rdi
	cmpq	$58, %r9
	je	.LBB27_5
.LBB27_9:
	cmpl	$57, %r9d
	je	.LBB27_7
	testl	%r9d, %r9d
	je	.LBB27_7
	movl	$0, (%r8)
	vmovss	-220(%rdi), %xmm2
	vmovss	%xmm2, 4(%r8)
	vmovss	-216(%rdi), %xmm2
	vmovss	%xmm2, 8(%r8)
	vmovss	-212(%rdi), %xmm2
	vmovss	%xmm2, 12(%r8)
	vmovss	-208(%rdi), %xmm2
	vmovss	%xmm2, 16(%r8)
	vmovss	-204(%rdi), %xmm2
	vmovss	%xmm2, 20(%r8)
	vmovss	-200(%rdi), %xmm2
	vmovss	%xmm2, 24(%r8)
	vmovss	-196(%rdi), %xmm2
	vmovss	%xmm2, 28(%r8)
	vmovss	-192(%rdi), %xmm2
	vmovss	%xmm2, 32(%r8)
	vmovss	-188(%rdi), %xmm2
	vmovss	%xmm2, 36(%r8)
	vmovss	-184(%rdi), %xmm2
	vmovss	%xmm2, 40(%r8)
	vmovss	-180(%rdi), %xmm2
	vmovss	%xmm2, 44(%r8)
	vmovss	-176(%rdi), %xmm2
	vmovss	%xmm2, 48(%r8)
	vmovss	-172(%rdi), %xmm2
	vmovss	%xmm2, 52(%r8)
	vmovss	-168(%rdi), %xmm2
	vmovss	%xmm2, 56(%r8)
	vmovss	-164(%rdi), %xmm2
	vmovss	%xmm2, 60(%r8)
	vmovss	-160(%rdi), %xmm2
	vmovss	%xmm2, 64(%r8)
	vmovss	-156(%rdi), %xmm2
	vmovss	%xmm2, 68(%r8)
	vmovss	-152(%rdi), %xmm2
	vmovss	%xmm2, 72(%r8)
	vmovss	-148(%rdi), %xmm2
	vmovss	%xmm2, 76(%r8)
	vmovss	-144(%rdi), %xmm2
	vmovss	%xmm2, 80(%r8)
	vmovss	-140(%rdi), %xmm2
	vmovss	%xmm2, 84(%r8)
	vmovss	-136(%rdi), %xmm2
	vmovss	%xmm2, 88(%r8)
	vmovss	-132(%rdi), %xmm2
	vmovss	%xmm2, 92(%r8)
	vmovss	-128(%rdi), %xmm2
	vmovss	%xmm2, 96(%r8)
	vmovss	-124(%rdi), %xmm2
	vmovss	%xmm2, 100(%r8)
	vmovss	-120(%rdi), %xmm2
	vmovss	%xmm2, 104(%r8)
	vmovss	-116(%rdi), %xmm2
	vmovss	%xmm2, 108(%r8)
	vmovss	-112(%rdi), %xmm2
	vmovss	%xmm2, 112(%r8)
	vmovss	-108(%rdi), %xmm2
	vmovss	%xmm2, 116(%r8)
	vmovss	-104(%rdi), %xmm2
	vmovss	%xmm2, 120(%r8)
	vmovss	-100(%rdi), %xmm2
	vmovss	%xmm2, 124(%r8)
	vmovss	-96(%rdi), %xmm2
	vmovss	%xmm2, 128(%r8)
	vmovss	-92(%rdi), %xmm2
	vmovss	%xmm2, 132(%r8)
	vmovss	-88(%rdi), %xmm2
	vmovss	%xmm2, 136(%r8)
	vmovss	-84(%rdi), %xmm2
	vmovss	%xmm2, 140(%r8)
	vmovss	-80(%rdi), %xmm2
	vmovss	%xmm2, 144(%r8)
	vmovss	-76(%rdi), %xmm2
	vmovss	%xmm2, 148(%r8)
	vmovss	-72(%rdi), %xmm2
	vmovss	%xmm2, 152(%r8)
	vmovss	-68(%rdi), %xmm2
	vmovss	%xmm2, 156(%r8)
	vmovss	-64(%rdi), %xmm2
	vmovss	%xmm2, 160(%r8)
	vmovss	-60(%rdi), %xmm2
	vmovss	%xmm2, 164(%r8)
	vmovss	-56(%rdi), %xmm2
	vmovss	%xmm2, 168(%r8)
	vmovss	-52(%rdi), %xmm2
	vmovss	%xmm2, 172(%r8)
	vmovss	-48(%rdi), %xmm2
	vmovss	%xmm2, 176(%r8)
	vmovss	-44(%rdi), %xmm2
	vmovss	%xmm2, 180(%r8)
	vmovss	-40(%rdi), %xmm2
	vmovss	%xmm2, 184(%r8)
	vmovss	-36(%rdi), %xmm2
	vmovss	%xmm2, 188(%r8)
	vmovss	-32(%rdi), %xmm2
	vmovss	%xmm2, 192(%r8)
	vmovss	-28(%rdi), %xmm2
	vmovss	%xmm2, 196(%r8)
	vmovss	-24(%rdi), %xmm2
	vmovss	%xmm2, 200(%r8)
	vmovss	-20(%rdi), %xmm2
	vmovss	%xmm2, 204(%r8)
	vmovss	-16(%rdi), %xmm2
	vmovss	%xmm2, 208(%r8)
	vmovss	-12(%rdi), %xmm2
	vmovss	%xmm2, 212(%r8)
	vmovss	-8(%rdi), %xmm2
	vmovss	%xmm2, 216(%r8)
	vmovss	-4(%rdi), %xmm2
	vmovss	%xmm2, 220(%r8)
	vmovss	(%rdi), %xmm2
	vmovss	%xmm2, 224(%r8)
	movl	$0, 228(%r8)
	jmp	.LBB27_8
.LBB27_12:
	leaq	(%rbx,%rbx,8), %rax
	shlq	$8, %rax
	movq	56(%rsp), %rcx
	vmovss	(%rcx,%rax), %xmm2
	vmovss	4(%rcx,%rax), %xmm3
	vmovss	32(%rcx,%rax), %xmm4
	vmovss	28(%rcx,%rax), %xmm5
	vmovss	24(%rcx,%rax), %xmm6
	vmovss	20(%rcx,%rax), %xmm7
	vmovss	16(%rcx,%rax), %xmm8
	vmovss	12(%rcx,%rax), %xmm9
	vmovss	8(%rcx,%rax), %xmm10
	movq	16(%rsp), %r13
	addq	$27384, %r13
	movq	$0, 24(%rsp)
	jmp	.LBB27_14
.LBB27_13:
	addq	$232, %r13
	cmpq	$56, 24(%rsp)
	je	.LBB27_19
.LBB27_14:
	movq	24(%rsp), %rax
	imulq	$224, %rax, %rsi
	addq	(%rsp), %rsi
	imulq	$58, %rax, %rdi
	incq	%rax
	movq	%rax, 24(%rsp)
	leaq	58(%rdi), %r8
	leaq	116(%rdi), %r9
	movq	%r13, %rcx
	xorl	%r11d, %r11d
	movq	16(%rsp), %r14
	vxorps	%xmm14, %xmm14, %xmm14
	jmp	.LBB27_16
	.p2align	4
.LBB27_15:
	vmovss	%xmm11, (%rsi,%r11,4)
	incq	%r11
	addq	$4, %rcx
	cmpq	$56, %r11
	je	.LBB27_13
.LBB27_16:
	leaq	(%r11,%r9), %rdx
	leaq	(%r11,%r8), %r10
	leaq	(%r11,%rdi), %rax
	vmovss	(%r14,%rax,4), %xmm11
	vfmadd132ss	%xmm2, %xmm14, %xmm11
	vfmadd231ss	4(%r14,%rax,4), %xmm3, %xmm11
	vfmadd231ss	8(%r14,%rax,4), %xmm10, %xmm11
	vfmadd231ss	(%r14,%r10,4), %xmm9, %xmm11
	vfmadd231ss	4(%r14,%r10,4), %xmm8, %xmm11
	vfmadd231ss	8(%r14,%r10,4), %xmm7, %xmm11
	vfmadd231ss	(%r14,%rdx,4), %xmm6, %xmm11
	vfmadd231ss	4(%r14,%rdx,4), %xmm5, %xmm11
	vfmadd231ss	8(%r14,%rdx,4), %xmm4, %xmm11
	movl	$104, %edx
	movq	%rcx, %r10
	.p2align	4
.LBB27_17:
	vmovss	-13928(%r10), %xmm12
	vmovss	-13924(%r10), %xmm13
	vfmadd132ss	-68(%r15,%rdx), %xmm11, %xmm12
	vfmadd231ss	-64(%r15,%rdx), %xmm13, %xmm12
	vmovss	-13920(%r10), %xmm11
	vfmadd132ss	-60(%r15,%rdx), %xmm12, %xmm11
	vmovss	-13696(%r10), %xmm12
	vfmadd132ss	-56(%r15,%rdx), %xmm11, %xmm12
	vmovss	-13692(%r10), %xmm11
	vfmadd132ss	-52(%r15,%rdx), %xmm12, %xmm11
	vmovss	-13688(%r10), %xmm12
	vfmadd132ss	-48(%r15,%rdx), %xmm11, %xmm12
	vmovss	-13464(%r10), %xmm11
	vfmadd132ss	-44(%r15,%rdx), %xmm12, %xmm11
	vmovss	-13460(%r10), %xmm12
	vfmadd132ss	-40(%r15,%rdx), %xmm11, %xmm12
	vmovss	-13456(%r10), %xmm11
	vfmadd132ss	-36(%r15,%rdx), %xmm12, %xmm11
	cmpq	$2336, %rdx
	je	.LBB27_15
	vmovss	-472(%r10), %xmm12
	vmovss	-468(%r10), %xmm13
	vfmadd231ss	-32(%r15,%rdx), %xmm12, %xmm11
	vfmadd231ss	-28(%r15,%rdx), %xmm13, %xmm11
	vmovss	-464(%r10), %xmm12
	vfmadd132ss	-24(%r15,%rdx), %xmm11, %xmm12
	vmovss	-240(%r10), %xmm11
	vfmadd132ss	-20(%r15,%rdx), %xmm12, %xmm11
	vmovss	-236(%r10), %xmm12
	vfmadd132ss	-16(%r15,%rdx), %xmm11, %xmm12
	vmovss	-232(%r10), %xmm11
	vfmadd132ss	-12(%r15,%rdx), %xmm12, %xmm11
	vmovss	-8(%r10), %xmm12
	vfmadd132ss	-8(%r15,%rdx), %xmm11, %xmm12
	vmovss	-4(%r10), %xmm13
	vfmadd132ss	-4(%r15,%rdx), %xmm12, %xmm13
	vmovss	(%r10), %xmm11
	vfmadd132ss	(%r15,%rdx), %xmm13, %xmm11
	addq	$72, %rdx
	addq	$26912, %r10
	jmp	.LBB27_17
.LBB27_19:
	movq	40(%rsp), %rax
	vbroadcastss	(%rax,%rbx,4), %ymm2
	movl	$56, %ecx
	vmovdqa64	.LCPI27_0(%rip), %zmm3
.LBB27_20:
	vpsllq	$3, %zmm3, %zmm4
	vpsllq	$6, %zmm3, %zmm5
	vxorps	%xmm6, %xmm6, %xmm6
	vpsubq	%zmm4, %zmm5, %zmm4
	kxnorb	%k0, %k0, %k1
	movq	(%rsp), %rdx
	vgatherqps	(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, (%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	4(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 4(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	8(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 8(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	12(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 12(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	16(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 16(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	20(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 20(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	24(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 24(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	28(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 28(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	32(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 32(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	36(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 36(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	40(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 40(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	44(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 44(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	48(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 48(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	52(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 52(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	56(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 56(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	60(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 60(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	64(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 64(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	68(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 68(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	72(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 72(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	76(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 76(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	80(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 80(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	84(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 84(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	88(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 88(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	92(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 92(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	96(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 96(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	100(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 100(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	104(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 104(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	108(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 108(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	112(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 112(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	116(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 116(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	120(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 120(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	124(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 124(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	128(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 128(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	132(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 132(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	136(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 136(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	140(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 140(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	144(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 144(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	148(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 148(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	152(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 152(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	156(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 156(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	160(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 160(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	164(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 164(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	168(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 168(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	172(%rdx,%zmm4,4), %ymm6 {%k1}
	vsubps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 172(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	176(%rdx,%zmm4,4), %ymm6 {%k1}
	movq	40(%rsp), %rax
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vsubps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 176(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	180(%rdx,%zmm4,4), %ymm7 {%k1}
	vsubps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 180(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	184(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vsubps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 184(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	188(%rdx,%zmm4,4), %ymm7 {%k1}
	vsubps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 188(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	192(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vsubps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 192(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	196(%rdx,%zmm4,4), %ymm7 {%k1}
	vsubps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 196(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	200(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vsubps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 200(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	204(%rdx,%zmm4,4), %ymm7 {%k1}
	vsubps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 204(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	208(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vsubps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 208(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	212(%rdx,%zmm4,4), %ymm7 {%k1}
	vsubps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 212(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	216(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vsubps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 216(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	220(%rdx,%zmm4,4), %ymm7 {%k1}
	vsubps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vscatterqps	%ymm5, 220(%rdx,%zmm4,4) {%k1}
	vpaddq	.LCPI27_1(%rip){1to8}, %zmm3, %zmm3
	addq	$-8, %rcx
	jne	.LBB27_20
	movq	32(%rsp), %rax
	vbroadcastss	(%rax,%rbx,4), %ymm2
	movl	$56, %ecx
	vmovdqa64	.LCPI27_0(%rip), %zmm3
.LBB27_22:
	vpsllq	$3, %zmm3, %zmm4
	vpsllq	$6, %zmm3, %zmm5
	vxorps	%xmm6, %xmm6, %xmm6
	vpsubq	%zmm4, %zmm5, %zmm4
	kxnorb	%k0, %k0, %k1
	movq	(%rsp), %rdx
	vgatherqps	(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, (%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	4(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 4(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	8(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 8(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	12(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 12(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	16(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 16(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	20(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 20(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	24(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 24(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	28(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 28(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	32(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 32(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	36(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 36(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	40(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 40(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	44(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 44(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	48(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 48(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	52(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 52(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	56(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 56(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	60(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 60(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	64(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 64(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	68(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 68(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	72(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 72(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	76(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 76(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	80(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 80(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	84(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 84(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	88(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 88(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	92(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 92(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	96(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 96(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	100(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 100(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	104(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 104(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	108(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 108(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	112(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 112(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	116(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 116(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	120(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 120(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	124(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 124(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	128(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 128(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	132(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 132(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	136(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 136(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	140(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 140(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	144(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 144(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	148(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 148(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	152(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 152(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	156(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 156(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	160(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 160(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	164(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 164(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	168(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 168(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	172(%rdx,%zmm4,4), %ymm6 {%k1}
	vdivps	%ymm2, %ymm6, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 172(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	176(%rdx,%zmm4,4), %ymm6 {%k1}
	movq	32(%rsp), %rax
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vdivps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 176(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	180(%rdx,%zmm4,4), %ymm7 {%k1}
	vdivps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 180(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	184(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vdivps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 184(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	188(%rdx,%zmm4,4), %ymm7 {%k1}
	vdivps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 188(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	192(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vdivps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 192(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	196(%rdx,%zmm4,4), %ymm7 {%k1}
	vdivps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 196(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	200(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vdivps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 200(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	204(%rdx,%zmm4,4), %ymm7 {%k1}
	vdivps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 204(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	208(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vdivps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 208(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	212(%rdx,%zmm4,4), %ymm7 {%k1}
	vdivps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm6, %xmm6, %xmm6
	vscatterqps	%ymm5, 212(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	216(%rdx,%zmm4,4), %ymm6 {%k1}
	vbroadcastss	(%rax,%rbx,4), %ymm5
	vdivps	%ymm5, %ymm6, %ymm6
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm7, %xmm7, %xmm7
	vscatterqps	%ymm6, 216(%rdx,%zmm4,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	220(%rdx,%zmm4,4), %ymm7 {%k1}
	vdivps	%ymm5, %ymm7, %ymm5
	kxnorb	%k0, %k0, %k1
	vscatterqps	%ymm5, 220(%rdx,%zmm4,4) {%k1}
	vpaddq	.LCPI27_1(%rip){1to8}, %zmm3, %zmm3
	addq	$-8, %rcx
	jne	.LBB27_22
	vbroadcastss	%xmm1, %ymm1
	movl	$56, %ecx
	vmovdqa64	.LCPI27_0(%rip), %zmm2
.LBB27_24:
	vpsllq	$3, %zmm2, %zmm3
	vpsllq	$6, %zmm2, %zmm4
	vxorps	%xmm5, %xmm5, %xmm5
	vpsubq	%zmm3, %zmm4, %zmm3
	kxnorb	%k0, %k0, %k1
	movq	(%rsp), %rax
	vgatherqps	(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, (%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	4(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 4(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	8(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 8(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	12(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 12(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	16(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 16(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	20(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 20(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	24(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 24(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	28(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 28(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	32(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 32(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	36(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 36(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	40(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 40(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	44(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 44(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	48(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 48(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	52(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 52(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	56(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 56(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	60(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 60(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	64(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 64(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	68(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 68(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	72(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 72(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	76(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 76(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	80(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 80(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	84(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 84(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	88(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 88(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	92(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 92(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	96(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 96(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	100(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 100(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	104(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 104(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	108(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 108(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	112(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 112(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	116(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 116(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	120(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 120(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	124(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 124(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	128(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 128(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	132(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 132(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	136(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 136(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	140(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 140(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	144(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 144(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	148(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 148(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	152(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 152(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	156(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 156(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	160(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 160(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	164(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 164(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	168(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 168(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	172(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 172(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	176(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 176(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	180(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 180(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	184(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 184(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	188(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 188(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	192(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 192(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	196(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 196(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	200(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 200(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	204(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 204(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	208(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 208(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	212(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 212(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	216(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm5, %xmm5, %xmm5
	vscatterqps	%ymm4, 216(%rax,%zmm3,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	220(%rax,%zmm3,4), %ymm5 {%k1}
	vmulps	%ymm5, %ymm1, %ymm4
	kxnorb	%k0, %k0, %k1
	vscatterqps	%ymm4, 220(%rax,%zmm3,4) {%k1}
	vpaddq	.LCPI27_1(%rip){1to8}, %zmm2, %zmm2
	addq	$-8, %rcx
	jne	.LBB27_24
	vbroadcastss	%xmm0, %ymm0
	movl	$56, %ecx
	vmovdqa64	.LCPI27_0(%rip), %zmm1
.LBB27_26:
	vpsllq	$3, %zmm1, %zmm2
	vpsllq	$6, %zmm1, %zmm3
	vxorps	%xmm4, %xmm4, %xmm4
	vpsubq	%zmm2, %zmm3, %zmm2
	kxnorb	%k0, %k0, %k1
	movq	(%rsp), %rax
	vgatherqps	(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, (%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	4(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 4(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	8(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 8(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	12(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 12(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	16(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 16(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	20(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 20(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	24(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 24(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	28(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 28(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	32(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 32(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	36(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 36(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	40(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 40(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	44(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 44(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	48(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 48(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	52(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 52(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	56(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 56(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	60(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 60(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	64(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 64(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	68(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 68(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	72(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 72(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	76(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 76(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	80(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 80(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	84(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 84(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	88(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 88(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	92(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 92(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	96(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 96(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	100(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 100(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	104(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 104(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	108(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 108(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	112(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 112(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	116(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 116(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	120(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 120(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	124(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 124(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	128(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 128(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	132(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 132(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	136(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 136(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	140(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 140(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	144(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 144(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	148(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 148(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	152(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 152(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	156(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 156(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	160(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 160(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	164(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 164(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	168(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 168(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	172(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 172(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	176(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 176(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	180(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 180(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	184(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 184(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	188(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 188(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	192(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 192(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	196(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 196(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	200(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 200(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	204(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 204(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	208(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 208(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	212(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 212(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	216(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vxorps	%xmm4, %xmm4, %xmm4
	vscatterqps	%ymm3, 216(%rax,%zmm2,4) {%k1}
	kxnorb	%k0, %k0, %k1
	vgatherqps	220(%rax,%zmm2,4), %ymm4 {%k1}
	vaddps	%ymm4, %ymm0, %ymm3
	kxnorb	%k0, %k0, %k1
	vscatterqps	%ymm3, 220(%rax,%zmm2,4) {%k1}
	vpaddq	.LCPI27_1(%rip){1to8}, %zmm1, %zmm1
	addq	$-8, %rcx
	jne	.LBB27_26
	movl	$192, %eax
	movq	%r12, %rcx
.LBB27_28:
	movq	%rcx, %rdx
	sarq	$30, %rdx
	movq	(%rsp), %rdi
	vmovups	-192(%rdi,%rax), %ymm0
	vpxor	%xmm1, %xmm1, %xmm1
	vmaxps	%ymm1, %ymm0, %ymm0
	movq	80(%rsp), %rsi
	vmovups	%ymm0, (%rsi,%rdx)
	vmovups	-160(%rdi,%rax), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 32(%rsi,%rdx)
	movabsq	$68719476736, %rdx
	addq	%rcx, %rdx
	sarq	$30, %rdx
	vmovups	-128(%rdi,%rax), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rsi,%rdx)
	vmovups	-96(%rdi,%rax), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 32(%rsi,%rdx)
	movabsq	$137438953472, %rdx
	addq	%rcx, %rdx
	sarq	$30, %rdx
	vmovups	-64(%rdi,%rax), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rsi,%rdx)
	vmovups	-32(%rdi,%rax), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 32(%rsi,%rdx)
	movabsq	$206158430208, %rdx
	addq	%rcx, %rdx
	sarq	$30, %rdx
	vmovups	(%rdi,%rax), %ymm0
	vmaxps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rsi,%rdx)
	addq	$224, %rax
	movabsq	$240518168576, %rdx
	addq	%rdx, %rcx
	cmpq	$12736, %rax
	jne	.LBB27_28
	movl	$1, %edi
	movl	12(%rsp), %esi
	movq	(%rsp), %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	vzeroupper
	callq	*(%rax)
	testl	%eax, %eax
	jne	.LBB27_35
	movl	$1, %edi
	movl	12(%rsp), %r14d
	movl	%r14d, %esi
	movq	16(%rsp), %rdx
	movq	__TVMBackendFreeWorkspace@GOTPCREL(%rip), %rax
	callq	*(%rax)
	testl	%eax, %eax
	movl	$-1, %eax
	movq	__TVMBackendAllocWorkspace@GOTPCREL(%rip), %r13
	jne	.LBB27_33
	incq	%rbx
	addq	$2304, %r15
	movabsq	$13469017440256, %rax
	addq	%rax, %r12
	xorl	%eax, %eax
	cmpl	%ebx, %ebp
	jne	.LBB27_2
	jmp	.LBB27_33
.LBB27_32:
	xorl	%eax, %eax
.LBB27_33:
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
	retq
.LBB27_35:
	.cfi_def_cfa_offset 144
	movl	$-1, %eax
	jmp	.LBB27_33
.Lfunc_end27:
	.size	.L__tvm_parallel_lambda.135, .Lfunc_end27-.L__tvm_parallel_lambda.135
	.cfi_endproc

	.p2align	4
	.type	fused_conv2d2_subtract2_divide2_expand_dims1_multiply2_expand_dims1_add5_relu2_compute_,@function