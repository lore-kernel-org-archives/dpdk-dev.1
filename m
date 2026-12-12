Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD55606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JE8eWwiL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0320E402D5;
	Sat, 12 Dec 2026 19:07:58 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id CB83D40264
 for <dev@dpdk.org>; Sat, 12 Dec 2026 19:07:56 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so1059725b3a.3
 for <dev@dpdk.org>; Sat, 12 Dec 2026 10:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797098875;
 x=1797703675; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1Fb0JUctub6fbzrdhzpc4UiC8AsVp+aWzoTbCBBHgaQ=;
 b=JE8eWwiLZX0LQtmjzE6y/LCDADYl1ZFQ3/CKPVuH9MXu3tKhK9+caXs0JjLlpqr3I4
 qdN7mgXatRzHy8akNw3KuztH34iXHDyr6JqMWbRirPzI7ywUCNVepwxOEcw5Z29jHNCB
 8LvV82EbicS5C933lhOfXZoIFIj2vbcrSdYbqriMi//gJNr5OqKdXw5v2K35JFPT9f4r
 myN6GQHO2uCJFq9lIKtdliWZWxGoxT7WhJL3tm/Ud43C4ZAz5ogJ5GjiQAWKdmi6RgsF
 fB7IxdiOJPXgkLi5yA9RSBc3I2LAkLuZRUhnbQuwLEXcp891DSaOF73x+Rh51P3sEp/d
 hEvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098875; x=1797703675;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1Fb0JUctub6fbzrdhzpc4UiC8AsVp+aWzoTbCBBHgaQ=;
 b=A127+GWDdD7nYA5XEQIMk8hO+KUkEVlHwdGev5FyayUTRn26o3BMIJG/RZgPKWa7tu
 VanOkJovzwjKPMUabE2+aqlwc33l6aPtWfBNiO8VPoZK9J7eaxIabHcpZ08C9AhaGC84
 Ds2U3wvGauU9QTNnZ5tuq4rprKIl1GslujSnpWggd0sMfLL91J3Y0hm8LiQcIxQ4l7Lt
 32++SgDx1dbCLD/hFAffQC1ROdoUYss6UAuSWPh+UVgv6QE0Zn2LOd0OMSDZ8YNdBieS
 Q/CjJSft9UpdUYYBmmc1D0/iDBIFqPrUG7RlDyzdxq3PjUSvuGxuLJzF9h12h1OaY/MS
 SsTg==
X-Gm-Message-State: AB4q+uHPksR/50Bhv5WKKj0KMn4lYEwE7P4bM3s5denXjM8K8Nnr9jT2
 HusabYFWdJVacEwfbc2rdsEKpIkJnsMTk4H1F012Ng7P3+i6FoNnhsBoq8015+Lmmz0=
X-Gm-Gg: AZFdTZfbkTaqixZ1/cBgntIhWfqANK5sX+E50v+IKmhG8mSfs+pXyPbT7J4zCc78D2C
 wVryuzgnKeYxhTyPtJmLcRyiJjORg8njZozYkIMkg2ASCPMBQyLuk1pDzqAPrCeV/3QRZ6uGlGU
 0ar53qbl809EaHMCXatg93f7mIvKmCII0KXqKhabudRMzrf5Ryk6o5f1gwrfZ+xKImIGg0j/7Zn
 vD+S5h0mHKGyp1ryK5zUktfMcjUkviw+01coo2bskiTHa09YJ7Ru0IA32hW5n5gD68g+VathSTe
 JmBVBSb8rcwasPgP5/fJ60clyMgElxkvx1JkVYY9grl7YmO+7qZNVd4yqECJzu2iU778Ukw2DNW
 nQm41bo2EZHj4t83OKcqYOE6umAYySM7+6HpwbwJ7kzLyUL8IhvnOfMaqunpBfBvxoTvGPuVJLc
 n194AEx67oMlxAFUDpELaC8BOXXDujMmmsNELtpTU/nYqovy005bwPVArom7zMG/Gvt7EIpDK8C
 oZkUD86F9r1Rts7rX8cuWvy7dRsmAPlZheFGNCTy81CQLGdlL8YhKl3L1nlgtVz67aaqb7LTqUm
 Z4oBetQbx/w6aE6oH8yA2fAZrbDvIQ/ls/4jGO19Agd3ZE0/AUX/mQY+oETlqwhdmveAf/U=
X-Received: by 2002:a05:6a00:a88c:b0:8e0:d02a:bba2 with SMTP id
 d2e1a72fcca58-8e9eaf9ffc0mr1066700b3a.35.1797098874977; 
 Sat, 12 Dec 2026 10:07:54 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea448ad769sm494731b3a.14.2026.12.12.10.07.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:07:54 -0800 (PST)
Date: Sat, 12 Dec 2026 10:07:52 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Joshua Washington <joshwash@google.com>
Cc: dev@dpdk.org, blasko@google.com, jtranoleary@google.com
Subject: Re: [PATCH v2 00/12] net/gve: stability fixes and DQO scattered Rx
 support
Message-ID: <20261212100752.198f21b4@phoenix.local>
In-Reply-To: <20261211193006.1489420-1-joshwash@google.com>
References: <20261203232637.1044501-1-joshwash@google.com>
 <20261211193006.1489420-1-joshwash@google.com>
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

On Fri, 11 Dec 2026 11:29:52 -0800
Joshua Washington <joshwash@google.com> wrote:

> This patch series collects 11 bug fixes followed by DQO scattered Rx
> support for the GVE PMD:
> 
> Fixes (patches 01-11):
> - Disable per-queue start/stop ops until individual queue lifecycle
>   commands are supported, preventing device/driver ring desync.
> - Free partially received GQI Rx chains on queue teardown and avoid
>   allocating an extra unposted mbuf in GQI Rx queue setup.
> - Guard against integer underflow in GQI Rx when frag_size < GVE_RX_PAD
>   and against integer truncation / descriptor bounds violations in GQI
>   QPL Tx.
> - Stop counting normal ring-exhaustion backpressure as oerrors in DQO
>   Tx.
> - Disable unsupported TCP LRO/RSC offload and drop multi-segment Rx
>   packets when scatter is disabled in DQO.
> - Reject non-power-of-2 ring sizes in DQO Rx/Tx setup, handle RSS
>   allocation failures cleanly without corrupting cached state, and
>   reject unsupported flow attributes and item masks.
> 
> Feature (patch 12):
> - Add scattered Rx offload support for the DQO descriptor format.
> 
> Changes in v2:
>   - Patch 07/12: Guard against NULL rxm / duplicate rx_buf_id in
>     gve_rx_burst_dqo() before pushing to completed_buf_list or
>     dereferencing rxm.
>   - Patch 07/12: Remove redundant rxq->ctx cleanup in
>     gve_release_rxq_mbufs() already handled by patch 02/12.
>   - Patch 09/12: Zero gve_rss_conf up front and clean up via
>     gve_free_rss_config() on allocation failure in gve_init_rss_config().
>   - Patch 10/12: Enforce full-field masks (all-0s or all-1s per field)
>     across all supported flow item parsers, rejecting partial masks.
>   - Patch 12/12: Replace dead RTE_MAX(mtu, priv->max_mtu) with
>     priv->max_mtu for DQO in gve_rx_check_scatter() and log "Max MTU"
>     for DQO.
>   - Patch 12/12: Validate frag_len <= rxq->rx_buf_len in
>     gve_rx_seg_invalid_dqo().

Still have some concerns reported by AI review:

Subject: Re: [PATCH v2 00/12] net/gve: fixes and DQO scattered Rx

Applied to main (27.03-rc0) except 04/12, which depends on GQI QPL Tx
changes not in main; 04/12 reviewed from the diff only. Every applied
commit builds with -Dwerror=true.


[PATCH v2 07/12] net/gve: drop multi-seg Rx packets if scatter is off

Warning: queue setup rejects DQO buffers against the device max MTU

	rx_buf_len = gve_rx_buf_len_dqo(pool);
	if (gve_rx_dqo_needs_scatter(hw->max_mtu, rx_buf_len)) {

The end-of-packet check added in this same patch already drops any
frame the device splits across buffers, which fixes the corrupt mbuf
problem by itself. Rejecting setup on hw->max_mtu turns a working
config into a hard failure: on a jumbo VPC (max_mtu 8896) the default
2 KB mempool can no longer set up a DQO queue, even with port MTU
1500. As a stable backport without 12/12 there is no way out other
than 9 KB mbufs. GQI handles the same device behaviour by checking
dev->data->mtu and dropping oversize chains; DQO should do the same:

	if (gve_rx_dqo_needs_scatter(dev->data->mtu, rx_buf_len)) {

and leave frames above the port MTU to the !is_eop drop path.

Warning: unrelated rx_tail fix not described in the commit message

	+	rxq->rx_tail = rx_id;
	 	if (nb_rx > 0) {
	-		rxq->rx_tail = rx_id;

Before this, a burst that consumed only error completions flipped
cur_gen_bit and cleared sw_ring[] slots but did not save rx_tail, so
the next burst reprocessed the same descriptors with NULL rxm. That
is a real bug fix; say so in the commit message.


[PATCH v2 12/12] net/gve: support scattered Rx for DQO

Warning: mtu_set ignores the requested MTU on DQO

	+	check_mtu = gve_is_gqi(priv) ? mtu : priv->max_mtu;

Same issue as 07/12 at port start and rte_eth_dev_set_mtu(): with
scatter off, lowering the MTU to a value that fits the buffers still
fails because the check uses max_mtu. Use mtu for both formats:

	needs_scatter = gve_is_gqi(priv) ?
		gve_rx_gqi_needs_scatter(mtu, rxq->rx_buf_len) :
		gve_rx_dqo_needs_scatter(mtu, rxq->rx_buf_len);

and drop the "Max MTU" special case in the log message and the
matching limitation text in gve.rst.


[PATCH v2 03/12] net/gve: fix integer underflow in GQI Rx path

Info: the QPL copy is still unbounded above (pre-existing)

	gve_rx_mbuf(rxq, rxe, frag_size, rx_id);

frag_size comes from the descriptor and is copied from the QPL page
into the mbuf with no check against rxq->rx_buf_len. The commit
targets the same out-of-bounds copy; 12/12 adds this bound for DQO.
Consider in the same check:

	if (unlikely(frag_size > rxq->rx_buf_len)) {


[PATCH v2 09/12] net/gve: properly handle RSS realloc failures

Info: comment in gve_dev_configure() is now wrong

	/* Reset RSS RETA in case number of queues changed, but don't fail
	 * configure if the cache cannot be updated.
	 */

configure now fails on -ENOMEM from gve_init_rss_config_from_priv()
(and already failed on configure_rss errors). Update or drop it.

Info: gve_configure_rss_adminq() repeats the NULL/size checks that
gve_adminq_configure_rss() now does, and gve_update_priv_rss_config()
checks for priv == NULL on an internal helper. One check is enough.


[PATCH v2 10/12] net/gve: reject unsupported flow attributes and item masks

Info: the supported/partial mask block is copied into seven parsers.
gve_flow_field_mask_is_full() already handles any field size, so the
IPv4, port and SPI checks can use it too:

	!gve_flow_field_mask_is_full(&mask->hdr.src_port,
				     sizeof(mask->hdr.src_port))

and the rte_flow_error_set() calls can move into one helper that
takes the item, its default mask and size.

Review-Result: WARNING
