Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D3D606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H1seXbby
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D6444401BC;
	Tue, 15 Dec 2026 17:22:51 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 98D2B40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 17:22:50 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2efddf749e5so7043255ad.1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797351769;
 x=1797956569; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=naJ5WKGCAthn/syS6r8DNSjo/Nw9oQReeNOsNREmYAU=;
 b=H1seXbbyI0YbffJeD6qgwYBS9uE8AGwyxblGpNoiZwccGd+lRixy9cMKBSK74QseJG
 au7KlK5Q8QM1YxkHg7f5rcDBZn4Q8Aa0Mv+mcIea9jN4befWsGUK9E1paaNBV4ZM6gqG
 y1eADLBPRL1b2Kz7helhw+5LVoGZN3asLUc8dcM5jNf9p5/zP1qx0a+0Tp2RfGua74oN
 avNGrK0vc/bobtWkvosjSFPTKTYJqhG9CbsjWSxKFmiMjAOPOCpQ+pKoJrhVzKh5pCBO
 RcoA+1wzuqQGrAzpwIyIBW1OD4FOnYHvOGEsEN31kCVPoe+sM8UX3ToF9SGC6g0oBFoS
 bk3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797351769; x=1797956569;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=naJ5WKGCAthn/syS6r8DNSjo/Nw9oQReeNOsNREmYAU=;
 b=B41zma3YgqrVGN3beIAIA8NlPXTvjpRvEbzmqwICaQVsxX1ztQt3Bn3gDglLNG7KnB
 U4Qt6RpYMCX4MqFe80Mlwd2hMFvL4O96iY46fmJuSWLfH5hmy/SWfm2BWUUWHvAY5XTu
 eLJnAlqI+cXpap2ZTj3npvmmaVnmiT0foOSPbROWA2koMxzV5pUHAiGAjVSK89CrqxhE
 1VlGNA7aWpeIcvH9C3+rAwi35eUwBCE+Y0+8mbj6FyXyE4/6Otj0aK/ld4iMACFkxpml
 ACj9Zb3jmMQMRhpqY8w7iWZrQEPYcWEbCxXf/p7N210klJaswgB4abbKnRgNYv8J78o/
 HMXA==
X-Gm-Message-State: AB4q+uGRisyt3jpEPabGp/v43Y6xWYcSMTjlRuh60A06iduAx6J0U4ex
 13FW7bl4ll3trB1Xr/VJ5nGJhgENfiEJjSxwANlEc9qDn2OFxk/wuKkS6llfOdD4YPQ=
X-Gm-Gg: AZFdTZc9vJWOP1yW8gW/XgDkKBThbajWCUXGyZMdH6zKxow7yLV/Baf2X5KpjBvOXO+
 SypVV5mMETwOBEgp6ERv93rdAODQCU3j5bNNOs/GdXJPuzHkhm1toklkqaovMdojL0DTSmDL+fD
 UOkcmgcVn+Bb8P2WsNez3wc6Yj3ZN5nKr2O9SqtwBiItmesbx1nXxaakDyIiFaYNa22schkms78
 QZWgHuxwT9NFZwrbyM+6uldADHy4z9vc8EnHVHflyTTMsa3X0TMaNEC+2ngih0U/Hok90U85OZw
 uORvI9Eo/4yRDtcciHzUc6ocIGAAzZ7ZfbXJLa99OyJ6+wCb7G+A+e/msfA4i3C2B2O2i4ilJUa
 LARAL/vWbQ2aCh3eXYpupn9LRtCzkgGUzUjY3WaFw198G6p14b0rJvvLUOFt78yFIIqIUV4XIms
 koW4PJMhpRTLhzLGxQ5vOd6l1Zt1silOPktUSwGv3ojAQMYv4N2nu2sFukmaMQ4+j5diJ2DbYbl
 0th1jFtjl0YSCKuTemiSIOoLzF5mvZzvoVaRlBK55xqsgGrw2DzFu+7u9DjAIwBwtsEbLz1K8WQ
 UZkuJhacg2Y18fZZ7OZSKTwaS6+uwpi5g7ZRlgHfe6YFFK+Pb/t/fo+X4vuBiABNv0Y+S5U=
X-Received: by 2002:a17:902:ef07:b0:2f0:3dc0:9bbb with SMTP id
 d9443c01a7336-2f50417ac14mr19543635ad.34.1797351768809; 
 Tue, 15 Dec 2026 08:22:48 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc8213sm24285975ad.66.2026.12.15.08.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:22:48 -0800 (PST)
Date: Tue, 15 Dec 2026 08:22:47 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Girish Kumar <2girishkumar@gmail.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com
Subject: Re: [PATCH] kernel/freebsd/nic_uio: add write-combining for BAR mmap
Message-ID: <20261215082247.7e554bf3@phoenix.local>
In-Reply-To: <CANxMjWRjd5sxds=pDgX_wxc9B7LE6oCtC4WudcNiws+KrSv7QA@mail.gmail.com>
References: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
 <20261214173624.1fbd36e0@phoenix.local>
 <CANxMjWRjd5sxds=pDgX_wxc9B7LE6oCtC4WudcNiws+KrSv7QA@mail.gmail.com>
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

On Mon, 14 Dec 2026 19:13:39 -0800
Girish Kumar <2girishkumar@gmail.com> wrote:

> On Mon, 14 Dec 2026 17:36:24 -0800, Stephen Hemminger wrote:
> 
> > What about virtio-pci? Not I consider igb_uio deprecated at this point.  
> 
> Thanks for looking. This patch only touches FreeBSD nic_uio, and it is
> opt-in: both hw.nic_uio.wc_activate and hw.nic_uio.wc_bar_mask default to
> 0, and even when enabled WC is applied only to the selected prefetchable
> memory BARs. A virtio-pci device bound to nic_uio keeps its current
> mappings unless someone explicitly sets its BAR in the mask; the legacy I/O
> BAR is never remapped, and virtio's notify writes do not need WC. I only
> tested ENA (LLQ) on EC2, so I did not want to claim anything for virtio.
> 
> For ENA the gain is measurable. On c5n.xlarge with FreeBSD 14.5 and LLQ
> active, testpmd txonly with WC off vs on (wc_activate=1, wc_bar_mask=0x4):
> 
> 1 core, 1 txq, 64B: 568k -> 818k pps (1.44x)
> 1 core, 1 txq, 1500B: 561k -> 704k pps (1.25x)
> 3 cores, 3 txq: 1.64M -> 1.80M pps (64B), 1.59M -> 1.80M pps (1500B)
> 
> With WC on, 3 cores hit the instance PPS allowance of about 1.8 Mpps.
> 
> If you meant vfio-pci: FreeBSD has no vfio, so nic_uio is the only DPDK
> binding path there. The igb_uio reference was only meant as the Linux
> analogue. I can drop it in v3 and point to FreeBSD ena(4), which maps the
> LLQ BAR with VM_MEMATTR_WRITE_COMBINING the same way.
> 
> v3 will also pick up the CI review comments (bool for bar_wc and the
> predicate, explicit comparisons, and the tunables exposed as CTLFLAG_RDTUN
> sysctls).
> 
> Thanks,
> Girish
> 
> On Mon, Dec 14, 2026 at 5:36 PM Stephen Hemminger <
> stephen@networkplumber.org> wrote:  
> 
> > On Mon, 14 Dec 2026 07:38:21 -0800
> > Girish Kumar <2girishkumar@gmail.com> wrote:
> >  
> > > AWS ENA LLQ (and similar PMDs) need write-combining on the memory BAR
> > > used for descriptor/header push. Linux provides this via igb_uio
> > > wc_activate=1 and resourceN_wc. FreeBSD nic_uio previously mapped BARs
> > > with default attributes only, so LLQ suffered poor PCI push performance.  
> >
> > What about virtio-pci? Not I consider igb_uio deprecated at this point.  

My question was more about, what does virtio-pci do in this case.
Is it smart enough to do write-combining? 
Why not make it WC the default. You are not helping uses if features are
optional. "Sorry you don't get best performance, you forgot to enable XXX"

Can't nic_uio be smart enough to do this automatically based on PCI
registers.
