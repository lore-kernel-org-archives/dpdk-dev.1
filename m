Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E89606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 16:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fIm/J3TN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 71F5F400FF;
	Mon, 28 Dec 2026 17:07:02 +0100 (CET)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by mails.dpdk.org (Postfix) with ESMTPS id B6782400FF
 for <dev@dpdk.org>; Mon, 28 Dec 2026 17:06:59 +0100 (CET)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3bbd771b6edso2033031a91.3
 for <dev@dpdk.org>; Mon, 28 Dec 2026 08:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798474018;
 x=1799078818; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jZoNiz+v/2YzAvlu2lY5ZsSBtyzyvT205fJOv0OhQks=;
 b=fIm/J3TNYtmcT+++DJbPRz8NDQcjUBj02Q4g/iR1Jj1utVojt+X2Gk2BC9pxRPEEF1
 H5k8YuVMpUzoQK1dl1zWHsaUaxzjixmyjHYcjDHb98mLgm5MTaYrkMIRTK5ssfUSDg6J
 obKIHpSRuR1EM9jCKN3f0pEXqKfY06fkj7oO0o+9NF07Vib7NAQ49396e8VD7zS8OEm6
 u6FPOCOh7a41J+6aqX98o2XtZt0btaUKXyXborx8DFuUK7qw3db25V3Wo6XnCnXO9Z3n
 iEpILnAorf2WpoyIamoXrlACvetefyGz8/gFuHMPojXemMvnzcrdiKg3bK4SNzBAyf23
 wzbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798474018; x=1799078818;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jZoNiz+v/2YzAvlu2lY5ZsSBtyzyvT205fJOv0OhQks=;
 b=EPPRHedEu2hPpLj6hIO+JpMDJNa8pTjq+NsQYqoGVyvaE4reAtkv4YhZTj7ayu7Iip
 19MGielPxMiVND8AZ2/GhXW8Trm2T2LXDZnpEmsHenq65kDxX9GJqQ8wlj/f1ocsOdow
 klibPj5EsMOoHro15daZit3OOEGFrD/pINnt5h58C6EAzQXcZ3HHW6wn8c9dc8h/Lzhq
 XfxmNukzJmLGPamSnFjswJNziA9QzTgNuYHctfH+ee0Zc9crQbvVX5eOYuX3S11SZJsk
 0O8pGChCnDjZtYUDVKFKRQxEyvY1Q4HcZzhC2hweGy0TMIqOmT7dOy1q3Q1MM0R6IXXU
 azfg==
X-Forwarded-Encrypted: i=1;
 AL+hErELelo+yRtXdOBxo9lyjY94Md5+DlcUl8VtRF2c72XqqVa9cDy3OX9vVuq3bKpWgUHyUuk=@dpdk.org
X-Gm-Message-State: AB4q+uGv1W1nxGWvl56/DjzWKKkRE/fDmrz7q8Va7BQfgY68Q8n+Ge89
 vW58RKsC5I3OQlztc0TYKOysfFlJBNTTEs6lnEE4Cb762cE1xYQ49KNeHgUMz8632gM=
X-Gm-Gg: AZFdTZfSFtsfK6mmbOFJBBtCTDkwqRannZfmFZfgF9+O7ewP/PavFv+xyddIpSBhzyS
 X9RKWUWWk+YA/X0MvPUEuBAOQoMc2jz+WGjwFqPLUtmzfeQm8rOjvGrZgRExk08fPmKTxK3tHvl
 dTsqHpZBndzfdbUCHZO8C/aw1vajXgMt6I/3YVs2TN7lExdu+ZhZ6j5sQIXz29B5D/aeQsk/DSg
 NZsjzUfXnQrvXf8jifV9CmFDY1fnbFbxdHXGSDCZG38VjYlUM/OlrNJUSJjgjL46KBFTxHRM06L
 NQSlR07nfXRpdQ3JAXKP/D9Wy32DmbUL8pecnZHOK9Bbze0dVB1HaGaRP2uIPF/cDpho6TjJLH/
 gpAJqAIH1WI/WpzD3wzzYTRWRUbtGqopY0l0FPuT98AG3VDfi7HJ6VKFTQapMD0PXn7BYoc60Hu
 aqRCYJKYyI6gPmOP7zzE8pZQ179rxVFLfCQWRLkv5WBhX91JE8S9o75lNt+jUirbOi0TSv+4Wac
 c3Dbb9EtmvZn/HF3o83b7CUEY21NWC/yn4x5Ocfg9RkrzcYHBOKygQIT+N11LmF8QGxg4Fxfioa
 E34Tnj2+POx+fOvobey88Fg9V+UXf3Q+FrsxTc9dQhhtiOOZgfMmOYhiqCOEpr2vl+BCac0HLgL
 1jSjl1nFjgXtBiTJ4
X-Received: by 2002:a17:90a:d2ce:b0:3b9:57dc:fd09 with SMTP id
 98e67ed59e1d1-3bbbb31d4b6mr14110631a91.14.1798474017834; 
 Mon, 28 Dec 2026 08:06:57 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm49151195a91.0.2026.12.28.08.06.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 08:06:57 -0800 (PST)
Date: Mon, 28 Dec 2026 08:06:54 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: "aman.deep.singh@intel.com" <aman.deep.singh@intel.com>, "dev@dpdk.org"
 <dev@dpdk.org>, "stable@dpdk.org" <stable@dpdk.org>
Subject: Re: [PATCH] app/testpmd: fix reading peer MAC addresses from a file
Message-ID: <20261228080654.60254ef2@phoenix.local>
In-Reply-To: <0548f930bc8e41649115b3ea0c4670b0@hygon.cn>
References: <20261225065926.3841202-1-wangliangxing@hygon.cn>
 <20261226160704.465a07bd@phoenix.local>
 <0548f930bc8e41649115b3ea0c4670b0@hygon.cn>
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

On Mon, 28 Dec 2026 11:10:43 +0000
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> On Sat, Dec 26, 2026 at 04:07:04PM -0800, Stephen Hemminger wrote:
> > 
> > On Fri, 25 Dec 2026 14:59:26 +0800
> > Liangxing Wang <wangliangxing@hygon.cn> wrote:
> >   
> > > When using --eth-peers-configfile, fgets() retains the trailing
> > > newline, causing rte_ether_unformat_addr() to reject an otherwise
> > > valid MAC address with the following error:
> > >
> > >     Bad MAC address format on line 1
> > >
> > > This affects all multi-line configuration files as well as single-line
> > > files ending with a newline.
> > >
> > > Strip trailing CR and LF characters before parsing each MAC address.
> > >
> > > Fixes: d036e6a149b7 ("net: be more restrictive with ethernet address
> > > format")
> > > Cc: stable@dpdk.org
> > >
> > > Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> > > ---  
> > 
> > Yes, this code is broken. Probably no one ever used it.
> > But CR shouldn't be in Linux files.  
> 
> Thanks for the review. I was considering the case where a MAC configuration file created on Windows with CRLF line endings is used on Linux. Admittedly, this is a fairly narrow use case, but stripping only LF would leave a trailing CR, which the MAC address parser rejects.
> 
> Do you think it is worth supporting CRLF in this case?

I would just treat it as whitespace then. Would be good to allow whitespace after the address for comments etc.
Like:
	
	/* address ends at whitespace or comment */
	buf[strcspn(buf, "# \t\r\n")] = '\0';

