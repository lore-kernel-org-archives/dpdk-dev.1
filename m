Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B39D606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 17:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DWVV1pGM
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CCA9D40245;
	Wed, 16 Dec 2026 18:04:12 +0100 (CET)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by mails.dpdk.org (Postfix) with ESMTPS id 521A540240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 18:04:11 +0100 (CET)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f045b921caso14028815ad.3
 for <dev@dpdk.org>; Wed, 16 Dec 2026 09:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797440649;
 x=1798045449; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cIXS9XA9GxXCa8eCH7XpTxEg4gu/20hDKl4/B80aQVA=;
 b=DWVV1pGMcGuukLTkulRKxH7tPkdC2rD1lBR3NnjroVN1VRCfewuJJ4SXCMV5Ke4Vtd
 Rgaty/fstp6tnXfeIqUhVJKFfCW0OnrJ9xASB5TiHB/2sejuZy4Ev/5ZDZNPPz+Y2Cs/
 RJHzuaf8hdhyRyKVVUq4VijRQXQ2Sq23pfWukMgzXhTuqFdH3HDmfeXZNkcIEkddGmzx
 /gsqGH6e0BRH/u4WwmRrJgYHnR2JEbAwDLBD21dh4TVK4OSBJc3GEzZY8BEMhZAEVlqY
 S9VpTDhL2ZNQpsdWTCFeOj41oCnaSKuxSjHAgD25pDVV4lMRnnw8m6gN3iz5vLQ/BCpK
 KMzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440649; x=1798045449;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cIXS9XA9GxXCa8eCH7XpTxEg4gu/20hDKl4/B80aQVA=;
 b=VTOdx9DftVCQdLgsl9K7pqoBIWb7mjq3SNK6HfPxZ7VXkck23tD/tmz37sVw0D+U/s
 80ndfvLgkJwQxkt+jahu0qV38uCUFVoOgDdFQJAjFn45A2ZllhjVxXSRrMh+d9MeOMN/
 Xm661/+MHZSi2XChmdz9yThTYbbv0urhOr5EtPDsaT+kloPqmk61Ee2inn0yn3QtZmT/
 rPOUxldp6tQ5pEXXYMDABwXxL38pIiVxEyYN2AE15mtt07VPDJ15zcX8Wk9NYQq3OfdB
 FoHWpvflSks0dnnNjx2NRpufR78ccOv+UkM5iQD6+3A7Fr16GAf1X5FmKWJflYgyQUtc
 XH1Q==
X-Gm-Message-State: AB4q+uE+2XHOOsRYXt/63UmFko/lGeUfIkRKG4U33wvOsbFDgCORMIW3
 LbiLICt+vrgfbpEm6gjVZpdDDsk1IqfnP2AWUgesgZG3E+M9TgCAQX2s9l5N+prvCmM=
X-Gm-Gg: AZFdTZeZ+bwzQBzE3vgFeDzC8ZoCepXTZpz3nC8TEkcpr7MBTiPLXGjaFja0w68Qgd/
 qq8kA+0iL+5/Dd6UF0Lx6j8rHxKmL2eIFH6QLi6OTEFxd94JIFg5kdNX2nUZPSKOY4wGRrt/5tQ
 HQUZgxC75TI3yML/8KQhuhqK8ByE+yfbDuCWWLHDN2I1KhAzQXijbfNlvIFBL3c3qOS5mfm4GY4
 NZPlbNawQ/rVGsOslTreS8szK6UjNDkfGnVoNo/Sko2r5j0d12yK2Pt31tHElYwI6lsk+/YaLL2
 /lVr1Eyam4LlIpU/uz0zlLODZsn+1wmBtRqFQnoQ95OCq/gdfNIufYFv0qtKXT/tx0L2yndnMFS
 3CPvEh96TcFrF25PjdSplwlG9hx1NmwyPrg+8uGpjf92osMs6p6xa1VP6iXMDJ/ljgIrJHkL2d5
 6eYUccg5luDNgTv8SvKwHaMbVy+k+DKd86wdp3aJTt9DZRA4oO0IzWtc1qfOwrq9F6l9W95PL4k
 V6qhHJO5pO5VM02r53oAOoFouCYOgMTAECa0i6jcfjH2E46svT9T8HEaVRbR9DnPnr6nIfYyobi
 XDv8No7Fz/EVW7E5XoW0k8dDJF8MkLS6na8NZKSmouwS6TiodtANB/+JdRNiTSL9CuyEBg9vbmk
 ToVMDnSwKSF6G7mjt
X-Received: by 2002:a17:903:240d:b0:2f4:984d:5757 with SMTP id
 d9443c01a7336-2f5211daae1mr30676885ad.2.1797440649255; 
 Wed, 16 Dec 2026 09:04:09 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cfc4c0sm52420395ad.72.2026.12.16.09.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:04:08 -0800 (PST)
Date: Wed, 16 Dec 2026 09:04:06 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Radu Nicolau <radu.nicolau@intel.com>
Cc: <dev@dpdk.org>, Kai Ji <kai.ji@intel.com>
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
Message-ID: <20261216090406.34b96391@phoenix.local>
In-Reply-To: <f0a69f44-2e12-48f3-8cc8-ec14108f74f8@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
 <20261215065845.7bc16254@phoenix.local>
 <f0a69f44-2e12-48f3-8cc8-ec14108f74f8@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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

On Wed, 16 Dec 2026 11:01:43 +0000
Radu Nicolau <radu.nicolau@intel.com> wrote:

> On 15-Dec-26 2:58 PM, Stephen Hemminger wrote:
> > On Tue,  8 Dec 2026 12:29:23 +0000
> > Radu Nicolau <radu.nicolau@intel.com> wrote:
> > =20
> >> Merge if statement into the switch statement below,
> >> gaining ~10 cycles per packet.
> >>
> >> Using __rte_always_inline gained ~5 cycles on each case.
> >>
> >> Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
> >> --- =20
> > You could use flag to see if/why compiler doesn't inline.
> > Other parts are good. AI analysis below =20
>=20
> I broke down the patch as run some analysis on the inline changes. We=20
> have the reason gcc doesn't inline, and measurements for=20
> both=C2=A0set_mb_job_params and=C2=A0post_process_mb_job.
>=20
> gcc (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0
> Copyright (C) 2023 Free Software Foundation, Inc.
> This is free software; see the source for copying conditions. There is NO
> warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOS=
E.
>=20
>=20
>=20
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:=C2=A0 =C2=A0wi=
ll not=20
> early inline: aesni_mb_dequeue_burst/7321->set_mb_job_params/7304,=20
> growth 901 exceeds --param early-inlining-insns
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:=C2=A0 =C2=A0no=
t=20
> inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304,=20
> --param max-inline-insns-single limit reached
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:1959:27: missed:=C2=A0 =C2=A0no=
t=20
> inlinable: set_mb_job_params/7304 ->=20
> aesni_mb_digest_appended_in_src/7303, --param max-inline-insns-auto=20
> limit reached
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:=C2=A0 =C2=A0no=
t=20
> inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304,=20
> --param large-function-growth limit reached
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2858:14: missed:=C2=A0 =C2=A0no=
t=20
> inlinable: aesni_mb_dequeue_burst/7321 -> set_mb_job_params/7304,=20
> --param large-function-growth limit reached
>=20
>=20
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2900:10: missed:=C2=A0 =C2=A0wi=
ll not=20
> early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310,=20
> call is cold and code would grow at least by 195
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2882:9: missed:=C2=A0 =C2=A0wil=
l not=20
> early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310,=20
> call is cold and code would grow at least by 195
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2793:10: missed:=C2=A0 =C2=A0wi=
ll not=20
> early inline: aesni_mb_dequeue_burst/7321->post_process_mb_job/7310,=20
> call is cold and code would grow at least by 195
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2900:10: missed:=C2=A0 =C2=A0no=
t=20
> inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310,=20
> --param max-inline-insns-single limit reached
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2882:9: missed:=C2=A0 =C2=A0not=
=20
> inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310,=20
> --param max-inline-insns-single limit reached
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2793:10: missed:=C2=A0 =C2=A0no=
t=20
> inlinable: aesni_mb_dequeue_burst/7321 -> post_process_mb_job/7310,=20
> --param max-inline-insns-single limit reached
> ../drivers/crypto/ipsec_mb/pmd_aesni_mb.c:2435:5: missed:=C2=A0 =C2=A0not=
=20
> inlinable: post_process_mb_job/7310 ->=20
> aesni_mb_digest_appended_in_src/7303, --param max-inline-insns-auto=20
> limit reached
>=20
>=20
>=20
> ./build/app/dpdk-test-crypto-perf --no-pci -l 15-20=C2=A0 --vdev=20
> crypto_aesni_mb -- \
> --devtype crypto_aesni_mb --ptest throughput --optype cipher-only \
> --cipher-algo aes-cbc --cipher-op decrypt --cipher-key-sz 16=20
> --cipher-iv-sz 16 \
> --buffer-sz 64 --burst-sz 32 --total-ops 500000000
>=20
>=20
> Reference:
>  =C2=A0 =C2=A0 lcore id=C2=A0 =C2=A0 Buf Size=C2=A0 Burst Size=C2=A0 =C2=
=A0 Enqueued=C2=A0 =C2=A0 Dequeued Failed=20
> Enq=C2=A0 Failed Deq=C2=A0 =C2=A0 =C2=A0 =C2=A0 MOps=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 Gbps=C2=A0 Cycles/Buf
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 18=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.308145=C2=A0 =C2=A0 6.301770=
=C2=A0 =C2=A0 =C2=A0 194.99
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 17=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.280365=C2=A0 =C2=A0 6.287547=
=C2=A0 =C2=A0 =C2=A0 195.43
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 16=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.281104=C2=A0 =C2=A0 6.287925=
=C2=A0 =C2=A0 =C2=A0 195.42
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 20=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.257753=C2=A0 =C2=A0 6.275970=
=C2=A0 =C2=A0 =C2=A0 195.79
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 19=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.257530=C2=A0 =C2=A0 6.275855=
=C2=A0 =C2=A0 =C2=A0 195.80
> Average Cycles/Buf 195.486
>=20
>=20
> __rte_always_inline set_mb_job_params
>  =C2=A0 =C2=A0 lcore id=C2=A0 =C2=A0 Buf Size=C2=A0 Burst Size=C2=A0 =C2=
=A0 Enqueued=C2=A0 =C2=A0 Dequeued Failed=20
> Enq=C2=A0 Failed Deq=C2=A0 =C2=A0 =C2=A0 =C2=A0 MOps=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 Gbps=C2=A0 Cycles/Buf
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 17=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.873163=C2=A0 =C2=A0 6.591059=
=C2=A0 =C2=A0 =C2=A0 186.43
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 18=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.844483=C2=A0 =C2=A0 6.576375=
=C2=A0 =C2=A0 =C2=A0 186.85
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 19=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.801747=C2=A0 =C2=A0 6.554495=
=C2=A0 =C2=A0 =C2=A0 187.47
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 20=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.696605=C2=A0 =C2=A0 6.500662=
=C2=A0 =C2=A0 =C2=A0 189.03
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 16=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A012.690235=C2=A0 =C2=A0 6.497400=
=C2=A0 =C2=A0 =C2=A0 189.12
> Average Cycles/Buf 187.78 - 7.706 cycles or 3.94% improvement
>=20
>=20
> __rte_always_inline set_mb_job_params and post_process_mb_job
>  =C2=A0 =C2=A0 lcore id=C2=A0 =C2=A0 Buf Size=C2=A0 Burst Size=C2=A0 =C2=
=A0 Enqueued=C2=A0 =C2=A0 Dequeued Failed=20
> Enq=C2=A0 Failed Deq=C2=A0 =C2=A0 =C2=A0 =C2=A0 MOps=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 Gbps=C2=A0 Cycles/Buf
>=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 18=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A013.265975=C2=A0 =C2=A0 6.792179=
=C2=A0 =C2=A0 =C2=A0 180.91
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 17=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A013.246810=C2=A0 =C2=A0 6.782367=
=C2=A0 =C2=A0 =C2=A0 181.18
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 16=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A013.224757=C2=A0 =C2=A0 6.771075=
=C2=A0 =C2=A0 =C2=A0 181.48
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 20=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A013.182590=C2=A0 =C2=A0 6.749486=
=C2=A0 =C2=A0 =C2=A0 182.06
>  =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 19=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32=C2=A0 =C2=A0500000000=C2=A0 =C2=A05=
00000000 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A0=20
>  =C2=A0 =C2=A0 =C2=A0 =C2=A00=C2=A0 =C2=A013.151197=C2=A0 =C2=A0 6.733413=
=C2=A0 =C2=A0 =C2=A0 182.49
> Average Cycles/Buf 181.624 - additional 6.156 cycles or 3.28% improvement
>=20
> Total vs Reference: ~14 cycles or 7% improvement
>=20

It looks like Gcc thinks post_prcess__mb_job is a cold function.

AI suggests: Cheaper alternative worth one run: __rte_hot on
aesni_mb_dequeue_burst() may fix the cold guess without forcing.
Moving the rare paths out of set_mb_job_params() (SGL, digest appended
in src) would shrink it under the limits so GCC inlines it on its own.
I haven=E2=80=99t tested either.

My suggestion would be that the long term doing more of a burst pattern
would could be the biggest win.

