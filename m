Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE53606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=muBoFFeU
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ACA8D40190;
	Tue, 15 Dec 2026 15:58:50 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 510B640169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 15:58:49 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2efe591a1f6so3773015ad.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797346728;
 x=1797951528; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Cb4hyDiFqZyOfaq9rBgmB22pAwma0kPsXXfdZX297LE=;
 b=muBoFFeUJW0EvqG0xOmxZ0/ijYWRjy5s3S3at6lFtNsWy9mJRsYW4Q9QILKK2iIuKr
 LFtBWKtALPY8oONbu45t+dseBNqVyLhRJUNcQl6sAv27VJGmz/9Q6FD4HqSOMblhr9Am
 k9a8P/CIqGd24JXYv3jVqGKjCTsNUydeJGDCAM5dxcK0gpXg6nyH+m2CZzIBuPDSNib5
 ktVVaKueFHXUCUaD3IGNOH465RYWO8W/FZ/nqsiy9FKCqkwMrb7nfua/J7ay9v5LdA80
 LCTG4KvQr5CgkkvymfuBczAePi58dm0iQcV/XgJmL7yrVqvCr0Hs3qqor0wbaomdHHxp
 R5yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346728; x=1797951528;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cb4hyDiFqZyOfaq9rBgmB22pAwma0kPsXXfdZX297LE=;
 b=nPi3hHNAuXOHKG0tTUhNbiA13mAh55jkQP2ngGuMkJ9V6TmstI9dQleWygTKA9kO6X
 xs0gFjJeTEUVMRzohcB8Qw3zMDv+O/oK7IZ1wyw3QtWckotHM8T/Br6niNeZInD0mBoW
 DLxNZNLZMZE0EFUqMeI8TaDKC7+XsGRrWsC/4Bsy5UYQP1a7FCbi1yAW4FM0CX1qZRwf
 /B9Ej+yuDRS15Lf5OGvfaQ4IymJYToAn7Yuw0bKRFtyAzc6mzNC7Fden4r+BtCq9y+L5
 zEb8wXCdZc40B/+nTaY+ARSQYi2vRwBpNBNQXgXnIdJY4hAjWM5htGYObsIzQqUJl7w+
 9SMA==
X-Gm-Message-State: AB4q+uHGQGxmWaxVnFTdT8NwyR4DI0FknERnfIk3ghx40tfVquPpS05b
 V7VecvwYunno/9wlqrnXh8Bj8k6Vdxjak/gnh5TjvUdL395/9pLuBVKfUyzDHIL1v2E=
X-Gm-Gg: AZFdTZe+IK4CIQ868k+8Vrr1FtX7mDndA3Y1neJGIBv8hIn6kLTK0zqe//0nfY3fEDk
 R+NkldXyfGpmrZxEoImH1OqHhxBI5RjqQvXD9xUUfHtcYe8z6l2usKXvAvULEfIKmSwZpwtfeNi
 k7ltFwZmf/wSugPaRMWygp9H0mhCWtWIns1KvzwwjUo3bm5XR8BPTy1yeg9QUOmdmtxmrCs0jGu
 AKlUM3Fpn7TXqMxy0FPxWFjylulKC2rgiYyeDjkZsVQaprbHSFXPs+zuIFvl+Sxuw+WcXZaMPme
 9W71Nyh/lSkHoMZX1uTfR4IgTAZzGpAim0BrRVc0xGMGaxXw830sW1PmbndMXwWwxJJ8pTBunfj
 g/ENSGw6XUwlDaW4sSDMNJR1ok3KBk3ci7L1lehTxqc+abE3Y2ajZc67ydpa799XSS2/25Jhk/f
 Pyam4qIpMlbkgJjsVSEo3zXm3kXgml6FNIiUKMDQODAquogD8PjZlwJ/fYcP4V0BmPKHvPzX5t/
 thQibfVdyD80xp9eaTQlKeuO4iMgzKsQ7lw0ugs6KfOE8XwioPZTZYEoT+pAeYD4ZdUIyYEzwSy
 vzhMi4Zwn+Qzgpzhj7sfwurGl4DFtEBKmZWyDBrjZAcyOoLEqfpYjiKod7BqW9PLgt2aR+4=
X-Received: by 2002:a17:903:3885:b0:2f0:3382:cf52 with SMTP id
 d9443c01a7336-2f4a9296853mr92918505ad.15.1797346727607; 
 Tue, 15 Dec 2026 06:58:47 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc438csm22160705ad.58.2026.12.15.06.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:58:47 -0800 (PST)
Date: Tue, 15 Dec 2026 06:58:45 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Radu Nicolau <radu.nicolau@intel.com>
Cc: dev@dpdk.org, Kai Ji <kai.ji@intel.com>
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
Message-ID: <20261215065845.7bc16254@phoenix.local>
In-Reply-To: <20261208122927.140035-1-radu.nicolau@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 12:29:23 +0000
Radu Nicolau <radu.nicolau@intel.com> wrote:

> Merge if statement into the switch statement below,
> gaining ~10 cycles per packet.
> 
> Using __rte_always_inline gained ~5 cycles on each case.
> 
> Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
> ---

You could use flag to see if/why compiler doesn't inline.
Other parts are good. AI analysis below

Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement

On Tue,  8 Dec 2026 12:29:23 +0000
Radu Nicolau <radu.nicolau@intel.com> wrote:

> Merge if statement into the switch statement below,
> gaining ~10 cycles per packet.
>
> Using __rte_always_inline gained ~5 cycles on each case.

The restructuring of set_mb_job_params() looks correct. Moving the
m_offset adjustment into the cipher_mode switch is equivalent: the
only modes rewritten into job->cipher_mode before the switch are the
GCM/CHACHA20 SGL variants, which were never in the shift list, and
the SM4_GCM s_offset change matches the old job->src += offset for
the linear case (SGL paths overwrite job->src later anyway).

Warning: __rte_always_inline is not justified

Needing always_inline means the compiler made a different decision,
and the patch gives no evidence about why.

- set_mb_job_params() and set_sec_mb_job_params() are static with a
  single caller each (aesni_mb_dequeue_burst). GCC already inlines
  static called-once functions at -O2. If that is not happening,
  show the -fopt-info-inline-missed (or clang -Rpass-missed=inline)
  output; that points at a heuristic limit, which is the real
  problem to discuss.

- post_process_mb_job() is ~120 lines with three call sites, two of
  which are in the IMB_FLUSH_BURST paths. Forcing it inline copies
  it into cold code and grows the hot loop's I-cache footprint. A
  5 cycle gain in a microbenchmark can easily turn into a loss
  under a real workload.

- Forced inlining also defeats -O2 vs -Os and LTO tuning by
  distributions and users.

Please drop the __rte_always_inline hunks, or split them into a
separate patch with data justifying each one.

Info: performance claims need numbers

"~10 cycles" and "~5 cycles" without context cannot be checked.
Please include compiler and version, CPU, ipsec_mb version, the
dpdk-test-crypto-perf command line, algorithm and packet size, and
before/after numbers with run-to-run variance. The old if chain was
a few compares on a const local; a 10 cycle gain from folding it
into the switch is surprising and may be layout or noise.

Subject would be better as something like:
  crypto/ipsec_mb: set job buffer pointers after cipher setup
