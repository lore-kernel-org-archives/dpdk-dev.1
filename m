Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0631606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6v8vwG5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E803F40A87;
	Thu,  3 Dec 2026 17:43:36 +0100 (CET)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mails.dpdk.org (Postfix) with ESMTPS id D4FF340691
 for <dev@dpdk.org>; Thu,  3 Dec 2026 17:43:33 +0100 (CET)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b589050416so8202335c88.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 08:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796316212; x=1796921012; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=E6v8vwG5tFdrqv5qVgpRUqYsiGIXDmU2wUb6DYd9hyhUVtZ1lBO+mZ0fY/GpR6gpAK
 o+69hGh84oBwg1FYsT5om76Y7ckWIEsftbT0Ctpi9muqSf3+Br3Ycp8lt+qgpupheveh
 653r14LUoUtMp+SG0trI2qf3RwHcPTdonsTQ8PZIDB9W8KusB9dj7H/K/5Wrg0AlHxwq
 zXLmw5mjzZBpBVudSyq2p5UVUMJWKtks1o2Tzc+VADGqSq8mMZN9IelVmIf2krjIn/x6
 Lz/8AeuEB31I/jS6rGuonKjysDB2Qsav7n9zU7f+JtlmNZzPDH4GYqHFzgpeb5g6d3vc
 4SKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796316212; x=1796921012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=esfE6vtB7+Xlh80IIk+PtIFoxZPMr/DmvVOduHdZEIv5Pp5BQtIBj1luGSN1ynZNKi
 tNQNe8IuCadtol4wzjxJZBZiQy7bc1hVQsXz3z4xJdd2PVOfKcGIs1ZzPpkRWUJ/Pi8i
 CV8X2I9FIARy324AwPHkcOeJ+Jc8NsHsBq9FoRTTULchJoIFWxQPZBcxH63mRDBM5Nkg
 PKav2N5ie9Bfi5nk2q/FtWOA+9Dxw8ax1QcynubvCaTKUEcyJZCzoRyPvfcZSEOYlGkP
 eWJBXmXS9Nuz6O6N40J7eMTNpA1Y76h9tfizSgcmSKWupelvJo1YuJ6tCiYobTV6ZnrK
 cxJQ==
X-Gm-Message-State: APuU4Z9EWqAY0oy77QpNcIK8XPN+5NOdnDNnDUZzjMf7qsqUCnnAj0uK
 w906hSpug2UezpkzdmqgIrfSVi+ePZenUzsoU5XZQwmqRFw5vFDvyQzLSpytEA==
X-Gm-Gg: AZFdTZd44Of6khTEfZGGSgbVxKSie3fl67qX1NoP9j96eFhX1EU3I8V0LWJJlXGP5eY
 4zem6dz6TUiB2Uvo3v8GXiE3fgphnT7OF3d5wl3uwy7nilLFKjrTx/aQU/NcqV1W2A/R1W5LtlZ
 HZPEXwD8aJM5KoRH0lDlKeXSEQHgGv9ZzYLfky1gc4XEF8r7z7oGmZZ2NlqIF9qDVch5dmnkc6S
 6lkqsXBS/MT1AR6JnAjg41hQLcqp/aU+uACh9b7ux34Jnda8NVBvChN2dXwkAs6LDbkD4Fb2MFX
 28eALwjgeZsmNFogRSQMBcX/+WObzWMZCf5OePjOS/3gZXVuDXMupBNMeVUvEnbAIsOBLr01vo/
 2+YvnmzfejkHyv1OxQi0xbx2Vq+ehtLFOhnmHOtkZtfzvDlBSjkigxeUDCEAsO66Q+zu8JxMWog
 gILONN0YzOczWSMHFT8eH/yh8IoxOUe8p+dFlcN1sfqYCh058BD4sdFMNj4Umgci28r6yok8upT
 etjn0SfagfUPJlmiT9cXuZMkaS/G30AcGceTlCiNT7D6e0M61CKZFZarFswWjddYcz1NjbYJpZf
 eprGAlXCq4vIyz+a0pKqMj4gWe1RDBpmaQJlGqRliymGf4+4BP/A7Iy1HIqVloP6QqrhlIHjSmO
 zbLiQjmYLnOba8s+PxyJVS1YRwpS7TfmvStDnbqOEYx6n5jQ/4L5orhr1tF0=
X-Received: by 2002:a05:693c:8959:10b0:387:435c:c223 with SMTP id
 5a478bee46e88-387435cc4bemr2059170eec.32.1796316212010; 
 Thu, 03 Dec 2026 08:43:32 -0800 (PST)
Received: from mr55p01nt-relayp03.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385677c0c1dsm146280665eec.21.2026.12.03.08.43.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 08:43:31 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v9 2/8] net/af_packet: fix frame address with unused block tail
Date: Thu,  3 Dec 2026 08:42:05 -0800
Message-ID: <20261203164211.48531-3-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261203164211.48531-1-scott.k.mitch1@gmail.com>
References: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261203164211.48531-1-scott.k.mitch1@gmail.com>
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

The kernel lays out ring frames per block (packet_lookup_frame()), so
when the block size is not a multiple of the frame size each block ends
with unused space. The driver assumed frames were contiguous across the
whole ring, so every frame after the first block was read and written
at the wrong offset.

Compute frame addresses the same way the kernel does.

Fixes: 364e08f2bbc0 ("af_packet: add PMD for AF_PACKET-based virtual devices")
Cc: linville@tuxdriver.com
Cc: stable@dpdk.org

Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 drivers/net/af_packet/rte_eth_af_packet.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/af_packet/rte_eth_af_packet.c b/drivers/net/af_packet/rte_eth_af_packet.c
index 9b997478c6..2c7175adc5 100644
--- a/drivers/net/af_packet/rte_eth_af_packet.c
+++ b/drivers/net/af_packet/rte_eth_af_packet.c
@@ -909,6 +909,16 @@ get_fanout(const char *fanout_mode, int if_index)
 		return PACKET_FANOUT_INVALID;
 }
 
+/* Address of ring frame i, as computed by the kernel's packet_lookup_frame() */
+static uint8_t *
+tpacket_frame_addr(uint8_t *map, const struct tpacket_req *req, unsigned int i)
+{
+	unsigned int frames_per_block = req->tp_block_size / req->tp_frame_size;
+
+	return map + (size_t)(i / frames_per_block) * req->tp_block_size +
+		(size_t)(i % frames_per_block) * req->tp_frame_size;
+}
+
 static int
 rte_pmd_init_internals(struct rte_vdev_device *dev,
 		       const int sockfd,
@@ -1132,7 +1142,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 		if (rx_queue->rd == NULL)
 			goto error;
 		for (i = 0; i < req->tp_frame_nr; ++i) {
-			rx_queue->rd[i].iov_base = rx_queue->map + (i * framesize);
+			rx_queue->rd[i].iov_base = tpacket_frame_addr(rx_queue->map, req, i);
 			rx_queue->rd[i].iov_len = req->tp_frame_size;
 		}
 		rx_queue->sockfd = qsockfd;
@@ -1149,7 +1159,7 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
 		if (tx_queue->rd == NULL)
 			goto error;
 		for (i = 0; i < req->tp_frame_nr; ++i) {
-			tx_queue->rd[i].iov_base = tx_queue->map + (i * framesize);
+			tx_queue->rd[i].iov_base = tpacket_frame_addr(tx_queue->map, req, i);
 			tx_queue->rd[i].iov_len = req->tp_frame_size;
 		}
 		tx_queue->sockfd = qsockfd;
-- 
2.54.0 (Apple Git-157)

