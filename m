Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF77606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 15:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IW+szgyR
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4B43940203;
	Tue, 29 Dec 2026 16:36:27 +0100 (CET)
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by mails.dpdk.org (Postfix) with ESMTPS id 4DD1640034
 for <dev@dpdk.org>; Tue, 29 Dec 2026 16:36:26 +0100 (CET)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso2601988a91.3
 for <dev@dpdk.org>; Tue, 29 Dec 2026 07:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798558585;
 x=1799163385; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VqIjtNyYeXFdpTKLEebbqYGx0+5V0Vhp5ipOUoYv778=;
 b=IW+szgyRGpdBdpUFBSPaiZFaXTWmbmGRSIjSkJMYi5iXmmPh5OYU91fkEjG6H2KSzR
 YYLaiGtEU+IzBniOyk0wvaTg67zkbR30UYNYpDuo7TTqU8Z1h9uAijGmidOXYaWYcL1W
 gCPlfMC6c5Tb6hOb+kbQ3e0zbvPJxleQ9JStJ+9GlFFcNKcVd6p2yje4n8oQ7frH+HRc
 x8fDc5eQVXxZ0pUlvhtI9a2WTIMBs96W/8aQAOcdUflPK/zsorNnAq89EnB8NV06W+2k
 h6bi1PU8/92Z1Dh4J4/rQF8F+Lmcu0vyPHPUIzf+doZO1zz43f6LUv1d4qf2od6Z/T7G
 4F8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558585; x=1799163385;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VqIjtNyYeXFdpTKLEebbqYGx0+5V0Vhp5ipOUoYv778=;
 b=gfybDuS3gRfXRPV0/3kYX6WR5SSGg7z2QO/fQ8CJYbowxAi0QTfMoFWJNBhM8FAiL6
 s7wceRxECh93Bg77q/Bg2gAY+kHMftx+8CSZNJR4AF5SV0BMGcmwl8i9NHtIUwPbNZEw
 TYAVy24CKXrXjMjIkSLwIgzoeTBetMkvXTRVUWSCb66GSveeoggw8tQ/J3IxTvzvoSDX
 e3+9HgmQMzehdOonAbYOgLdwL3GcXTFCv+QNOliIGnce1sujBUq5O5X/SOx1j8g0lChU
 qEVIKXa3p/TFUyIA+sIAuPOgdGh2+hzH5FoEfPAqoqNEGVc/JTuPRYOVfO3ZzcCrhAPx
 Dn5Q==
X-Gm-Message-State: AB4q+uHqYERxeuNf8Ojkx6i+LG7/oVxLHZQSW3pdiOHIzZMQTtYCqq2o
 iSb0Ji4hq5yLiAkdoAqVhit09INKvEQm8Yp7Pi0G/T9NRs8rwHSdcdoZ0Am5ZUXHfdSo4SRzvYa
 QiHRLAvo=
X-Gm-Gg: AZFdTZdokJ0ffPtXjmwrClQV8neDLy4ZldjWn3i7BC4q+B06BnzvzYwEfEXHvfWDPpi
 f21lr22Agpr252iSJ3j+SuyAQ6QYIBY8dvNrnFtACItZ4dRi78fhstPvgqE3QU1uPvVsGPt8PDI
 D9bvTO3EVpe2zG08pp3DrRKQFJdVagmZKA9mo4TT5+m5VOkoPGcrzW3IUP5KvYW4ZCKqAowVvqJ
 5wFnVOhl2Sq/UkUWMkJ3wjfFDy3rqG64Zmsytt3cBtl3kqkGdh1xhSt9yIGJKc7lKFjDgQxx1+P
 v8L6HBCVaqma7bsePyhScyAv7Wvv6hGkABkDSqt/dxYHK6tHuh4kwf/LwooapljbiAO1oSkIm3D
 xvGrFfgnkNcQAlvJwGS7IvRI/EO0mGBlGSUKoPqVSXm+IfTtRPoxwbMbsZoFXiUhoqKkJ4FfOxb
 d+Em+oAms92PnsoX4g+SBV+QY0OJYnlTJI7loZ3MFCXWW65mnTUxj+WpOZIgwNe/0t1iA4uIEir
 3MPPsCGJvqUqsvxmx9gr30VFaXre4F/b8nfj3J10uHIFPjNHaBXqPAYoHbsx3yRdAOGRFrSOXtN
 yHNaCErdAL6se4VhJivAWRrcgFIOHQSqokVwxK2uA6F6YC7QYv01kBN9PseRP+e7dOzQGbJovGr
 E1ZCOUEVLj7wlNaJ37D2MeuopnWgkS5rhNf4=
X-Received: by 2002:a17:90b:3b8f:b0:3b5:dd3e:92a3 with SMTP id
 98e67ed59e1d1-3bbbbbd1f99mr18010900a91.67.1798558584653; 
 Tue, 29 Dec 2026 07:36:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm23259976b3a.35.2026.12.29.07.36.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:36:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [RFC] net/tap: deprecate TUN device support
Date: Tue, 29 Dec 2026 07:36:20 -0800
Message-ID: <20261229153620.3066183-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The net_tun vdev presents an L3-only kernel interface as an ethdev.
Packets carry no Ethernet header, so the MAC address, promiscuous
and allmulti modes, the flow API and most offloads advertised by the
shared TAP code have no meaning for it. Apart from the common
read/write datapath, the mode adds little over the TAP PMD, and no
test creates a net_tun device.

Review also turns up long standing bugs on the TUN paths. Closing a
TUN port decrements tap_devices_count and unregisters an IPC handler
that only the TAP probe ever registered, so any secondary process
using TUN has been broken since commit c9aa56edec8e ("net/tap: access
primary process queues from secondary") in 2018. A bug that old and
that visible suggests the mode has no real users.

Announce the deprecation, and log a warning when a net_tun device is
probed. Applications wanting a kernel L3 interface can use the TAP
PMD with kernel routing.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 doc/guides/nics/tap.rst              |  5 +++++
 doc/guides/rel_notes/deprecation.rst | 10 ++++++++++
 drivers/net/tap/rte_eth_tap.c        |  3 +++
 3 files changed, 18 insertions(+)

diff --git a/doc/guides/nics/tap.rst b/doc/guides/nics/tap.rst
index f01663c700..bc9213f020 100644
--- a/doc/guides/nics/tap.rst
+++ b/doc/guides/nics/tap.rst
@@ -75,6 +75,11 @@ But this behavior can be overridden by the use of the persist flag, example::
 TUN devices
 -----------
 
+.. note::
+
+   TUN device support is deprecated and will be removed in a future release.
+   Use the TAP PMD with kernel routing instead.
+
 The TAP device can be used as an L3 tunnel only device (TUN).
 This type of device does not include the Ethernet (L2) header;
 all packets are sent and received as IP packets.
diff --git a/doc/guides/rel_notes/deprecation.rst b/doc/guides/rel_notes/deprecation.rst
index c4b5c6db2e..c1b42681df 100644
--- a/doc/guides/rel_notes/deprecation.rst
+++ b/doc/guides/rel_notes/deprecation.rst
@@ -114,3 +114,13 @@ Deprecation Notices
 * bus/vmbus: Starting DPDK 25.11, all the vmbus API defined in
   ``drivers/bus/vmbus/rte_bus_vmbus.h`` will become internal to DPDK.
   Those API functions are used internally by DPDK core and netvsc PMD.
+
+* net/tap: The TUN device support (the ``net_tun`` vdev) is deprecated
+  and will be removed in a future release.
+  Beyond the datapath it shares with the TAP PMD, the L3 mode does not
+  fit the ethdev model: packets have no Ethernet header, so the MAC
+  address, promiscuous mode, flow API and most offloads are meaningless.
+  Bugs that would break any multi-process user of TUN have gone
+  unreported for years, indicating the mode has no real users.
+  Applications needing a kernel L3 interface should use
+  the TAP PMD together with kernel routing instead.
diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index 0476a327a1..3866c17fc6 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -2521,6 +2521,9 @@ rte_pmd_tun_probe(struct rte_vdev_device *dev)
 	params = rte_vdev_device_args(dev);
 	memset(remote_iface, 0, IFNAMSIZ);
 
+	TAP_LOG(WARNING,
+		"TUN device support is deprecated and will be removed in a future release");
+
 	if (rte_eal_process_type() == RTE_PROC_SECONDARY &&
 	    strlen(params) == 0) {
 		eth_dev = rte_eth_dev_attach_secondary(name);
-- 
2.53.0

