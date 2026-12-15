Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23143606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 01:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YxacVu2r
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7EEC5400FE;
	Tue, 15 Dec 2026 02:10:37 +0100 (CET)
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com
 [209.85.219.54])
 by mails.dpdk.org (Postfix) with ESMTPS id EFA78400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:10:35 +0100 (CET)
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-92106d5371dso1361506d6.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:10:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297035; cv=none;
 d=google.com; s=arc-20260327;
 b=dRxLLqOFLPE7ej1+a8fbgLmHpNgaMN+lQQl4c5XcENXO1by+HbmNT69z9XwlcEebSF
 /33fwLcCZo0vEv5iGdTDhUdJfQZmpGtiL2YltEOTO933hL6mVNZnflX/e0v0sfc+Dble
 neWxZApSbtAlryXmDZdifwQhAeKtmBXPrRaClhIgcLQAh+JxNCU6gZyZbZGc8lPlQbMf
 BJtU5OIp7t6kM4Xo1HjbmANYEQN+ztWvaM6sOMUJ+qKnYbVs2cK5AAR7cymG+djrdxcL
 VgdkR+jirZ+KMWGQWmYVf92qCFtZkupbXpaX3UcALEA1IF7OmDR16WhS0xB+BJxmAM7J
 Nz0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CiqKtE8RNOBK9/ESJbzP7l8wt+tridpD7GmEbzSZjuQ=;
 fh=dn/6kUFXH01gaBgQdcF0CzzNoSosoeq3JabhA3KY99k=;
 b=TMZ0t0N1jmRnXBJsFCw+xPwKnDkgcJlqqvXqolD9XUh3FxKE5askgsY5TayakqAiWn
 he1J7qgS2aV8REcScI9MH736YKbSmjSGXTDpRMJcsconFjgsUfpmpd5Kp274CIky4c+D
 LQLxz5DQCux7f2LRyUWJOl95kymClR9sjKt7CemJiKRM2BFg43YXmG7SQmCwu/QVz9I4
 Q38GFh0l0AQvk/nS3j9CdoikhhylCJ9voryQqZZ+9ScDKlgEnvllZem3H2knfb1ahYSY
 BErM6U6EHw42MRqgGRtyTwJ+xIzTaWQFsMfZfq01XIlqQeIg4ubQAl/IuNo+/zlROi3+
 BtOA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797297035; x=1797901835; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CiqKtE8RNOBK9/ESJbzP7l8wt+tridpD7GmEbzSZjuQ=;
 b=YxacVu2rYJQRu3cDy/tOzSo5HulDfCTpLcv3I2cGi+kNfoIa3MDBGcIwI1frm8sgfl
 T/wrB3+qhLGCErK+Vxs57d+YFyMOs9TIIZ1OekUxlVDRSYho9AAMwgDaoys+T/qtwQ+t
 QxL6LxOACjYZ3PcRtTjrIVruHoKYmZgtl1Wbqj20b+4JrwjxY59tr90jE3v1gGlDzlfx
 24qKx55TqVzmDLTLhJzR/hbXG89K43xesLy8Dwuz5hP9DDl5UKcAarks9JlZxGHP5KIW
 eT3lNtU72RXHOCk9qcJIwl9cSN9l4KXtyEM29h6aohf6Eo5aHeFOU/d5z/hUZCu54Q25
 SUmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797297035; x=1797901835;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CiqKtE8RNOBK9/ESJbzP7l8wt+tridpD7GmEbzSZjuQ=;
 b=EvJppB94CgWs9Xjn4fyRW6o+pELp0lSZxYwJ/NQDKWWvF7WOyIkYI5UfUtJavwtBaf
 NxqJs9BlUv5Qymdt2iC5iLgutFtYPQiZDe/BGJQ6C/dioCf3gAimf3YY7tP38K32eby2
 HC+Y4O+6KAJhqPhlz31MTziS+L+82vtZ/mFRSr+qTvoRuNJKOJ6rkug4fSEz29OeCL6n
 rccssLpyruZXfQnds1G87oBDKDwE4kme4jNUVtfodNcAi9h0be02SCUzM0AWY+ZmCfpi
 HbzHMouu4WUjgOLx11GxBlc3oxmxPoQxPQ0uE4DNvGcFQ78UfnqaQofgKh+cRVBdKA2d
 U0qA==
X-Forwarded-Encrypted: i=1;
 AL+hErFzGaz0VeaOrIdvJkLu7vHO0QVQvhli1Dz4juks9VqVRSj//m7dqB5QCsVNgHuogFHLS34=@dpdk.org
X-Gm-Message-State: AB4q+uEbfttgfhmwrwd0lraHE8Umd/QZ5fOXYUiYlz2zWK52Kz9jlO51
 QwywwgAqqRP9JColYW7krW3iZkuWjaHktEr+5koDGEtRP5b/HiB/2iHFQIialqNAWtzxRPmolia
 gCJljHiE3Oo4vt3fEvzlQYyFDywJfB74eimKBFrtK
X-Gm-Gg: AZFdTZf/P039lg9x9iDi6aUZx6Kj51wgtEsW/sgn0dnIonnwWKAH14d0lExinnyJjtu
 YhMg/mh6pb0FpZR3xToWdBz5kbU1Ww3K2zOb7dVwNi9sJUBVGKXMiFbDUSMajJvOzml/u7bQeWh
 UzErzAM/32yVamez6j8gVMuHC/S783kYGZ+VevVDSt7G4zA4dX0E0bgdmo22NrSATnx8QuoIGbp
 wbN2/w9U5QAxjCCjnhsLVZSA5nTdEoYeG38Pl5W4m89rnUnaWCDepEBKSNK4ahVsYbL7sDZwUK4
 6Hux/RQ4UjOv3+25auZhEbKKmkn3GfydPQqUttF9ORCVMXHARd0EZeCrgyprmPr3qZI51vUZeeV
 1ljHObrEDBII9QlKyT5LuyY+YGMiBnLp9IcRLIDxrUbEF9nybsDyDk2Ikh/4iGjshWjaIRwxzN/
 wy7cTk98IOr1AQ71cN3D0kiMu0109eDKC21ze3jjUn7dsq
X-Received: by 2002:a05:6214:761:b0:923:cdb0:d6c8 with SMTP id
 6a1803df08f44-9242313aa35mr14458686d6.33.1797297034280; Mon, 14 Dec 2026
 17:10:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
 <20261212100752.198f21b4@phoenix.local>
In-Reply-To: <20261212100752.198f21b4@phoenix.local>
From: "Jasper Tran O'Leary" <jtranoleary@google.com>
Date: Mon, 14 Dec 2026 17:10:23 -0800
X-Gm-Features: Aa3M54rAwQOvVQHOLz4YNbnxwPYigEw-kQX5Ll2pnXnfMWeU4BIEfT47286ErcU
Message-ID: <CAAESxLLQZoAUyFt+_dWWTqTc5KQ8EmzFN_hJRVVaBdvxYaOHmg@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] net/gve: stability fixes and DQO scattered Rx
 support
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Joshua Washington <joshwash@google.com>, dev@dpdk.org, blasko@google.com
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 10:07=E2=80=AFAM Stephen Hemminger
<stephen@networkplumber.org> wrote:

> [PATCH v2 07/12] net/gve: drop multi-seg Rx packets if scatter is off
>
> Warning: queue setup rejects DQO buffers against the device max MTU
>
>         rx_buf_len =3D gve_rx_buf_len_dqo(pool);
>         if (gve_rx_dqo_needs_scatter(hw->max_mtu, rx_buf_len)) {
>
> The end-of-packet check added in this same patch already drops any
> frame the device splits across buffers, which fixes the corrupt mbuf
> problem by itself. Rejecting setup on hw->max_mtu turns a working
> config into a hard failure: on a jumbo VPC (max_mtu 8896) the default
> 2 KB mempool can no longer set up a DQO queue, even with port MTU
> 1500. As a stable backport without 12/12 there is no way out other
> than 9 KB mbufs. GQI handles the same device behaviour by checking
> dev->data->mtu and dropping oversize chains; DQO should do the same:
>
>         if (gve_rx_dqo_needs_scatter(dev->data->mtu, rx_buf_len)) {
>
> and leave frames above the port MTU to the !is_eop drop path.

Good catch, especially for stable backports. Will switch this to
dev->data->mtu in v3 to match GQI.

> Warning: unrelated rx_tail fix not described in the commit message
>
>         +       rxq->rx_tail =3D rx_id;
>                 if (nb_rx > 0) {
>         -               rxq->rx_tail =3D rx_id;
>
> Before this, a burst that consumed only error completions flipped
> cur_gen_bit and cleared sw_ring[] slots but did not save rx_tail, so
> the next burst reprocessed the same descriptors with NULL rxm. That
> is a real bug fix; say so in the commit message.

Will describe this fix in the commit message in v3.

> [PATCH v2 12/12] net/gve: support scattered Rx for DQO
>
> Warning: mtu_set ignores the requested MTU on DQO
>
>         +       check_mtu =3D gve_is_gqi(priv) ? mtu : priv->max_mtu;
>
> Same issue as 07/12 at port start and rte_eth_dev_set_mtu(): with
> scatter off, lowering the MTU to a value that fits the buffers still
> fails because the check uses max_mtu. Use mtu for both formats:
>
>         needs_scatter =3D gve_is_gqi(priv) ?
>                 gve_rx_gqi_needs_scatter(mtu, rxq->rx_buf_len) :
>                 gve_rx_dqo_needs_scatter(mtu, rxq->rx_buf_len);
>
> and drop the "Max MTU" special case in the log message and the
> matching limitation text in gve.rst.

Will update gve_rx_check_scatter() to use mtu for both formats, remove
the "Max MTU" log special case, and update the limitations section in
gve.rst in v3.

> [PATCH v2 03/12] net/gve: fix integer underflow in GQI Rx path
>
> Info: the QPL copy is still unbounded above (pre-existing)
>
>         gve_rx_mbuf(rxq, rxe, frag_size, rx_id);
>
> frag_size comes from the descriptor and is copied from the QPL page
> into the mbuf with no check against rxq->rx_buf_len. The commit
> targets the same out-of-bounds copy; 12/12 adds this bound for DQO.
> Consider in the same check:
>
>         if (unlikely(frag_size > rxq->rx_buf_len)) {

Will add the frag_size > rxq->rx_buf_len check before subtracting
GVE_RX_PAD in v3.

> [PATCH v2 09/12] net/gve: properly handle RSS realloc failures
>
> Info: comment in gve_dev_configure() is now wrong
>
>         /* Reset RSS RETA in case number of queues changed, but don't fai=
l
>          * configure if the cache cannot be updated.
>          */
>
> configure now fails on -ENOMEM from gve_init_rss_config_from_priv()
> (and already failed on configure_rss errors). Update or drop it.

Will update the comment to clarify that RETA reset is only skipped if
refreshing the RSS cache from the device fails.

> Info: gve_configure_rss_adminq() repeats the NULL/size checks that
> gve_adminq_configure_rss() now does, and gve_update_priv_rss_config()
> checks for priv =3D=3D NULL on an internal helper. One check is enough.

Will remove the duplicate checks in v3.

> [PATCH v2 10/12] net/gve: reject unsupported flow attributes and item mas=
ks
>
> Info: the supported/partial mask block is copied into seven parsers.
> gve_flow_field_mask_is_full() already handles any field size, so the
> IPv4, port and SPI checks can use it too:
>
>         !gve_flow_field_mask_is_full(&mask->hdr.src_port,
>                                      sizeof(mask->hdr.src_port))
>
> and the rte_flow_error_set() calls can move into one helper that
> takes the item, its default mask and size.

Will move the mask validation and rte_flow_error_set() calls into a
shared helper in v3 (using scalar helpers for packed header fields to
avoid -Waddress-of-packed-member warnings, and
gve_flow_field_mask_is_full() for IPv6 addresses).
