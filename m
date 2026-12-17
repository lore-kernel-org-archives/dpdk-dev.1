Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20E0606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 18:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hgxTs5qW
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5F614402C4;
	Thu, 17 Dec 2026 19:24:47 +0100 (CET)
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com
 [IPv6:2607:f8b0:4864:20::1035])
 by mails.dpdk.org (Postfix) with ESMTPS id 8572D402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 19:24:45 +0100 (CET)
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso489544a91.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 10:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531884;
 x=1798136684; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eplbKTquQ8NN6g3BO14iFno/hirE4/DL+MZPEngrVpw=;
 b=hgxTs5qWWzCXaPkw5V5CKIDyRR5GqseW4aiW+EufTsQY5NqTKObR5nLN1IGqe0i4Gq
 Wbvx1bq79dycGHwfq3a6tntFsin8TdhEtmgvhisjST5upbRnsomroWZ8QL968in8ZzP8
 KU0wH54/H6kImKuIKs1M5qgU8N7KPJjyTHM7Z88/Ajm2TUT0sGKU1mPwEPSXYNJAI7S2
 NeJ+zxenWHJiiqLny8xVoA5pOYZBV751RC90yf+0kr/iZupQRqXwKUYKpkTc8/txA1BH
 PRhJHeUJy1ymqpQSBiVHHWTqkUdRj04UqmTBPd4zGaZYWEEO7+FKJZpz+soK4/4Hr4B1
 V/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797531884; x=1798136684;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eplbKTquQ8NN6g3BO14iFno/hirE4/DL+MZPEngrVpw=;
 b=WieIyvkauvL6kXmHcvkAX52HP91eRcx7U98/+1QjA6jvfKuQGQpYPpFATqMk4PoLBm
 kdG6pHgz71W256F8EOyJCOXhvKyzitn6JICUiHTUdfF92ZpenvECNwisE1wsCpiO0oYE
 fThejb7LAEE/I4s+mY3Whmaun9jwdXopthNLoQVzKnwMNBDSPhAkxQ2idm6PKZoT77eH
 H1Blp84vuwjEKF5jkE8fYkeNMTZmXUq2/ATblYMQ62w83D6gD+AeIgfv3tcQHBuRJXcx
 nhmb+a0bPaDJzoK8gMWcNmVjnTWlX18CnceJjT+v4bC+yKTxjkx4ALGwHMuCt6jfc7fj
 aZDg==
X-Forwarded-Encrypted: i=1;
 AL+hErHUsjBdFRA0co3wJk/SLkk4A8fBuWS3FVtEK2MZ24sh8OEtr0bkllpfgisiBKqU/qyCFnw=@dpdk.org
X-Gm-Message-State: AB4q+uFyTTqn9yjDL1ULKySM3c43c4hEzGL6J4xqw+HPaTTbUKTYWqIm
 oKCoSCV2Qxr61tcvF9qpNVkEoBIr0tuFYxE3XQtSENGOm163QPP4tLTG9nQKdKieUIQ=
X-Gm-Gg: AZFdTZdxgh79u8MKiPibnh0h6tBe7o3Ssr/3qQhWy7x7dsFL7887ihwY1SnaPSbQbJc
 y5Md1KJp10jJjvP3zDtwW2ZecouutPizApDNy/mYJSmKsXth088e2RaG49k5FLIzdubKq3paQOT
 LLpu7HXiPs+MUs5sLPCOcs3MyukqYPaQN7zGYrzQrZdyjg4tWPd1BVeHXwe4xMEH1Lgmt565KX4
 q2PYYU1+NM7NeSjEH7F+fqGGp3yAQ5bUONh/+qduvTKlot69bq6J32ay6xt45+mSg3MfO/uAw3q
 qzSdVR1lHN7EpNaFe78fBte3xIWpjmGaR2GU9r6SD1Ua4qh3Nd5LFAyseKlmwr/x4rNiXtN4uOw
 ZVkVpBlvcBO8GD8QCMCkbFjfMFU02mmGQSgL2ZyHYAsO41IWIrwPWUmMrqM2GEn/O+X01jxWXxM
 VmvESATq4jHAa7IcTSwNEQY8kw9GrVk80THfkyMJX9jiZpz08iBORLgYO41ayFPGDxpHUCYYgu5
 yt+NDSLiQEINTXdIorSXoi9u14FaB9ShSCUm5fYNs9KEaSkmxiznSkAji8vDPAY3iLJK/My4pKC
 cXleO0F4kaNaZ5oaAltnFllSQZReGe24TDlIsMTOHs4LYekPm/eDkpw0pOmYIggRfqruIqm4lW/
 ZN6WYdO16/B33AslNWsDtU/OdCKXurg+dqh2c0Q==
X-Received: by 2002:a17:90b:4d08:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b9703195a0mr1942608a91.64.1797531883681; 
 Thu, 17 Dec 2026 10:24:43 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e3e88sm82190235ad.9.2026.12.17.10.24.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:24:43 -0800 (PST)
Date: Thu, 17 Dec 2026 10:24:41 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: <aman.deep.singh@intel.com>, <dev@dpdk.org>
Subject: Re: [PATCH] app/testpmd: support peer MAC configuration in flowgen
Message-ID: <20261217102441.302740d5@phoenix.local>
In-Reply-To: <20261217092133.3261928-1-wangliangxing@hygon.cn>
References: <20261217092133.3261928-1-wangliangxing@hygon.cn>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 17:21:33 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> The flowgen forwarding engine uses a hard-coded destination MAC
> address, ignoring the peer MAC address configured via --eth-peer.
> 
> Use the configured peer MAC address as the destination MAC
> address, as in txonly mode.
> 
> When no peer MAC address is configured, the default destination
> MAC address changes from 00:01:02:03:04:01 to 02:00:00:00:00:XX,
> where XX is the low byte of the Tx port ID.
> 
> Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> ---

Looks good but source address needs to follow same kind of change.

Subject: Re: [PATCH] app/testpmd: support peer MAC configuration in flowgen

Applies cleanly to main and builds. The change is correct:
fs->peer_addr is set to fs->tx_port in every fwd config path
(config.c), and set_def_peer_eth_addrs() gives 02:00:00:00:00:XX
as the commit message says.

Warning: source MAC is still hard-coded

After this patch the destination follows --eth-peer but the source
stays 00:01:02:03:04:00. The commit message says "as in txonly
mode", but txonly uses the Tx port MAC for the source:

	rte_ether_addr_copy(&ports[fs->tx_port].eth_addr,
			    &eth_hdr.src_addr);

When pointed at a real peer, flowgen still sends frames from a
fake OUI address that switches and the peer will learn on that
port. Since the default dst is already changing in this patch,
fix the src as well and drop cfg_ether_src:

	rte_ether_addr_copy(&peer_eth_addrs[fs->peer_addr],
			    &eth_hdr->dst_addr);
	rte_ether_addr_copy(&ports[fs->tx_port].eth_addr,
			    &eth_hdr->src_addr);

and say so in the commit message.

Warning: documentation not updated

The flowgen entry in doc/guides/testpmd_app_ug/testpmd_funcs.rst
says nothing about MAC addresses. Add a sentence like the one for
mac mode, e.g.:

  * ``flowgen``: Multi-flow generation mode.
    Originates a number of flows (with varying destination IP
    addresses), and terminate receive traffic.
    The destination Ethernet address is the peer address set by
    ``--eth-peer``, ``--eth-peers-configfile`` or
    ``set eth-peer``; the source is the Tx port address.

Info: release note

The default flowgen destination MAC changes, which anyone with a
static FDB entry or capture filter on 00:01:02:03:04:01 will
notice. A one-line entry under testpmd in the current release
notes would help.
