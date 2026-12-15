Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98247606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tpxfs1Vt
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 018C3401BC;
	Tue, 15 Dec 2026 16:37:32 +0100 (CET)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 365FE40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 16:37:30 +0100 (CET)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so425758a91.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 07:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797349049;
 x=1797953849; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NgVb3BlJh9Y0DC/tDCpqWJWZuvD15bEbPLdH1mrSQSc=;
 b=Tpxfs1VtGL7zzKEwQeakzUAUA3YxWlq37hegwgK4NCFU2FEukXS/uOWYVR0Sz1dNIV
 IukCY8HsQcMjXXiK8PRE4Y5B8tQNQTuirehQ4pA65QlGNliD7ZnCvNRheuG7UIIZ5xw4
 rHLPnGEezNoZXLBP/vbhjb8RdzQBqt+ezZDH+UuCnCMee8FVpI+ImQTs1y1C7B87KPB3
 M0B62D41SDD5VqVLIbEon3HQHgYhfo2Pu0qWqktEaNgZybZetgv3AiWifeSUb/y+ttLT
 IUXrwd9AggJGYsTB2fNGpoQCmtkDQaqIub0wJ3rbP0tQAQpAb7DELUYR2Cnx4LJFrK1U
 /Q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349049; x=1797953849;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NgVb3BlJh9Y0DC/tDCpqWJWZuvD15bEbPLdH1mrSQSc=;
 b=L3Ihk14dPwcWpRVyb1umV+qdiUszC8WKa2VEbPmEVECVapvhQ3fYU0PnyQf+J9JqyI
 Bo+n9bX/5224UgeXNFc/pVqCtmnkcDjWIiykv0avnPoYuQZDZLAUC+Z3AypBwtPyovYJ
 j6cuEG5f1LWr43Z+aGV9p3VbzILd3u+F6vkuxHJfTbdSKngZEPqZCJxv9syHiSzt9quP
 CSTjJ1Lfi5jyO612HID95hoZ5F6Rsc1lsx4BeZGkmhkrmcceOoB9CydQrGjYB6X8vMPl
 uFEIWzsQS9aVRTjgFX806No2RsBIa5U2+0n0Oj65+ewjAHHT9RmVPQVyKM9gUxys/GNd
 YwXg==
X-Gm-Message-State: AB4q+uFTcSgetK435cVDxFiJgb1CsHyjmaX+UYZGiCnP2aktCnzfGliH
 KX6nB5twY1yYioDd5ybFSEsQd1L+PVqzJXsOyCgQl2t2eAkj198mnlrvuE/eKliumcw=
X-Gm-Gg: AZFdTZdx+v8yR4f60DPmkJBYOGt5oUWWq3aAs8GMPd6hZB/HqmfiKgH9JRwa40kxsPm
 +uktUgCVkzqk5DJLcBfBcAnN1LQfML5PKDL4kpf7ECfQUvsW1sY5RnvmNpkHXnOcwXJmLhj9SDg
 XSqgp0pEhOHluaQ/LAdCpZQKvH3NZ1I4KrvcBWtLCVm5hYUISZqvyWcbmHt6b1sLEqOSCMlh2Y2
 PB/zsHIrj7hJpu446DTeqUxPWmw72D4nc81Grg9EZ5G9jE8ZkVxjDZzsUTwTkBQ0UmCbhxCQACi
 mSH4SStdqpP/InkPJECRCChEXZz9nBlPZVnntRx1dAtUNbUclkQtfCnPI6f3+dsHyECFMCJwMoo
 +LMCPLhLrDocM5cXDMfuwAHaowW7mni4m0A8/Vvou9AVhpNPBuyWrDccUSCrYoWZ540tXMayZKY
 2gr2G1/05Ez0P8yPOEX378c8qbLGfR8HqX/9sRJAVzwdtsjk++UFLLJRN9M05ZoS8o4Nb1iSAvi
 1vagpY33mFfA+hDWXpjCFuxxM6jaKk51CuHggDXZ9RB6Cl23Kojc0MxBCuDabaHs67mjuSRlh6Y
 XpHLE/G7LhB1c5l5ve4YPw+Kq5UTIcsMA8jcavVDiCt6pRBG13jWsd6fa5Y9dRAO0bOLrYqpZ1K
 T3LENHKHIdqf50DqIWA==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id
 98e67ed59e1d1-3b93147a250mr2183894a91.20.1797349048543; 
 Tue, 15 Dec 2026 07:37:28 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95e13sm4558037a91.5.2026.12.15.07.37.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:37:28 -0800 (PST)
Date: Tue, 15 Dec 2026 07:37:26 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam Chen
 <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v1 1/2] net/nbl: flush Leonis mailbox writes with readback
Message-ID: <20261215073726.4d6a9ae6@phoenix.local>
In-Reply-To: <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
References: <20261215035002.930103-1-dimon.zhao@nebula-matrix.com>
 <20261215035002.930103-2-dimon.zhao@nebula-matrix.com>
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

On Tue, 15 Dec 2026 11:50:00 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> The Leonis mailbox register write helper waits 400 us after each
> MMIO write. Read back the register just written to flush the posted
> write and remove the fixed wait.
> 
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---

AI review has several warnings...

net/nbl: flush Leonis mailbox writes with readback
 
Warning: nbl_mbx_wr32() is also used by
nbl_hw_update_mailbox_queue_tail_ptr() to write
NBL_MAILBOX_NOTIFY_ADDR, which is a doorbell. This patch adds a read
of that doorbell after every mailbox kick. Is the register readable
with no side effects? Also, the 200 us
NBL_NOTIFY_DELAY_MIN_TIME_FOR_REGS delay still follows it, so the
flush does nothing useful on that path.
 
Warning: PCIe posted writes stay in order, so one readback after
the last write flushes all of them. Reading back after every dword
in nbl_hw_write_mbx_regs() is not needed. Leave nbl_mbx_wr32() as a
plain write and flush once per table:
 
  static void nbl_hw_write_mbx_regs(struct nbl_hw_mgt *hw_mgt, u64 reg,
  				  u8 *data, u32 len)
  {
  	u32 i;
 
  	if (len % 4)
  		return;
 
  	for (i = 0; i < len / 4; i++)
  		nbl_mbx_wr32(hw_mgt, reg + i * sizeof(u32),
  			     *(u32 *)(data + i * sizeof(u32)));
 
  	/* flush posted writes */
  	rte_read32(hw_mgt->mailbox_bar_hw_addr + reg);
  }
 
Warning: a readback only proves the write reached the device. It
does not wait for the device to act on it. config_mailbox_rxq/txq
write rx/tx_queue_rst = 1 and then reprogram the queue right away.
If the 400 us was settle time for that reset, removing it is a
regression. The commit message has to say the hardware needs no
settle time, and say what was tested (mailbox bring-up, reset,
PF/VF channel traffic). Right now there is no test statement.
 
[B 2/2] net/nbl: update Leonis Tx and Rx doorbell notifications
 
Warning: the commit message says what changes but not why. Before
this patch, Rx refill never rang the doorbell and the Tx doorbell
carried only the queue id. If the hardware needs the producer index
in the doorbell, then Rx stalls once the first ring of buffers is
used up, and Tx is broken too. That makes this a bug fix, so it
needs Fixes: and Cc: stable@dpdk.org (the driver shipped in 25.11).
If the hardware polls descriptors and the doorbell only speeds
things up, say that. Also say whether older Leonis firmware accepts
the new Tx doorbell format.
 
Info: the Tx doorbell is still rung when nb_xmit_pkts == 0. Now
that it carries the index, skipping it is a cheap win:
 
  exit:
  	if (likely(nb_xmit_pkts)) {
  		notify_val = nbl_res_txrx_notify_value(txq->notify_qid,
  						       txq->next_to_use,
  						       txq->avail_used_flags);
  		rte_write32(notify_val, txq->notify);
  	}
 
Claude finished the response
