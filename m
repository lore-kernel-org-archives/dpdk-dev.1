Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D52A606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOjQRv+2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C773B4064F;
	Wed,  2 Dec 2026 18:19:27 +0100 (CET)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mails.dpdk.org (Postfix) with ESMTPS id AB2E84064C
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:19:25 +0100 (CET)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1b5bbedcdbeso3491345c88.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796231964; x=1796836764; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k26rOFweo8+4h/EhbBfPQVP/QYdwq7B0n4dktvuNUP4=;
 b=fOjQRv+2vNjaSZt25bes1ZU/68h1u+Dystjz9OD8ZznSax6YeH9MNyudD7smuIXcUF
 W4RWU7e1qW33xhmCT/Y64nQAUjh1adRXlYFpARf7isLY9ih+ElAAFjYPZuJKN5uhP6LN
 KgmfCXAIL+pL7SVqhbLQnaJ5MeqrDNR1jGGoe5vlY/ngKG92RA2HsjxyVTZjLg+xH9ak
 JmVWobUuXc+a8XJm/6IJTO6yDtPnrEJ/tpJSLxLzmWOXMAhHaESClUU8TCVKJNkj/ejo
 ey4IUy1Xa9mbVQ2n5PokeSj+dXeYJ7oEcz9jg3lND/RhPy6RRyjarzKTTRMqp7iVJkYd
 CWmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231964; x=1796836764;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k26rOFweo8+4h/EhbBfPQVP/QYdwq7B0n4dktvuNUP4=;
 b=TQ7HoEW1K9/3c+Llo9zwzWV4LK0v1QGXVV3o18FDX8Oc7i2wAtbhOpR78vZC9CJ5IU
 sZFmcjsGPcjN64B4zxSoZja6LmEM44LvV5vPDBzVJi8+f8Xlzia6iW5mOBHXTMbf/cOE
 C7k+2dDX8+IFck7vt08YVMSuwCLhqHc8wcI/KD82NrnL029BJtHR41SSxo9rwhKlvFuW
 kwISpWlvWAZSk06jFgAOUrV/b1C4xUh1ibbn4jvIMOsjAJwq6C4HEHQ8q9crgV5Th9vD
 0N2zwueLLu37chSJ5HQj7/z4lzNkj+zO416IOMNBZQwcytCOmqUBegOgtp6d8yoP4qXs
 JKrg==
X-Gm-Message-State: APuU4Z83lvikwVafIhryR3zsy2bTylZQpHn3EuMgNNMqFTH5enxazfFu
 CNRLwA1SLQMpxmM3aYAHRHeEViI/aMPS44e0ftCYqKBXYUQ0JDR9NnHQCg0mAA==
X-Gm-Gg: AZFdTZfqjk/eAO+LfY0rvk7/QJQYKCHVHsLVvBuERhH5UGjjpLrqI5QCQ4AHmwLlFbF
 vMyMN4RXqxo17AQs02LMHo+56y4iNgwSO5MuZ9hNfH8A9N/p7pf9XwUiMOr7qFtGClWuiSHJox0
 h8mNkfkTeAwC25W4yfhHW9A/qGycxK6takyT7wl+skGtpM3Wu5s/Ms2YaMuFEV+grnGCRs3eHcR
 n4lrFyqF8Ae7T044eLkrzb/hBWUllQ03j8PJ600psDhhz6Dwl7nQJeopZtPMftjFXXJfoeTq54i
 8965Vvvq4B7nbLIYNcDrEkdVVnkzoIi67sSuX4fUi4FMXRpV+ljCo5giP4IyCa+eNna99R/o7yE
 KG/8lquhOcYvJ1TvlUT0rkQ41Dem5ylxEX9XjdUKJKLSbDsYK2k3RhXIOtfuRrtQNT+o8SB5S7g
 BpKTvN+y1+xnnWeQbSyxssKA9A/SzQ8Tz4S+iqtrkK/vPMGAgmN9O/zAXQlY+d9nj9ltGszWRFa
 ApWvLtDIbzorhh+Ur5MB8q6jEQ6u11AINC4NyStQ6Ehf1wgkCsVZ11poJxWccfhrmXmYsiwWHlz
 2AfpXtm76ZkM9EvEMJUPfMnktaSu5nUzxf9vSf8xu5+oiC1oxFYQKE3m1NTLE6xDq6tP6X/Z3iT
 lLKf2bPhDYg6lyQUvTzU=
X-Received: by 2002:a05:7022:298:b0:1b5:c1c7:6a48 with SMTP id
 a92af1059eb24-1b5c1c76b9dmr4219282c88.26.1796231963955; 
 Wed, 02 Dec 2026 09:19:23 -0800 (PST)
Received: from mr41p01nt-relayp04.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm97449533c88.10.2026.12.02.09.19.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 09:19:23 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>,
 linville@tuxdriver.com, stable@dpdk.org
Subject: [PATCH v8 2/8] net/af_packet: fix frame address with unused block tail
Date: Wed,  2 Dec 2026 09:17:58 -0800
Message-ID: <20261202171804.50287-3-scott.k.mitch1@gmail.com>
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
index 4a8afe08c7..11913e656d 100644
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

