Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D2A606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X92NnFCQ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 53917401DB;
	Tue, 29 Dec 2026 00:57:53 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id D26F0401CC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 00:57:51 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so6007918b3a.0
 for <dev@dpdk.org>; Mon, 28 Dec 2026 15:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798502270;
 x=1799107070; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2IQNE6NXBY+bAgNWqeEPB/1izta4q8FsdGmY9mjYR+k=;
 b=X92NnFCQ0wCQ6vxIBQ3l7BEwbMsFCYb6cdqPiKxVG5DF+WX5T4rIiqDSOnFrGTWDQ2
 b1n7jMxV1rSj06myAGasgQ84h+06f12HY8f7XzkIpPS7ZchrtC/JQgJyeUBf/bIXwti2
 V0v/c3iYJRhBDAcFyNuJxrPxQQsF3tV+vvKvcBpbXg2JdREeshoe/RjWtPMQatatimW+
 8NDskPQpqAiG2f4AjpzXg/wTQqtsnykHdcqZaTlN66mkKwU5z6WHLg77Dto6F4VtT4vZ
 z13Xz8ryt0ySrtYwz89pHpOWueQn3UwktPc1R5ws5ndCRv23N0zuthsoPOj+ywb3e8N0
 PVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798502270; x=1799107070;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2IQNE6NXBY+bAgNWqeEPB/1izta4q8FsdGmY9mjYR+k=;
 b=I1TzJtKKW8dOATUnY96i7kwwVApu1K9hk6SxWDqaDT2IVo1AiFYKNaP6E6j0yNYqSi
 B2N5nHpzIkDyFketkx1RzLLbaYzYa5vR/0KQ+puooZUaVCPt4+GWtE6PbqZlqUmTCqNw
 6Sm9Tks24dN6u6DhOA0EJR8GBqtjmw1abp6Yy5Him8IoHkocqPDTNJLWFzUxXlsTloHL
 pNT+2eOt1+8tPfLim/AIp1RAHZk5GKYCcaHOY2G5TfH2J6/VZNlsBmrlcIqNt8lnVWx6
 sjuPIyW7SXf+nxv8Ty1VnJ54sspHNshAng0YKXfhmNesh3jYBq6t8Y9+zpsm4rBBDEUp
 iNWw==
X-Gm-Message-State: AB4q+uF515UC/ceC0cNyaVduyz1qjNcAZ/92mCPKz0KJCY2MRksgxUCq
 R/G+P13I8auZVOyAyAoDx/FOV12U2YIH53fDZLIHL8963WV1cXVzQ2blgPMUlEkLwlI=
X-Gm-Gg: AZFdTZfcNJpY+2lPOL0/Kbo6H4W8vr5PSR18+NLi4yehttkQk6ieWGUH6muFo0ku/ZQ
 74UQvjBusPN0BRA6vhWNPMwe6398MM0eAydKaqkMfVi2yTpJJ+6/ODiS824aT2wvtp5+uKKuZRu
 vMa5eh37FfTefh2h0W8PlRFBXTPQeOC0DfxOsAU801Resnv4uIcFahhYeB9ClOXDZGmk9If18g1
 cO2/4bWf1L8ewZf3LLDfTXr4C/DWek/wkh8Kb4LpnxBxFLNSaefCPSt82If4/gCNlBs1mUfPt5m
 /PaL+X4PSQFKDSPyvXGo21p9WI/bXbygMoWZEGjSiOAspxW5XJih36a/hcBy32vniBde32KazTW
 ubLG1l6qeZiFhgeIsI/XtdG7N4yKqQtBFWSPl/pDmLoG4ZolGOwHfmKu6GFl60FvkunWvlN64nN
 jHeyI0UzaA/8UbRHCHU9UI4LsBO/ktxBn9buTrNZnxd89fu0FyGl6oAVhj0dpMZJwDe6JoVO5hu
 KOAVdbM5A1y/dbIyURW15zNBc7lTA58iDdPcu56/VebWqCgcb7BrxFQi67odm7Iau31WGSOZOrF
 UiKkppycC449k/lF6WYDWYSXVQD3JrwttaYScPgvPJ9M3pMJMVcE7WM0ohbfs3kvp+8pgey8YYP
 gEtFjbIV2TDnPmf3hOQ==
X-Received: by 2002:a05:6a00:4654:b0:8df:869e:a6d7 with SMTP id
 d2e1a72fcca58-8f274da6468mr18945023b3a.17.1798502270175; 
 Mon, 28 Dec 2026 15:57:50 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623b276sm20966098b3a.20.2026.12.28.15.57.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:57:49 -0800 (PST)
Date: Mon, 28 Dec 2026 15:57:47 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v6 0/3] net/af_packet: add io_uring Tx acceleration
Message-ID: <20261228155747.5a16f6bb@phoenix.local>
In-Reply-To: <20261212201322.73848-1-scott.k.mitch1@gmail.com>
References: <20261204160714.25381-1-scott.k.mitch1@gmail.com>
 <20261212201322.73848-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 12:13:19 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> Kick the af_packet Tx ring through an io_uring SQPOLL thread instead of
> sendto(), so the kernel's Tx processing runs on a kernel thread rather
> than the PMD lcore. Patch 1 adds common liburing detection, patch 2 uses
> it in af_packet, and patch 3 adds tests.


NAK

Having another polling thread in driver is not going to be acceptable
to most users.

I did a previous version of TAP device using io_uring but abandoned it
because although it was faster than DPDK default TAP PMD, it was
still slower than virtio-user. You can find it on mailing list if you
are curious.

The better solution than AF_PACKET for most use cases is AF_XDP.

As a design principle: having driver specific settings that cause
system concerns adds to the design complexity of DPDK users.
Most are users are not really ready to deep dive; yes embedded
system users are OK with it but it makes it impossible to write
generic DPDK applications like OVS, VPP, grout etc.
