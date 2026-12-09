Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EFB606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lBV18w2H
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1EFA8402DF;
	Wed,  9 Dec 2026 20:19:38 +0100 (CET)
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com
 [209.85.219.53])
 by mails.dpdk.org (Postfix) with ESMTPS id 2634D4028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 20:19:37 +0100 (CET)
Received: by mail-qv1-f53.google.com with SMTP id
 6a1803df08f44-91f0274f88cso14065926d6.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 11:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796843976; cv=none;
 d=google.com; s=arc-20260327;
 b=fTgUAh7OB67hID1XE5kdO5gewxKF85lrwa+nl62yGDLP4VRB1fZfj/0cb4T2ypyEbw
 QHkiF9VWIylsTbRRxUWhoT5CdE40ip7tT7oLeIKSn9x8FcDRdp4zWN50vn5Qn6XF7IxQ
 PZZaP+6TVt9yCP70VAmlCL1GUuY7AvgaUuTE71Fu4VavIO1L6dU9Xg9aVvDJdfvusARR
 WwBuewZrdA1qteo4gOCy43Ei8mSSW1pvwhCklJXIDcUIw6ETs+NuR+STL4Zpemd+jk5o
 5UHZJIfwyLLjDTloUquEdVSV2S/JQ8pMqWP1OhSi39x8+/wwGvpsqAAuqPdHLUXyEVQz
 W3Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zSkRwrYCNgl9hAjS8ce1/cld/76oBEnk7ooRI3sKsGs=;
 fh=rPcYKFxNjWoBzfMBhN058e85JEq1WVXSssaECaPNfdU=;
 b=KBwPwfOf1wrCmmnxx0+gqh5dggEGatU+b/ZTn5bOPPYi/DBxN/56D6IwJMZUby+Xi5
 /Jo0VGpYibqEXhcCJK6fIytnUE0HtVsINyg0MF21H/uQ/tHaLZ60d0cwch2PNh/3stJd
 HVBHYi+UvBA5UQRC9+2yWf1ZDeV7/iR04naMgTsAneQCJ8NzT1/wMOMUg+wei6Rw2zih
 U2Xi2jFnFHWR8A/3HZ3cVktatftAG0tnAWJo+uNjKGYUrtUFns4E6IC2dCIJsUk6QG7V
 6n742OQ+GwKb3cSdBe/SoJuEXwSJfElhBUcopAENqT558AVAmUqBz66ycRrcpC0HjSu9
 QizA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796843976; x=1797448776; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zSkRwrYCNgl9hAjS8ce1/cld/76oBEnk7ooRI3sKsGs=;
 b=lBV18w2H3UVQ0iJZo9LpPq4l6sbKOFxLtvqX/vPivCSXYcAF/XUNOtpuLafacnpqgY
 dMG/b51iS0qTIAZwiRxMUOONioFxms1e4qzg3gvtVIZDXNavOwzjNPpNCnfmGTybpVUH
 cqOrtij+gioOpVUb8zMBuBxd0t7H1wI1EeyK8+CP52BfvaA6ozGW7JvcOSZHSL/l0RO4
 Jso9iT2ELRMFFnBEhhpVtQtG+uc5T96RWbdNfv+vfzW1SySQraKvBSDFo6nPFZM60sqg
 YFov7dF6NdznK7nbJeGrUwU95tnLLbT/dw2ggaM+GqLJUiFjNOyljIt2vUoiZvj/kx7b
 F4Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796843976; x=1797448776;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zSkRwrYCNgl9hAjS8ce1/cld/76oBEnk7ooRI3sKsGs=;
 b=Vq3ZBOWTovvp5WBdnsXPbXj0ywUYBNIgMq5I1AUv7KXggbVrbKQUAAu0YJ/4HppRwS
 BKREOjUyCnp4pexIVWU2D+C+qcBwO7kTczJFJYTB8oY6J53PPHmgwNARMTirDhcekTaz
 rnBq/XJTc5onBxFuxMd7Of0DaHKlR0cDwqIbj8P3CxOjgJ3LE4mLs2F/3CzBXsNsjxEA
 S9UlKdaekoopk1YSPZDWxJ3RSqeZ/MBZ34SE41qo3rQblL+5h01EjY9+dJ83BuMo6Niu
 eyMPV0J4Z1E3cO8D2NvDyiiMdoGulvlCMbGE4rYn93S8VOVkodsMc+Z7NOxP+PKA0GG3
 v3Lw==
X-Forwarded-Encrypted: i=1;
 AL+hErEuO9JnpbNWUtD6HIdKFJWVORIIDVoqhquEdZrvDtFjlvucZV/KTpQav+EtjUOnpVIfk+c=@dpdk.org
X-Gm-Message-State: AB4q+uEtgWhBlrdi/wvrn7dTKGRQJF+oB3AlYZTrexyx6TcaPHW7XYnD
 d4kkcOJNgE3k7aaPMTnVtIZhCjiAQfkT05j/BQvK96Ce5nvxv9Xkk9q28E43YEej0RgC8gee4Sz
 V+RFwuCNKQyhyY6ylvdrdYf7flN8Udi0U4djb/j7Y
X-Gm-Gg: AZFdTZfN36mDMHCvYfb2xSim84XXyzPcUaKQd8JPMCPEpBQjlJwMr6VHnNn0cxgzUQ1
 BxSEsKCkM+m+y8jGlQApmjqMhe6pfmEE7mZ9L+3Vy6/tMiPIR6DR9G6uDYLhAEXsdb9XkuOO0C1
 WQZd2tLTMtEa2RXaXEw7ZM1qxtDG3wUZ5vIpwdQUOmIKBbeI4wQhmo3niZAKVF/Y2NQORTWfegk
 HtaYlCy2bGMGJ5SGHhDpe4d0cN3myAFQG/yUdwpP8QyiFQu94TJvga30f3JtiVYEZd4JGLxGbPh
 Os3HmMwOfIqPwLR9x9OdpDQr47EFkVkohAoUMO7aLglow1G25xO7Oey2u1HYTI2dYP3lcsre2CT
 wMgmvyDc2AWbYZ3xTjZhiW2AC0v4JQAm3mUKxfpTxdbu3bCTUQhX4VNwAPZoiYxiTHeNeq+qbSU
 Rd5pvRsFinq7PXJbzw9vl7XmyBxIh+HPlfIgbCahmlpWTOdX1krZlanLEz1hKWa0GkGcRtxg==
X-Received: by 2002:ad4:5c69:0:b0:921:1c48:d6b0 with SMTP id
 6a1803df08f44-923c36f6d33mr55245516d6.31.1796843975365; Wed, 09 Dec 2026
 11:19:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261204111316.53553b15@phoenix.local>
In-Reply-To: <20261204111316.53553b15@phoenix.local>
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
Date: Wed, 9 Dec 2026 11:19:24 -0800
X-Gm-Features: Aa3M54pc50pmahKn9CIxnGJTKQ62J9UlBrHiIrBgV3kYVCq3Y9TmE70Kc8WASV0
Message-ID: <CAAESxLLCxc6B42pk+e4sa8h5M2bifvtQc1Ux6bj=n=EidS+1CA@mail.gmail.com>
Subject: Re: [PATCH 00/12] net/gve: stability fixes and DQO scattered Rx
 support
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Joshua Washington <joshwash@google.com>, dev@dpdk.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 11:13=E2=80=AFAM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> Lots of feedback from AI review pass.
>
> Review of "net/gve" series (12 patches), applied on top of 27.03-rc0.
> Patches 04, 07, 08 and 12 need next-net context; hunks were adjusted
> to apply here.  All 12 commits build with -Dwerror=3Dtrue.

Thanks for the review=E2=80=94Joshua will follow up with v2 but I'll respon=
d here
since all of the errors and warnings were on patches that I authored.

>
> Errors
> =3D=3D=3D=3D=3D=3D
>
> Patch 07/12, 12/12: rxq->scatter is stale after reconfigure
>
> rxq->scatter is latched at Rx queue setup:
> ...
> The comment 12/12 adds to gve_dev_start() already describes this
> sequence ("keeps Rx queues already set up, so check them again"), so
> refresh the flag there as well:
>
>         for (i =3D 0; i < dev->data->nb_rx_queues; i++) {
>                 struct gve_rx_queue *rxq =3D dev->data->rx_queues[i];
>
>                 if (rxq !=3D NULL)
>                         rxq->scatter =3D !!(dev->data->dev_conf.rxmode.of=
floads &
>                                           RTE_ETH_RX_OFFLOAD_SCATTER);
>         }

That refresh loop (and the comment above it) is already present in
gve_dev_start() on dpdk-next-net from "net/gve: enforce Rx scatter
offload in GQI", so it was likely missed when adjusting the hunks onto
27.03-rc0. No change is needed when applied on dpdk-next-net.

> Warnings
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> Patch 07/12: rxm dereferenced without the NULL check added alongside
> ...
> sw_ring[rx_buf_id] is cleared as soon as a completion consumes it and
> is only repopulated by gve_rx_refill_dqo() at the end of the burst, so
> a buf_id repeated within one burst yields rxm =3D=3D NULL with drop_pkt
> false.  gve_completed_buf_list_push() also runs twice for that id,
> leaving completed_buf_list[id] =3D=3D id, which makes
> gve_completed_buf_list_pop() hand out the same id indefinitely.  Make
> the two paths agree:

Will fix in v2 by checking rxm =3D=3D NULL before clearing
sw_ring[rx_buf_id], pushing onto completed_buf_list, or incrementing
nb_rx_hold.

> Patch 07/12: duplicate cleanup in gve_release_rxq_mbufs()
> ...
> The first clear NULLs mbuf_head, so the second pair is dead rather
> than a double free.  Drop the hunk from 07/12.

Good catch, I'll drop the redundant cleanup hunk from patch 07/12 in v2.

> Patch 10/12: documented full-match restriction is still unenforced
> ...
> gve.rst states "Masking is limited to full matches i.e. 0x00...0 or
> 0xFF...F" and the commit message says masks are validated against
> each protocol's supported fields.  Either check each
> supported field ... or drop the claim from the documentation.

Will fix in v2. The gVNIC backend only supports exact full-field masks
(all-0s or all-1s per field), so we will validate each supported field
mask accordingly and reject partial masks.

> Info
> =3D=3D=3D=3D
>
> Patch 07/12: DQO Rx queue setup is unusable on a jumbo VPC until 12/12
> ...
> Both commits build, so bisect is safe, but a bisect
> landing in 07..11 has no working DQO configuration on such a VPC.
> Folding the condition into 07/12 avoids that.

This is intentional because patch 07/12 targets stable backport and
does not yet advertise or implement RTE_ETH_RX_OFFLOAD_SCATTER for DQO
(which lands in 12/12), so gating on that offload in 07/12 would be
unreachable via rte_eth_dev_configure(). Between 07/12 and 11/12, DQO
remains usable on a jumbo VPC with an mbuf pool sized for
max_mtu + RTE_ETHER_HDR_LEN, avoiding silent packet corruption without
scatter support. I'd like to leave this check unconditional in 07/12.

> Patch 12/12: RTE_MAX() is dead for DQO

Will fix in v2 by using priv->max_mtu directly for DQO and logging
"Max MTU" for that path.

> Patch 12/12: frag_len is not checked against rx_buf_len
> ...
> Folding the test into gve_rx_seg_invalid_dqo() would cover both.

Will fix in v2 by reading rx_desc->packet_len once and rejecting
frag_len > rxq->rx_buf_len in gve_rx_seg_invalid_dqo().

> Patch 07/12: DQO drop state needs an end-of-packet to clear
> ...
> Bounding it on the number of fragments dropped, rather than on EOP
> alone, would make it self-recovering.

Keeping drop-until-EOP. Any subsequent valid packet finishes with
end_of_packet set, which clears drop_pkt and recovers automatically.
Clearing drop_pkt mid-packet after an arbitrary fragment count risks
delivering trailing fragments of a dropped jumbo frame as separate

> Patch 09/12: gve_init_rss_config() error path leaves a dangling key
> ...

Will fix in v2 by zeroing gve_rss_conf up front, calling
gve_free_rss_config() if indir allocation fails, and setting sizes only
after both allocations succeed.
