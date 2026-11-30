Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26014606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 18:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VLgRvQZa
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7004D40279;
	Mon, 30 Nov 2026 19:04:00 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 9DA654026E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 19:03:59 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8a05b210703so5054888b3a.0
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796061838;
 x=1796666638; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ECRZy7VZJ0zshjucvvAo+19J41jIuGbWV+UWK4g2yzs=;
 b=VLgRvQZaz0r4qDqiz3bn37AwN372Dh5yaOgAqonjvfVf8UF76bDdLul6AVk4SHFJVm
 Dq8FMevWV48VFs1OfvZyCAerRZg8uJWaMjbHCt+FqlUVJOLQziXRd3nzKq+QYMVoD9Lr
 DiQd7D4msLinFHfHSPXi/BijgNAzvmw6hF6OmZXhqXQlMaFLJD02bN5vSRIrvC6gM7qz
 2Vh83plCofIw8QZGxUH4O5lAfbQvSeTd4XALlCnGbCEBYzJBfkJKeKWDLXFTpIi98F81
 FIfPx0993PV1q+4Rod5Kw8dbU9bDTZntgTQ/+g072KPxANdLvIbcd9+u3NSWwvx9Abh5
 Lejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796061838; x=1796666638;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ECRZy7VZJ0zshjucvvAo+19J41jIuGbWV+UWK4g2yzs=;
 b=QzozbQEZgXcwYLzjzY9VB379Hr7Y1iw1f1ub2DWXR0pUk0zNjXn2ScC/08q3uMLabl
 qhWkJxy36aY44YjsT9j5wdOV/SZtKgcol3FrqoZZh35RGsbpSkuUaRlHlJeEX9Ke3LWX
 76HJx+w1kqIaYPop2m+SRSG9kMxk4o5P9WOBaXIiPBFvjc9R7a/Tp6pLfQ9WnOlrA4JQ
 G9GoeIWVS/iKMsFlsTcEIyaZKkXeFYPLtM9m4AxPGHeO5rRlTdj+MmGE238krP41enfO
 w1FdecultOSXyMnpN84RrfzZSzbu+t6rPTaTaQql48Evp2VbuJMXurtZpn0pOCjQQ519
 xpsg==
X-Gm-Message-State: APuU4Z/6XXhZbKiPta2UkXHssR8RzXfc3s+nWyTbHuTfN3xmhFxqCcpd
 RCJNFvDJ0Hg3qRxbe9S0KF0KL2oCFazr9eZgPMwSkIsSCCj1w1RSEOm2eGQQOVnD4tk=
X-Gm-Gg: AZFdTZcF1PyPZMzGOJqGfDSDC/xDIRLQV6DY4a869lMmEctLqlji1F3KMTLsPmu5kXH
 ck8IeIi/SEAGn7YiVaZuHX4JonnEJRaWzYg2Qa5ISM3ynNH5aadA//NY7aDASt/rgUom4Xty+5l
 LHmZJjkBpeuRQxEoTbaRd3VRPnzuG/cpYmF/8apSt/91bkJOzWtyIkv9OTv9zCgiU9ybvQpnJSr
 V7eX7sJ+NzgZOCG1DrNCi81Nfe0tY+Rhqjd2sqjKQ3WlnPz+hhUWmwDXR2wFkr8nFstfSk4hG0z
 DN3n5ReMJnr/sl8EDFIQoOXkxyWQ9ZrYJUPIw0vRGHtrXQ+DMvSxe1oIS5mlMDDypA3UC6FliHz
 pzS+SsnS/LzqtiJZedhvN3MNAQnoFt1ouhI3arSXWT8AnKx+CPFEWqRw9DWpivpxSWwZYfOhBKx
 AT0qspAU2mBbvLRu086/ZxgnAA0gNKRU4NAUAdrMdVGGurzW/BK6HSJWRqN8yEAcXCAwlf12pM7
 LBjwj5qva8wLA1VFrkPDtqGzcUmhxDmn6mTBXP0SuHWQ28rlAbBb2W8bMbbxuT81m5zuIczAmD+
 HLmB1ZEcLFQFWE9dB6yEzt+dwpqdRu1mm0X3JLa5K9TfX1e7tsq9aujZKeY0zI0iUvWDkr0=
X-Received: by 2002:a05:6300:492:b0:3e2:6daf:f802 with SMTP id
 adf61e73a8af0-40148fc2cc4mr27994343637.4.1796061837695; 
 Mon, 30 Nov 2026 10:03:57 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4af1fsm18451630b3a.28.2026.11.30.10.03.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:03:57 -0800 (PST)
Date: Mon, 30 Nov 2026 10:03:34 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH 00/12] fix minsize build
Message-ID: <20261130100334.5b2dc215@phoenix.local>
In-Reply-To: <20261130083143.1629652-1-cheryl.bansal@altera.com>
References: <20261130083143.1629652-1-cheryl.bansal@altera.com>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:01:31 +0530
Cheryl Bansal <cheryl.bansal@altera.com> wrote:

> With gcc 13, --buildtype=minsize and -Werror, the build fails with
> -Wmaybe-uninitialized in the 12 places below. Each variable is set
> before it is used. gcc does not see that under minsize, so initialize
> it. Behavior is unchanged.

I am ok with workaround but this is a compiler bug.
I can repro this with 13.5.0
Note: GCC 13.5 is last planned point release for that series.
Don't expect any future fixes.

I don't see any of this with minsize builds on later version of Gcc.

