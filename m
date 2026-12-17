Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A9B606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNAAOPNr
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 81FF340618;
	Thu, 17 Dec 2026 13:55:05 +0100 (CET)
Received: from mail-qv1-xf2a.google.com (mail-qv1-xf2a.google.com
 [IPv6:2607:f8b0:4864:20::f2a])
 by mails.dpdk.org (Postfix) with ESMTPS id 311EA40618
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:55:04 +0100 (CET)
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-9215934a14cso7469476d6.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797512103; x=1798116903; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=77wHLPKPlGpKBcmJqYrZNZqjLczT86ejgwFUmaeoE+M=;
 b=XNAAOPNryI7s9vppPWaYhundCRSkfoRAyrLjmPlPE0tv88SSkb1QaG9Ln5/7yDEVCI
 Y7SsxUnqOTOMKwP4csOQanqV5LMYmzYOucm2wP/+JCUqC96Ai9/UXikCaJLlzTYtWu3M
 zBmLIhM+9tg06omBKQVpfqr9OgeIz36z2W4HlZL/+mAEBLLg8XOxnRqPfA/W9oa1lotP
 dIbgzbq3wWcbJreUFg5G/LOK7Tl0DvtxG1e3ct/6ujtS/3znTMEZ2sq8r1scNMrRXYhH
 XKNidxWKL/19303r4tWxu/+IyMZp8dNNcxepDWbyNBZUanYsxgadbkNfr1qg5izthuWv
 XlDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797512103; x=1798116903;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=77wHLPKPlGpKBcmJqYrZNZqjLczT86ejgwFUmaeoE+M=;
 b=xhQ/4yZbDt0gALIW+VwRpG3CSrH2w1H8rUJ9gYQGc1ao1+CjHANtZBXgm4+rzhixEY
 KGE/5w4eoCPvx776Wh6w8wV0HXNfb8CnJEumT64aMBHu6Yzbr8qVQgHBWWf0g1lAUj2c
 XwVfjPz4JzG8etMrC+4wQEQKIcCpSel7N0D+vgRmUwv8DSlAIsd5cta81DSFVslu4s2m
 TycbDmnMtCI++fpVSH2swyA/BkOrq2XJtkTNHIgYhVeUWJitIJWI5seXWoJfvBRAIo+g
 ayF6OjwYQXsSm15AK6bpni9aIygFctOqhSkSzkhmWWdHPPsWx401dv0G0zRcrUaxH19c
 gfbw==
X-Gm-Message-State: AB4q+uHcsnVat0s90l86VSjdDDSSgwdasEQmo50WfHaEqg37WsGJ64rw
 /PU1qwChT9faQ1ytY7SUXH7FxbA62Y+6w2pNrFJlsBrsM5sUB2tQRemX
X-Gm-Gg: AZFdTZd0Flf3k8FjRlE4KZsOshNc9hviJMxvk3VJw8ZI6//J1vWHSsaNvDAvIjQbp0M
 FmndqJcdPNXgvWyJF9VsqNwt+tkJz4Qu2b5tR3zCDV6TMtqPcQXszt3G/YEof5fcs5vheshKfb7
 mwdBsB+j1OE2XQ2bLoZiSAdUOg7n83iKnlbh2Sg4FisiL6BtoKnmiSGC+VAI001KR7qOq0SKVNG
 qcgES0qcNpWWmPg5ULn0HGJSIoOKTkEXkkCJKdwyxIQZwVJPfwwEAJvcO2gbILdIryNNQSq/dQV
 EMNxf0WI2VjIg/wC1ZPj8v/KDhfAT2uQL1VcX3rfFjSKustXBfNGerdQQI8fpo7GO51y4gV45TO
 ch+ohB6NtenpWA61Csm7bSDXmTimjKm25MjbIiKP9QzTq2zwD7tRZiUuT8/UlqQKandANMNsqMk
 9W44zzntoACDXibVEpVFyIE1rTwpwmptWhylSHbrUC8YYsGeIy7FuNMI3ys6foaZexunDo9Fsha
 lg7UUR60kRSY/LrVos2EocGTydRB48HSmSEjPFmfrKW9VwwFbaB2iAcwyFAOjqiM72mXCoMyg0y
 sZn/WvKSUeghGDMUqoUcS/10BF1d3DaWR84LzfQSilvbY67krcvXOvbMYrbMJlHOdXKHHrJHgw6
 vMrHqlzskvi/DvLuNYnt6ClcsRIUvT86QaG9Jum4bWY04GSPBGoezN0KxGYPfkVkhEymW6EUsux
 C+AOGb/QEv/U6wPbIoVRuNtVY5UG4=
X-Received: by 2002:a05:6214:5b11:b0:923:f05d:8e00 with SMTP id
 6a1803df08f44-9245335f325mr32925436d6.20.1797512102958; 
 Thu, 17 Dec 2026 04:55:02 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581e326sm43864366d6.29.2026.12.17.04.55.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:55:02 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH 06/60] net/dpaa2: select a per-device Tx SG pool at start
Date: Thu, 17 Dec 2026 13:55:00 +0100
Message-ID: <20261217125500.1029464-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-7-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-7-prashant.gupta_3@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Prashant Gupta wrote:
> --- a/drivers/net/dpaa2/dpaa2_ethdev.c
> +++ b/drivers/net/dpaa2/dpaa2_ethdev.c
> +	const uint16_t data_room_size = RTE_PKTMBUF_HEADROOM +
> +		DPAA2_MAX_SGS * sizeof(struct qbman_sge);
[...]
> +			rte_pktmbuf_data_room_size(mp) >= data_room_size) {
[...]
> +	snprintf(name, sizeof(name), "dpaa2_tx_sg_%d", priv->hw_id);
> +	mp = rte_pktmbuf_pool_create_by_ops(name, DPAA2_POOL_SIZE,
> +		DPAA2_POOL_CACHE_SIZE, 0, data_room_size, rte_socket_id(),
> +		DPAA2_MEMPOOL_OPS_NAME);

I may be missing the reason for this change, could you explain what
problem it solves?

Before this patch, one S/G pool served all the ports. Now a port
either borrows its Rx pool, so the tables share the Rx buffers, or it
creates its own pool with one DPBP. The Rx pools of grout have a data
room of 2048 bytes, below the 2176 bytes needed to borrow them, so we
get one pool per port instead of one in total.

The checks on the segment count and on the table space look useful to
me. Would it be possible to keep them, and to keep the single pool as
before?

Maxime Leroy
