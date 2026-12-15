Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273E2606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L6+IZJp9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B548A40205;
	Tue, 15 Dec 2026 16:36:32 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id C5698401BC
 for <dev@dpdk.org>; Tue, 15 Dec 2026 16:36:30 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f07a960666so7675685ad.1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 07:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797348989;
 x=1797953789; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nXnWdBpMGT1J9Y6TbAt2NcCRWDR9+3gew3I3ri2nO+8=;
 b=L6+IZJp93WDciLe/lGnyDH0Yv1lmXtcXkklfFv+z6PijR0SKix//B2OyzDUmjolR+1
 /u6nFTanIktpsiOfopFJNrQaTJz3QGTyyoUhxhU/Eiv/LWHvbetF8rFBHIWapaGSBxQH
 zuHxtIgkI8T0q6vpx0P0CF97El3QnCBxnKEqYthpRCokXPMHwmTbF16JRpEy9DPjr2sF
 +eVpshtfT6ZCVBzQYBTpvsyIDB4yvjrksvbak06gpqVk+rdxufQe4hgFVmpmHGR8CNnH
 Sb9FrNrer4lieegAkwTHZH5pV5CtMxYpmBMfDlhz4hWYBICAsglQ0Fvz9QfnFc3dwjO+
 0mBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797348989; x=1797953789;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nXnWdBpMGT1J9Y6TbAt2NcCRWDR9+3gew3I3ri2nO+8=;
 b=di37erOzNeDNyXDExz0TMWqKIDftoIdS70oO61U/TiNxYFTWWMVxld32+I18GZbemu
 QrqEO3/p1DrnaEFy4wGSgt4JG6/WXcUIaL7kFH+TlMd5SUbJ9Ooj7qQrSZYsRnqfdC3D
 AjXiZgQrXzTW9aXwT43BRfOrXq4KLs+R72p0JMAO6Dp48MmNxCxKb67h5BxVnhehYweM
 QMyrSZRhoFt6Tc1LW2SdYwa37+uB/OufBSyGLhH48DQuSfR8qulY9Eg0ZoNSWM4QeDRi
 yEi6LIlRVao9Sy4nj482DnZm7t6aeYXV/f7Wj9HJBcf+XYc6k1firhWXDkbtO3a+7kaR
 uxCg==
X-Gm-Message-State: AB4q+uHjuAg5jzjCp34sJaMGergILItmrnKRHCC9D6jwnGo53x4IMKua
 HUlJe6kUZKyeschuXZJXPtrfR090lVcXVG+eBtrGqW/JmK62NK2ps16G3u/TSuiJWgc=
X-Gm-Gg: AZFdTZf4SHLUpr6j0jymfFiTVbMwkUKD2heqU7ZHCv0+Nfy8LjcHgM7CZHFNT3sFF8v
 YyVF/aBpUYjnhH0GkiBx9es1NE4yTLKD5xnWEFagDNXQhZPsYrJWK5qtHWAYWWFlDftlBoxz+5g
 dEB2xRmbgqqihCGe7qNnDzWc+WSE1wD4uVS84WAtw+QnMHgKeGoDdBDmKktJtiundfS0GdL29K5
 z0VlexMgFgpSId6lmxw0DB/8J0bkujxzTftkgvhgrXtkFqVnFdInu9wz3MWP6/thpUtvXSSFk4v
 /jFxJ0b4vFcH61ec418VtK/ZDyysONaopOGmkGIjOSQFZNnh6BV03eOWJHD4paUfHy6RKarDqFN
 IoMT59hkUSIGy2h9bJMHgEx61iDSIzrKyLJeGJf88yX75jhhkqpY/8o9OyksSAbD1eVGdBD5/m9
 /jpXPiL8LdwQqyl4VOi5KiMmbVCZwl+F1Afcmy3W1fuH1L2QWSaZU6SWgyFym6wsvBw6JLzOr89
 F3CYt4vSsWrySvxUgd8ueipI41Esfxd59KETcWrFib5+MEC1xZ0BJk8r7t/Vf2NZpdOw3SKkc7Z
 2dQggTpqiNNHp3Jz/8CoZMuQA9hm0R78J7VkTgYNA/8QwBo4WAWXJj2vNBcoRDP6h0t5A18=
X-Received: by 2002:a17:902:c947:b0:2f5:459:cb6d with SMTP id
 d9443c01a7336-2f50459ce57mr28930005ad.24.1797348988903; 
 Tue, 15 Dec 2026 07:36:28 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f516ea1829sm11290405ad.1.2026.12.15.07.36.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:36:28 -0800 (PST)
Date: Tue, 15 Dec 2026 07:36:26 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, stable@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam
 Chen <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v1 1/2] net/nbl: fix Rx doorbell tail encoding
Message-ID: <20261215073626.278b615c@phoenix.local>
In-Reply-To: <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
References: <20261215021958.866961-1-dimon.zhao@nebula-matrix.com>
 <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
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

On Tue, 15 Dec 2026 10:19:57 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> The existing Leonis Rx doorbell format uses bits 16 to 30 for the
> producer index and bit 31 for the wrap flag. At queue startup, the
> driver incorrectly ORs the wrap flag into bit 0 of the tail value.
> This can corrupt the producer index and leaves the wrap bit clear.
> 
> Shift the wrap flag to bit 15 of the tail value before encoding the
> doorbell.
> 
> Fixes: edeb40df98cb ("net/nbl: support device start and stop")
> Cc: stable@dpdk.org
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---


The AI review mentioned:

net/nbl: fix Rx doorbell tail encoding
 
Warning: the commit message describes a bug that does not happen.
The only caller is nbl_dev start, right after alloc_rx_bufs.
nbl_res_txrx_alloc_rx_bufs() fills all nb_desc entries, sets
next_to_use = 0, then XORs NBL_PACKED_DESC_F_AVAIL_USED. That
clears the AVAIL bit. So at the doorbell write the old expression
is (0 | 0) and the new one is (0 | 0 << 15). The value written is
the same before and after this patch, and nothing gets corrupted.
 
As written, this is a cleanup, not a fix. Either say that and drop
Fixes: and Cc: stable, or describe the case where the old code
writes a wrong value.
