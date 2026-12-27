Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36256606A31A
	for <dpdk-dev@archiver.kernel.org>; Sun, 27 Dec 2026 00:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L1n5MNvK
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D0A4D401B9;
	Sun, 27 Dec 2026 01:16:36 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id 96EEC401B8
 for <dev@dpdk.org>; Sun, 27 Dec 2026 01:16:35 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3bba3c1e0ccso1615507a91.3
 for <dev@dpdk.org>; Sat, 26 Dec 2026 16:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798330594;
 x=1798935394; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9uwIO86LzFI8yT9RvdL6c+SvLfoK7RNCXzxx1Chwy9E=;
 b=L1n5MNvK+q1TIFVEHAvhko9Fwal4majw7vsa+0eqLPPh9of6wh5g0lcKeETJ9GkkpN
 855zd2FrwPKuR/8Nm6046RVXHVFsfwx0I4v135O9xlg8JUsEXmPbQ/+l4YL02KifYM/J
 Bl4Fur56Cih0EPfPLvYnHwx+KYBHtNmyQvo3nqRePWPLK/mG18lxhECQJZm+qmbJdKWb
 s0Cvm+3k1TgCN04g/9NVw4hZWArWD7R9W6rRTnzhD8J2w00fwNoIxRLm8E5eFwJUlMqu
 VW7gMm1QOra1c0DROLtuSI9ugy75x+UqVFI906Bpom/RffQw3m0rW8lPWuUgrC7B2JjG
 527w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330594; x=1798935394;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9uwIO86LzFI8yT9RvdL6c+SvLfoK7RNCXzxx1Chwy9E=;
 b=HOl2Pk+H96QkNltopYly6TSVIxGwuPb+drU8jobY6fRk6iD0ozAh1FQlZM9lwRw3Td
 V0ciQKUn4ViFeWD+1GFAK0k+oMMEYCKh9iXVdPuUcES2WAodV9exjFET2KcRDd/rLFpG
 mfe/ACMmOHk0RR/vTT9yj64krZROrUXQQYCAlLN4fCPOnuklcGGlIINEsb+Gqh3w4EHF
 GM8+p2/ZiYYUmFZcc0eog9MGY/Swt2sKiW/fMTj+7pC0MorvrccMrMlf7yDGqFG+nX+l
 6iSMcdfCT57l1w8nAriDhG1dMkGoVe4ury1+NoAUEemg0q/Ely6c5aB12GC+PqZ/NXQo
 NpSg==
X-Forwarded-Encrypted: i=1;
 AL+hErFLn3Ys5ICJYhjZgKLYJg3EJhs6Z4zAVnX5zS8j3Cjrv12JPQgud0BwntbcYfBoxYeMFd8=@dpdk.org
X-Gm-Message-State: AB4q+uFtXMla6uPSduhSM647kwrJIhDm8B4cw2z845zVFPizsy1JPAv2
 MziGapQgympeb0EPYpq2mt6MA+pmwpjJAhANjG2sep8ypOZ+dyS38PdtH5aWloi1xNo=
X-Gm-Gg: AZFdTZfx0zx+k8GqOt4tSXCXxNNHHzFnk4OnJaweGWU22YZ7o5CZ2uav5+xL+rXc77d
 kTsp3/vepMbvD2MFjwgl8lBVYsChvtsw7XcB/CbNYRKYAMTrH05WezqgQ7U1lHmqPVtPvVkIKV3
 x+FzoDPHJAbTh0E4+f8wsljYQ3zh2OGgQGan7q8e7oWKao8vNRLdj+AXsgz7wmetmBgxkHuBPaf
 eGRZGpNQR+MXXQY8fizo6yqboNmQUefyFlXigFNYTtc9bem2n/qQoKttSI+UQXuJf0KKIuvP2rR
 72aF1GxGvGXBz9faPATEOm7/Ty4QP+LJkI5xIKvTGQ3gEL2BJ5itb7dDl5F5eOmHdQNI+6S87TL
 +s5O/fCMqLdZ4D/H8k7FB95r491irDAjJTk3ckPzt7DXGRgiSJJyCi24Ond5hEXC7VbC1izoXbA
 HrpueCSxO8tPyGwGfxEobGu7B+jSHDMZx5+nKaNofoyVw62Ilo8mrtilsFlyF7pHPiFiI5DS2fv
 JKUUuEGE6yDeVeCgabN6urn1j/QN2YA9mZZ+4fqmqUDQqDtDrCsalrsCXcwM5KJReRRrHAZZ/x+
 JgcR28oEI6gHIO/R94/Jcycoq9G8KZLuaZdgToq4b1sVtwbM32jP5rRho/THxg3v0QRa9mbMsCP
 7r9SNBDnpYzXH/kvx
X-Received: by 2002:a17:90a:d88c:b0:3b8:bc19:ba83 with SMTP id
 98e67ed59e1d1-3bbbb48b3afmr12182516a91.14.1798330593968; 
 Sat, 26 Dec 2026 16:16:33 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb830e7970sm33324275a91.15.2026.12.26.16.16.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:16:33 -0800 (PST)
Date: Sat, 26 Dec 2026 16:16:31 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: <aman.deep.singh@intel.com>, <dev@dpdk.org>, <pascal.mazon@6wind.com>,
 <stable@dpdk.org>
Subject: Re: [PATCH] app/testpmd: fix stale source MAC on forwarding restart
Message-ID: <20261226161631.3a2450a0@phoenix.local>
In-Reply-To: <20261225085605.3863629-1-wangliangxing@hygon.cn>
References: <20261225085605.3863629-1-wangliangxing@hygon.cn>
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

On Fri, 25 Dec 2026 16:56:04 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> The "mac_addr set" command updates the default MAC address in ethdev
> but not the copy cached by testpmd. If forwarding is restarted
> without restarting the port, modes such as txonly and mac still send
> packets with the old source MAC address.
> 
> Refresh the cached MAC address of each forwarding port before
> starting the forwarding engines.
> 
> Fixes: 5852bf6ae1fa ("app/testpmd: add default MAC set command")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> ---

Looks good, applied to next-net.

Note: the same problem can happen due to the default start behavior

The "mac_addr set" command updates the default MAC address in ethdev
but not the copy cached by testpmd when the port was started. Since
ports are started at launch by default, setting the address and then
starting forwarding in modes such as txonly and mac sends packets
with the old source MAC address.
