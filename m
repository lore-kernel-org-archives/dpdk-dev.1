Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897B3606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kv1/LeBe
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E312D4069F;
	Wed,  2 Dec 2026 18:19:31 +0100 (CET)
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mails.dpdk.org (Postfix) with ESMTPS id 2BEE54067C
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:19:29 +0100 (CET)
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-170135e43c7so7327459c88.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231967; x=1796836767; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kT4fWFdpu0XAIHVnzoYoS6qYjFf58/9lyE2LXOcdSJ8=;
 b=Kv1/LeBezjw9O+wdsnVXT4mJcsFOzxymvwqa5qbA6NF7ulsCbMmTvOpjCoQxLQ1IWC
 5HFRV52YnNdIshwh7fOA5l9DCkOopt73uPr4eprtBQF09S7F8geui/js7n2wIHvTds4l
 gy5VRWu9c2FPz5AyJ2tkWLSuZLRaUChu6DmChd8ezLj88/Uq9lUOGzxrj2E1OjmDThQN
 10YMpc4P/RdNb4Zci0pXOZ8Z3EAT1o2WVcEGy1cG7J6DrnCG46jj53psIisMmCQPaJON
 IUULvTwYF9fbR3XnCL2EnCveJU+ZCprhuVuJPsxBJc5R53POj6dw6rqz7o1sPTbwsqzt
 0miw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231967; x=1796836767;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kT4fWFdpu0XAIHVnzoYoS6qYjFf58/9lyE2LXOcdSJ8=;
 b=2bjFAqlq6819hQvyYR/QQ2rkGD7c+GRFOHpxRuL8ZjlzcsdbkPf3xE0SUTrdsIf69r
 ecroPnzkLDq0EzE9h7lbkai8xfMYtGUl+Ug+ZvN9CY2HgIe1lmQDei4n9TR+Ghlp7O9c
 d/DLnFlX8tsO81wNawTYxpQXEKmUKGy/lMAHN0m+Owm1vm2UaAXu77y12zpZBPwp4mdF
 LsHMjc3HZ8dG/YvbS2s3yH3CK7eMtmVroDRA8lunG4Itso5hFAT7lDEc1we0+glHile2
 TUa7GSyZLSfZvBHoCeG/V4G6T0T6Q9hjSlOPt2HCJNOYY5cdqE6X0KndDk82tSIZJG+R
 WgLw==
X-Gm-Message-State: APuU4Z8vPGrI8uAAyBdVuluXhHO6ZbYG907M4EFwfrg5CAqW3vNSsqmD
 KAWTd+pezovRLcNkcSYlBpSkVU18+kQYh4jfz0dx+aLhYVzT7o2knqaHN+9/Uw==
X-Gm-Gg: AZFdTZdbmvnqo1LQqEqgbZ4gVAdadsZ2rf4ZYJILL/uu3uShUu9tRA/EwfajJBx7Fts
 gwSJSh13YW4PVHhoKPaOw1Kk0rCQgbJbO58kbGX6zgjqlUFlkgJd8DrY70OOqbAjfCyL3/12Lbe
 spRwB55qWtf6FUSikYna0yOMXRwyvhR0gDp8zB8hJXJ0CjX1xHEbwxZPzwv8qtZfkWN49BzbOzH
 G0+SZXI/hm37txEiMKzQ5lWcLDe92Klga9o+RPiW/gH9bQeO77UWfJzwwnjmqa+dEWOTz+UTtcd
 jhFC2YIj4MsbIpi6v7YUxSVa251Hy4sqDkW78CnQ0QLhC9xcnO/RmWiJ1a9OOvHOqAIW3QYp0Ya
 Smm4IiG1TYKPckJ+J9UUogdGgiqoBcwFlVREMLZL82+k6sdk1aLc8pJ84lnrJp5Tz3GSFY6qYg7
 3lMo3HeGV1HOz8q1IvB+uzEYNasFe6mUQWl7+3Psnc8UZsjVaDVveFJKDqVNWwSg0UFQhEEskxc
 Y/1cUsuZXjj2mhNjKrl5fHMCZJs9jat0PIkVjEpBohqV/uDsnWIfZtHfKGPbv2eh8TV6dfrPnUF
 qiChiJ8e9YXM6wkrJAzWtmnF462JPUQ9ieQ9YUc4hfu6cNjqb2MBcSt24oUtcj93wdW02B+I0+j
 Wf9KYdLOnhTpWeF7QNjQ=
X-Received: by 2002:a05:701b:2412:b0:1b5:c3a5:3e6 with SMTP id
 a92af1059eb24-1b5c3a507a8mr4090456c88.0.1796231967429; 
 Wed, 02 Dec 2026 09:19:27 -0800 (PST)
Received: from mr41p01nt-relayp04.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm97449533c88.10.2026.12.02.09.19.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 09:19:26 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v8 5/8] net/af_packet: reject invalid ring parameters at probe
Date: Wed,  2 Dec 2026 09:18:01 -0800
Message-ID: <20261202171804.50287-6-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
References: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Check them at probe next to the existing frame size test, and document
the constraints.

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 app/test/test_pmd_af_packet.c             | 41 +++++++++++++++++++++++
 doc/guides/nics/af_packet.rst             |  8 +++--
 drivers/net/af_packet/rte_eth_af_packet.c | 13 +++++--
 3 files changed, 56 insertions(+), 6 deletions(-)

diff --git a/app/test/test_pmd_af_packet.c b/app/test/test_pmd_af_packet.c
index 6a4806acc7..6a72829b6a 100644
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
+		{ pagesize, 48, 0 },		/* framesz below TPACKET2_HDRLEN */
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
@@ -1791,6 +1831,7 @@ static struct unit_test_suite af_packet_test_suite = {
 		TEST_CASE(test_af_packet_invalid_bad_iface),
 		TEST_CASE(test_af_packet_invalid_qpairs),
 		TEST_CASE(test_af_packet_frame_config),
+		TEST_CASE(test_af_packet_invalid_frame_config),
 		TEST_CASE(test_af_packet_frame_layout),
 		TEST_CASE(test_af_packet_frame_max_size),
 		TEST_CASE(test_af_packet_qdisc_bypass),
diff --git a/doc/guides/nics/af_packet.rst b/doc/guides/nics/af_packet.rst
index d7fb4162fd..93c307175a 100644
--- a/doc/guides/nics/af_packet.rst
+++ b/doc/guides/nics/af_packet.rst
@@ -27,10 +27,12 @@ Some of these, in turn, will be used to configure the PACKET_MMAP settings.
     Possible choices: hash, lb, cpu, rollover, rnd, qm (optional, default hash);
 *   ``ignore_outgoing`` - ``rte_eth_rx_burst()`` returns only incoming packets
     (optional, disabled by default);
-*   ``blocksz`` - PACKET_MMAP block size (optional, default 4096);
+*   ``blocksz`` - PACKET_MMAP block size (optional, default page size; Note:
+    multiple of page size);
 *   ``framesz`` - PACKET_MMAP frame size (optional, default 2048B; Note: multiple
-    of 16B);
-*   ``framecnt`` - PACKET_MMAP frame count (optional, default 512).
+    of 16B, at least 64B);
+*   ``framecnt`` - PACKET_MMAP frame count (optional, default 512; Note: multiple
+    of ``blocksz`` / ``framesz``).
 
 For details regarding ``fanout_mode`` argument, you can consult the
 `PACKET_FANOUT documentation <https://www.man7.org/linux/man-pages/man7/packet.7.html>`_.
diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 4b60a9b0ba..9f7f50d20f 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -1285,6 +1285,7 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 	unsigned k_idx;
 	unsigned int blockcount;
 	unsigned int blocksize;
+	unsigned int frames_per_block;
 	unsigned int framesize = DFLT_FRAME_SIZE;
 	unsigned int framecount = DFLT_FRAME_COUNT;
 	unsigned int qpairs = 1;
@@ -1371,12 +1372,18 @@ rte_eth_from_packet(struct rte_vdev_device *dev,
 		return -1;
 	}
 
-	blockcount = framecount / (blocksize / framesize);
-	if (!blockcount) {
+	/* Constraints the kernel enforces in packet_set_ring() */
+	frames_per_block = blocksize / framesize;
+	if (blocksize % getpagesize() != 0 || blocksize > (unsigned int)INT_MAX ||
+	    framesize < TPACKET2_HDRLEN || framesize % TPACKET_ALIGNMENT != 0 ||
+	    framecount % frames_per_block != 0) {
 		PMD_LOG(ERR,
-			"%s: invalid AF_PACKET MMAP parameters", name);
+			"%s: invalid AF_PACKET MMAP parameters: blocksz must be a multiple of the page size up to INT_MAX, "
+			"framesz a multiple of %d and at least %zu, and framecnt a multiple of blocksz/framesz",
+			name, TPACKET_ALIGNMENT, TPACKET2_HDRLEN);
 		return -1;
 	}
+	blockcount = framecount / frames_per_block;
 
 	PMD_LOG(DEBUG, "%s: AF_PACKET MMAP parameters:", name);
 	PMD_LOG(DEBUG, "%s:\tblock size %d", name, blocksize);
-- 
2.54.0 (Apple Git-157)

