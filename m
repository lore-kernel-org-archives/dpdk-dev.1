Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B179606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mohvmWBG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHsPkQ4t
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B21D140B94;
	Wed,  9 Dec 2026 12:06:00 +0100 (CET)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by mails.dpdk.org (Postfix) with ESMTPS id CF33340EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:33:23 +0100 (CET)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B86B8Bp2547959 for <dev@dpdk.org>; Tue, 8 Dec 2026 08:33:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PupDfvNofY0HT72gwqinSfOJm1O3Bra1xEGxsFe8dQs=; b=mohvmWBG9zHsPwL+
 /4gwCRDuV/wzyDF2YzxNuUy75fiknASsYq7P+ZK4ro5pBwcQe3KkJ9uCZGkjNq7X
 wPxIEUjd0VzOZVkQNCiIWC3EVXgcJikV4rFutYw//yEBv5S3ZHURQmMPIsg9nHC/
 nf93ex71FvpSYcLWj711igMUOyutyJ1qmyQPQoae6RTf1Z1VP6po2p6kFHiMLLXy
 AQfYpMaE+UnIDN2HJJfJgHS66o5Iux3IOtzDBOKUsYrns8SXoG36QUjmrUEp4Gbc
 /03nINm6D/BFjxfrNz10RqSLKsC9fNk3xMIsivCzMoT2bsFNeydXQ2ANW7up7P+8
 XBj5oA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3asfs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:33:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3875029077eso12552860eec.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796718801; x=1797323601; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PupDfvNofY0HT72gwqinSfOJm1O3Bra1xEGxsFe8dQs=;
 b=KHsPkQ4to4zQxJHzAIEamhPhAndt3yGmlCopP9Xj1B68LwRBZFMKVc72uGrYfBagQg
 gplH/6MoOLqI1+kZR0sjR5001rzzFxZtzIQ0HXzDRF5hXq2zAtBIPa/a2wns8WX9Gh/f
 tfv+QiHKPk+zOVNoPGXTDO3Gnt/clJGl17oij/HtPy7sT58wYV8ip2pHdyupYEfbW376
 TemyndcyI/AwO03Bte7rEgqmNe/z2Exloxyn/et1oIJRgTKreYsv1i7Rbvl3KcxqIkW5
 ITFRF0uZDgOV7v8zxBcOBqdhIPh+VxCH4CNvJruhmS1LxWtfFdykVCUlwQazGUpFwY0k
 8LHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718801; x=1797323601;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PupDfvNofY0HT72gwqinSfOJm1O3Bra1xEGxsFe8dQs=;
 b=WiqphPEVNJ/fq/izG44PMfgWtUfVTOyLd8l3xfX9+8UY17tzAOGRx8yjpfCscjcU9A
 CmkCxUYDDeoSLXFWngbWqdHZpKdOMgzTiBm/JiSQ3cnd0NTYAabYFGPQcxJ+1/UqeYu0
 wjGzZYdSFKZUS9hFRbdNAJVtGkzcYFKvYK78bUn9+i/aCb7wObOL0218G0M2+OHzEBOZ
 l/SVX/C7hzfINu++QCvrCU20wpJgfgvheRvrXSo+oZpBdJxFx8IcE9UVi4EhHbJbH2bS
 j4B2zqdPTjM4/KMUg2AMMoYxeAr+Wx+W7AK6yvNgB1D2YSKXdmQLOjpcJr+SXLQ+K2Ti
 pjUA==
X-Gm-Message-State: AB4q+uEOgYkETJQolm5NXpipnpKplDkLOptXdyi23xEBDvmidreKuyJ5
 o9uQ+QQTiND5OV20A5z6Z6RTC3n88jnsiHOVFMQehzOuglmb+OK23WaEz5ftq30pzDYVBrSjtf1
 +TQ4xTVP4Fq4jqmNlcnIMcOM1darNiKcILreNklnpnBRVrtuzmChwHQ==
X-Gm-Gg: AZFdTZfLKJp1Z41lWVOTaH6IPNB8jqNHUzfbLz2hki8pP5VYLRN8PIC4kmppMaHNnhR
 tlp0bAs5qrTeIfOrGnH5JKW3+XhuGG7GriJxnua4IHAiYr2/lcTeWPCSOFqx32+49nLlyZDYFzq
 uE0NvBtrHS8mZz9hzelj44X5O3YCeuL68dqRA0gAJt3pKhhAoU89YDfE/5ygv/xBDLt6I7MSWM9
 CxoMQiRdP1RSj9zlWcYXCSOlxYqCJy0wp39+2ApcIaDww9dd4/Xb07OWWbVK77jCdEd6Qw+Hb5u
 yaqm00tnm66OepRbg735vxk3jgbY+mVW2HNvOl2CiAq+z4BtBcMKI8lp/c/Bbj146YV1f5q0dB1
 3RG71WuZHRCRn382WVsvLvprbSlljJbDTbdGhcWSf2AsyYKt1TsLXhJtaNgoakWqweUbf/RA=
X-Received: by 2002:a05:693c:8101:b0:386:b4a1:d92a with SMTP id
 5a478bee46e88-38751fc5b8cmr13569658eec.1.1796718800695; 
 Tue, 08 Dec 2026 00:33:20 -0800 (PST)
X-Received: by 2002:a05:693c:8101:b0:386:b4a1:d92a with SMTP id
 5a478bee46e88-38751fc5b8cmr13569630eec.1.1796718799906; 
 Tue, 08 Dec 2026 00:33:19 -0800 (PST)
Received: from hu-pkiran-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm48045702eec.9.2026.12.08.00.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:33:19 -0800 (PST)
From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
X-Google-Original-From: Kiran Patchala <pkiran@qti.qualcomm.com>
To: dev@dpdk.org
Cc: Kiran Patchala <kiran.patchala@oss.qualcomm.com>,
 Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: [PATCH v2 5/5] doc: add qcom_ethqos driver guide
Date: Tue,  8 Dec 2026 14:02:38 +0530
Message-Id: <20261208083238.1127320-6-pkiran@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=yes
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXzWi+vpuN66d3
 iYYkEft9ujwqR7Xq3oYLOXwKT5wPzocqZdtwtGkiSZ9FBTTiBxZuKgwFYn78A8xl+uE14zI2z4x
 k6ztRQz9Kyu8u57JwvRZP5s3zpqP+n7RwVb94rGgiPIwlnd5JlWmn6vr8EDV02JYo3pRXoKgaJ+
 JzMf9ocDFfqgQ38aedqYCaej5Os885xOPvEjuI7PJ93/hFJ3jPnxYuDS6KFWZTgp3/r02kWFCQU
 6p0t97cyv5kdddLDzE4ZTm5YV5UwDU5ALyWZzYXaNPqAM9FUeb1JNZW4bYIf0K4CXlcuKlAXfki
 7NI9nsRq2+aRuk8umideGgix+ci7FUWYlaua3dm4ItayXidZKSPHFfG0bSeGJvCytRBjJyGJNmI
 UXCLRRahWa4tCFnedyJ0gsbrEP6Kq2LOMcwjeYWlFjyeU9VfYo6w4tlKBQrs44JPpkft8SeulUz
 +Z76xa13mI6F0bO2k7g==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17c0d2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=WN52PlUurRMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OfvW_P2_EI1KIebpo-cA:9 a=3ZKOabzyN94A:10 a=xE34mhsjmDcA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: YXIynVUTp7DX9eeyHSvj0hwAba5yH0f0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX/5TXJwkwMgoi
 Sk6g6NUUu1jCswdcqPhQQtPgWa2hB1XahX2mgykZOuLLR+KZu35ACW5lEoqt4zUeWgJJwYmhjHu
 vndC0LcbxEPvum/SQBivl+jUyRlk7o8=
X-Proofpoint-GUID: YXIynVUTp7DX9eeyHSvj0hwAba5yH0f0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:05:56 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>

Add the guide for the qcom_ethqos PMD and list it in the NIC drivers index.

Co-developed-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
---
 doc/guides/nics/features/qcom_ethqos.ini |  14 ++
 doc/guides/nics/index.rst                |   1 +
 doc/guides/nics/qcom_ethqos.rst          | 285 +++++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst   |   6 +
 4 files changed, 306 insertions(+)
 create mode 100644 doc/guides/nics/features/qcom_ethqos.ini
 create mode 100644 doc/guides/nics/qcom_ethqos.rst

diff --git a/doc/guides/nics/features/qcom_ethqos.ini b/doc/guides/nics/features/qcom_ethqos.ini
new file mode 100644
index 0000000000..b796ff165e
--- /dev/null
+++ b/doc/guides/nics/features/qcom_ethqos.ini
@@ -0,0 +1,14 @@
+;
+; Supported features of the 'qcom_ethqos' network poll mode driver.
+;
+; Refer to default.ini for the full list of available PMD features.
+;
+[Features]
+Link status          = Y
+Promiscuous mode     = Y
+L3 checksum offload  = Y
+L4 checksum offload  = Y
+Basic stats          = Y
+Linux                = Y
+ARMv8                = Y
+Usage doc            = Y
diff --git a/doc/guides/nics/index.rst b/doc/guides/nics/index.rst
index e20be478f8..e713052a95 100644
--- a/doc/guides/nics/index.rst
+++ b/doc/guides/nics/index.rst
@@ -62,6 +62,7 @@ Network Interface Controller Drivers
     octeontx
     pcap
     pfe
+    qcom_ethqos
     qede
     r8169
     ring
diff --git a/doc/guides/nics/qcom_ethqos.rst b/doc/guides/nics/qcom_ethqos.rst
new file mode 100644
index 0000000000..8f588af350
--- /dev/null
+++ b/doc/guides/nics/qcom_ethqos.rst
@@ -0,0 +1,285 @@
+..  SPDX-License-Identifier: BSD-3-Clause
+    Copyright 2026 Qualcomm Technologies, Inc.
+
+Qualcomm EthQoS Poll Mode Driver
+================================
+
+The qcom_ethqos PMD (**librte_net_qcom_ethqos**) provides poll mode driver
+support for the Synopsys DesignWare Cores Enhanced Quality-of-Service
+(DWC EQoS / GMAC4) Ethernet MAC present on Qualcomm SoCs such as the
+IQ9075 (QCS9075) found on the Shikra EVK platform.
+
+More information on the Qualcomm Shikra platform can be found at
+`Qualcomm Developer Network <https://www.qualcomm.com/developer>`_.
+
+Synopsys DWC EQoS (GMAC4, "stmmac")
+-------------------------------------
+
+This section provides an overview of the Synopsys DWC EQoS MAC
+architecture and how it is integrated into DPDK.
+
+Contents summary
+
+- DWC EQoS overview
+- Driver architecture overview
+- Device configuration
+
+.. _ethqos_overview:
+
+DWC EQoS Overview
+~~~~~~~~~~~~~~~~~~
+
+The Synopsys DesignWare Cores Enhanced Quality-of-Service (DWC EQoS)
+is a fully integrated 10/100/1000 Mb/s Ethernet MAC core. The "stmmac"
+name follows the Linux kernel driver family
+(``drivers/net/ethernet/stmicro/stmmac``).
+
+The MAC core revision used on the Qualcomm Shikra EVK is GMAC4 v5.30a.
+
+DWC EQoS includes:
+
+- MAC core (GMAC4): frame transmission, reception, MDIO management,
+  address filtering, and hardware checksum offload
+- MTL (MAC Transaction Layer): configurable TX/RX FIFOs with
+  store-and-forward mode; FIFO sizes are read from HW_FEATURE1 at probe
+- DMA engine: AXI system bus with fixed burst, mixed burst, AAL and
+  EAME (extended address mode for IOVAs above 4 GiB); per-channel burst (PBL 32, PBLx8, OSP)
+- RGMII IO macro: Qualcomm-specific SerDes block for RGMII-ID timing
+
+The Network and packet I/O component:
+
+- One DMA channel (channel 0) with one TX queue and one RX queue.
+  The PMD operates DMA channel 0 exclusively.
+- The DMA is not cache-coherent on the Shikra platform. The PMD
+  performs explicit DC CVAC/CIVAC cache maintenance on arm64 for both
+  descriptor lines and packet payload. For this reason the PMD is built
+  for 64-bit Arm Linux only; the build is skipped on other targets.
+  Each 16-byte descriptor is placed in its own 64-byte cache line (using
+  the DMA descriptor skip length) so that cache maintenance on one
+  descriptor never touches a descriptor the DMA owns.
+
+qcom_ethqos DPDK - Poll Mode Driver Overview
+--------------------------------------------
+
+This section provides an overview of the qcom_ethqos PMD for DPDK.
+
+The PMD is probed by the DPDK platform bus and uses ``vfio-platform``
+for MMIO access and DMA mapping. The kernel recovery driver must be
+loaded first to perform clock enable and PHY reset; the PMD then takes
+over and must not be unloaded while the PMD is running.
+
+.. code-block:: console
+
+                            +-------------------+
+                            |  DPDK Application |
+                            +--------+----------+
+                                     |
+                            +--------+----------+
+                            |  qcom_ethqos PMD  |
+                            |   (librte_net_    |
+                            |   qcom_ethqos)    |
+                            +----+----------+---+
+                                 |          |
+                       +---------+--+   +---+---------+
+                       | TX Burst   |   | RX Burst    |
+                       | (DMA ch 0) |   | (DMA ch 0)  |
+                       +---------+--+   +---+---------+
+                                 |          |
+              ===================|==========|================ HARDWARE
+                            +----+----------+---+
+                            |  DWC EQoS (GMAC4) |
+                            |  MAC / MTL / DMA   |
+                            +--------+----------+
+                                     |
+                            +--------+----------+
+                            |  RGMII IO Macro   |
+                            +--------+----------+
+                                     |
+                            +--------+----------+
+                            |  DP83867 PHY      |
+                            +-------------------+
+
+Platform Bus Driver
+~~~~~~~~~~~~~~~~~~~
+
+The qcom_ethqos PMD registers as an ``rte_platform_driver``. The platform bus
+scans the kernel sysfs tree for a device whose driver alias matches
+``vfio-platform``. Two MMIO resources are consumed:
+
+- ``resource[0]``: MAC/MTL/DMA register block (``stmmaceth`` in DT)
+- ``resource[1]``: RGMII IO macro register block (``rgmii`` in DT)
+
+The kernel ``vfio-platform`` driver must be bound to the qcom_ethqos device
+before launching a DPDK application.
+
+qcom_ethqos NIC Driver (PMD)
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The qcom_ethqos PMD implements the standard DPDK ethdev API for the DWC EQoS
+MAC. It directly programs the MAC, MTL and DMA register blocks over
+the MMIO mapping provided by vfio-platform.
+
+- On probe, the PMD maps MMIO resources, sets RGMII IO
+  macro timing, programs DP83867 RGMII internal delays via MMD indirect
+  access, and registers the ethdev.
+- On ``dev_start``, the PMD enables the RGMII functional clock,
+  performs a DMA soft reset, programs AXI sysbus and per-channel burst
+  settings, sets up TX and RX descriptor rings, initialises the MAC
+  and MTL, and starts DMA.
+- Link state is polled from the DP83867 PHY using IEEE 802.3 clause-22
+  MDIO. BMSR is double-read to clear the latched link bit; live speed
+  and duplex come from PHYSTS and are programmed into the MAC at start
+  and on link change.
+
+Features
+^^^^^^^^
+
+Features of the qcom_ethqos PMD are:
+
+- Single TX queue and single RX queue on DMA channel 0
+- IPv4, TCP and UDP hardware checksum offload (TX and RX)
+- Promiscuous mode
+- MAC address set; the initial address is read from the one programmed by
+  firmware, with a random locally administered fallback
+- Link state update via DP83867 PHY MDIO (clause-22)
+- Per-queue packet and byte counters (stats_get / stats_reset)
+- Configurable ring sizes (64..1024 descriptors, default 256)
+- Non-coherent DMA support (arm64 DC CVAC/CIVAC cache maintenance)
+- DMA addressing width taken from HW_FEATURE1 (ADDR64) and checked against
+  the platform at probe with ``rte_mem_check_dma_mask()``
+
+Allowing & Blocking
+-------------------
+
+To block a qcom_ethqos device from being used by DPDK, the following EAL
+argument can be used:
+
+.. code-block:: console
+
+   <dpdk app> <EAL args> -b "platform:<device_name>" -- ...
+   e.g. -b "platform:a000000.ethernet"
+
+Supported Platforms
+-------------------
+
+- Qualcomm IQ9075 (QCS9075) — Shikra EVK (arm64)
+
+Prerequisites
+-------------
+
+- Follow the DPDK :doc:`/linux_gsg/index` to set up the basic DPDK
+  environment.
+- An arm64 cross-compilation toolchain is required to build for the
+  Shikra EVK target from an x86 host.
+- The kernel ``vfio-platform`` and ``vfio_iommu_type1`` modules must be
+  loaded on the target before launching a DPDK application.
+- The Qualcomm recovery kernel driver must be loaded first to
+  enable clocks and reset the PHY. The PMD does not perform these steps.
+- The DMA/MTL register layout (EMAC v4) and the PHY MDIO address (7, the
+  DP83867 on the Shikra EVK) are fixed in the driver and cannot be changed
+  at run time.
+
+.. note::
+
+   The qcom_ethqos PMD is supported on Linux only. It requires the platform
+   bus (``rte_bus_platform``) and ``vfio-platform`` kernel support.
+
+Driver Compilation and Testing
+-------------------------------
+
+Refer to the document :doc:`build_and_test` for details.
+
+#. Cross-compile for arm64 (from an x86 host):
+
+   .. code-block:: console
+
+      meson setup build-arm64 \
+          --cross-file config/arm/arm64_armv8_linux_gcc \
+          -Dplatform=generic
+      ninja -C build-arm64
+
+#. Bind the device to ``vfio-platform`` on the target:
+
+   .. code-block:: console
+
+      # Load required kernel modules
+      modprobe vfio
+      modprobe vfio-platform
+      modprobe vfio_iommu_type1
+
+      # Identify the device name from sysfs
+      ls /sys/bus/platform/devices/ | grep ethernet
+      # e.g. a000000.ethernet
+
+      # Bind to vfio-platform
+      echo vfio-platform > /sys/bus/platform/devices/a000000.ethernet/driver_override
+      echo a000000.ethernet > /sys/bus/platform/drivers/vfio-platform/bind
+
+      # Verify the bind succeeded
+      ls /sys/bus/platform/devices/a000000.ethernet/driver
+      # Should show: .../vfio-platform
+
+#. Running testpmd on the Shikra EVK:
+
+   .. code-block:: console
+
+      ./<build_dir>/app/dpdk-testpmd \
+          -l 0-3 -n 1 --vdev="" \
+          -- -i --portmask=0x1 --nb-cores=1 --no-flush-rx
+      .....
+      EAL: Registered [platform] bus.
+      EAL: Detected 8 lcore(s)
+      .....
+      Configuring Port 0 (socket 0)
+      Port 0: 02:02:02:02:02:02
+      .....
+      Checking link statuses...
+      Port 0 Link Up - speed 1000 Mbps - full-duplex
+      Done
+      testpmd>
+
+Limitations
+-----------
+
+Single Queue
+~~~~~~~~~~~~
+
+The qcom_ethqos PMD supports one TX queue and one RX queue only (DMA
+channel 0). Multi-queue configurations are not supported in this
+release.
+
+Single-segment Mbufs
+~~~~~~~~~~~~~~~~~~~~~
+
+Only single-segment mbufs are supported. Scatter-gather, TSO, jumbo
+frames, and multi-segment packet transmission are not supported. The
+application must ensure that ``nb_segs == 1`` for every transmitted
+mbuf.
+
+1 Gb/s Only
+~~~~~~~~~~~
+
+The MAC speed and duplex follow the PHY, but the RGMII IO macro and the
+RGMII clock rate are set up for 1 Gb/s only. Only 1 Gb/s links are
+supported. 10 and 100 Mb/s links are not, and the PMD logs a warning if the
+PHY negotiates one.
+
+No Interrupt Support
+~~~~~~~~~~~~~~~~~~~~~
+
+The PMD is polling-only. No interrupt-driven TX completion or RX
+notification is supported. The platform bus does not expose an interrupt
+to the PMD.
+
+No Secondary Process Support
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Multi-process operation is not supported. Probing the device from a
+secondary DPDK process fails with ``-ENOTSUP``.
+
+Platform Requirement
+~~~~~~~~~~~~~~~~~~~~~
+
+The qcom_ethqos PMD is supported on Linux on arm64 only. It has been tested
+on the Qualcomm Shikra EVK (IQ9075 / QCS9075 SoC). Operation on other
+platforms is not guaranteed.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..a7e4a05305 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,12 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added Qualcomm EthQoS ethernet driver.**
+
+  Added the ``qcom_ethqos`` poll mode driver for the Synopsys DesignWare
+  Enhanced Quality-of-Service (GMAC4) MAC found on Qualcomm SoCs,
+  attached through the platform bus with vfio-platform.
+
 
 Removed Items
 -------------
-- 
2.43.0

