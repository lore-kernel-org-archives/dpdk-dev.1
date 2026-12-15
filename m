Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A725606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 03:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msZJBvFm
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 06E6E401BE;
	Tue, 15 Dec 2026 04:13:44 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 683BB401BC
 for <dev@dpdk.org>; Tue, 15 Dec 2026 04:13:42 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso1907235ad.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 19:13:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797304421; cv=none;
 d=google.com; s=arc-20260327;
 b=K5CGfJaCn7i8tPfcGDHwFvf3eftcrAiWmJhCE1qoapQkoC1fRLmSzofh3cXvwz5S8R
 AdJWsTNPj+qwR99vSz92w93r9kyFgwbLI698aqVMhZkGlC+HYSK1ldOk34A0bPYWd45j
 fU0Oqf0yhMy+evPbo/mmy+8QXyL06fhSewr3VfwwKtmzfk9ol7J8Q2/QGgEAL4F5ng2x
 TiU2R7AbAcH4hui3NGEAVaNVHd6ag437EudeDPV3fsHWdQVpbkCrO2KFgn/85k4MHBA0
 zBoqTULu+ndmLb58dtMdyYh0W2hDgwM0Z7zi55SU81GFrr8fCWA724zwdocAZ5CbKTR7
 Cbww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=jtTD2G0wvJfe+tr4tsWOrzfPeXwj1aoKqcnXHmakrM0=;
 fh=bZQ8lSjQ3qWp0sBUfv9e5nZVrOQVw7oT2DXo/wi0ZN8=;
 b=Z5dw3G27TwhdyW7vetrjjLdHfTF2ClKkxcFoj8B7OlcUg+EWGAgU/rhJ/EhxvbgxHA
 FGk9dKVRydxbNayuQEN4cmi9+kYOcR/ytsFTDCpl1bPxSV/v0VjvrWbXX8yBhb4UaTmh
 VD4kgtiJR9Tstfr0CRV8cdxO9Pux49997gLosyItEWPQOTTBB34kZSEC2WdqRLkTm6c/
 j6Rw2Ys9kS1I6R1nACVke04yRoNrBCG2lJ6kv8Q2TG9VsADf3bLFv7h6T+YaplimGCK3
 Yy61b5LAMFrbEheK7rdw2CtGP0O1SQzw4Vynb5oneGNkiLZyVeHH2iaF5AC+IFw36ANy
 gkVQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797304421; x=1797909221; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jtTD2G0wvJfe+tr4tsWOrzfPeXwj1aoKqcnXHmakrM0=;
 b=msZJBvFm6TKN59PkyIo6JQNleD2wgYoNrnRcJr0ra448yblXvjwLWF3Gyq9iZDfCrh
 8O8/mSyaOWrORXXc3UiKY6WGub2PS9zch+paZV04eBavUq6Ft5tM8re111a1FbMMKOWi
 91RukSLlSMwR8vOgcmSzu2gbDlhXFa2cPywBnHQyuJaAJFnQaRkuZooHeRAWM+BP7ixr
 VTnZxBNBGqqO8ruA/D6xDGbzksgYaOCLqiRfvi5/xQIYvmC+6aHikkKhUFP5NYnVejNl
 iQDe+Gk6RM9kJP3bzX6A4UhcBbkaGZnA5GkEJmSnpJTSDQsgo5r2LKR0V5q2AC6W7bKy
 OpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797304421; x=1797909221;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jtTD2G0wvJfe+tr4tsWOrzfPeXwj1aoKqcnXHmakrM0=;
 b=NN+ICcV0ynq6RqBCr1OE1XXYHZk6+42AcMT127yXkvrN+J2H1FqhWOa4mIlZAAHG3z
 JrPNZZSG8s8hbigKa5zYAhSG68zxxF2Qe0rmw+Xxn/oHuWQa0Zx0ThEEeApy8GTRMITT
 7QqRrCrPh5u/ucaPBw3s74aTVYdaA/wLUFHOEkCXzK7hFrnHvfJW+dmGMJMRM66RBr70
 Hsb/vfW+JU5+O5h8eYeVosrGR9//5MlHOgXm6IwtRiYglOvL+QBJ8MWAUHllNgi1q2Ks
 Y1rOBF+Xh/q8H6AF/tXDxGsSiliU+/jD/q3wk4Sk7LZU5hYyhlzahHjcYfcHKj52isMd
 8Jzg==
X-Gm-Message-State: APuU4Z+GYeAisESkOw0yT+b4SiNL5oUbE8nIJpLiXwAGRlUUNjxEC3Az
 pNgSZa+7u1lot7WhxqJtQ0B0q5AluElh7jd36KJTSfI8lzHZTFvFn4jkTXmLrmKPnn7mWWruV2Q
 6ZR9RZxPAPYUfK8C04US5Lf0Rd3abCm8=
X-Gm-Gg: AZFdTZfndPcdOrBwR/jyl3FYLnCvXH/yiNbq03GcSHERLed2cVPU3T4GJL7TkRW2wI0
 mJsNCQJ62GbjQ9AkXv2mpjjW/m3vz/1eO+beQzXcotv7pERCZwbzKSbH5ZE0wXZz88TQWTkw3wb
 bKexuoJXegzPiqkmTKVeCSzCLvD54ftY2Fgod8y4WpzCXekKmRgWTtRngN2cIiuDte7G9VE5W+j
 YVcZ67XF8iTCTNxXixuMgoPwtWkZTwRpGlPtBbv1xksG8wh94Ygl+bJE/ro0/tK14Hv1YbThMBB
 u6jSElkarovEqK649OYcbeCde1wknR199tbdDAne6fM1kndyFZV3E91LY9PwU7V4pDV1ODnp+2j
 ZMZO0WQNeapvpBCL8bZk0u9u+gIMr0etrV+3e6I6chQabDJrM88nJPG/Uhf9/ERT9StnTulxaBr
 C/8UTDg9m92iJi9h0=
X-Received: by 2002:a17:902:fd83:b0:2e9:9a19:c43 with SMTP id
 d9443c01a7336-2f5045b1fbamr7420115ad.15.1797304420599; Mon, 14 Dec 2026
 19:13:40 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 19:13:39 -0800
In-Reply-To: <20261214173624.1fbd36e0@phoenix.local>
References: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
 <20261214173624.1fbd36e0@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Girish Kumar <2girishkumar@gmail.com>
Date: Mon, 14 Dec 2026 19:13:39 -0800
X-Gm-Features: Aa3M54pA7qe0jS36w1RAa02tcD7rR2xwSmhbNxIUcS_ZwXRNnBHWKPMDFSW5-h8
Message-ID: <CANxMjWRjd5sxds=pDgX_wxc9B7LE6oCtC4WudcNiws+KrSv7QA@mail.gmail.com>
Subject: Re: [PATCH] kernel/freebsd/nic_uio: add write-combining for BAR mmap
To: stephen@networkplumber.org
Cc: dev@dpdk.org, bruce.richardson@intel.com
Content-Type: multipart/alternative; boundary="0000000000008b0cca0662a38b28"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008b0cca0662a38b28
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 17:36:24 -0800, Stephen Hemminger wrote:

> What about virtio-pci? Not I consider igb_uio deprecated at this point.

Thanks for looking. This patch only touches FreeBSD nic_uio, and it is
opt-in: both hw.nic_uio.wc_activate and hw.nic_uio.wc_bar_mask default to
0, and even when enabled WC is applied only to the selected prefetchable
memory BARs. A virtio-pci device bound to nic_uio keeps its current
mappings unless someone explicitly sets its BAR in the mask; the legacy I/O
BAR is never remapped, and virtio's notify writes do not need WC. I only
tested ENA (LLQ) on EC2, so I did not want to claim anything for virtio.

For ENA the gain is measurable. On c5n.xlarge with FreeBSD 14.5 and LLQ
active, testpmd txonly with WC off vs on (wc_activate=1, wc_bar_mask=0x4):

1 core, 1 txq, 64B: 568k -> 818k pps (1.44x)
1 core, 1 txq, 1500B: 561k -> 704k pps (1.25x)
3 cores, 3 txq: 1.64M -> 1.80M pps (64B), 1.59M -> 1.80M pps (1500B)

With WC on, 3 cores hit the instance PPS allowance of about 1.8 Mpps.

If you meant vfio-pci: FreeBSD has no vfio, so nic_uio is the only DPDK
binding path there. The igb_uio reference was only meant as the Linux
analogue. I can drop it in v3 and point to FreeBSD ena(4), which maps the
LLQ BAR with VM_MEMATTR_WRITE_COMBINING the same way.

v3 will also pick up the CI review comments (bool for bar_wc and the
predicate, explicit comparisons, and the tunables exposed as CTLFLAG_RDTUN
sysctls).

Thanks,
Girish

On Mon, Dec 14, 2026 at 5:36 PM Stephen Hemminger <
stephen@networkplumber.org> wrote:

> On Mon, 14 Dec 2026 07:38:21 -0800
> Girish Kumar <2girishkumar@gmail.com> wrote:
>
> > AWS ENA LLQ (and similar PMDs) need write-combining on the memory BAR
> > used for descriptor/header push. Linux provides this via igb_uio
> > wc_activate=1 and resourceN_wc. FreeBSD nic_uio previously mapped BARs
> > with default attributes only, so LLQ suffered poor PCI push performance.
>
> What about virtio-pci? Not I consider igb_uio deprecated at this point.

--0000000000008b0cca0662a38b28
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">On Mon, 14 Dec 2026 17:36:24 -0800, Stephen Hemminger wro=
te:<br><br>&gt; What about virtio-pci? Not I consider igb_uio deprecated at=
 this point.<br><br>Thanks for looking. This patch only touches FreeBSD nic=
_uio, and it is opt-in: both hw.nic_uio.wc_activate and hw.nic_uio.wc_bar_m=
ask default to 0, and even when enabled WC is applied only to the selected =
prefetchable memory BARs. A virtio-pci device bound to nic_uio keeps its cu=
rrent mappings unless someone explicitly sets its BAR in the mask; the lega=
cy I/O BAR is never remapped, and virtio&#39;s notify writes do not need WC=
. I only tested ENA (LLQ) on EC2, so I did not want to claim anything for v=
irtio.<br><br>For ENA the gain is measurable. On c5n.xlarge with FreeBSD 14=
.5 and LLQ active, testpmd txonly with WC off vs on (wc_activate=3D1, wc_ba=
r_mask=3D0x4):<br><br>  1 core, 1 txq, 64B:   568k -&gt; 818k pps (1.44x)<b=
r>  1 core, 1 txq, 1500B: 561k -&gt; 704k pps (1.25x)<br>  3 cores, 3 txq: =
1.64M -&gt; 1.80M pps (64B), 1.59M -&gt; 1.80M pps (1500B)<br><br>With WC o=
n, 3 cores hit the instance PPS allowance of about 1.8 Mpps.<br><br>If you =
meant vfio-pci: FreeBSD has no vfio, so nic_uio is the only DPDK binding pa=
th there. The igb_uio reference was only meant as the Linux analogue. I can=
 drop it in v3 and point to FreeBSD ena(4), which maps the LLQ BAR with VM_=
MEMATTR_WRITE_COMBINING the same way.<br><br>v3 will also pick up the CI re=
view comments (bool for bar_wc and the predicate, explicit comparisons, and=
 the tunables exposed as CTLFLAG_RDTUN sysctls).<br><br>Thanks,<br>Girish</=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Mon, Dec 14, 2026 at 5:36 PM Stephen Hemminger &lt;<=
a href=3D"mailto:stephen@networkplumber.org">stephen@networkplumber.org</a>=
&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On M=
on, 14 Dec 2026 07:38:21 -0800<br>
Girish Kumar &lt;<a href=3D"mailto:2girishkumar@gmail.com">2girishkumar@gma=
il.com</a>&gt; wrote:<br>
<br>
&gt; AWS ENA LLQ (and similar PMDs) need write-combining on the memory BAR<=
br>
&gt; used for descriptor/header push. Linux provides this via igb_uio<br>
&gt; wc_activate=3D1 and resourceN_wc. FreeBSD nic_uio previously mapped BA=
Rs<br>
&gt; with default attributes only, so LLQ suffered poor PCI push performanc=
e.<br>
<br>
What about virtio-pci? Not I consider igb_uio deprecated at this point.</bl=
ockquote></div>

--0000000000008b0cca0662a38b28--
