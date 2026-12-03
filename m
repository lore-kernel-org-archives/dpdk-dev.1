Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A02606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 20:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TZrrjymo
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CE037402E5;
	Thu,  3 Dec 2026 21:25:53 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 5370040292
 for <dev@dpdk.org>; Thu,  3 Dec 2026 21:25:53 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce103a1cf0eso170339a12.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 12:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796329551;
 x=1796934351; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5ZznnpcGPQMaReoSALp/mEK8FQHZWeuJYritpxmrc7Y=;
 b=TZrrjymokKSPRaKoIAjjJ8YYkfR+Jr7wwKtRFm4VLPEHBu+qKzegIzMIOJTTmfc+TG
 DqK8d1jnJ/UuqJx+mSS0ej40Q0XTivfviy4/jartUiB0F7PbaPKh/aEOxOmtooqoQn81
 yIN3z87Jl1fEACdH/8jDB4S+w2kYRpZW6zxMXad7tE5tB0uaaduNAmsyc9GCaWMXpT/n
 XBTeWozb2/IybpBhuFamXtYlY6VLQXsJ3k5XnMttI9CQ9q8blCCMuAtY/vBuPrrm3iaa
 iwwbBMLGq1kAnQtorUnJ6AzyLvPQXh2ViooGDB4mUMPRHYMfrRogArgI8Jy7S1chfJmJ
 19ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796329551; x=1796934351;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5ZznnpcGPQMaReoSALp/mEK8FQHZWeuJYritpxmrc7Y=;
 b=Q4aHSRbYewYEQ1SsElfJsmL1W243kdk2qc5cGUY0P3yatu+FaK8L2w/nZG8QX5kklE
 NbLThW0VkDdf8rDgvFGRmhD5wZC+j5sk7JUZkyv3aIv5wa+HWmBHV9sMj+Jtbtg7pe7R
 bzIm9u+FC9FJd4ifO1ZFLS8HoRgtX+qPSvO0PdjEefmbqnx1bLorhvfD781aKlQvp40N
 CVoPZ8r5kYx8ZKTgDa//drxMGBT+HujhmbdSk3Ke6No5jrDlfwggQUE473Zd0/t+eEHh
 HvpCKQxpPTcMMWz+GzsYO8Vg671oYkIjI6qSFsUMSWLlvgOq41Kd72UpTr6m98Frb2PA
 pVbQ==
X-Gm-Message-State: APuU4Z+VaFLH4C3MXnJs/WswgT6Wejc0k+e7+2oYZmHhYrIM1z6TZ7uZ
 gHp1LgArNAwA1kVg2hwlZskuL/DhHd+FBZLEv4bmX5n7tUPc1TN5Yu2YOXCUOv/iox5NFVgBhCi
 D+38LxRY=
X-Gm-Gg: AZFdTZcRn9t6ZQ74rBW3tcBBchAdI+XdclWXdfwV1V7CML48cDWNdvhGv+7dl0qqo4P
 al1FeO5U3diazlD9hsuPmwLDhXQJ5vVeoZ1FeOxAz0Xp0I3GaTac1OnhvQNxoGSc1G7AgvQ4+5X
 nErvJr+h76hCgGUvYr2jOeE6VJgnaEVzKqndAG/f7OSiabGswrxVzGOh/I3JZCu2NfdD2cUcMkV
 T7dQflnu1+/hgrAkNfza0g5daohDClgxAEirtYaWuLB7th4qR4Q1xMLLw/vhxbBr0tNRJ+OVzik
 Hkidp4xdHE2BglqCkzJy7byj7vOamnhHULhd+Owkwe+s0t25G3Zg+PTH2M9lxsCPJ41rHpTVPCp
 ThhCefNNmchx1DhWYjhMB+oHSy8kXEsLfZ1T/KLHAJF2iKJuFaE24nIQ9oFO1ew3U6mn/932dIA
 Hpx9pvlQF1Uq8lSYQ36EKL1Ir5eSIfhbgVi7UxCuusazE1gpCyJ1zxY/cXRXYQt6G87rlg7ef/+
 Q+8YdGQWKyETgPc3CdxDTyqEh9yEfci7+650NwLWXwVaC8il+alyCewWDD54iBIthmrN8OrHxrU
 qomr98/nesx4/vr+ql3+gMqyEU3zwRPZP9lsIYBZvHJNi8+l5zb97VHCqNOUX3l1++YJNA==
X-Received: by 2002:a05:6a21:3b8e:b0:3de:4c08:174 with SMTP id
 adf61e73a8af0-4014d457f6emr51019512637.33.1796329551432; 
 Thu, 03 Dec 2026 12:25:51 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de120fed01sm155258b3a.19.2026.12.03.12.25.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 12:25:51 -0800 (PST)
Date: Thu, 3 Dec 2026 12:25:48 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, stable@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam
 Chen <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v1 1/1] net/nbl: fix Leonis resource ops cleanup
Message-ID: <20261203122548.196a22f3@phoenix.local>
In-Reply-To: <20261202030850.3752252-2-dimon.zhao@nebula-matrix.com>
References: <20261202030850.3752252-1-dimon.zhao@nebula-matrix.com>
 <20261202030850.3752252-2-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 11:08:50 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> The Leonis resource ops table is allocated with calloc(). If Tx/Rx ops
> setup fails, the error path releases the table with rte_free().
> 
> Free the table with free() and clear the pointer on setup failure.
> 
> Fixes: c2d6a1b7a491 ("net/nbl: add resource layer")
> Cc: stable@dpdk.org
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---
 

Applied to next-net
