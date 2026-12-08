Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7C6606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 19:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZKaXmCPh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C3B784028D;
	Tue,  8 Dec 2026 20:34:28 +0100 (CET)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by mails.dpdk.org (Postfix) with ESMTPS id 780684028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 20:34:27 +0100 (CET)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so96793a91.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 11:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796758466;
 x=1797363266; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UhOZ+3Gk0WaOYnRxFOGAN/Wt6wcmK9j91roLRoHzDs8=;
 b=ZKaXmCPhFgVFPzdsUPWqqg4vDFFOx6LzLUFN1XxMDth592F1LKKKdgv1i0glDZX7cy
 VBQXtgHQP51m0w1CICtpS+ZPMqXgowS478s1cMifrNOtJn5kidqLKgRy893VFNN+fBRS
 J1iHYArkp0gN34zj+JsjqFCpewWpbgh7TZNdcKhaBZZ8LRsm2h9A56pd+xvAUe34WB9t
 /AAlFxk34pAWjEKt9E38VUUKZW7K9hvODe3CfoJ9oFL6HAUvoF2JZ4Pws0NKYPn71WLF
 ih+sd8pVizm4bkElrVGB+6neDhkkwcb4nfR7Mbexw8T+r1oePBclp6j87SP6QqyuXqIV
 dvSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758466; x=1797363266;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UhOZ+3Gk0WaOYnRxFOGAN/Wt6wcmK9j91roLRoHzDs8=;
 b=XX4tFWesi2eyhSBytG/3wBNuZR3hUZzRf0Oo1cW1XVekFRr40d11IG60UyhYbs5FST
 Cyij0u6+CXA6US9HSg8wr6A8CwO4Vf5HtH8VvNi8t8CaE62nn6aexzNN7f/lZYTvK+64
 3tjSqA0xGfmnSTaEFqK4x7zJGn1d0gH1GHY+uez7PV5CYLv8ABN0sg3/qoHeew21kBOR
 rlgFkqjRjXmx+kmCaBrQ2y/ssCFJgkmbXGyqvWyCc06JRk2BNMbwZm76/+rGnc7sg6jl
 TmEY1sqs2DlIYkQ4rdyRLGELGgMaOjVwfjaiVDEMHUso5JGzRKLrexJfoKjeja58FSc2
 R69A==
X-Gm-Message-State: AB4q+uFerUAXtcfrFJG0/62Ejs3ei7qzT91shlpp3fhjyekS9LGlph9l
 j0zBAmjqdEgg4y+NPbMLcGoCpdROa4DZwalffcLr7Pz5ZgQwHPltZ9oLZO/9S2o5Jic=
X-Gm-Gg: AZFdTZcqIGJmKe3JEj1QjjP52R6mzRYmuXIaJ1xKWZCRslcDYaDjNP5hJfD4ma8i0ER
 XMAR6ReMXYPCVxejDgFcGqni9FtgtrAEZffI0jQOXeKcof0fgHsnWAaeIMGqXmGcIFyYjsPl514
 ONzdz3pj+ErYFetdHHuSJaE4oYID0MzBeosIYiTln/5An9sOm5R00Gfh/koe5wYVrcxgXFl+GJ0
 xFLAxkbJjBXeSbxxfGabwECScKjkW30C3Ws0/z8Q6hRCGdfTrv6P9AqxQbFdum22ApP4wMaCxQ3
 V6ziSwTGZonJkpWQrnuFeyMxWq2QXuQiRExWNF32OOQMDYlrswWXwz9kNYfTbQkkIEyupNGBbpv
 knE8+sBBbfAneCiSahvvxzcjtUzbT0Lwwaf3CJVfiyHW6Z8lefGy1pHeFjI0oEpAE+IO6EPI6Hj
 1KRtMCUvQq5quVMfaCyj7Sfwk8b3DAf2BUXUTZXigvj5ej4mCOVknOvhWzSDcZO70Hq2QaZurNG
 EwQTYrBsANaj/J0tHGZtHN3CwbGHf4MirH81aUk5niI1XURr2k2jt1u4vegX/FWuHqyVcMapEv3
 llaOM7dO5NfbLecFAx3EFybpaIeCuPt/zGYp6I65MYmDt8xb1GTeQ/moOcR2Jcc8qUaZtBum+vE
 mropNKczjn1dzs2w=
X-Received: by 2002:a17:90a:2ce4:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3b86f3c1854mr510762a91.49.1796758465681; 
 Tue, 08 Dec 2026 11:34:25 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bd8c9a0sm5665348a91.3.2026.12.08.11.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:34:25 -0800 (PST)
Date: Tue, 8 Dec 2026 11:34:17 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Bruce Richardson <bruce.richardson@intel.com>
Cc: <dev@dpdk.org>, <stable@dpdk.org>, Nicolas Chautru
 <nicolas.chautru@intel.com>, Amr Mokhtar <amr.mokhtar@intel.com>, "Ferruh
 Yigit" <ferruh.yigit@amd.com>
Subject: Re: [PATCH v5 04/68] baseband/null: fix socket ID parsing into
 wrong width
Message-ID: <20261208113417.7d4171e8@phoenix.local>
In-Reply-To: <axfOi850-zddqMOS@bricha3-mobl1.ger.corp.intel.com>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-5-stephen@networkplumber.org>
 <axfOi850-zddqMOS@bricha3-mobl1.ger.corp.intel.com>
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

On Tue, 8 Dec 2026 09:31:55 +0000
Bruce Richardson <bruce.richardson@intel.com> wrote:

> > +	result = strtol(value, &end, 0);
> > +	if (*end != '\0' || errno != 0 ||  
> 
> Caught by my AI review: To avoid accepting an empty string as 0, maybe add
> in a check for end == value (or explicitly check value[0] != '\0' above)

Good point, that gets done in the kvargs version.
