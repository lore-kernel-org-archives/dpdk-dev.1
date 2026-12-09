Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FFD606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPU3XJ6k
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 345C142792;
	Wed,  9 Dec 2026 07:33:10 +0100 (CET)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by mails.dpdk.org (Postfix) with ESMTPS id F11904021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:07 +0100 (CET)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f045b921caso3911695ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797986; x=1797402786; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vQmg8Mqayfhjm5YQ4TTroTI8zHPPwMHI9yXHDIyl/IU=;
 b=oPU3XJ6k+nwuNB+KC5sDvGwC2Fj7E4lwz0vz38haJ7VD1i7aTHyNlNIhb4SE8YbuBM
 AEtw1ssR6ctdsx1FXesMdAs1epwOPA217ZPe3dp2Z/UIq6ctaPfRS2Yg/1rToB/QbAK0
 p72zKbgau66EMuD9opj0DcgXvSQsJckvyzFYjwShE148kCkMbLdMA7EQlH2CIQMolgEc
 +Ou3OnHtxovSjPPzeXR9O3y5BE8V5iD+kROE5Wr0Ey5mnmsqD3gKLuR18KqksgKC/1q/
 8aQyKTBlcn3+SLknoIOtls0HlulLtzPuQiQ6MxnL5KXnvCn7pI2j+Wd77bYKql91yZ6m
 YPDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797986; x=1797402786;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vQmg8Mqayfhjm5YQ4TTroTI8zHPPwMHI9yXHDIyl/IU=;
 b=Gbn9P4WgxNSTCWWrylmskv+JW3yiRPmsMlfYMJfkCRtCU37iR2ZlYWJNHjJ3YhGmiY
 IXmboTZwEJw6vAHp9sDHYmuwAspg7qcgCi7pj/QAvG5+cjfZGNZV8/jDaqf9/dJTSC8b
 mkUS65tPYetsr7tHFmTNIbczU3zWW+Q81FHxuntJOlFX9F9ZbgcGrScA3iiQX1m8D5Kr
 gaj9XsoDKeB6IlAz5sKmz8dijpo/M1ymPmRF+FiRiusYGo0GSVTJGzrWCVuiTrSyCEtQ
 bA+gaXP6Vsz026A5y3+yDTgopDrhLNwa0muwccpZ7qQPn9zF++4TydqnTUeMYZnF5Gdx
 ZKLw==
X-Gm-Message-State: AB4q+uEMdeZ1zLeCfoMpprnZg3g7RjI7757oASAy+8CXO1Cf2wEYZ15d
 obm8VvgaZvJd7Wl6PosWA/FfkCPSKS5FBHyzyKui9ydRbFjesQREhlmTDqwuXw==
X-Gm-Gg: AZFdTZdS/yjO0w/SrYiltXuPpXUP9tt4OoqcWHGRp2Z6V3sMebrTxPT0zRGjjY0RBfI
 8jv5a+qG2CBPyHDBRLzhbCc2emSqxgH0d6uooFpzTT38NfgixjTdNB9kb75icg0zi6sGdK1c+v+
 lvzpYE2x4R0BvzVkHWJBnajmxzSBfami/rHIk0w1aGHGYiJClBRL+A6VVwbZef6o9SXTNtEj0sd
 hHy5irW+6kL6hgGrWI0/jP/f1w2yoOU9GMxm+QjBG/c/o17jZ9LdFwuz8tfBowlRcs3qFJqZVKL
 7qQt56SJeNsqBldLsz0YJG5ZlCNMQ5tTUjhGSKGbjUg9N1kcqmo67CVV7UAn6JSXEio4sKaDlWh
 lo2LatT1BPfdPTfxnYDP2N/QmO0ik1hiuXFZ7wm2Q29sJf+mnOfi7cGnSJkcoY/RCBgItDs9SCV
 tIhrTnZ1dlabvr2uTihT7jT8CfcHa2r3xwsi114II+mffEcrt/qQz/Vm+CZ2hG39YnHnbVRTjQ6
 jk12kBfZ9zdUFfKCjDd01V/ESxRW6veSLy5Uw8nbG4F8riFB3HsIRmT/HAAee8FmqDh78y062mQ
 MyE+COZlrg7JUFuxQ9OI+Nvef+p3tdnazz21+v2UJUFI3mbivUM/n1HE4F9YTKGaUku+J4NKIbz
 kVHoU603wBO6+2uMuuNO+YED7r006+UWh9XjMlwEGg4c4hmArxHHGZZDW+/Rg
X-Received: by 2002:a17:903:2ec3:b0:2f0:e841:2e62 with SMTP id
 d9443c01a7336-2f42c59624bmr20965425ad.56.1796797986350; 
 Tue, 08 Dec 2026 22:33:06 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.04
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:05 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v12 5/7] net/af_packet: reject invalid ring parameters at probe
Date: Tue,  8 Dec 2026 22:32:56 -0800
Message-ID: <20261209063258.56468-6-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209063258.56468-1-scott.k.mitch1@gmail.com>
References: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
 <20261209063258.56468-1-scott.k.mitch1@gmail.com>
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
the 32-bit mmap() length wraps, with one error message per parameter,
and document the constraints.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 41 +++++++++++++++++++++++
 doc/guides/nics/af_packet.rst             | 23 +++++++------
 drivers/net/af_packet/rte_eth_af_packet.c | 28 +++++++++++-----
 3 files changed, 73 insertions(+), 19 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index cb15536e41..117b2cc8cc 100644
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
index d7fb4162fd..153296236d 100644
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
@@ -55,13 +58,11 @@ own pre-requisites, it should be noted that the inner workings of PACKET_MMAP
 should be carefully considered before modifying some of these options (namely,
 ``blocksz``, ``framesz`` and ``framecnt`` above).
 
-As an example, if one changes ``framesz`` to be 1024B, it is expected that
-``blocksz`` is set to at least 1024B as well (although 2048B in this case would
-allow two "frames" per "block").
+As an example, ``blocksz`` must be a multiple of the page size, so with 4KB
+pages a ``blocksz`` of 4096B holds two "frames" of 2048B in each "block".
 
-This restriction happens because PACKET_MMAP expects each single "frame" to fit
-inside of a "block". And although multiple "frames" can fit inside of a single
-"block", a "frame" may not span across two "blocks".
+A "frame" must fit inside a "block". Several "frames" can share a "block", but
+a "frame" may not span two "blocks".
 
 For the full details behind PACKET_MMAP's structures and settings, consider
 reading the `PACKET_MMAP documentation in the Kernel
@@ -79,8 +80,8 @@ Set up an af_packet interface
 -----------------------------
 
 The following example will set up an af_packet interface in DPDK with the
-default options described above (blocksz=4096B, framesz=2048B and
-framecnt=512):
+default options described above, on a system with 4KB pages (blocksz=4096B,
+framesz=2048B and framecnt=512):
 
 .. code-block:: console
 
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 4a7d405d6f..ee720410d7 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -1295,6 +1295,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	unsigned k_idx;
 	unsigned int blockcount;
 	unsigned int blocksize;
+	unsigned int frames_per_block;
 	unsigned int framesize = DFLT_FRAME_SIZE;
 	unsigned int framecount = DFLT_FRAME_COUNT;
 	unsigned int qpairs = 1;
@@ -1381,19 +1382,30 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 		return -1;
 	}
 
-	/* A frame must hold a minimum Ethernet frame after the Rx offset */
-	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN) {
-		PMD_LOG(ERR, "%s: framesz %u below minimum %zu", name, framesize,
+	/*
+	 * Constraints the kernel enforces in packet_set_ring(), room for a minimum
+	 * Rx frame, and the Rx + Tx rings fitting the 32-bit mmap() length below.
+	 */
+	if (blocksize % getpagesize() != 0 || blocksize > (unsigned int)INT_MAX) {
+		PMD_LOG(ERR, "%s: blocksz %u must be a multiple of the page size, below 2GB",
+			name, blocksize);
+		return -1;
+	}
+	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN ||
+	    framesize % TPACKET_ALIGNMENT != 0) {
+		PMD_LOG(ERR, "%s: framesz %u must be a multiple of %d, at least %zu",
+			name, framesize, TPACKET_ALIGNMENT,
 			ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN);
 		return -1;
 	}
-
-	blockcount = framecount / (blocksize / framesize);
-	if (!blockcount) {
-		PMD_LOG(ERR,
-			"%s: invalid AF_PACKET MMAP parameters", name);
+	frames_per_block = blocksize / framesize;
+	if (framecount % frames_per_block != 0 ||
+	    (uint64_t)blocksize * (framecount / frames_per_block) > UINT_MAX / 2) {
+		PMD_LOG(ERR, "%s: framecnt %u must be a multiple of %u, ring below 2GB",
+			name, framecount, frames_per_block);
 		return -1;
 	}
+	blockcount = framecount / frames_per_block;
 
 	PMD_LOG(DEBUG, "%s: AF_PACKET MMAP parameters:", name);
 	PMD_LOG(DEBUG, "%s:\tblock size %d", name, blocksize);
-- 
2.54.0 (Apple Git-157)

