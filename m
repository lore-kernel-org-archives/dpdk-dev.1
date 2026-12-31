Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26319606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 20:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ouBaMg55
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D2E940203;
	Thu, 31 Dec 2026 21:53:17 +0100 (CET)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com
 [IPv6:2607:f8b0:4864:20::633])
 by mails.dpdk.org (Postfix) with ESMTPS id D78E3401F4
 for <dev@dpdk.org>; Thu, 31 Dec 2026 21:53:15 +0100 (CET)
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f79ad9e321so55007635ad.1
 for <dev@dpdk.org>; Thu, 31 Dec 2026 12:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798750394;
 x=1799355194; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=e2yJ9vNArGqcgFS8XsP9Q8WinDjTl4AGVdrUKiamnc8=;
 b=ouBaMg55qeqIAgCbRqOegcaCXrBf4OEJlOEHHvbZt+fuyh2RV4jGzyBzJfs/rnJdox
 9Oq9fCfDR+PIupZ6IF1MK6cJ7rUu0GEaxSfRlqgxo2RY5AI5Vm9xyM4vDMo+yRPO280R
 e+h3csKLDdMkpIMJs8lhgRbSdJFtaLj7j0UxuxihWCRlfDNedHOIpTBNKZaKNdicuWvu
 jNrodxrXJ6OyUJbybuboxtbMOmolfbwiX8M3ynXfvRQlrsT2jmgRx2HhVS/3puFCRSKC
 h+znyz67WeoedW/nLpBPKPbrLVrRHruet63a7KV6A2ZCyerRTFShCEO06b5x/H3cSb7E
 /ujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798750394; x=1799355194;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e2yJ9vNArGqcgFS8XsP9Q8WinDjTl4AGVdrUKiamnc8=;
 b=ogHRSWnTHTAwpF6fTCwCvPmgCosgaSPOpo1IT7KgyWmyaPfl1JeIpSA/f9CUcKEXid
 AmaeBViGVZMF3X0xNqJnHGEnBQg7hmMheXDFTJtna4lr4uWPAIy5rq7ntrvYPxFxsW15
 gInb7TyKYFR/d1eNm3d6fALTW66DGWkgwWqZ7DKs2/O/YU9xza4v8k1tbe+IjbahcqCy
 NYC2lCpAySIrk4id4LARN2qi4R18iPrUfA2iOXzmDWUuww47IcErYQ0MfKja30M4ObCX
 iBLjrnFbyibZkaDk3W6nmem1/IK4B9xrir3034dqs1FPl+cNXISo4jGe3zp1eoR+y0eZ
 SO7A==
X-Gm-Message-State: AB4q+uFIfUULTF3Bxz5DAOK/oT17OuRTPXAdHUTb1EmdW3K+9SHdHGTM
 Jxzp321Bz9XcshsnEsJzeRQDuiNDoOzcyGAvQ6s8V7PHKbAf+7nNzBni+Il8W/vXBI8=
X-Gm-Gg: AZFdTZegAkcmScXHeXiDGbVxbQJN/oC5sgin24OHohss8ssVu9wdHRBd8LLFhqTF/Wz
 tMgqE4oGOBd/4zC7pO8QE48Go0QB7Jt8sjqgd6nBNz6707pAfgBSgiVs9kMAwmJD0Mh3xCk6Fug
 fbiOO/1YHQMFP24cGuy5zt8gYGNzdBJje4hObs7ygn9VCjaIFIvs/kiZz4BRxdzUI8n0VhI2pny
 kZjydmY6KhhFKNCg1ZL9dM2ftvjIM794dMg3towW8Mbe/ZgWGVWplBSMPr3Z2ErmzmFjROVCR3O
 0hxsMZRu06V/u3CZ6ozyCZixnKQol4LzTY9HsTba9GShoSJIHlETmZGY9bV+aIZa0OZ0cc2stb6
 Zf6hR3MdnCbhXzCAqXhiE40sMBEeVTDtUoAIJyKwwJD6Q/F55WwFj8dMjoDGEuoPfJC90V10X0T
 MbNy7o5xWdpetUiah9wgMMbHax82AQtrkngre6IgYrNLkOj/zRoz7DXtPaf18nz0I6wWNLRwiwK
 ndoQP3LgWxKsl3wEzqBKZXij8SdpxyT0sMdmZPaMAOXd7+Eu1cb0M3bN/fioWKcA7ye7uklBOP5
 rNwDxQ3m2CxXB94fvB4KqS/DPGG6FG8elJ4edZmxb7ympxGmBwIfCAqaxF3V+btN/JUe08J+P7U
 kDA1ok/nfHZ70u64a
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id
 d9443c01a7336-2f771d4a9f2mr245685135ad.4.1798750394005; 
 Thu, 31 Dec 2026 12:53:14 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f76b81967dsm212962255ad.3.2026.12.31.12.53.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:53:13 -0800 (PST)
Date: Thu, 31 Dec 2026 12:53:10 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Jayden Tian <jayden.tian@jaguarmicro.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: Re: [PATCH v1 00/15] net/jmnd2: add Yunbao JMND2 PMD
Message-ID: <20261231125310.09d45804@phoenix.local>
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 10:39:01 +0800
Jayden Tian <jayden.tian@jaguarmicro.com> wrote:

> This series introduces the Yunbao JMND2 Ethernet poll mode driver
> (net/jmnd2) along with its shared common library (common/jmnd2) for the
> YunbaoFengchi 2.0 NIC series (25/100/200/400 Gb/s adapters, PF and
> SR-IOV VF).
> 
> Architecture
> ------------
> JMND2 is a pure user space PMD with no dependency on a vendor kernel
> module or verbs library. The data path programs queues and doorbells
> directly, while control operations use a BAR-based command channel to
> communicate with device firmware (version 10.1.27 or later):
> 
> - drivers/common/jmnd2: registers the jmnd2_pci PCI driver, negotiates
>   device capabilities, and provides the firmware command channel.
> - drivers/net/jmnd2: registers the jmnd2_eth class driver implementing
>   ethdev operations on top of common/jmnd2.
> 
> Supported hardware
> ------------------
> Vendor ID 0x1f53, Device ID 0x1b20 (PF) and 0x1b21 (VF):
> - YunbaoFengchi 2.0 NIC N1400 Series (1x400GbE)
> - YunbaoFengchi 2.0 NIC N2025 Series (2x25GbE)
> - YunbaoFengchi 2.0 NIC N2100 Series (2x100GbE)
> - YunbaoFengchi 2.0 NIC N2200 Series (2x200GbE)
> 
> Key features
> ------------
> - Multi-queue Rx/Tx, queue start/stop, scattered Rx, multi-segment Tx
> - Jumbo frames (up to 10218-byte MTU) and MTU update
> - Link status, speed configuration, and link status events
> - Promiscuous, allmulticast, and unicast/multicast MAC filtering
> - RSS hash (inner/outer headers), 40-byte key update, and RETA update
> - CRC keeping, packet type parsing, descriptor status, burst/queue info
> - Basic per-queue statistics and firmware version query
> - Multi-process support (data path and queries in secondary processes)
> 
> Patch organization
> ------------------
> - Patches 01-04: common/net skeletons, MAINTAINERS, PCI probe/remove
> - Patches 05-06: BAR command path and device command helpers
> - Patches 07-09: device init, Rx/Tx queue setup, and Rx/Tx burst
> - Patches 10-15: link update, stats, Rx filtering/MTU, RSS, packet
>   types, and descriptor status / info queries
> 
> Known limitations
> -----------------
> - Not a bifurcated driver; PF/VF must be bound to vfio-pci, igb_uio,
>   or uio_pci_generic.
> - Linux on x86-64 and ARMv8 only (32-bit, FreeBSD, and Windows are not
>   supported).
> - Runtime queue setup is not supported; deferred queue start is ignored.
> - Secondary processes support data path and queries only (control ops
>   return -E_RTE_SECONDARY).

Why is there a drivers/common/jmnd2? The class driver layer is derived
from mlx5, where several drivers share one PCI function. Here there is
only one class, and PCI probe hardcodes JMND_CLASS_ETH.

If another driver type is planned, say which one in the commit message.
Otherwise move this into drivers/net/jmnd2, drop the class registration,
and use RTE_PMD_REGISTER_PCI with RTE_PCI_DRV_NEED_MAPPING. It can be
split out when a second driver is submitted.
