Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F56606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VVFaXCl+
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D51EF401E5;
	Tue, 15 Dec 2026 15:29:53 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 3FA3740190
 for <dev@dpdk.org>; Tue, 15 Dec 2026 15:29:52 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so402098a91.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 06:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797344990;
 x=1797949790; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CckRy9v17XDzKNj6viHxOwckCeVhttywVru9u/KJgQ8=;
 b=VVFaXCl+Q9l4g7IUWf9IAnoipmmcvUSvvQwJ6s3dCWRn0Gc/7qSJJiA0FDMZ5Fs9Tx
 npNNrZFAxlSe0ZjFLfYjN/eCuEPS/+Zxdwq5rV+sO4tL47yOy87bEKBvg5pES38kX+rP
 i+2NVWT9iAG/dX8+Ui5EGj5T8SSNjYF+5kHHYMDq8AhbE8/sqAG9NZGS2nI5oU2SgPdM
 ap5pIc9SL6Dbuf0jenZIcNOViWiCj4ACGxKSQf80Kk6KponlviKYgQg6SmQSA10AeCbt
 OdsHL2zhcDZ+7FsgWdfJcn6ah8EP5tzkGsuDlfT3xQpOa9ua7UWALRdH2qtm7GqztEmE
 +unQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344990; x=1797949790;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CckRy9v17XDzKNj6viHxOwckCeVhttywVru9u/KJgQ8=;
 b=vkNuU74Vf+pGhdVRKQkbdk3YVj7GhYgLdEo+2dYCfC/i8ZUUekH3/k4FqnWEEdeJZH
 b7p07dNnvKtgyx3GmyPCZq19kjVdvPZDiFDoFM9djOopCqbF7RTQLH/S13SfcetUshSn
 AZcsIRff2WbKWvX/mhb/CSriJCeTwUwfaigYuKhk+HTDKuLuq9Q4PMm+OS4hn3TOKxUT
 CyjtlPYr9zrRGm+rMauuJxgyADGu16aTmk+pX73M5DtXLJui9Qda3tDBaJgDa1rIU3WK
 LgtCZ4obx7KrR2fH8gUVmmYhY6oSycb2akCo0CDRgmD51kbJ7UA3/50OWVYvsigPMDR1
 zLww==
X-Forwarded-Encrypted: i=1;
 AL+hErHufe3FZO/xAf9CdJWiHbCb8tQ+KW2SeGnRhDF1eqgYZHyJYMsb9JveWZkQXFq/E9RN1g8=@dpdk.org
X-Gm-Message-State: AB4q+uGHIxcBEeeu67aWGqg4/laf7R8nwo7VlZm9G03ykn0Oxsa1iNMO
 QsaLk1oXV7R6wGaDw6bQ9h6/Uq8ce6TNcnH+HmrtdKyBSNw+q5gWkgdx9YlGNZ09F0U=
X-Gm-Gg: AZFdTZcuJthm1L8Eq44cWRE/jN63GUg/5jNrB35AJqLTIntsO9+A/hYw7P2Yycthoe7
 lOwcVULc3Y89UhjWJOWlMnIRbFnnzxLyreyp7J5U6SWoa7W5cpfBgLiBwkURd4gHDfDTSSDw2/A
 iKRGDqG3h2fzE118+Gyowi1ks9XS2Le65YKCHu+iIW9Dymgnq3lB5IGOF94IysM3YSsBBkb77o1
 wNapI41zYXLKxpx1uSxOm+QFf6Hl34ixfQTak/jTP53mBVzMS8y7DELyPWixOt9woRvZBB0uKtS
 lPaOx/nfYaC19N1+Fpd0VTEtv5G23HHcer9HDQNJtWVSmHiHZr99mUpCC4f8fo/ZpRSa/usSCy8
 GOfdb8X1ELYNVDkh1tnNev4T9joWW7206BPCRPtfSBkblKbnH8m/r363VD8Mw7Tz6vvNvQshX9o
 oo4KHaRoAhUALHyyzZ9lPs/RBhYb+VF14JwjXL00mtVlexjaJclIYQkv5uPQTxUBIIfKfvQldZa
 SqTVMMqloLjny0B8UMK78ECobc/1KCGiQ26fE42c1ddFu7X/d7TsS4uR+u4n2JOkp9IArRt3smJ
 3Usaj4+1KGwaMeMv001YUUG672O7haWsS9311VhxlIpqLYKFdT/32KnteBedj1cF4m0bOOg=
X-Received: by 2002:a17:90b:17c2:b0:3b4:e19:e127 with SMTP id
 98e67ed59e1d1-3b8ea02f5e6mr8434804a91.63.1797344990536; 
 Tue, 15 Dec 2026 06:29:50 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93248cc12sm2532749a91.1.2026.12.15.06.29.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:29:50 -0800 (PST)
Date: Tue, 15 Dec 2026 06:29:48 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Andrey Mokrushin <a.mokrushin@ideco.ru>
Cc: Thomas Monjalon <thomas@monjalon.net>, dev@dpdk.org, Bruce Richardson
 <bruce.richardson@intel.com>, Vladimir Medvedkin
 <vladimir.medvedkin@intel.com>, stable@dpdk.org
Subject: Re: [PATCH] lpm: fix tbl8 reuse after delete all with RCU defer queue
Message-ID: <20261215062948.197adcac@phoenix.local>
In-Reply-To: <20261215061608.23613-1-a.mokrushin@ideco.ru>
References: <20261109070535.50977-1-a.mokrushin@ideco.ru>
 <20261215061608.23613-1-a.mokrushin@ideco.ru>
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

On Tue, 15 Dec 2026 11:16:08 +0500
Andrey Mokrushin <a.mokrushin@ideco.ru> wrote:

> Hi Thomas, Bruce, Vladimir,
> 
> Gentle ping on this patch, now that 26.11 is out. It fixes a bug
> found by fuzzing (Linux Verification Center); there have been no
> review comments so far. Please let me know if anything needs to be
> changed.
> 
> Thanks,
> Andrey
> 

I think Thomas has been holding out on merges for 27.03 until January
