Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48AF606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 14:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PKIRyrYs
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5B625401F0;
	Tue, 29 Dec 2026 15:45:34 +0100 (CET)
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by mails.dpdk.org (Postfix) with ESMTPS id 635FB40034
 for <dev@dpdk.org>; Tue, 29 Dec 2026 15:45:33 +0100 (CET)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f7607efdb3so55487275ad.3
 for <dev@dpdk.org>; Tue, 29 Dec 2026 06:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798555532;
 x=1799160332; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Nml2KirAOws11U1QcuMvfqIq8fOVXgBtvbHL5ZN8+BI=;
 b=PKIRyrYse35rKTT3XNvvDLaSXS7X/Aq3KNB27S+8HaKhn6HJxtoXB0JQNv1/sSzrrW
 8zZ0mrZbyoPtbg38JKAZ6rRh2hmtAIIrrWHKF/IUxZ2x9LEAsmGH3FIrShGfhgPVEg5r
 AsS1xqw6nCbpfy7OeFihjoZl+jDtYxxPvhsAFntdJokwTzFUFsZAaRfI99YKw0yveXBg
 OAyV+Tan2M8X+kgHs3Dtr7OerWS0+Yy4Edxz62thVwY5LHzXYY352AUflbc5H4Gi5Bvo
 RaV3FpxpEAmAsJ6Q+3GzDGfcp0XEubN7jwkTNhEXiRct064VUZ41HCqdyYZ2PIzs0IUI
 JKvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798555532; x=1799160332;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nml2KirAOws11U1QcuMvfqIq8fOVXgBtvbHL5ZN8+BI=;
 b=AVMyAFDgknwOGz8MX1iZAI6CkAAJDZOWybyVt1gewPPhGSMG8Y1sbY8U6CmpNl9NF+
 i2vPpc4ZefKRXs7fgHaUQQ4iY3TaGSEOMt2vMI6qNDh0fbPQdpmxtaYAm8l0IYEMq88g
 J9as/LQODYbOv8Qisvwmsux7QqncrCxmtyQhPlBSdACZQNgL6zPOMKb7wA3u5lzlDjYh
 EbEN2EZMy7MAf126fz1gdq0b36hMiTwfQ7CfnMXSOkUeze5AHsWTK3TgW+VlWvUhrI+v
 1WTDUMFuiOgYz2v88U4c3IrnYoqCVkVEpUzLbEIvv8itBVCrSofOIH5tCuusd27nL5n+
 tZJg==
X-Gm-Message-State: AB4q+uEC3fgxClkQb/4mSqo8o6yyyjOy8Jqr+1OTrj1D1QSCdvq2Kto5
 N8PA1qSsh13OTONacM1Hp15y0L43Pp5TjE3B9E30W8iuV3Dxy13bMLBpAFutLesAHfk=
X-Gm-Gg: AZFdTZfQJrMOq1SaKKSfc9et4O0nhiOFP41y5VWMns/Us+NtFNB3M29WRiRMJzSBuyI
 cjj+N7lQzfQHYBWGwS8I8BED6vBb80aLFNcJ2tnUktabocXKIcg9QUEvCMW4ECVQCBSxN0fiEDg
 CHg3imbIFPuWzNyxt3RJmuY40M2/G1MnyP5dIo/1HG6XS3lneAR9IzrYeiJ/EHTuZ1fbzYRFhmn
 zGHCml2etMBPLDu0tqn9ahct52TKEMJPlKwXCn9S48A4iIpRoJm+7SD+cAwx0Rpf/F8XSVvYzfL
 c4ixZCUwveT2YcGRjnIE5gslsbp4HnsKWVEjCwB9evQQcglUnVnnkj+Jlj1JuiiQT+JkvTeHaj3
 7KGM5oXjogcpl3TjR88DdF12lmoVKUU2LAY9RyGMRqUH4IKR4FAbp4iUgAdD5DDwvtANe+TV1Z+
 M+prQH6wsgg3IZprkKgC8jMuNIDaNDN69CQDBJHamy08SF2ypxqWm5+7g5XqqKxdGdZZrut8Pdh
 aEih571L/7BR21AmICarjSzKoRSiDE3PadPWao13sOvtVcQn4NqNhogqZYTeuYOhsEGjORFOStI
 2qC5i3MEpCxLxoUAF4u3CMowYqxZB3MljkaXtS+GRrqqdJN/hnWufjPoaalpRIA3Gm++Iyo434t
 NHQ84qy4E/uS4+gxY
X-Received: by 2002:a17:903:189:b0:2f1:8f60:3b88 with SMTP id
 d9443c01a7336-2f772387321mr192318685ad.53.1798555531660; 
 Tue, 29 Dec 2026 06:45:31 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f746e6667esm180392635ad.62.2026.12.29.06.45.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:45:31 -0800 (PST)
Date: Tue, 29 Dec 2026 06:45:18 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Soumyadeep Hore <soumyadeep.hore@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com, manoj.kumar.subbarao@intel.com
Subject: Re: [PATCH v4 0/3] app/testpmd: ieee1588 mode fixes
Message-ID: <20261229064518.7e29d63d@phoenix.local>
In-Reply-To: <cover.1798530698.git.soumyadeep.hore@intel.com>
References: <14063b74afe8f38c1c999810ed3a0887b5aed1b0.1797930484.git.soumyadeep.hore@intel.com>
 <cover.1798530698.git.soumyadeep.hore@intel.com>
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

On Tue, 29 Dec 2026 13:31:54 +0530
Soumyadeep Hore <soumyadeep.hore@intel.com> wrote:

> Patch 1 documents the index of rte_eth_timesync_read_rx_timestamp():
> the mbuf timesync field, which is a register index on i40e and a queue
> id on ice, igc and idpf.
> 
> Patch 2 stops masking that index to two bits in testpmd, which made ice
> read the timestamp of another queue for queues 4 and above.
> 
> Patch 3 makes the ieee1588 mode receive in bursts, as vector Rx paths
> return no packet for one-packet bursts (i40e AVX Rx in
> RTE_LIBRTE_IEEE1588 builds), prints the raw per-packet mbuf timestamp
> next to the register value, and documents the burst limitations.
> 
> Every driver which sets RTE_MBUF_F_RX_IEEE1588_TMST was checked for
> the unmasked index: i40e masks it itself, ice and igc set it, axgbe
> only logs it, and the others ignore it.
> 
> This series depends on these driver fixes, sent separately, which
> should be applied first:
> * net/idpf: fix Rx timestamp queue of PTP packets
>   idpf uses the index as queue id but never set it.
> * net/ice: fix IEEE1588 timestamp flag in scalar Rx
>   The ice scalar and scattered Rx paths did not set the timestamp flag.
> * net/e1000: fix igc IEEE1588 Rx timestamp flag and queue
>   igc did not set the timestamp flag, and set the queue id on the last
>   segment in scattered Rx.
> 
> v4:
> * Driver fixes for idpf, ice and igc sent separately, as asked in
>   review.


Still missing the comment changes.

What changed in v4? The patches are the same as v3, and there is no
changelog in the patches.

The new comment still does not match the drivers:

- idpf never sets mbuf->timesync, so the index is normally 0 and the
  timestamp read is always from queue 0. rxq->queue_id can not be used
  for this, it includes rx_start_qid. The ethdev queue index needs to
  be saved at queue setup and copied to mbuf->timesync on receive.
  Fixes: 1c6e2737fd3e ("net/idpf: support timesync")

- igc never sets RTE_MBUF_F_RX_IEEE1588_TMST on receive, and ice only
  sets it in the bulk alloc path, not in ice_recv_pkts() or
  ice_recv_scattered_pkts(). An application following the comment
  never reads the timestamp there. testpmd drops those packets as
  "not timestamped by hardware".

- igc scattered receive sets timesync on the last segment (rxm), it
  should be first_seg.

Please fix the drivers first in this series, then document the
behaviour. If the fixes are in another series, say so in the cover
letter.
