Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F70606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BZgCAyYs
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1C40C402DF;
	Wed,  9 Dec 2026 19:14:54 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 54063402E1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 19:14:52 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so727120b3a.3
 for <dev@dpdk.org>; Wed, 09 Dec 2026 10:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796840091;
 x=1797444891; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=C9nvUg+3W+PKOJ8Fbu16845A7uIgh2FnDqBeu++4vN4=;
 b=BZgCAyYsymWV05KF5LY3eADAIatKnR20WFi+XckSGIIfwqVGadpJaCEWRVF49nt29D
 Y8eoMXjWhk/kMphU3MigVo9jgMzSLgOJT652FkUIPqavDGV2edxH/i8s2yaXk0wdW02w
 zNtKgLXtj1pWhAwZK/PYs24lmVNiVzQ680wqdxtuY3aphes02k/2TnmEdoKYDIIqa9Rm
 E1Yv0GqfIvpup9zyqvLFUbI0iJuICP9lHCi5SNzp4LtYGyOPxxN2wnfkzItB8hoY7OTY
 vXpSlWZnMtXo8w3KjMQES86iyxrBhfQOzE+0RvzZ6jx22RJFURqmqngwcLhikS926p5+
 ArwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840091; x=1797444891;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C9nvUg+3W+PKOJ8Fbu16845A7uIgh2FnDqBeu++4vN4=;
 b=iqUUlD46AQ1wLGm+/DsQW+1mQq3pg7H6XP8jdj9qov2CnktFGaWEvn4YTV649+D4+H
 /ZRNIcCHViAZwUvNt+51CvdTh0UEXU63xBIGvWBQqcQGL1AEvar8le83wj52BHrWV6Oa
 aKMfVIU5gzHZwOU+kYuJKOk1D+UrFtS6WCvH/qyUatUgWaL0LV7m9Rf8MED9b2ENWeWF
 GLPNPqny8sRHlXQWs2z2kRRCWKr4gn1mTZaQ32VjQ1c8Jvmg4LBcFvQygbjb6YT9TV2H
 bm/MXybP8i/oSq7LVT6wnIR/5IdvohHOkH1cvmG0ygp8iODuYxlsdLgoZlJAq1OcEIqL
 8Rpg==
X-Gm-Message-State: AB4q+uGJxeFkvEF30w6LwHWSoZ7ZbrX9zse7fJ+oRAM1r9kXEYhnwK4q
 dGaoqZIduuff/2rtOIspqe2nXImVFTVVXG5fJspqQY4wT1BtJP+GXzPBdtJiv1/lbiY=
X-Gm-Gg: AZFdTZfeOXMWitcdEocB7ucf/5MHX4MoFwCGpgMY18tgNxBp8dKhlGuDbpp+cR5+BnB
 bXfDz7uo8doZHQ0eAdSTkQp9Jgf21wFSqKRUl75KCbj//h+4KAXTXAMxwyQFxZY9J6yNPs3FPwb
 mjhN03gblLstLhIMyM5g5fxGz2++X/b5Q53f28TvPp5IlXJmFu6mlnrUEBRyYXgdU5+9q0TS3Yh
 0MteyO+n42IIJi3j2Xf3VKelEa8wVC0TnzCPyTyPeIpIyJghwLOFbhYRIZ39uUreGIrGHEwMiXv
 RFYqvQ7nl8wo/lDaOBihZi0+uy4sG1btx157RTAAp23X+hGPhS0PrqU2YXvlPHwGjMCYFN1mVoS
 X8FOMG2+9dzR5Z7m9fWEV1ueqWazw2fa6aRW9pUkwZL0wMiOkkw+Z7+vKKsRkwMHxQlrDUIMkCk
 nFfrMcHLw4kXVsu0qll4/QTaCgnTYW25oeeZh5AmdAGDkLRZtI9oyUDvBGHpuOQeehS9RxvYID8
 KGrxdNaQpfeu5Ur+JzsuoFyuvbAW7+CSB4Eg6Pnfy1rQkOrDknqYF63pkXoqjbTw9aZuyZ3uEhM
 /PR7AyinpXGfYJrwAyjvR/bPYNNIQVyCpFOJyoECLJfuxnoV+fY5KoNzQYTp1GZKpRR+Ag==
X-Received: by 2002:a05:6a00:94fa:b0:8e0:feb:2030 with SMTP id
 d2e1a72fcca58-8e500a880c8mr3971310b3a.60.1796840090720; 
 Wed, 09 Dec 2026 10:14:50 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fbf8cf25sm2293745b3a.33.2026.12.09.10.14.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:14:50 -0800 (PST)
Date: Wed, 9 Dec 2026 10:14:49 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH] net/af_packet: report Rx checksum status
Message-ID: <20261209101449.1357721a@phoenix.local>
In-Reply-To: <20261209075039.26587-1-scott.k.mitch1@gmail.com>
References: <20261209075039.26587-1-scott.k.mitch1@gmail.com>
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

On Tue,  8 Dec 2026 23:50:39 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> The kernel reports in tp_status whether a received packet's L4 checksum
> was verified by the NIC or kernel (TP_STATUS_CSUM_VALID), or is partial
> because the packet comes from the local stack (TP_STATUS_CSUMNOTREADY).
> When Rx UDP or TCP checksum offload is enabled, report these as
> RTE_MBUF_F_RX_L4_CKSUM_GOOD and RTE_MBUF_F_RX_L4_CKSUM_NONE.
> 
> Applications on veth, for example, then no longer see packets from the
> local stack as having bad checksums.
> 
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---

AI review identified issue here.

Review: [PATCH] net/af_packet: report Rx checksum status
Scott Mitchell <scott.k.mitch1@gmail.com>, patchwork 173943

Applied to next-net with series-40289 in place.  Built with
-Dwerror=true, driver and app/test: no warnings.  The gating, the
per-queue copy and the placement in the Rx loop are all right, and
CSUMNOTREADY -> RTE_MBUF_F_RX_L4_CKSUM_NONE matches what virtio and
tap do.  The other half of the mapping does not hold up.

Error
-----

1. TP_STATUS_CSUM_VALID does not mean verified before kernel 6.1.

	if (tp_status & TP_STATUS_CSUM_VALID)
		mbuf->ol_flags |= RTE_MBUF_F_RX_L4_CKSUM_GOOD;

   Up to and including 6.0, tpacket_rcv() also sets the bit for
   CHECKSUM_COMPLETE (same in v5.4 and v6.0, gone in v6.1):

	if (skb->ip_summed == CHECKSUM_PARTIAL)
		status |= TP_STATUS_CSUMNOTREADY;
	else if (skb->pkt_type != PACKET_OUTGOING &&
		 (skb->ip_summed == CHECKSUM_COMPLETE ||
		  skb_csum_unnecessary(skb)))
		status |= TP_STATUS_CSUM_VALID;

   CHECKSUM_COMPLETE means only that the device put a sum of the whole
   packet in skb->csum; skbuff.h calls it "the most generic way" and
   nothing has checked it at that point, the stack folds it in later.
   So on a NIC whose driver reports CHECKSUM_COMPLETE instead of
   CHECKSUM_UNNECESSARY, a packet that arrives with a corrupt L4
   checksum reaches the application as RTE_MBUF_F_RX_L4_CKSUM_GOOD,
   and the application skips the check it would have done otherwise.
   6.1 narrowed the test to skb_csum_unnecessary() alone, but DPDK
   supports 5.4 and up, and 5.14 and 5.15 are what RHEL 9 and
   Ubuntu 22.04 ship.

   The unit test covers NONE and UNKNOWN, so this path has no
   coverage.

   A uname() or LINUX_VERSION_CODE test is not the way out of it,
   enterprise kernels backport.  Either:

   - report only CSUMNOTREADY -> RTE_MBUF_F_RX_L4_CKSUM_NONE, which is
     the veth case the commit message is about, and leave verified
     packets unknown; or

   - take the verified case from the Rx virtio_net_hdr instead.
     tpacket_rcv() fills it through
     virtio_net_hdr_from_skb(..., has_data_valid=true), which sets
     VIRTIO_NET_HDR_F_DATA_VALID only for CHECKSUM_UNNECESSARY, on
     v5.4 as on master.  It sits at tp_mac - sizeof(struct
     virtio_net_hdr), so this means depending on the Tx checksum
     series, which already sets PACKET_VNET_HDR, rather than only on
     series-40289.

   The doc hunk needs the same correction: it currently promises
   RTE_MBUF_F_RX_L4_CKSUM_GOOD "when the NIC or kernel verified the
   outermost L4 checksum".

Review-Result: ERROR
