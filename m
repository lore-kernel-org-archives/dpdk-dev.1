Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2111606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FZVSQo/z
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 286CD401BC;
	Tue, 15 Dec 2026 17:37:23 +0100 (CET)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 3F87E401BC
 for <dev@dpdk.org>; Tue, 15 Dec 2026 17:37:22 +0100 (CET)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so252263a12.1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797352640;
 x=1797957440; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KflMGCaAXSNEq8dcgPQoGoEErNVeR0QtjYDN2n/Se7o=;
 b=FZVSQo/zDjziCsXyy9D6OwdhlefDtrB+ygDOaM/uKqnrU2ph+1SDk3II+ihxMqX7B9
 HFpSOYryl+YOpY/dRbyo86VOjyyvr311lcJN0QuY/Pqcdhr3aaglreY+jGZOP5SuErAP
 0Sx3GrKf4O7s2TaPSNsWt/gJQ4e2YrVAuT9LyHTepp+tZoIz0D/ppm68/yXA1nXktaEQ
 qeuzGrHlpY2YYUpndkoyD4B5RxyoNyXIOvi6hT+9oJFAtdOzYtHVFNA77dDC6vqmNkV7
 nKJai+1H8QyCIV+61vU9aLZET4JInpnhyt1OHgqbFL6ytkFW4ORqehH0wAoVRhOaUAR/
 VADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352640; x=1797957440;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KflMGCaAXSNEq8dcgPQoGoEErNVeR0QtjYDN2n/Se7o=;
 b=S62sGwUCvb+pzkdWuYBr+f5J4U9f153NnHndPA7oHS4Oe4IxHB4RG0euyTdqoem4fu
 gEsecbIbub0M4BjMb88k6X1u1dYfqqAQm+WJzKYPuLlFLNfB3yeLIOmvg2KG4vh7Or4b
 iypbtH/C+JQIklUYbVYWYHfmA05IUZtEALgncJVr0nCg9KLJs0MJ05wC/PdDnoroHK5+
 /Y7nBWffpSYWNXN3oXQdBaiDpdXgBWIJ2zwp2SxOLRvSOrLawYy/lmz8K1ZbCoRekyTX
 Kfx6ftPA2sd9kyqrK9fFQmZnMrK5TZF1DaW7twDifOgTcIQ+tulPTfzZkScVU7SUqADo
 Wp2Q==
X-Gm-Message-State: AB4q+uEb/5fYQqg/zdyYmNMFrVQ88faJV6qkxBc4kp1i3I9YxL6uCm24
 qm+m4AsHvz/elQ2Hf3npSRCv3FH284YSDnMoTotKU32m33C8C53fwAgrKDS8h3GJqXg=
X-Gm-Gg: AZFdTZco/vUlypoxDMnBsdqv1yatZxT3V5JQ2eJZuU1TFBsjQoXzYJpyPpJTzaPxb6o
 LGUMbwtmX0+mQO8qBIppp3ObpEHRKib7H6lterp0n+nxO+WA0a3Hyam9GpV9qWBJra50T3A84yw
 IwM723gft1Bm3cQlQX5acZKlu48xQRtlowq7SoIg608NNN+fTXuYf7hh65GS3iTjWHS97to6kDu
 b7qeNWi6INf9ILmFp/laSMzb32DvcSjN/h3z63qopZzvspYF+1eARoQJ36At8As0P7jDMqCWOaW
 wUHH6i7sbkgzSM8P8GN3XAxB9YczVQ0yf9l+SqCslzA8C4gHb5oyF9haEvMg6SWq0SFDL7Cux0o
 Rr5AhRWu/3OZnw2Wi/Gmkt+78G3b8EVZjt+jxmE36SOKwmJ5LOvlsiRJKzX1UujwW1Qzr/H8ieK
 1slCw0VmFzUPv86/H8VF521IQivC3PtGiDTaPgC3wTEoT94xOV+lsEHqgfc69mwpmzF3efBFhso
 QSfGdu5nT87A9acksX2FxaG1rcRakALYvf4DkHL25g+eXMzu9lpW0owVN2Kbcy/EpFRbD0XOoIG
 X4eOL2x+KSHZNyJF2jZfpwtDDIgWT8wEGiYvD6JvOjAjLF4WFxdhcdt72XBX3h2yS0w4fOo=
X-Received: by 2002:a17:90b:5246:b0:3b9:4632:acb4 with SMTP id
 98e67ed59e1d1-3b94632af18mr1174a91.27.1797352640400; 
 Tue, 15 Dec 2026 08:37:20 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm2604182b3a.47.2026.12.15.08.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:37:20 -0800 (PST)
Date: Tue, 15 Dec 2026 08:37:18 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Robin Jarry <rjarry@redhat.com>
Cc: dev@dpdk.org, Bruce Richardson <bruce.richardson@intel.com>, Konstantin
 Ananyev <konstantin.ananyev@huawei.com>, Jerin Jacob <jerinj@marvell.com>,
 David Marchand <david.marchand@redhat.com>, stable@dpdk.org
Subject: Re: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Message-ID: <20261215083718.49aec2fe@phoenix.local>
In-Reply-To: <20261215131720.1103026-1-rjarry@redhat.com>
References: <20261215131720.1103026-1-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 14:17:20 +0100
Robin Jarry <rjarry@redhat.com> wrote:

> An application built with clang 22 and -march=x86-64-v3 crashes with
> SIGILL when probing an igb device emulated by QEMU/KVM:
> 
>   Program terminated with signal SIGILL, Illegal instruction.
>   e1000_release_swfw_sync_82575 (mask=2) at e1000_82575.c:1041
>   1041            swfw_sync &= (u32)~mask;
>   igb_reset_swfw_lock () at igb_ethdev.c:668
>   eth_igb_dev_init () at igb_ethdev.c:828
> 
> The compiler merges the register read with the operation that follows
> it into a single BMI1 instruction:
> 
>   andn   0x5b5c(%rax),%ecx,%eax
> 
> The CPU supports this instruction and it works on regular memory.
> However, the registers of an emulated device are not backed by memory.
> Accessing them exits to KVM, which must decode and emulate the
> instruction. The KVM emulator only supports a subset of the x86
> instruction set [1]. It knows nothing about andn and, depending on the
> kernel version, supports either no VEX encoded instruction at all or
> only a few moves. When it fails to decode an instruction, KVM injects
> an invalid opcode exception, which the guest kernel reports as SIGILL
> with si_code ILL_ILLOPN. Devices whose registers are directly mapped in
> the guest do not have this problem.
> 
> The compiler is not at fault. A volatile access guarantees that the
> access occurs once and with the proper size, not which instruction
> performs it.


AI review mentions some details of interest:

Review: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access

The approach is right. Instruction selection for MMIO has to be fixed
in the accessor, the same way Linux readl()/writel() and the DPDK arm64
accessors already do it. More barriers or a KVM fix would not solve it.

Checked against main: the patch applies cleanly. The codegen claim
reproduces with a standalone copy of the accessor plus the e1000 swfw
pattern, at -O2 -march=x86-64-v3:

  clang 18, plain volatile:  andnl 23388(%rdi),%esi,%eax
  clang 18, asm accessor:    movl 23388(%rdi),%eax ; andnl %eax,%esi,%eax
  gcc 13 folds neither at -O2.

e1000/igb and vmxnet3 do every register access through
rte_read32/rte_write32 (E1000_PCI_REG*, VMXNET3_PCI_REG*), so the
devices QEMU emulates are covered.

Warning

32-bit x86 rte_read64_relaxed/rte_write64_relaxed fall back to a plain
volatile access, which reintroduces the bug class this patch fixes.
gcc 13 -m32 -O2 output for the 64-bit store:

  -march=i686           movl %edx,(%eax) ; movl %ecx,4(%eax)
  -march=i686 -msse2    movq %xmm0,(%eax)
  -march=x86-64-v3      vmovq %xmm0,(%eax)

KVM cannot emulate a VEX store, so the last case faults the same way.
i686 has no atomic 64-bit MMIO through general purpose registers, so
split the access explicitly (lo then hi, as Linux
io-64-nonatomic-lo-hi.h does). This also makes the order
deterministic: today gcc reads hi first and writes lo first.

  #else
  /* No 64-bit GPRs: split into two 32-bit accesses, low word first. */
  static __rte_always_inline uint64_t
  rte_read64_relaxed(const volatile void *addr)
  {
  	uint32_t lo = rte_read32_relaxed(addr);
  	uint32_t hi = rte_read32_relaxed((const volatile uint8_t *)addr + 4);

  	return ((uint64_t)hi << 32) | lo;
  }

  static __rte_always_inline void
  rte_write64_relaxed(uint64_t value, volatile void *addr)
  {
  	rte_write32_relaxed((uint32_t)value, addr);
  	rte_write32_relaxed((uint32_t)(value >> 32),
  			    (volatile uint8_t *)addr + 4);
  }
  #endif

Info

Once RTE_NATIVE_IO_RELAXED exists, arm64 (rte_io_64.h) can define it in
place of RTE_OVERRIDE_IO_H and drop its copies of the non-relaxed
accessors. That is a follow-up, not something for this patch.

The rte_compiler_barrier() that 4d0b1e252a58 added in
e1000_id_led_init_generic() (base/e1000_mac.c:1879) is no longer
needed. Drop it in a follow-up, or leave it if base code churn matters.

rte_write32_wc_relaxed() still uses movdiri when the CPU flag is set,
and KVM cannot emulate movdiri either. In practice only passthrough
devices with WC BARs reach this, so it is out of scope. Mentioning it
in the comment block would stop the next person from wondering.

The commit message is long for what the patch does. The "more
barriers" and "fixing KVM" paragraphs can each be cut to two or three
lines, and the reasoning will still hold for the non-RFC version.
