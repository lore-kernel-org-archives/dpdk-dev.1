Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA5D606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWdXfKBK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 15D6D4111C;
	Tue,  8 Dec 2026 09:25:34 +0100 (CET)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by mails.dpdk.org (Postfix) with ESMTPS id EEFD341133
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:25:31 +0100 (CET)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-386d1859e1cso642241eec.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796718330; x=1797323130; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PcTYs3s8lalnOY/bplTPNg3lM9hW6aKzolPG7758J+o=;
 b=PWdXfKBKhOZN3UoIELgr4YeSp7j3R8rV3ltQi8UOrmfL3sGlcigmLPAJEWyFXGE2s/
 TGG2uOUx87DuSeFZsm4UoZZPUceUIOXd4r3utTcRXEYO85MXfyoHWAk2KmlEeQqWEUKi
 78w1gM3TLZfSu4PZNiF+SnCFTfv6yY2Rbz8bq8RMUBPeSLCjgvJ0fRX4SBD6nRTtTshU
 DW41lREP7qSLBMCil5dR7l517m020VeTxL82kOovPJ0vuet9KCp0uQMxDv38/oH7fR15
 fCmPGCQ8Leag5qdmAWlwqyWdm3BuJjeUC1DeI/zkLQx5wjJ+nFXM3weQj1wYVlkTsbv3
 wWhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718330; x=1797323130;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PcTYs3s8lalnOY/bplTPNg3lM9hW6aKzolPG7758J+o=;
 b=B4pDaxNnMmu2ij2y9itonzcy0BOPMrTarzmEyaieyUD0z2NKRBotPFAj5YURwrEHz3
 UpNE7V7CkyZeyDcqtusiu8Ck6m3PvdGv5WvZ8G9tumR/gStSxZz+lKiC3VQwDTLtfbYm
 wnH6/vsgD3i4lywXDR4gm1ei2J75IkSVpBHsNdPetNO3nXla0HG4aoVeHcVlDCegoI+t
 6YbLyDJ14/9N+psuOxrA0iYxD303CmO41jKtqZTm5rDDkOtGLuo1ZwqURfasyE3o0wy5
 j2jEuz2iwomD0SMpvxUlfN1+rIqx6g+9zPXmVazNS4biCdUSCimWFVfpt2MCAM8xIrz5
 ekIQ==
X-Gm-Message-State: AB4q+uG1B7ipeueA0k0GHAAHtTOblAno7a6IVU84DZQwb5/waDHNuzYA
 iE157tpCgQgi+UuWFkRFhW0s3qVFgmw0tGmgbWAPc6aH+OLFpnrsgmOCyosVCw==
X-Gm-Gg: AZFdTZdZ6rg2iDA7BewKrAQ9ZiwhukAibKutB460Y0VKGQFrJ0qg0i43oZlC4wJLvko
 0EY8MAwqUkC4rX9GOPeywWqiLfp6dAB/waZtlOHhMmVMBQhfDXZG/3Z6ml/yztko2+lJLc1raNe
 OheTvAIvmX/2S5b0VjvId+yvkr2cfSUSOk8sJTsCtB62AQDsrBZcBBLrnpaJj/84S1KIds4UxX2
 MW748VYCVHEhzRgg4xo8yti6bGuW0Xhnfe7FT7lJDAQCyRhhqhc7HHduVHsj1OWWPoNESrd1QT/
 geAWopeU7S4b5WjCqbQpWQRlvElfT/LyB4838/+4yHt1KZ6LA8zXx7efxPU1n6FkNxqIyIpQ5Wq
 O4vEf13628ByEgkDoeT+5IFS2FZ5prqHjmJzX1XNuknQBGeJFghlR25qkNzVpmlduXIu2EP/oBe
 exyk0t1gYL3P3dxU1WnzHumrHgoPPHMQY8+ChnSgxbjYFLlp7Pm2jTI2bFjsYG5NKxafCphdYrM
 PxRleeUJm/4egmyhNJjCSfZQGfBl2DrSZaK0h47gsI6M9fXlUn6lKs//u+2icFnYSqBlD9KC2+Z
 7Xvd1ET+CVJ1VduO+DAiQkVGocqga3+vo00hDzmrqcaNoCxMhR/GtFz4dVd2bNpja0NlGjn8HAD
 C9KtAlRvrd7aSwYaZ3Yin0k64mfvcPJY=
X-Received: by 2002:a05:7300:c00f:20b0:386:9618:309c with SMTP id
 5a478bee46e88-389ac064069mr2253589eec.22.1796718330182; 
 Tue, 08 Dec 2026 00:25:30 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c6a6sm51371395eec.5.2026.12.08.00.25.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 00:25:29 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v11 5/8] net/af_packet: reject invalid ring parameters at probe
Date: Tue,  8 Dec 2026 00:24:56 -0800
Message-ID: <20261208082459.27417-6-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel rejects a ring whose block size is not a multiple of the
page size or exceeds INT_MAX, whose frame size is smaller than
TPACKET2_HDRLEN or not a multiple of TPACKET_ALIGNMENT, or whose frame
count is not a multiple of frames per block. Probe accepted these and
failed later in setsockopt(PACKET_RX_RING) with only EINVAL.

Check them at probe next to the existing frame size test, together with
the minimum frame size for Rx and a ring size limit of 2GB, above which
the 32-bit mmap() length wraps, and document the constraints.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 41 +++++++++++++++++++++++
 doc/guides/nics/af_packet.rst             | 18 +++++-----
 drivers/net/af_packet/rte_eth_af_packet.c | 24 +++++++------
 3 files changed, 65 insertions(+), 18 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index dbfd224e62..f03d904cb6 100644
--- a/app/test/test_pmd_af_packet.c
+++ b/app/test/test_pmd_af_packet.c
@@ -1256,6 +1256,46 @@ test_af_packet_frame_config(void)
 	return TEST_SUCCESS;
 }
 
+/*
+ * Test: Ring geometry the kernel would reject is refused at probe
+ */
+static int
+test_af_packet_invalid_frame_config(void)
+{
+	const unsigned int pagesize = getpagesize();
+	/* framecnt 0 means one block, so only the named constraint is broken */
+	const struct {
+		unsigned int blocksz, framesz, framecnt;
+	} bad[] = {
+		{ pagesize + 2048, 2048, 0 },	/* blocksz not a multiple of the page size */
+		{ 1u << 31, 2048, 0 },		/* blocksz above INT_MAX */
+		{ pagesize, 64, 0 },		/* framesz too small for a minimum Rx frame */
+		{ pagesize, 2040, 0 },		/* framesz not a multiple of TPACKET_ALIGNMENT */
+		{ pagesize, 2048, pagesize / 2048 + 1 }, /* framecnt not a block multiple */
+	};
+	char devargs[128];
+	unsigned int i, framecnt;
+	int ret;
+
+	if (!tap_created) {
+		printf("SKIPPED: TAP interface not available (need root)\n");
+		return TEST_SKIPPED;
+	}
+
+	for (i = 0; i < RTE_DIM(bad); i++) {
+		framecnt = bad[i].framecnt != 0 ? bad[i].framecnt :
+			   bad[i].blocksz / bad[i].framesz;
+		snprintf(devargs, sizeof(devargs), "iface=%s,blocksz=%u,framesz=%u,framecnt=%u",
+			 TAP_DEV_NAME, bad[i].blocksz, bad[i].framesz, framecnt);
+		ret = rte_vdev_init("net_af_packet_bad_frame", devargs);
+		if (ret == 0)
+			rte_vdev_uninit("net_af_packet_bad_frame");
+		TEST_ASSERT(ret != 0, "Expected failure with %s", devargs);
+	}
+
+	return TEST_SUCCESS;
+}
+
 /*
  * Test: Qdisc bypass configuration
  */
@@ -1831,6 +1871,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_invalid_bad_iface),
 		TEST_CASE(test_af_packet_invalid_qpairs),
 		TEST_CASE(test_af_packet_frame_config),
+		TEST_CASE(test_af_packet_invalid_frame_config),
 		TEST_CASE(test_af_packet_frame_layout),
 		TEST_CASE(test_af_packet_frame_max_size),
 		TEST_CASE(test_af_packet_qdisc_bypass),
diff --git a/doc/guides/nics/af_packet.rst b/doc/guides/nics/af_packet.rst
index d7fb4162fd..d46fd23b9a 100644
--- a/doc/guides/nics/af_packet.rst
+++ b/doc/guides/nics/af_packet.rst
@@ -27,10 +27,13 @@ Some of these, in turn, will be used to configure the PACKET_MMAP settings.
     Possible choices: hash, lb, cpu, rollover, rnd, qm (optional, default hash);
 *   ``ignore_outgoing`` - ``rte_eth_rx_burst()`` returns only incoming packets
     (optional, disabled by default);
-*   ``blocksz`` - PACKET_MMAP block size (optional, default 4096);
+*   ``blocksz`` - PACKET_MMAP block size (optional, default page size; Note:
+    multiple of page size, less than 2GB);
 *   ``framesz`` - PACKET_MMAP frame size (optional, default 2048B; Note: multiple
-    of 16B);
-*   ``framecnt`` - PACKET_MMAP frame count (optional, default 512).
+    of 16B, at least 144B);
+*   ``framecnt`` - PACKET_MMAP frame count (optional, default 512; Note: multiple
+    of ``blocksz`` / ``framesz``, and each ring, ``blocksz`` times the number of
+    blocks, must be less than 2GB).
 
 For details regarding ``fanout_mode`` argument, you can consult the
 `PACKET_FANOUT documentation <https://www.man7.org/linux/man-pages/man7/packet.7.html>`_.
@@ -55,9 +58,8 @@ own pre-requisites, it should be noted that the inner workings of PACKET_MMAP
 should be carefully considered before modifying some of these options (namely,
 ``blocksz``, ``framesz`` and ``framecnt`` above).
 
-As an example, if one changes ``framesz`` to be 1024B, it is expected that
-``blocksz`` is set to at least 1024B as well (although 2048B in this case would
-allow two "frames" per "block").
+As an example, ``blocksz`` must be a multiple of the page size, so with 4KB
+pages a ``blocksz`` of 4096B holds two "frames" of 2048B in each "block".
 
 This restriction happens because PACKET_MMAP expects each single "frame" to fit
 inside of a "block". And although multiple "frames" can fit inside of a single
@@ -79,8 +81,8 @@ Set up an af_packet interface
 -----------------------------
 
 The following example will set up an af_packet interface in DPDK with the
-default options described above (blocksz=4096B, framesz=2048B and
-framecnt=512):
+default options described above, on a system with 4KB pages (blocksz=4096B,
+framesz=2048B and framecnt=512):
 
 .. code-block:: console
 
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 23d28dd5c6..3235588b74 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -1294,6 +1294,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	unsigned k_idx;
 	unsigned int blockcount;
 	unsigned int blocksize;
+	unsigned int frames_per_block;
 	unsigned int framesize = DFLT_FRAME_SIZE;
 	unsigned int framecount = DFLT_FRAME_COUNT;
 	unsigned int qpairs = 1;
@@ -1380,19 +1381,22 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 		return -1;
 	}
 
-	/* A frame must hold a minimum Ethernet frame after the Rx offset */
-	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN) {
-		PMD_LOG(ERR, "%s: framesz %u below minimum %zu", name, framesize,
-			ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN);
-		return -1;
-	}
-
-	blockcount = framecount / (blocksize / framesize);
-	if (!blockcount) {
+	/*
+	 * Constraints the kernel enforces in packet_set_ring(), room for a minimum
+	 * Rx frame, and the Rx + Tx rings fitting the 32-bit mmap() length below.
+	 */
+	frames_per_block = blocksize / framesize;
+	if (blocksize % getpagesize() != 0 || blocksize > (unsigned int)INT_MAX ||
+	    framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN ||
+	    framesize % TPACKET_ALIGNMENT != 0 ||
+	    framecount % frames_per_block != 0 ||
+	    (uint64_t)blocksize * (framecount / frames_per_block) > UINT_MAX / 2) {
 		PMD_LOG(ERR,
-			"%s: invalid AF_PACKET MMAP parameters", name);
+			"%s: invalid AF_PACKET MMAP parameters: blocksz=%u framesz=%u framecnt=%u",
+			name, blocksize, framesize, framecount);
 		return -1;
 	}
+	blockcount = framecount / frames_per_block;
 
 	PMD_LOG(DEBUG, "%s: AF_PACKET MMAP parameters:", name);
 	PMD_LOG(DEBUG, "%s:\tblock size %d", name, blocksize);
-- 
2.54.0 (Apple Git-157)

