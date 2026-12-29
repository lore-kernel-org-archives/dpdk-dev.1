Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF72606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 14:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aIZ7itNm
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3472140204;
	Tue, 29 Dec 2026 15:40:54 +0100 (CET)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by mails.dpdk.org (Postfix) with ESMTPS id A8128401F0
 for <dev@dpdk.org>; Tue, 29 Dec 2026 15:40:51 +0100 (CET)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e647b688a3so3419927b3a.0
 for <dev@dpdk.org>; Tue, 29 Dec 2026 06:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798555250;
 x=1799160050; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=USX5mTb+NfffnUCqFwm0nvCjXBBTJ8KE7I48dRFBIm4=;
 b=aIZ7itNmKPxYpPCPitbmFB9H39yamlXjJs4U4YRZR1xb2Sazap8FBIH2uCu9UcqDNx
 oLANjOVQYijmvVTrUPGhGdTAz1jL2gzIU6gWkIgHe1Lb6brBizPJuj6IQhzJjDb1nTbn
 u4f0K5zOUFisB75wZWUPh6xuYo86MKIR7diSwYgy4gvBMFWqod2Rn0hAjPCL89ocFDlX
 thMXNNhJU0JhMLt8J91rou1GxeVk8idvgKYu3DRk6mSYSRSqU4WgkV5ESZSH3Ut6Gwse
 2j9sD3UFi2d5Z6tSM1YIwNGGkHQ31bicjELCx9oCgq7fjCllxYHsiywHLUrMtTiij1NV
 TIsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798555250; x=1799160050;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=USX5mTb+NfffnUCqFwm0nvCjXBBTJ8KE7I48dRFBIm4=;
 b=AzN4Xf9r48ga2fm+lwHuASSp/01XyMrSDAP83y5nZ9OOn0ba4F20pn5IqwGUaENNGi
 sJ6rSLiCnYW46lpv8aHF1DKv+4pajPChuDhCZKhIDo6y2gvWF2YaUEefed83tRbV+0p0
 Qei1WXt/NiAxmVgk+a/IKIrMB8CoNXL5LWUauagaTxi0tqvQxIQf0Yq1CjgDkW3j8M+4
 eI//Q9NYfhWZbvc2GOJYPDMTWw1p2JDeNEOOYOTXQvRRq839b9LMnj/lv0gETWG4W4Ly
 hSHEZCocrf/97cUxz+B20H+Yfb6ieBlDHS+WM6gQNrk3Oa+B0FBgtKYxneWqhLIuMn0+
 AT1w==
X-Gm-Message-State: AB4q+uH6+tAsxa1Cl0m1gjfj6AOT41z3GR/PXSL46/dPtH625T46aRn3
 obZvJSYZPkSUyrP85TiXj8otMIXNvvae347VdM/RtruPcZR5HCpI5doeAKkg8aU8D0HU95NTNCN
 VzzgO
X-Gm-Gg: AZFdTZe102o+r8XKZMGS3AYmKSLVuvP/PSvA2ODWWw1CvwiBQJ9E2VRaPShZgfzT7dt
 lJpNmOn6OXXu3EsNgbkQcdKfPED/y5qy8uAjD+4FBFEUN5mMJdoTQJm5zRg+j63qoK0O2HPBgbf
 dieKyAGPPC+2DtBoJ36DkzA0RsxruS91E6Vn89Mg4Y/ZD8bpTHu5zcQrkkejH8s/+SYn6Pha9Dh
 Or6QtlzAyuEFZDmlIarQQlSS5lRI5pG12PBM8S6vLTwsUVEhpcQz2ltB/tuhSwzlwU1QeIVBLuT
 SFjcsKRlbh5+I9zwFyFSmKdhkkAOBZluzp2EbT+dn206fssw6LlGB8XTEbHTiGPpB079oKbg7Q9
 hFZTRE2616Holr1NddhhaCnunxpl1dywel8aHpP81n38nWqIgHTgL0rXTge8em6g1tdSQq9cmHX
 3/Gyb52yKMKSqTLNeVEQ9/hxUVu0F84I41iR/YRbLnd1rWBemtBO3JxRgHUTc5ZeyU0LMuDr+z8
 PaoDQyvHt864qggSH/0Tgn117Gb+Yo668vHcLU+nENORYcxMabV24491dqNREB4rSh5ZcOAxPyu
 5zVwDlvFKFE8W967R3/Nxt8dNUdQyJ0UC1qRo/naN3Sug1yWtpWn2jJboMpyRWctJJd3rLEO028
 qzpRHU39P1i7cOhtH
X-Received: by 2002:a17:90b:3fc3:b0:3b0:9409:6969 with SMTP id
 98e67ed59e1d1-3bbbb484e95mr11611106a91.19.1798555249901; 
 Tue, 29 Dec 2026 06:40:49 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm49840660a91.13.2026.12.29.06.40.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:40:49 -0800 (PST)
Date: Tue, 29 Dec 2026 06:40:47 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, stable@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam
 Chen <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v1 1/1] net/nbl: fix xstats size handling
Message-ID: <20261229064047.1f0778fc@phoenix.local>
In-Reply-To: <20261229080613.971056-2-dimon.zhao@nebula-matrix.com>
References: <20261229080613.971056-1-dimon.zhao@nebula-matrix.com>
 <20261229080613.971056-2-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:06:13 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> A NULL query for xstat values returned zero for the driver, so
> ethdev counted only basic statistics. This caused the telemetry
> /ethdev/xstats command to allocate too few entries and fail when
> retrieving the names.
> 
> Both callbacks also returned EINVAL when the space left after the
> queue statistics exceeded the hardware counter count.
> 
> Return the required count for a NULL or undersized array. When the
> array is large enough, fill only the available queue and hardware
> statistics and return the number of entries written.
> 
> Fixes: 661c0ccf2512 ("net/nbl: support statistics")
> Cc: stable@dpdk.org
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---

Applied to next-net
