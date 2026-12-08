Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE95606A680
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEpjrr26
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A2DFE410D2;
	Tue,  8 Dec 2026 09:25:17 +0100 (CET)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 181E841060
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:25:16 +0100 (CET)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-33fb4680717so5327570eec.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796718314; x=1797323114; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=tEpjrr26LX292GseJd4OJNxqiY2KD4697NbAwixSypseCiv7eP/MlUq7OGV6okWWZc
 M3jjaaLAY8SoFhTZz2kS+FbrV7ONPxx+ZMrRqgv85o4Gfuf3ZDEve/8uuC2Zny8bq5GJ
 MiqdyC60xLf0pp2x3hPTwuIQikkiSzhQNtqRQ6q8lneozG7L0b8QW+ZM95OvMQa6Fio5
 9lAYTdILemh1DdLHdMPZ90SThWcdk3JaAyDTb2eEpG1HfGR+HO67/f/Y7oDJRThLtdel
 BlZKW3cQKBUB4V2sJvaVkYOuOXMfWob2qqxTHXHpaKZr+PiuOn5BxOchZ5Myo5YSnMrQ
 XgKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718314; x=1797323114;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GtieKLgSQn820R2uJyLcs9MtddUpF55QWIQW/4m7gxs=;
 b=ipDfu6KXzdpLWkPIwCZDUbrcf+M2YtQ/9RE0YDV+iXFyKLUGyKlGRBbA/5aLdymUe3
 zhpTuH1fJA0YWSmlmAhK8SlUk7szsMsUyupP7ys71TCeDcmE83xSeLlCVuyVwBh9TDjh
 8fGLKayajhMQ4RiPncPixT/DotihQN8pNsXc4m7t69aRTjP8Cw5lmpLpzbxZH3r9lWgL
 uY9LxrobkDalXadp9L+/70ZkTUhK4Xtwmrbvj56bxH9w/c9Lgzz04tG1tx53vdymJU3a
 ZfeEsxrPBj2O3006Rrjs6p6TOC3pZg3jVSVwU68SQH8j5moevGf6ePhfOFd35AHsWzY3
 ScJw==
X-Gm-Message-State: AB4q+uGmPrXj+24ZNFO+YGAHntqyXRSz6B6QvXO1RSWYs17mza2rc741
 9vbIhIoJYwXR08B2usPVvImtdiXlkbKc4VTDKLWoqOoyUKFRTtSf6PGFZSItAQ==
X-Gm-Gg: AZFdTZdtAzbM1HT023nDw7vDC3uXIAzv6mmSoRes23cDALg/E9ssorLZo5AQRZvspaa
 WvMlytXBXaUaLAB2iTdxtXJkWwhzBfO0JBSkmtuGE3rW/rM0B3gx3jzy1CFPznYBfGxhtsv0bhz
 i0r+sIlLYD4AkplaaPc+wzYH1X+m4ilc9oMO671TdpowPmtO/IFWn+BHce93PYwix0h0d+Uw98T
 mVnR/zU+bK8khK2WvZMo0lFLUYjX9LJ2XwfiEN10hy+aC5BRatxo/yD7FaCoMAsdOEL2GlUFtQf
 SFWBaL92AtN6iPpToN3fLglu9oAJdKXyojQ1MR89DivSdFiaMvsYm6rujQ0/APvfxnodwStd2sE
 iAWpV+HWN1dWume9EBlC+9dcK+cZP0Cm8w2KhF7QAHgPGD8dDJeOb5jS6PG15veG2PjMLYbUOZZ
 C+hcy++ylMa2Tr9ZSSwtySLQYCeHZ2xC9GKe19o98DJJKl8WFiRqzCw/M1b4wdvuQSwlAQwULpC
 UYegx3BID4rb+90d8h3wqaU5nSj4E0GWxkWrMqMJSggU6xdqCjpXWhpScZguzi1f4pAoyuCbVrS
 JsPh9uMDUneXy+94OUuTDtSGJ/zvhYsj4odoAkd2P3+fqWpCkJDSFviYWd0P2wu/ogYEKxyEhEo
 ZTVpjuQboccF4qTJUAkqyhLMEPPReetk=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id
 5a478bee46e88-38752144578mr17803152eec.23.1796718314338; 
 Tue, 08 Dec 2026 00:25:14 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c6a6sm51371395eec.5.2026.12.08.00.25.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 00:25:13 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v11 2/8] net/af_packet: fix frame address with unused block
 tail
Date: Tue,  8 Dec 2026 00:24:53 -0800
Message-ID: <20261208082459.27417-3-scott.k.mitch1@gmail.com>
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

