Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0958A608F740
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h5QyKpRg
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0E84240041;
	Mon, 21 Dec 2026 18:50:50 +0100 (CET)
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com
 [IPv6:2607:f8b0:4864:20::42d])
 by mails.dpdk.org (Postfix) with ESMTPS id 19A4E4002B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 18:50:49 +0100 (CET)
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so231097b3a.0
 for <dev@dpdk.org>; Mon, 21 Dec 2026 09:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797875447;
 x=1798480247; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=elWdlab3ts/1rontTFhg/uyGprehf8D4A/T9OTOdESw=;
 b=h5QyKpRgsO199+yJd0gJzR1+fnGqAQqBUlqWrgQ92tt+6GGrtahQ5mrI52gtVZO3Nq
 JmDv2TLZQw1iE6cjPXgdOrpkgrcCbNfwLfKPtxvjlbEVMtmHTz+q4aB+9P//MJVxnjH0
 yx6OAjvjwxSPOol/43+UrmDxnUp5KQjqMxfDk/UOC0bmIt3R7VDJ+ioUJBiDdkUh9E69
 A0PdOBe7F53J1JX8c+7V6CUYvPeiaF1igW5sSh50/Ug7G5CYs9hdMLR4a64S1ApaqsMx
 KYUFRuN6fq5mDfq+ZQd+lr4QDIV1VbGAx8/RE4O0HXMkPpojx3BdZLay4Wpem4OCOqwH
 810g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797875447; x=1798480247;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=elWdlab3ts/1rontTFhg/uyGprehf8D4A/T9OTOdESw=;
 b=HQcditQdRlDwJzNH5/dX+xNPH030NJz0K1l605lutWNSqHEP/ChVc+ktiBwo3sZdWu
 110U1zRFPfrTixoBTg8MumFD3yZhXQ+dySUE/qytKGRp1FeZVNVg5AT6Bp426asy2Fpz
 8UM/AV+2ax+bjMtPeOU1VdRvXOhE/mNjJq2wCc5EEBl2fBzuAzqFX++lAzPbPc4iKQRN
 /7bQwVIA+AMhy9zbPUaIvS3SiwHycZo/ib6ebZ71k43Clm4R9hMXp1JApSahTChNAbKH
 vIkGJ6vsQxirRfBC+fxA7/0+ceaS0PQ9cSCmgPA0j5mV4k3tS1JQKPfdSr9GiRFZKYvu
 lt9Q==
X-Gm-Message-State: AB4q+uH36KEU2PC6R2rRBVNjluVNwEhhS1muPbEBnUn7fuefxJapLtez
 DPOjb/YBHQ8/WFqebOaskhIaERGZxmH6nbbN0LPMiy+GsXn/CT0UuTAKD/qRwsccyaw=
X-Gm-Gg: AZFdTZdYGeFz86NMZxrWPuGQpJU4vVgP3LjSjIcXZtgoVylDToY/Lw53d3i/Sb59Jrr
 jb8Dj/7ftRj5b3IuhPxl/Ch4QSxuLdKj2q7bNAKAAELn8zJrfuX8PJlvDRlwJotvfhXyW0X11LQ
 cFwnH6aIDevwGAKXuY85fagcuj4VblQqoABpfHRwPZF+1mQ7Mhdsg6OKbPgq10F4FVc7puc1BbR
 UmdVHuAk0zCOo+IwZisELX8TB9LT9hrAPNBCfZyRH/uemRcNee0K96jbSFeCR5BOj9fWyr/rpFJ
 FWZ0V7O7SjaVg3Gj2FwsXu9+/oGMaW83YUR19W9KxLZcmC/msI4WgIMs0DA8A1saMXeH1G4opWr
 XQCHaYKt7aNyxjVtw9MZQI3TcbaaBPkMYi8adSnf7WoV7jZehHGDiiJq1xgEtJIHIzU3NP9Pjzd
 M2Qpydd2cxu0UHBtIFkdpxoEfdEsqEGl/cjJdpoG61x/CPleDoc+ySDmpaMoLe/OK5oUhFdbPEK
 c+ZOxqtG9xF4dGaKyxkyMHMj0t21cbun8AfBUFMMwEe7IiACn/NIk0WirS6RKa005VZsmPoxPH2
 094ZqOzmbMBUqdbw5+2iCiutS32pfZcULspE/ascqQU929L4WdIAsZpwRn9E8YfGZ30hAkhZsY0
 XWQcWd8GfTmGtxDbY
X-Received: by 2002:a05:6a00:3d11:b0:8f2:3399:1007 with SMTP id
 d2e1a72fcca58-8f26f660ccdmr437611b3a.19.1797875447350; 
 Mon, 21 Dec 2026 09:50:47 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24625346fsm6189632b3a.27.2026.12.21.09.50.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:50:47 -0800 (PST)
Date: Mon, 21 Dec 2026 09:50:45 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: dev@dpdk.org, sunyuechi@iscas.ac.cn
Subject: Re: [BUG] eal/riscv: unguarded unaligned accesses in rte_memcpy.h
Message-ID: <20261221095045.14399da9@phoenix.local>
In-Reply-To: <179785425452.688048.9614677893655996994@otcaix.iscas.ac.cn>
References: <179785425452.688048.9614677893655996994@otcaix.iscas.ac.cn>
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

On Mon, 21 Dec 2026 19:57:34 +0800
wangyang <wangyang25@otcaix.iscas.ac.cn> wrote:

> In lib/eal/riscv/include/rte_memcpy.h (when RTE_ARCH_RISCV_MEMCPY is
> enabled), rte_mov16/32/48 (lines 34-60) cast arbitrary `uint8_t *` pointers
> to `__uint128_t *`, and rte_memcpy_lt16() (lines 81-99) casts them directly
> to `uint64_t *`, `uint32_t *`, and `uint16_t *` without checking alignment
> or using unaligned/packed accessors.
> 
> In addition to C strict-aliasing and alignment UB, on RISC-V targets
> without transparent misaligned scalar access (`Zicclsm`), this causes
> unaligned access faults (SIGBUS) on unaligned buffers.
> 
> Using `rte_unaligned_uint{16,32,64}_t` (or `memcpy()` as rte_mov64/128/256
> already do) avoids both alignment faults and UB.
> 

The simpler fix is to get rid of RTE_ARCH_RISCV_MEMCPY altogether.
Would like to eventually eliminate rte_memcpy() because it only exists
because earlier compilers were sub-optimal
