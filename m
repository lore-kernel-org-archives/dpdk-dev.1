Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA60606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oc6XjFBy
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2668B401D8;
	Tue, 29 Dec 2026 00:37:50 +0100 (CET)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by mails.dpdk.org (Postfix) with ESMTPS id 0A2C3401CC
 for <dev@dpdk.org>; Tue, 29 Dec 2026 00:37:49 +0100 (CET)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f8418cf993so3697225ad.0
 for <dev@dpdk.org>; Mon, 28 Dec 2026 15:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798501067;
 x=1799105867; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LoOyhT5vU7rMLtJaDbc9fgqX4Teh/N80cPFF3hDP8Dk=;
 b=Oc6XjFBy30rleVfKF1QBD/x/Rvy7jpanYq2XhTQLXhbmcZrYbqaVoctG/Xc5l48B08
 HrCSlVSx9u2J1MXKtHtilpgbdnDKnBW5zskqCAwCOK+bLPTbrPK1Cfbb5UkRkxX2SniI
 nDValuqydcyQUZO8N7D/gzHygFXAgtsY5QsXy0qKBvVg/nHaPmEYB2V9ifV/1bCGcIQZ
 styKzu37PnOuIZqJNxqqjyp1FFihwKx0IQa1rjdsuP4PKw2Yl3uW5zLhX4ZqFg3fzCfC
 T3oTOX54l8ryzgE7VeszaqwW0tTVj+XGRJC33+m7Qf2U365YqlQwa8+P8oUR2s3Xd7b3
 wzcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798501067; x=1799105867;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LoOyhT5vU7rMLtJaDbc9fgqX4Teh/N80cPFF3hDP8Dk=;
 b=HO4dKXogP8wnYgnK+z7VQHX+pkoCKKZFdcTMVhj4bdt+RUnj2k7MIzTM+oV6S9JLU1
 fNZ/RxFJ6cZEfHeESK3GfIbiSqsdrMkkGOjRqUUOgVOJT4oNT9Nd+6tzYOOzhYL2Dxvu
 aNi3b/nL67T1U++cVz3RxraPevkXriPW8JZUZ4Uu+EUVWSG/X/nnCfydEMsfWH8ayuRO
 vaRng74rhK9uKDS7FKeZpR7U0vgSBz2V2QigqbKnY5qxijaHe7I7G2nCre65wo0GpvYV
 ElpKEEn78cNttdSaapnFIRM3gaDwhNYisfggkC6WD35jbENWASCXOl4LIcnaMKUyJa+U
 H1iw==
X-Gm-Message-State: AB4q+uGIawBvCTSL8SS6Rfd9G0M295o5GGKE2uQKcvAhSWIT50HdL/+R
 Zyhosasw3odTkAm8J2R+dvi1/joruceomlKKpRqKv5h2JOzQO2OIW297cPVQUt6YszE=
X-Gm-Gg: AZFdTZeK3EIxlN9CB6gDrs641gJIw7ABpMbQLnUppOSI8MduNxROjS1ZEQEzimtvLpn
 TClvEdRFCCgDxSFwkplOfUdccTl3TK/5pk/29cRMWGFr498aYTt7jxXSX4i/hWlqbWauLxMmtMi
 K3qrKJX3PARwV3kecCR0TgL895OR9gXxRd/L65vMvgojzgLTPI9LKAJRBTtwvtPv9E+si+HHKfH
 akUOeMs6VNYVJiHlFDr85OTADakJTr2hn64TAiB1jyq/Kf/UsElaz0BGrp8+sf/TrZD32BrRug/
 zAwEd8qdxpn8K9CvjZcZbbTUs16ULJ+X45j7F+54IRUFPNfaociMyUGFS+mfJhH8dsCkDOlvQLt
 Wk+Wfx3fOemMkZ2oJhDyn27zqZNCKfVY9NCRrl52GOdc5TRX/KgnZLmEEc4GgXBHGEVboigxX3Y
 O7Pr6GUv7BrjZ/kmblCiDYNHBf1QO8hr/TO7UfPu9oQ9TzygLGDFdV+jvp3lGo3CSKpJTIsJ7Fi
 88u2F7J9GHJrnS5h+rwQnQ+WHFoeWygmRGlaIjjeuE5X3YJr7yk6gU2LqdJrhLQrH6d9SLK6A4L
 aJB81DfRsEvcGZKcRZgAcnUOMME+b7mQ0O9edRzOiRkuW1BFbyFYjTr0i8eJyU2biXnuVYAfyCW
 /9cEEtpayG2fATLbY
X-Received: by 2002:a17:902:cec9:b0:2f7:2bd5:6df8 with SMTP id
 d9443c01a7336-2f772392652mr188774425ad.59.1798501067404; 
 Mon, 28 Dec 2026 15:37:47 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f72cf31eaesm165237965ad.17.2026.12.28.15.37.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:37:46 -0800 (PST)
Date: Mon, 28 Dec 2026 15:37:44 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Soumyadeep Hore <soumyadeep.hore@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com, manoj.kumar.subbarao@intel.com
Subject: Re: [PATCH v3 1/3] ethdev: document Rx timestamp read index
Message-ID: <20261228153744.5e9259d2@phoenix.local>
In-Reply-To: <14063b74afe8f38c1c999810ed3a0887b5aed1b0.1797930484.git.soumyadeep.hore@intel.com>
References: <cover.1797930484.git.soumyadeep.hore@intel.com>
 <14063b74afe8f38c1c999810ed3a0887b5aed1b0.1797930484.git.soumyadeep.hore@intel.com>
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

On Thu, 24 Dec 2026 12:47:09 +0530
Soumyadeep Hore <soumyadeep.hore@intel.com> wrote:

> The flags of rte_eth_timesync_read_rx_timestamp() were documented only
> as the i40e Rx timesync register index, while ice, igc and idpf use them
> as the Rx queue id.
> 
> Document that the timesync field of the received mbuf is to be passed,
> and what it holds for each driver which uses it.
> 
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---


AI review was happy with 2 and 3 but this one has issues.

Patch 1/3 ethdev: document Rx timestamp read index

Warning: idpf never sets mbuf->timesync

The comment says the timesync field holds the Rx queue id on idpf, and
2/3 repeats that in testpmd. No idpf Rx path writes the field.
idpf_timesync_read_rx_timestamp() indexes rx_queues[flags], so it
normally gets 0 and returns the queue 0 timestamp for a packet
received on any other queue.

Add an idpf fix ahead of this patch. Do not use rxq->queue_id: it is
rx_start_qid + queue_idx, not the ethdev queue index. Save the ethdev
index in a new field at queue setup:

	rxq->queue_idx = queue_idx;

and wherever RTE_MBUF_F_RX_IEEE1588_TMST is set, also set (on
first_seg in the split queue and scattered paths):

	rxm->timesync = rxq->queue_idx;

Fixes: 1c6e2737fd3e ("net/idpf: support timesync")

Warning: igc and some ice paths do not set RTE_MBUF_F_RX_IEEE1588_TMST

The comment says to use an mbuf with this flag. igc never sets it on
Rx. ice sets it only in the bulk alloc path, not in
ice_recv_scattered_pkts() or ice_recv_pkts(). testpmd drops those
packets as "not timestamped by hardware", so it never reads the
timestamp and 2/3 has no effect there.

In both ice functions, next to setting RTE_MBUF_F_RX_IEEE1588_PTP:

	if (rxd.wb.time_stamp_low & ICE_PTP_TS_VALID)
		pkt_flags |= RTE_MBUF_F_RX_IEEE1588_TMST;

igc needs the flag set where it saves rxq->rx_timestamp. The igc
scattered path also sets timesync on rxm, the last segment. That
should be first_seg.
