Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4214F606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 23:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOl44mZv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id ED64F402D5;
	Wed,  2 Dec 2026 00:23:04 +0100 (CET)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com
 [209.85.217.44])
 by mails.dpdk.org (Postfix) with ESMTPS id D456E402B5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 00:23:02 +0100 (CET)
Received: by mail-vs1-f44.google.com with SMTP id
 ada2fe7eead31-7cc53938a8fso8724032137.2
 for <dev@dpdk.org>; Tue, 01 Dec 2026 15:23:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796167382; cv=none;
 d=google.com; s=arc-20260327;
 b=JSHUbdaEaJqg7v51Vk8+jJQ09gCtX0YsQVVkDpBmkszxIpdOy2RxxuJ8A9LY/e/E5r
 XcCKAcK8XqeTmMzugUcPx1lKz/hANmIHiNDCj4HoXboSBr1AeynvK6vJueo0PzykHV/B
 k6R6bmXeaw40bSjPh//GYXDUj8+RSJYDUFaoKD1jhE0IgMFaAF2WRXakrVftNkOLblAt
 DPeVpjggn/CSrnA0VFbd7/G3u3h09GYXUgjvL5q+ijv3wV5JBeJtwY7CyplaENjejMeK
 Sfmzoiuu61cX43PL7OzuUHCRZx+NdhHG8149vTqq69Pcs8tRp2keJfVuxM80qeGjfs2q
 5a7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4cFQraos384/OQibAXsgOdrzfMS+3UgFp/m2oByxdT8=;
 fh=dwv18HYgEdrmTt78sc2LNmklzTRDym8NTOHNM0+hDyQ=;
 b=DSnALroZ6PeNGtKAZ/jMV4FzKBy6Qq26W2bdT1VcMkLEsO0Bh2xxW2scEhjFCvpJhn
 26W0IV9Nip3VMOrapScsGItqZ7lO/eEE4fBL35r4t8Kechg65FFx/GvTLqTZmCf3PwN6
 PNVzxuuBz6lCF+EILUXsOpn+SfXXxCuE4CdEwz1/+qYUjBz+fSVQnlwcRVcI7HypGL1x
 Xzk8hqa1bzfxH8cga0tI8+Rqnoj6Xgc9NR9dwiM1gMi91iKkJHrn+qdtMry74q2z4MmJ
 PXNntMcjSj8pW2jQi9ZLAenZKh+dsFl+rDJGuW0fau7AQCJVMB8AD9C63vmZ2wnGYsZA
 I2xg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796167382; x=1796772182; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4cFQraos384/OQibAXsgOdrzfMS+3UgFp/m2oByxdT8=;
 b=yOl44mZv1t2SbOPfupjK+uTfEsoIL9w1cGoktWtCRwKVlx24bmV9fsJ2XZbaQUXcEq
 b9ppTamJZKo5i7cyAmvFNrU1e9E+bnRy/hfGkhxX4hp+rGjrx61t0fLVvXOyuICC37sk
 LhtxYESzZsvB7fcCkpb0j+r/x5iXnLPCbDbEdJO7D0fXFI4JdtA39RBl4g+JWVsqbNUt
 PH64rnFj8aGUWu32z0aUsOUYmauCMqY/E8kiZ9ERy3uhSTwxJmIpr46tYuIc4iJd6/qs
 tra39NwwBjP4WH8k4VMYdqpHTsubL6pFqLfKbr5kksQZz68p9LaN6BQqwvQ6HBDX1yrr
 l6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167382; x=1796772182;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4cFQraos384/OQibAXsgOdrzfMS+3UgFp/m2oByxdT8=;
 b=L2lCTZFLK1nJhIJpqYgCQvj5magXVVkWEK5S82xTE8Z2m4l80jm8VUnAJzH6aaCbVm
 MnOlX4sMMsi64rGTclyDY87713z78dbvy2h6mZ865ifiv6CTQuTgwQdjfgzi40qBRQv7
 ixo73AP9udfXhqKxxbMhyTYr+Z5yenZtkO8ZpHDu2QX5yGyXF3upQ0Gzk9VUT27fn3D7
 FhVvVpmEykC8GB6QU7KBcO4dpZWu27zgTt2+mhwUZacLpr9LQPYoTii09PxRe/khY7QO
 GeyIetoaSaGHlqaPpaRbCHxqu48UMDi7rcIZhFrxOIqGHEYilVbTDMH/nXs4Y3pxQkSd
 ou4Q==
X-Gm-Message-State: APuU4Z8Gs5G8e69obSaupNaZptK6s1RgAad+Tp2EKptWkOMoJcuDR5+L
 iLR4uR+/stjUsd8EyECQaU9sj25QdfqKs4RaQp78Cd0c6f2k+N6nrc6AZfdsRIuAPx77yP3xF8q
 L+Y+mNbEgpt8jvfgK3EtfIyDy2Y7cYz6YC9w6
X-Gm-Gg: AZFdTZdnq2M77EjLwJhhKWLLOyGX5cMqoS8g6mr3+/APkDLBobPAv62WSyjwtp9bU4g
 rX3++qZM+8Y/vCy/jsqY/6w+GEDZRqh12PkTX1S8XlVsnLa6jkZwefZDzOVWFFsQwiJe6BFOqId
 JekTzxVHKF+ilZDB6XbHracjNEiUbsMtrSLiAfiuKmtuFks2odO+FUZ1CqcPSez/Y19l5XQR5mc
 jAcppCeBKw4M46HgSqOfbAHgZt0KP8ojJu4sFfSX6dXGQrn6+roqQrJIXS6m0W5xwRC6w7QWUiZ
 DMzBEo7eh11xuSB6F9jP/yRKnqod7sFtXxnb8gt/tdxBwOi84m1sL8XJd+pkT6ipOF6MZ6SSaZn
 W8y3AZ94jSEFNUhkK5TP+zeiv6vvjoru2X14laba92MBn4EbL6Dd+Aq85OngTgeWNTE0EBn2OSe
 O4kn/aoTf0+w==
X-Received: by 2002:a67:ea4c:0:b0:7cc:80ba:5e5c with SMTP id
 ada2fe7eead31-7d7393ff5acmr21535349137.6.1796167381484; Tue, 01 Dec 2026
 15:23:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
 <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261201222405.88922-5-scott.k.mitch1@gmail.com>
In-Reply-To: <20261201222405.88922-5-scott.k.mitch1@gmail.com>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Tue, 1 Dec 2026 15:22:50 -0800
X-Gm-Features: Aa3M54pklX6wsKpU5E36kn2Ru_1Fur-jXvN249O6G9zNN0CRKtXxwl42VM5y3ck
Message-ID: <CAFn2buB2tp2Ert6c8C2nihhUneLx37LkZ9RsHyi-yioa7HCVyg@mail.gmail.com>
Subject: Re: [PATCH v7 4/4] net/af_packet: add software checksum offload
 support
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>, 
 David Marchand <david.marchand@redhat.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build failure expected due to. Will rebase this patch when dependency is me=
rged.

Depends-on: patch-173506 ("test/cksum: fix EtherType of IPv6 TCP packet")

On Tue, Dec 1, 2026 at 2:25=E2=80=AFPM Scott Mitchell <scott.k.mitch1@gmail=
.com> wrote:
>
> Add software IPv4, UDP and TCP TX checksum offload to af_packet. Move
> the tap driver's implementation to rte_net_ip_udptcp_cksum_mbuf() so
> both drivers share it.
>
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---
>  app/test/test_cksum.c                     | 231 ++++++++++++++++++++++
>  app/test/test_pmd_af_packet.c             | 166 ++++++++++++++++
>  doc/guides/nics/features/af_packet.ini    |   2 +
>  doc/guides/rel_notes/release_27_03.rst    |   2 +
>  drivers/net/af_packet/rte_eth_af_packet.c |  38 +++-
>  drivers/net/tap/rte_eth_tap.c             |  70 +------
>  lib/net/rte_net.c                         |  70 +++++++
>  lib/net/rte_net.h                         |  25 +++
>  8 files changed, 530 insertions(+), 74 deletions(-)
>
> diff --git a/app/test/test_cksum.c b/app/test/test_cksum.c
> index 7eba82fe16..964eb4f048 100644
> --- a/app/test/test_cksum.c
> +++ b/app/test/test_cksum.c
> @@ -5,11 +5,15 @@
>  #include <string.h>
>  #include <stdio.h>
>  #include <stdlib.h>
> +#include <stdbool.h>
> +#include <stddef.h>
>  #include <stdint.h>
>
>  #include <rte_net.h>
>  #include <rte_mbuf.h>
>  #include <rte_ip.h>
> +#include <rte_tcp.h>
> +#include <rte_udp.h>
>
>  #include "test.h"
>
> @@ -325,6 +329,210 @@ test_l4_cksum_mbuf_chain(struct rte_mempool *pktmbu=
f_pool, const char *pktdata,
>         return -1;
>  }
>
> +/*
> + * Fill a new mbuf with pktdata and set the TX offload fields for it.
> + * l4_flag is RTE_MBUF_F_TX_{TCP,UDP,SCTP}_CKSUM or 0.
> + */
> +static struct rte_mbuf *
> +cksum_offload_mbuf(struct rte_mempool *pool, const char *pktdata, size_t=
 len,
> +                  uint64_t l4_flag, bool ip_cksum)
> +{
> +       struct rte_net_hdr_lens hdr_lens;
> +       struct rte_mbuf *m;
> +       uint32_t ptype;
> +       char *data;
> +
> +       m =3D rte_pktmbuf_alloc(pool);
> +       if (m =3D=3D NULL)
> +               return NULL;
> +       data =3D rte_pktmbuf_append(m, len);
> +       if (data =3D=3D NULL) {
> +               rte_pktmbuf_free(m);
> +               return NULL;
> +       }
> +       memcpy(data, pktdata, len);
> +
> +       ptype =3D rte_net_get_ptype(m, &hdr_lens, RTE_PTYPE_ALL_MASK);
> +       m->l2_len =3D hdr_lens.l2_len;
> +       m->l3_len =3D hdr_lens.l3_len;
> +       m->ol_flags =3D l4_flag;
> +       if (RTE_ETH_IS_IPV4_HDR(ptype)) {
> +               m->ol_flags |=3D RTE_MBUF_F_TX_IPV4;
> +               if (ip_cksum)
> +                       m->ol_flags |=3D RTE_MBUF_F_TX_IP_CKSUM;
> +       } else {
> +               m->ol_flags |=3D RTE_MBUF_F_TX_IPV6;
> +       }
> +       return m;
> +}
> +
> +/* Offset of the L4 checksum field in m, or 0 if l4_flag has none */
> +static size_t
> +cksum_offload_l4_off(const struct rte_mbuf *m, uint64_t l4_flag)
> +{
> +       size_t off =3D m->l2_len + m->l3_len;
> +
> +       if (l4_flag =3D=3D RTE_MBUF_F_TX_TCP_CKSUM)
> +               return off + offsetof(struct rte_tcp_hdr, cksum);
> +       if (l4_flag =3D=3D RTE_MBUF_F_TX_UDP_CKSUM)
> +               return off + offsetof(struct rte_udp_hdr, dgram_cksum);
> +       return 0;
> +}
> +
> +/* Overwrite the checksums the offload flags ask for with garbage */
> +static void
> +cksum_offload_corrupt(struct rte_mbuf *m, uint64_t l4_flag)
> +{
> +       size_t off =3D cksum_offload_l4_off(m, l4_flag);
> +       uint16_t bad =3D 0xdead;
> +
> +       if (m->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
> +               struct rte_ipv4_hdr *ip =3D rte_pktmbuf_mtod_offset(m,
> +                               struct rte_ipv4_hdr *, m->l2_len);
> +
> +               ip->hdr_checksum =3D bad;
> +       }
> +       if (off !=3D 0)
> +               memcpy(rte_pktmbuf_mtod_offset(m, void *, off), &bad, siz=
eof(bad));
> +}
> +
> +/* Compare the whole packet in m with expect */
> +static int
> +cksum_offload_equal(const struct rte_mbuf *m, const char *expect, size_t=
 len)
> +{
> +       char buf[MBUF_DATA_SIZE];
> +       const void *data;
> +
> +       if (rte_pktmbuf_pkt_len(m) !=3D len || len > sizeof(buf))
> +               return -1;
> +       data =3D rte_pktmbuf_read(m, 0, len, buf);
> +       return data !=3D NULL && memcmp(data, expect, len) =3D=3D 0 ? 0 :=
 -1;
> +}
> +
> +/*
> + * rte_net_ip_udptcp_cksum_mbuf() restores the original checksums of a
> + * packet whose checksums were corrupted, in place for a direct mbuf.
> + */
> +static int
> +test_cksum_offload(struct rte_mempool *pool, const char *pktdata, size_t=
 len,
> +                  uint64_t l4_flag)
> +{
> +       struct rte_mbuf *m, *r;
> +
> +       m =3D cksum_offload_mbuf(pool, pktdata, len, l4_flag, true);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       cksum_offload_corrupt(m, l4_flag);
> +
> +       r =3D rte_net_ip_udptcp_cksum_mbuf(m);
> +       if (r !=3D m)
> +               GOTO_FAIL("Expected in-place update of a direct mbuf");
> +       if (cksum_offload_equal(r, pktdata, len) !=3D 0)
> +               GOTO_FAIL("Checksums not restored");
> +
> +       rte_pktmbuf_free(m);
> +       return 0;
> +fail:
> +       rte_pktmbuf_free(m);
> +       return -1;
> +}
> +
> +/* Edge cases of rte_net_ip_udptcp_cksum_mbuf(), using the IPv4/TCP pack=
et */
> +static int
> +test_cksum_offload_cases(struct rte_mempool *pool)
> +{
> +       const char *pkt =3D test_cksum_ipv4_tcp;
> +       const size_t len =3D sizeof(test_cksum_ipv4_tcp);
> +       struct rte_mbuf *m =3D NULL, *clone =3D NULL, *r, *seg2;
> +       size_t l4_off;
> +       char *data;
> +
> +       /* No offload flags: nothing changes */
> +       m =3D cksum_offload_mbuf(pool, pkt, len, 0, false);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       m->ol_flags =3D 0;
> +       if (rte_net_ip_udptcp_cksum_mbuf(m) !=3D m || cksum_offload_equal=
(m, pkt, len) !=3D 0)
> +               GOTO_FAIL("Packet changed without offload flags");
> +       rte_pktmbuf_free(m);
> +
> +       /* IPv4 checksum only: the L4 checksum is left alone */
> +       m =3D cksum_offload_mbuf(pool, pkt, len, 0, true);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       l4_off =3D cksum_offload_l4_off(m, RTE_MBUF_F_TX_TCP_CKSUM);
> +       cksum_offload_corrupt(m, RTE_MBUF_F_TX_TCP_CKSUM);
> +       if (rte_net_ip_udptcp_cksum_mbuf(m) !=3D m ||
> +           rte_ipv4_cksum(rte_pktmbuf_mtod_offset(m, void *, m->l2_len))=
 !=3D 0 ||
> +           *rte_pktmbuf_mtod_offset(m, uint16_t *, l4_off) !=3D 0xdead)
> +               GOTO_FAIL("IP-only offload touched the L4 checksum or mis=
sed the IP one");
> +       rte_pktmbuf_free(m);
> +
> +       /* SCTP checksum offload is not supported */
> +       m =3D cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_SCTP_CKSUM=
, true);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       if (rte_net_ip_udptcp_cksum_mbuf(m) !=3D NULL)
> +               GOTO_FAIL("Expected NULL for SCTP checksum offload");
> +       rte_pktmbuf_free(m);
> +
> +       /* Headers shorter than L2 + L3 */
> +       m =3D cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_TCP_CKSUM,=
 true);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       rte_pktmbuf_trim(m, len - (m->l2_len + m->l3_len - 1));
> +       if (rte_net_ip_udptcp_cksum_mbuf(m) !=3D NULL)
> +               GOTO_FAIL("Expected NULL for truncated headers");
> +       rte_pktmbuf_free(m);
> +
> +       /* Shared (indirect) mbuf: headers are copied, the original is un=
touched */
> +       m =3D cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_TCP_CKSUM,=
 true);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       cksum_offload_corrupt(m, RTE_MBUF_F_TX_TCP_CKSUM);
> +       clone =3D rte_pktmbuf_clone(m, pool);
> +       if (clone =3D=3D NULL)
> +               GOTO_FAIL("Cannot clone mbuf");
> +       clone->l2_len =3D m->l2_len;
> +       clone->l3_len =3D m->l3_len;
> +       clone->ol_flags |=3D m->ol_flags;
> +       r =3D rte_net_ip_udptcp_cksum_mbuf(clone);
> +       if (r =3D=3D NULL || r =3D=3D clone || cksum_offload_equal(r, pkt=
, len) !=3D 0)
> +               GOTO_FAIL("Shared mbuf: checksums not restored in a new h=
eader segment");
> +       rte_pktmbuf_free(r);
> +       clone =3D NULL;
> +       if (cksum_offload_equal(m, pkt, len) =3D=3D 0)
> +               GOTO_FAIL("Shared mbuf: original data was modified");
> +       rte_pktmbuf_free(m);
> +
> +       /* L4 header split across segments: linearized, then updated */
> +       m =3D cksum_offload_mbuf(pool, pkt, len, RTE_MBUF_F_TX_TCP_CKSUM,=
 true);
> +       if (m =3D=3D NULL)
> +               GOTO_FAIL("Cannot build mbuf");
> +       cksum_offload_corrupt(m, RTE_MBUF_F_TX_TCP_CKSUM);
> +       seg2 =3D rte_pktmbuf_alloc(pool);
> +       if (seg2 =3D=3D NULL)
> +               GOTO_FAIL("Cannot allocate mbuf");
> +       data =3D rte_pktmbuf_append(seg2, len - (m->l2_len + m->l3_len + =
4));
> +       memcpy(data, rte_pktmbuf_mtod_offset(m, char *, m->l2_len + m->l3=
_len + 4),
> +              rte_pktmbuf_data_len(seg2));
> +       rte_pktmbuf_trim(m, rte_pktmbuf_data_len(seg2));
> +       if (rte_pktmbuf_chain(m, seg2) !=3D 0) {
> +               rte_pktmbuf_free(seg2);
> +               GOTO_FAIL("Cannot chain mbuf");
> +       }
> +       r =3D rte_net_ip_udptcp_cksum_mbuf(m);
> +       if (r !=3D m || !rte_pktmbuf_is_contiguous(r) || cksum_offload_eq=
ual(r, pkt, len) !=3D 0)
> +               GOTO_FAIL("Split headers: not linearized or checksums not=
 restored");
> +       rte_pktmbuf_free(m);
> +
> +       return 0;
> +fail:
> +       rte_pktmbuf_free(clone);
> +       rte_pktmbuf_free(m);
> +       return -1;
> +}
> +
>  static int
>  test_cksum(void)
>  {
> @@ -364,6 +572,29 @@ test_cksum(void)
>                           sizeof(test_cksum_ipv4_tcp_multi_segs_len)) < 0=
)
>                 GOTO_FAIL("checksum error on mbuf chain check");
>
> +       if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv4_tcp,
> +                              sizeof(test_cksum_ipv4_tcp), RTE_MBUF_F_TX=
_TCP_CKSUM) < 0)
> +               GOTO_FAIL("checksum offload error on ipv4_tcp");
> +
> +       if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv6_tcp,
> +                              sizeof(test_cksum_ipv6_tcp), RTE_MBUF_F_TX=
_TCP_CKSUM) < 0)
> +               GOTO_FAIL("checksum offload error on ipv6_tcp");
> +
> +       if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv4_udp,
> +                              sizeof(test_cksum_ipv4_udp), RTE_MBUF_F_TX=
_UDP_CKSUM) < 0)
> +               GOTO_FAIL("checksum offload error on ipv4_udp");
> +
> +       if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv6_udp,
> +                              sizeof(test_cksum_ipv6_udp), RTE_MBUF_F_TX=
_UDP_CKSUM) < 0)
> +               GOTO_FAIL("checksum offload error on ipv6_udp");
> +
> +       if (test_cksum_offload(pktmbuf_pool, test_cksum_ipv4_opts_udp,
> +                              sizeof(test_cksum_ipv4_opts_udp), RTE_MBUF=
_F_TX_UDP_CKSUM) < 0)
> +               GOTO_FAIL("checksum offload error on ipv4_opts_udp");
> +
> +       if (test_cksum_offload_cases(pktmbuf_pool) < 0)
> +               GOTO_FAIL("checksum offload edge cases");
> +
>         rte_mempool_free(pktmbuf_pool);
>
>         return 0;
> diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.=
c
> index 59a5353cba..7193d7505f 100644
> --- a/app/test/test_pmd_af_packet.c
> +++ b/app/test/test_pmd_af_packet.c
> @@ -23,10 +23,13 @@
>  #include <rte_cycles.h>
>  #include <rte_ethdev.h>
>  #include <rte_ether.h>
> +#include <rte_ip.h>
>  #include <rte_lcore.h>
>  #include <rte_mbuf.h>
>  #include <rte_mempool.h>
>  #include <rte_stdatomic.h>
> +#include <rte_tcp.h>
> +#include <rte_udp.h>
>
>  #include "test.h"
>
> @@ -92,6 +95,10 @@ struct tag_count {
>  /* TX ring size for the txpollnotrdy test */
>  #define TXPOLL_FRAMECNT 16
>
> +/* Frames built by build_cksum_frame() */
> +#define CKSUM_DST_PORT 0x5678
> +#define CKSUM_PAYLOAD_LEN 32
> +
>  static struct rte_mempool *mp;
>  static uint16_t port_id =3D RTE_MAX_ETHPORTS;
>  static int tap_fd =3D -1;
> @@ -2023,6 +2030,164 @@ test_af_packet_txpollnotrdy_nonblocking(void)
>         return ret;
>  }
>
> +/*
> + * Test: Software TX checksum offload. Frames sent with zeroed IPv4 and
> + * bogus L4 checksums arrive on the TAP with valid checksums.
> + */
> +static struct rte_mbuf *
> +build_cksum_frame(uint8_t proto)
> +{
> +       const size_t l4_len =3D proto =3D=3D IPPROTO_UDP ? sizeof(struct =
rte_udp_hdr) :
> +                             sizeof(struct rte_tcp_hdr);
> +       const size_t len =3D sizeof(struct rte_ether_hdr) + sizeof(struct=
 rte_ipv4_hdr) +
> +                          l4_len + CKSUM_PAYLOAD_LEN;
> +       struct rte_ether_hdr *eth;
> +       struct rte_ipv4_hdr *ip;
> +       struct rte_mbuf *m;
> +       uint8_t *l4;
> +
> +       m =3D rte_pktmbuf_alloc(mp);
> +       if (m =3D=3D NULL)
> +               return NULL;
> +       eth =3D (struct rte_ether_hdr *)rte_pktmbuf_append(m, len);
> +       if (eth =3D=3D NULL) {
> +               rte_pktmbuf_free(m);
> +               return NULL;
> +       }
> +       memset(eth, 0xa5, len);
> +       memset(&eth->dst_addr, 0xFF, RTE_ETHER_ADDR_LEN);
> +       rte_ether_addr_copy(&DEV_MAC_TAG, &eth->src_addr);
> +       eth->ether_type =3D rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4);
> +
> +       ip =3D (struct rte_ipv4_hdr *)(eth + 1);
> +       memset(ip, 0, sizeof(*ip));
> +       ip->version_ihl =3D RTE_IPV4_VHL_DEF;
> +       ip->total_length =3D rte_cpu_to_be_16(len - sizeof(*eth));
> +       ip->time_to_live =3D 64;
> +       ip->next_proto_id =3D proto;
> +       ip->src_addr =3D rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 1));
> +       ip->dst_addr =3D rte_cpu_to_be_32(RTE_IPV4(10, 0, 0, 2));
> +
> +       l4 =3D (uint8_t *)(ip + 1);
> +       if (proto =3D=3D IPPROTO_UDP) {
> +               struct rte_udp_hdr *udp =3D (struct rte_udp_hdr *)l4;
> +
> +               udp->src_port =3D rte_cpu_to_be_16(0x1234);
> +               udp->dst_port =3D rte_cpu_to_be_16(CKSUM_DST_PORT);
> +               udp->dgram_len =3D rte_cpu_to_be_16(l4_len + CKSUM_PAYLOA=
D_LEN);
> +               udp->dgram_cksum =3D 0xdead;
> +               m->ol_flags =3D RTE_MBUF_F_TX_UDP_CKSUM;
> +       } else {
> +               struct rte_tcp_hdr *tcp =3D (struct rte_tcp_hdr *)l4;
> +
> +               memset(tcp, 0, sizeof(*tcp));
> +               tcp->src_port =3D rte_cpu_to_be_16(0x1234);
> +               tcp->dst_port =3D rte_cpu_to_be_16(CKSUM_DST_PORT);
> +               tcp->data_off =3D (sizeof(*tcp) / 4) << 4;
> +               tcp->tcp_flags =3D RTE_TCP_ACK_FLAG;
> +               tcp->cksum =3D 0xdead;
> +               m->ol_flags =3D RTE_MBUF_F_TX_TCP_CKSUM;
> +       }
> +       m->ol_flags |=3D RTE_MBUF_F_TX_IPV4 | RTE_MBUF_F_TX_IP_CKSUM;
> +       m->l2_len =3D sizeof(*eth);
> +       m->l3_len =3D sizeof(*ip);
> +       return m;
> +}
> +
> +/* Returns the IP protocol of a frame from build_cksum_frame() with vali=
d checksums */
> +static int
> +check_cksum_frame(const uint8_t *frame, size_t len)
> +{
> +       const struct rte_ether_hdr *eth =3D (const struct rte_ether_hdr *=
)frame;
> +       const struct rte_ipv4_hdr *ip =3D (const struct rte_ipv4_hdr *)(e=
th + 1);
> +       const struct rte_udp_hdr *l4 =3D (const struct rte_udp_hdr *)(ip =
+ 1);
> +
> +       if (len < sizeof(*eth) + sizeof(*ip) + sizeof(*l4) ||
> +           eth->ether_type !=3D rte_cpu_to_be_16(RTE_ETHER_TYPE_IPV4) ||
> +           !rte_is_same_ether_addr(&eth->src_addr, &DEV_MAC_TAG) ||
> +           l4->dst_port !=3D rte_cpu_to_be_16(CKSUM_DST_PORT))
> +               return -1;
> +       if (rte_ipv4_cksum(ip) !=3D 0) {
> +               printf("Bad IPv4 header checksum\n");
> +               return -2;
> +       }
> +       if (rte_ipv4_udptcp_cksum_verify(ip, l4) !=3D 0) {
> +               printf("Bad L4 checksum (proto %u)\n", ip->next_proto_id)=
;
> +               return -2;
> +       }
> +       return ip->next_proto_id;
> +}
> +
> +static int
> +test_af_packet_tx_cksum(void)
> +{
> +       const uint64_t offloads =3D RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
> +               RTE_ETH_TX_OFFLOAD_UDP_CKSUM | RTE_ETH_TX_OFFLOAD_TCP_CKS=
UM;
> +       const char *name =3D "net_af_packet_cksum";
> +       struct rte_eth_dev_info dev_info;
> +       struct rte_mbuf *m[2];
> +       uint8_t buf[RTE_MBUF_DEFAULT_BUF_SIZE];
> +       bool got_udp =3D false, got_tcp =3D false;
> +       uint64_t elapsed;
> +       uint16_t pid;
> +       ssize_t len;
> +       int flags, ret, proto;
> +
> +       if (!tap_created) {
> +               printf("SKIPPED: TAP interface not available (need root)\=
n");
> +               return TEST_SKIPPED;
> +       }
> +
> +       ret =3D create_test_port(name, "iface=3D" TAP_DEV_NAME, offloads,=
 &pid);
> +       TEST_ASSERT(ret =3D=3D 0, "Failed to create port");
> +
> +       flags =3D fcntl(tap_fd, F_GETFL, 0);
> +       fcntl(tap_fd, F_SETFL, flags | O_NONBLOCK);
> +       tap_drain();
> +
> +       ret =3D TEST_FAILED;
> +       if (rte_eth_dev_info_get(pid, &dev_info) !=3D 0 ||
> +           (dev_info.tx_offload_capa & offloads) !=3D offloads) {
> +               printf("Checksum offloads not advertised\n");
> +               goto out;
> +       }
> +
> +       m[0] =3D build_cksum_frame(IPPROTO_UDP);
> +       m[1] =3D build_cksum_frame(IPPROTO_TCP);
> +       if (m[0] =3D=3D NULL || m[1] =3D=3D NULL) {
> +               rte_pktmbuf_free(m[0]);
> +               rte_pktmbuf_free(m[1]);
> +               goto out;
> +       }
> +       if (do_tx_burst(pid, 0, m, 2) !=3D 2) {
> +               printf("TX burst was short\n");
> +               goto out;
> +       }
> +
> +       for (elapsed =3D 0; !(got_udp && got_tcp) && elapsed < TAP_READ_T=
IMEOUT_US;) {
> +               len =3D read(tap_fd, buf, sizeof(buf));
> +               if (len <=3D 0) {
> +                       rte_delay_us_block(STATS_POLL_INTERVAL_US);
> +                       elapsed +=3D STATS_POLL_INTERVAL_US;
> +                       continue;
> +               }
> +               proto =3D check_cksum_frame(buf, len);
> +               if (proto =3D=3D -2)
> +                       goto out;
> +               got_udp |=3D proto =3D=3D IPPROTO_UDP;
> +               got_tcp |=3D proto =3D=3D IPPROTO_TCP;
> +       }
> +       if (!got_udp || !got_tcp) {
> +               printf("Missing frames: udp=3D%d tcp=3D%d\n", got_udp, go=
t_tcp);
> +               goto out;
> +       }
> +       ret =3D TEST_SUCCESS;
> +out:
> +       fcntl(tap_fd, F_SETFL, flags);
> +       destroy_test_port(name, pid);
> +       return ret;
> +}
> +
>  static struct unit_test_suite af_packet_test_suite =3D {
>         .suite_name =3D "AF_PACKET PMD Unit Test Suite",
>         .setup =3D test_af_packet_setup,
> @@ -2052,6 +2217,7 @@ static struct unit_test_suite af_packet_test_suite =
=3D {
>                 TEST_CASE(test_af_packet_tx_mbuf_accounting),
>                 TEST_CASE(test_af_packet_invalid_txpollnotrdy),
>                 TEST_CASE(test_af_packet_txpollnotrdy_nonblocking),
> +               TEST_CASE(test_af_packet_tx_cksum),
>                 TEST_CASE(test_af_packet_qdisc_bypass),
>                 TEST_CASE(test_af_packet_multi_queue),
>                 TEST_CASE(test_af_packet_fanout_modes),
> diff --git a/doc/guides/nics/features/af_packet.ini b/doc/guides/nics/fea=
tures/af_packet.ini
> index b1cbc54aca..275a120f0f 100644
> --- a/doc/guides/nics/features/af_packet.ini
> +++ b/doc/guides/nics/features/af_packet.ini
> @@ -6,4 +6,6 @@
>  [Features]
>  Promiscuous mode     =3D Y
>  MTU update           =3D Y
> +L3 checksum offload  =3D Y
> +L4 checksum offload  =3D Y
>  Stats per queue      =3D Y
> diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_note=
s/release_27_03.rst
> index 01940f9ac6..c2b25c1387 100644
> --- a/doc/guides/rel_notes/release_27_03.rst
> +++ b/doc/guides/rel_notes/release_27_03.rst
> @@ -58,6 +58,8 @@ New Features
>  * **Updated af_packet net driver.**
>
>    * Added ``txpollnotrdy`` devarg to avoid ``poll()`` blocking calls.
> +  * Added software checksum offload support for ``IPV4_CKSUM``, ``UDP_CK=
SUM``
> +    and ``TCP_CKSUM``.
>
>
>  Removed Items
> diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_p=
acket/rte_eth_af_packet.c
> index 5ed0bd73ba..f21be21009 100644
> --- a/drivers/net/af_packet/rte_eth_af_packet.c
> +++ b/drivers/net/af_packet/rte_eth_af_packet.c
> @@ -10,6 +10,8 @@
>  #include <rte_string_fns.h>
>  #include <rte_mbuf.h>
>  #include <rte_atomic.h>
> +#include <rte_ip.h>
> +#include <rte_net.h>
>  #include <rte_bitops.h>
>  #include <ethdev_driver.h>
>  #include <ethdev_vdev.h>
> @@ -114,6 +116,7 @@ struct pmd_internals {
>         struct pkt_tx_queue *tx_queue;
>         uint8_t vlan_strip;
>         uint8_t timestamp_offloading;
> +       bool tx_sw_cksum;
>  };
>
>  static const char *valid_arguments[] =3D {
> @@ -351,6 +354,7 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **bufs,=
 uint16_t nb_pkts)
>  {
>         struct tpacket2_hdr *ppd;
>         struct rte_mbuf *mbuf;
> +       struct rte_mbuf *seg;
>         uint8_t *pbuf;
>         unsigned int framecount, framenum;
>         struct pollfd pfd;
> @@ -402,23 +406,32 @@ eth_af_packet_tx(void *queue, struct rte_mbuf **buf=
s, uint16_t nb_pkts)
>
>                 pbuf =3D (uint8_t *)ppd + ETH_AF_PACKET_FRAME_OVERHEAD;
>
> -               ppd->tp_len =3D mbuf->pkt_len;
> -               ppd->tp_snaplen =3D mbuf->pkt_len;
> +               if (pkt_q->sw_cksum) {
> +                       seg =3D rte_net_ip_udptcp_cksum_mbuf(mbuf);
> +                       if (!seg)
> +                               continue;
>
> -               struct rte_mbuf *tmp_mbuf =3D mbuf;
> +                       mbuf =3D seg;
> +                       bufs[i] =3D seg;
> +               }
> +
> +               ppd->tp_len =3D rte_pktmbuf_pkt_len(mbuf);
> +               ppd->tp_snaplen =3D rte_pktmbuf_pkt_len(mbuf);
> +
> +               seg =3D mbuf;
>                 do {
> -                       uint16_t data_len =3D rte_pktmbuf_data_len(tmp_mb=
uf);
> -                       memcpy(pbuf, rte_pktmbuf_mtod(tmp_mbuf, void*), d=
ata_len);
> +                       uint16_t data_len =3D rte_pktmbuf_data_len(seg);
> +                       memcpy(pbuf, rte_pktmbuf_mtod(seg, void*), data_l=
en);
>                         pbuf +=3D data_len;
> -                       tmp_mbuf =3D tmp_mbuf->next;
> -               } while (tmp_mbuf);
> +                       seg =3D seg->next;
> +               } while (seg);
>
>                 /* release incoming frame and advance ring buffer */
>                 tpacket_write_status(&ppd->tp_status, TP_STATUS_SEND_REQU=
EST);
>                 if (++framenum >=3D framecount)
>                         framenum =3D 0;
>                 num_tx++;
> -               num_tx_bytes +=3D mbuf->pkt_len;
> +               num_tx_bytes +=3D rte_pktmbuf_pkt_len(mbuf);
>         }
>
>         rte_pktmbuf_free_bulk(&bufs[0], i);
> @@ -490,10 +503,13 @@ eth_dev_configure(struct rte_eth_dev *dev)
>  {
>         struct rte_eth_conf *dev_conf =3D &dev->data->dev_conf;
>         const struct rte_eth_rxmode *rxmode =3D &dev_conf->rxmode;
> +       const struct rte_eth_txmode *txmode =3D &dev_conf->txmode;
>         struct pmd_internals *internals =3D dev->data->dev_private;
>
>         internals->vlan_strip =3D !!(rxmode->offloads & RTE_ETH_RX_OFFLOA=
D_VLAN_STRIP);
>         internals->timestamp_offloading =3D !!(rxmode->offloads & RTE_ETH=
_RX_OFFLOAD_TIMESTAMP);
> +       internals->tx_sw_cksum =3D !!(txmode->offloads & (RTE_ETH_TX_OFFL=
OAD_IPV4_CKSUM |
> +                       RTE_ETH_TX_OFFLOAD_UDP_CKSUM | RTE_ETH_TX_OFFLOAD=
_TCP_CKSUM));
>         return 0;
>  }
>
> @@ -512,7 +528,10 @@ eth_dev_info(struct rte_eth_dev *dev, struct rte_eth=
_dev_info *dev_info)
>         dev_info->max_tx_queues =3D (uint16_t)internals->nb_queues;
>         dev_info->min_rx_bufsize =3D 0;
>         dev_info->tx_offload_capa =3D RTE_ETH_TX_OFFLOAD_MULTI_SEGS |
> -               RTE_ETH_TX_OFFLOAD_VLAN_INSERT;
> +               RTE_ETH_TX_OFFLOAD_VLAN_INSERT |
> +               RTE_ETH_TX_OFFLOAD_IPV4_CKSUM |
> +               RTE_ETH_TX_OFFLOAD_UDP_CKSUM |
> +               RTE_ETH_TX_OFFLOAD_TCP_CKSUM;
>         dev_info->rx_offload_capa =3D RTE_ETH_RX_OFFLOAD_VLAN_STRIP |
>                 RTE_ETH_RX_OFFLOAD_TIMESTAMP |
>                 RTE_ETH_RX_OFFLOAD_SCATTER;
> @@ -720,6 +739,7 @@ eth_tx_queue_setup(struct rte_eth_dev *dev,
>  {
>
>         struct pmd_internals *internals =3D dev->data->dev_private;
> +       internals->tx_queue[tx_queue_id].sw_cksum =3D internals->tx_sw_ck=
sum;
>
>         dev->data->tx_queues[tx_queue_id] =3D &internals->tx_queue[tx_que=
ue_id];
>         return 0;
> diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.=
c
> index 0476a327a1..047e0dc1e4 100644
> --- a/drivers/net/tap/rte_eth_tap.c
> +++ b/drivers/net/tap/rte_eth_tap.c
> @@ -591,7 +591,6 @@ tap_write_mbufs(struct tx_queue *txq, uint16_t num_mb=
ufs,
>                 struct rte_mbuf *mbuf =3D pmbufs[i];
>                 struct tun_pi pi =3D { .flags =3D 0, .proto =3D 0x00 };
>                 struct rte_mbuf *seg =3D mbuf;
> -               uint64_t l4_ol_flags;
>                 int proto;
>                 int n;
>                 int j;
> @@ -622,74 +621,15 @@ tap_write_mbufs(struct tx_queue *txq, uint16_t num_=
mbufs,
>                 iovecs[k].iov_len =3D sizeof(pi);
>                 k++;
>
> -               l4_ol_flags =3D mbuf->ol_flags & RTE_MBUF_F_TX_L4_MASK;
> -               if (txq->csum && (mbuf->ol_flags & RTE_MBUF_F_TX_IP_CKSUM=
 ||
> -                               l4_ol_flags =3D=3D RTE_MBUF_F_TX_UDP_CKSU=
M ||
> -                               l4_ol_flags =3D=3D RTE_MBUF_F_TX_TCP_CKSU=
M)) {
> -                       unsigned int hdrlens =3D mbuf->l2_len + mbuf->l3_=
len;
> -                       uint16_t *l4_cksum;
> -                       void *l3_hdr;
> -
> -                       if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_UDP_CKSUM)
> -                               hdrlens +=3D sizeof(struct rte_udp_hdr);
> -                       else if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_TCP_CKS=
UM)
> -                               hdrlens +=3D sizeof(struct rte_tcp_hdr);
> -                       else if (l4_ol_flags !=3D RTE_MBUF_F_TX_L4_NO_CKS=
UM)
> +               if (txq->csum) {
> +                       seg =3D rte_net_ip_udptcp_cksum_mbuf(mbuf);
> +                       if (!seg)
>                                 return -1;
>
> -                       /* Support only packets with at least layer 4
> -                        * header included in the first segment
> -                        */
> -                       if (rte_pktmbuf_data_len(mbuf) < hdrlens)
> -                               return -1;
> -
> -                       /* To change checksums (considering that a mbuf c=
an be
> -                        * indirect, for example), copy l2, l3 and l4 hea=
ders
> -                        * in a new segment and chain it to existing data
> -                        */
> -                       seg =3D rte_pktmbuf_copy(mbuf, mbuf->pool, 0, hdr=
lens);
> -                       if (seg =3D=3D NULL)
> -                               return -1;
> -                       rte_pktmbuf_adj(mbuf, hdrlens);
> -                       rte_pktmbuf_chain(seg, mbuf);
> -                       pmbufs[i] =3D mbuf =3D seg;
> -
> -                       l3_hdr =3D rte_pktmbuf_mtod_offset(mbuf, void *, =
mbuf->l2_len);
> -                       if (mbuf->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
> -                               struct rte_ipv4_hdr *iph =3D l3_hdr;
> -
> -                               iph->hdr_checksum =3D 0;
> -                               iph->hdr_checksum =3D rte_ipv4_cksum(iph)=
;
> -                       }
> -
> -                       if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_L4_NO_CKSUM)
> -                               goto skip_l4_cksum;
> -
> -                       if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_UDP_CKSUM) {
> -                               struct rte_udp_hdr *udp_hdr;
> -
> -                               udp_hdr =3D rte_pktmbuf_mtod_offset(mbuf,=
 struct rte_udp_hdr *,
> -                                       mbuf->l2_len + mbuf->l3_len);
> -                               l4_cksum =3D &udp_hdr->dgram_cksum;
> -                       } else {
> -                               struct rte_tcp_hdr *tcp_hdr;
> -
> -                               tcp_hdr =3D rte_pktmbuf_mtod_offset(mbuf,=
 struct rte_tcp_hdr *,
> -                                       mbuf->l2_len + mbuf->l3_len);
> -                               l4_cksum =3D &tcp_hdr->cksum;
> -                       }
> -
> -                       *l4_cksum =3D 0;
> -                       if (mbuf->ol_flags & RTE_MBUF_F_TX_IPV4) {
> -                               *l4_cksum =3D rte_ipv4_udptcp_cksum_mbuf(=
mbuf, l3_hdr,
> -                                       mbuf->l2_len + mbuf->l3_len);
> -                       } else {
> -                               *l4_cksum =3D rte_ipv6_udptcp_cksum_mbuf(=
mbuf, l3_hdr,
> -                                       mbuf->l2_len + mbuf->l3_len);
> -                       }
> +                       mbuf =3D seg;
> +                       pmbufs[i] =3D seg;
>                 }
>
> -skip_l4_cksum:
>                 /* tun_pi header + packet segments must fit in iovecs */
>                 if (unlikely(mbuf->nb_segs > TAP_MAX_TX_SEGS))
>                         return -1;
> diff --git a/lib/net/rte_net.c b/lib/net/rte_net.c
> index 343eb88835..92c853a25b 100644
> --- a/lib/net/rte_net.c
> +++ b/lib/net/rte_net.c
> @@ -2,6 +2,7 @@
>   * Copyright 2016 6WIND S.A.
>   */
>
> +#include <stddef.h>
>  #include <stdint.h>
>
>  #include <eal_export.h>
> @@ -632,3 +633,72 @@ uint32_t rte_net_get_ptype(const struct rte_mbuf *m,
>
>         return pkt_type;
>  }
> +
> +RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_net_ip_udptcp_cksum_mbuf, 27.03)
> +struct rte_mbuf *
> +rte_net_ip_udptcp_cksum_mbuf(struct rte_mbuf *mbuf)
> +{
> +       const uint64_t l4_ol_flags =3D mbuf->ol_flags & RTE_MBUF_F_TX_L4_=
MASK;
> +       const uint32_t l4_offset =3D mbuf->l2_len + mbuf->l3_len;
> +       uint32_t hdrlens =3D l4_offset;
> +       unaligned_uint16_t *l4_cksum =3D NULL;
> +       void *l3_hdr;
> +
> +       /* Quick check - nothing to do if no checksum offloads requested =
*/
> +       if (!(mbuf->ol_flags & (RTE_MBUF_F_TX_IP_CKSUM | RTE_MBUF_F_TX_L4=
_MASK)))
> +               return mbuf;
> +
> +       /* Determine total header length needed */
> +       if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_UDP_CKSUM)
> +               hdrlens +=3D sizeof(struct rte_udp_hdr);
> +       else if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_TCP_CKSUM)
> +               hdrlens +=3D sizeof(struct rte_tcp_hdr);
> +       else if (l4_ol_flags !=3D RTE_MBUF_F_TX_L4_NO_CKSUM)
> +               return NULL; /* Unsupported L4 checksum type */
> +
> +       /* Validate we at least have L2+L3 headers */
> +       if (unlikely(rte_pktmbuf_data_len(mbuf) < l4_offset))
> +               return NULL;
> +
> +       if (!RTE_MBUF_DIRECT(mbuf) || rte_mbuf_refcnt_read(mbuf) > 1) {
> +               /* Indirect or shared - must copy, cannot modify in-place=
 */
> +               struct rte_mbuf *seg =3D rte_pktmbuf_copy(mbuf, mbuf->poo=
l, 0, hdrlens);
> +               if (!seg)
> +                       return NULL;
> +
> +               rte_pktmbuf_adj(mbuf, hdrlens);
> +               rte_pktmbuf_chain(seg, mbuf);
> +               mbuf =3D seg;
> +       } else if (rte_pktmbuf_data_len(mbuf) < hdrlens &&
> +               (rte_pktmbuf_linearize(mbuf) < 0 || rte_pktmbuf_data_len(=
mbuf) < hdrlens)) {
> +               /* failed: direct, non-shared, but segmented headers line=
arize in-place */
> +               return NULL;
> +       }
> +       /* else: Direct, non-shared, contiguous - can modify in-place, no=
thing to do */
> +
> +       l3_hdr =3D rte_pktmbuf_mtod_offset(mbuf, void *, mbuf->l2_len);
> +
> +       /* IPv4 header checksum */
> +       if (mbuf->ol_flags & RTE_MBUF_F_TX_IP_CKSUM) {
> +               struct rte_ipv4_hdr *iph =3D (struct rte_ipv4_hdr *)l3_hd=
r;
> +               iph->hdr_checksum =3D 0;
> +               iph->hdr_checksum =3D rte_ipv4_cksum(iph);
> +       }
> +
> +       /* L4 checksum */
> +       if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_UDP_CKSUM)
> +               l4_cksum =3D rte_pktmbuf_mtod_offset(mbuf, unaligned_uint=
16_t *,
> +                               l4_offset + offsetof(struct rte_udp_hdr, =
dgram_cksum));
> +       else if (l4_ol_flags =3D=3D RTE_MBUF_F_TX_TCP_CKSUM)
> +               l4_cksum =3D rte_pktmbuf_mtod_offset(mbuf, unaligned_uint=
16_t *,
> +                               l4_offset + offsetof(struct rte_tcp_hdr, =
cksum));
> +
> +       if (l4_cksum) {
> +               *l4_cksum =3D 0;
> +               *l4_cksum =3D (mbuf->ol_flags & RTE_MBUF_F_TX_IPV4) ?
> +                               rte_ipv4_udptcp_cksum_mbuf(mbuf, l3_hdr, =
l4_offset) :
> +                               rte_ipv6_udptcp_cksum_mbuf(mbuf, l3_hdr, =
l4_offset);
> +       }
> +
> +       return mbuf;
> +}
> diff --git a/lib/net/rte_net.h b/lib/net/rte_net.h
> index 65d724b84b..82fa277919 100644
> --- a/lib/net/rte_net.h
> +++ b/lib/net/rte_net.h
> @@ -246,6 +246,31 @@ rte_net_intel_cksum_prepare(struct rte_mbuf *m)
>         return rte_net_intel_cksum_flags_prepare(m, m->ol_flags);
>  }
>
> +/**
> + * @warning
> + * @b EXPERIMENTAL: this API may change, or be removed, without prior no=
tice
> + *
> + * Compute IP and L4 checksums in software for mbufs with
> + * RTE_MBUF_F_TX_IP_CKSUM, RTE_MBUF_F_TX_UDP_CKSUM, or
> + * RTE_MBUF_F_TX_TCP_CKSUM offload flags set.
> + *
> + * On success, this function takes ownership of the input mbuf. The mbuf=
 may be
> + * modified in-place (for direct, non-shared mbufs) or a new mbuf chain =
may be
> + * created (for indirect/shared mbufs) with the original becoming part o=
f the chain.
> + *
> + * @param mbuf
> + *   The packet mbuf to checksum.
> + * @return
> + *   - On success: pointer to mbuf with checksums computed (may be same =
as input
> + *     or a new mbuf chain). Caller must free only this returned pointer=
; the input
> + *     mbuf pointer should not be freed separately as it may be part of =
the returned
> + *     chain or may be the same as the returned pointer.
> + *   - On error: NULL. Original mbuf remains valid and owned by caller.
> + */
> +__rte_experimental
> +struct rte_mbuf *
> +rte_net_ip_udptcp_cksum_mbuf(struct rte_mbuf *mbuf);
> +
>  #ifdef __cplusplus
>  }
>  #endif
> --
> 2.54.0 (Apple Git-157)
>
