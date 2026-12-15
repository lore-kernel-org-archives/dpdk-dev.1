Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F61F606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P4uMf3KN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ED9FB401BD;
	Tue, 15 Dec 2026 15:43:46 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 5C12340190
 for <dev@dpdk.org>; Tue, 15 Dec 2026 15:43:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797345825;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=G+dcxfZlo2vB8xnkcokIbXXG2k5MUzsxTE883tM9Tn8=;
 b=P4uMf3KNcJL7lqV5jBeFGEmInk9FJxPqlcfhZ0+5S/hw3UrX4nRL1a8SMXx4Clxg7lhneK
 Ee1FgfgZtbrH6LyZXoME1INMeMxCjjrFGqFZfulLJvJnhvJgaovCWvXa02YgJeFV/UPvOf
 gilkttLabc2ZHcet6DujttNBgBqSzFw=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-M9CbdrndNZaXtWkfmhAGzw-1; Tue, 15 Dec 2026 14:43:43 +0000
X-MC-Unique: M9CbdrndNZaXtWkfmhAGzw-1
X-Mimecast-MFC-AGG-ID: M9CbdrndNZaXtWkfmhAGzw_1797345822
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e0fc747a7so735948f8f.1
 for <dev@dpdk.org>; Tue, 15 Dec 2026 06:43:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345822; x=1797950622;
 h=in-reply-to:references:user-agent:from:cc:subject:to:message-id
 :date:content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G+dcxfZlo2vB8xnkcokIbXXG2k5MUzsxTE883tM9Tn8=;
 b=fUz1b5YGQy8MJd0aMk4mCEUBOEHeMD8xQINujaxHatQNfNR0G5vGNNtcoBETp3D+Lu
 djq6zSZAQyo22G8nyVPqQvPrrrD3PFMnMQdhDkocOn+EitBSnC/CCcNnUGYDVER7M9Pv
 ojJZLdRD6wVByGKKCyAfZE4lvGHhWyr2GBFDt1nG5sDxE7A2ehxajVOeH4Z2Jk0XUZFQ
 KcrU7NHzXqkr86czTXZRT8A4AbpR/rDsquEGrHSoTb6pg4SR6haCQej/rTOtLGsAXGZa
 zY2CEOK7vVIIR0yP9qi/zWmCwiCE6hArZiPJ7ywvUjZ+foOHcMzERvzQAozysNqALpfG
 NRBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFiwk5ROKr6EqPNRmgPZgOJRIvLaYAnBqQcWKqS2RwOozgy0BV6dx7pyNnQGgbszw5zX30=@dpdk.org
X-Gm-Message-State: AB4q+uGNXqE+p214+jQ/14rVZXR2p2D9eN4BhOSXJ9d3oP8IiqFtTH09
 tnejVXlnq/Xup15zNBHywITxRB2B54XP3sUSOs1sCOx0zuvO1cYeUTWok92QtVubJqNJp4ytbom
 Vkvy+LrS4Afkmu7K0Ywzt5V/kQm8mjxwGnyUH26r0b4Sd
X-Gm-Gg: AZFdTZcjhZaCdb/tvDIRPkzk3W1R68Wk9Ulv1LUEM4KU7pvAUjM1WKymld6iBQXqx34
 YcbK76mhnhDODTSMosm52mihVfpGfDQbNJoGEA4WUMAvDfGF5yKKLMx/3zOfFOedboffXn2pg0x
 8COXws5rFbQ1lWDDLagnInXf4V+2El9OHmo6UyKdjBCHuYFLlQ+IPjJm9t8XVNifPIjd7NV62A9
 gewvMU9acAHWmArhkJJpa/1DzrSoUDxBHvNRu5HSOacSK1YY/IfBrmqcA7ZbdGtPK4pBO/nYTb5
 gYcgkWNaXADaZ/S9oei+ntXTa7AMjpa1r9G9hU8qnWQphjPeY3jSB1d/Hm8Fm5G8K03Pj+iwVsw
 iNMq9oSVU8ZL4LDreeVdczNKJ+1EEAJVfbKejMBVia5pWdc4CxL2JSiyaSwVE6ouYELEjuXuGeo
 8dcxbxHR+iDjh3lulblsHAFqO2SL4BlVY=
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id
 ffacd0b85a97d-4e5588f29d4mr15494178f8f.26.1797345822362; 
 Tue, 15 Dec 2026 06:43:42 -0800 (PST)
X-Received: by 2002:a05:6000:288c:b0:491:da8f:7276 with SMTP id
 ffacd0b85a97d-4e5588f29d4mr15494096f8f.26.1797345821830; 
 Tue, 15 Dec 2026 06:43:41 -0800 (PST)
Received: from localhost (2a01cb00021ec000b06e6b63494bd4c5.ipv6.abo.wanadoo.fr.
 [2a01:cb00:21e:c000:b06e:6b63:494b:d4c5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95802edbbsm4341096f8f.0.2026.12.15.06.43.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 06:43:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 15 Dec 2026 15:43:40 +0100
Message-Id: <DNLDX3DFSYIE.3NUCTA63CI0CF@redhat.com>
To: "Bruce Richardson" <bruce.richardson@intel.com>, "Stephen Hemminger"
 <stephen@networkplumber.org>
Subject: Re: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Cc: =?utf-8?q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>,
 <dev@dpdk.org>, "Konstantin Ananyev" <konstantin.ananyev@huawei.com>,
 "Jerin Jacob" <jerinj@marvell.com>, "David Marchand"
 <david.marchand@redhat.com>, <stable@dpdk.org>
From: "Robin Jarry" <rjarry@redhat.com>
User-Agent: aerc/0.22.0-49-g9313f0f0a413
References: <20261215131720.1103026-1-rjarry@redhat.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65BA4@smartserver.smartshare.dk>
 <20261215062313.5934a525@phoenix.local>
 <ayFQgg5cL3YFCHm1@bricha3-mobl1.ger.corp.intel.com>
In-Reply-To: <ayFQgg5cL3YFCHm1@bricha3-mobl1.ger.corp.intel.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jDvx07lEiRJs8KABt3S_nZvL5lWXTuQhcGUTvOEPMug_1797345822
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=flowed
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bruce Richardson, Dec 15, 2026 at 15:36:
> On Tue, Dec 15, 2026 at 06:23:13AM -0800, Stephen Hemminger wrote:
>> On Tue, 15 Dec 2026 15:01:35 +0100
>> Morten Br=C3=B8rup <mb@smartsharesystems.com> wrote:
>>=20
>> > So, the application/library is compiled to use some advanced CPU instr=
uctions (-march=3Dx86-64-v3), but some of those instructions are not fully =
supported by the execution environment running the application, which then =
fails with SIGILL.
>> >=20
>> > Doesn't this patch only partially solve the problem?
>> > I mean:
>> > 1. How can we be sure that the compiler doesn't emit unsupported CPU i=
nstructions elsewhere than in the rte_io functions?
>> > 2a. How can we be sure that the developer only uses the rte_io functio=
ns for I/O memory access?
>> > 2b. And that the compiler doesn't somehow optimize the rte_io function=
 call away, and emits an unsupported instruction instead?
>> >=20
>> > PS: Agree that fixing KVM doesn't solve the problem. I have seen serve=
rs deployed at sea running ancient hypervisors, because upgrading the hyper=
visor software was practically too expensive and/or risky.
>> >=20
>> > -Morten
>> >=20
>>=20
>> Sounds to me that you need to downgrade build to a more generic cpu. If =
emulator can't handle
>> what real cpu does, fixing the code is not the answer.
>
> Or have KVM only advertise the instruction sets that it supports?

And as I stated in the commit message, the issue isn't the instruction
set itself. The issue is *using certain instructions to access device
backed memory*. When the devices are emulated, this causes a VM exit
which may trigger that SIGILL.

Downgrading the build to a more generic CPU will affect all code. Not
only I/O memory accesses.

We "could" try fixing this in QEMU, but it would take years and we will
never cover every possible case. The reasoning was to mimic what Linux
already does for I/O memory access. It ensures to use simple mov and not
other instructions that may get rejected by emulators. I may be wrong,
but it does not seem unreasonable. This will not affect per-packet
memory access anyway.

--=20
Robin

# To order, call toll-free.
