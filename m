Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E6606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=iNf374AR
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 964B1401C3;
	Mon, 21 Dec 2026 13:06:56 +0100 (CET)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by mails.dpdk.org (Postfix) with ESMTPS id 0ADE540631
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:45:49 +0100 (CET)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso371111f8f.1
 for <dev@dpdk.org>; Fri, 18 Dec 2026 02:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=6wind.com; s=google; t=1797590748; x=1798195548; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LfGibJA4bHtbfl7kcK2YEWypWGye+po//2dkIRejF6w=;
 b=iNf374ARoZ/mKdqDA9wyP0YcOUzvSuXQ5n3jPVpuV3VdgNzrs78HeH3AA14WvgiGR4
 5XGeT85SJkDWc3VVYvSVYdUgwbPW3mQZl/YfFw+zXU01nPkU51YTSPhfFfra8una7LCe
 xI9Z9LnpZSh1q0eB3d8UdTcm/y6rg9N7Lq/1i4/fxhcbpb7KPdyi/36Z1ID1zwuv+gCN
 M3d7/weXficR5XEMRGwEjlMHEqXjwx+yOPa/qCbG2jKDqliNuP1SfE0BmEqHsvLKl4E4
 d1EN2dHRXIvMDb+/DzQbpicOoBDvK5w9D2QgRXVeEPZtNrybjmOQOBQ+Fzm8kLiX4+4X
 3Wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797590748; x=1798195548;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LfGibJA4bHtbfl7kcK2YEWypWGye+po//2dkIRejF6w=;
 b=0G9q3MHquH05vA3ADUV+engARpCLWBedbe2Du0rh86ZwAVw/I1a6JHzDvZE5LaNca+
 v1uR0ghzYR6BD/Dspz0c4Leg7pqjEPJyn/8/kUwHMONVw4zF5wcSv7Krjsv2PTrBdHB6
 0rtGC5mDzHrpUxLRo8uPHabmaEYmRWMGMCT6WEc07hTCeopKagB9eW3KVNIjuNARFAwT
 dQvo91aSb3pQyhWtvvEk7VMLSe/rA8jAZDOAlaf6X8bEpMhHVl3VDcKe7FGxf2Ic9QL/
 hZkKlNlEol+/mv8mk8LNcS3Gge+IXW5RSVhtEGFggjr1Y8HCFY12WDTGeV+8/R8F58M7
 gRIA==
X-Gm-Message-State: AB4q+uEagfxkFa59S8PG0bfXIuZ8eEvMs1VIHIoqj/PGIO7hb6TwBI1D
 5imsm4W6X2TUCgycelrwNGVYwVJFgHBWcO2LdrSajhJjNLfFaIBI1g4g42VGCX4VCdQ=
X-Gm-Gg: AZFdTZdyN0MTydIITjvPXD9eb2/2ec5QoHuctbJyj6VHpw6OguMn4G+n6xroqC3gb0b
 8ctM5+oubCamMwLgF05e3X+cYgpuTTLW0cJibSD0Z70Va6R9BivN4Dqz9d1xCGS4qjxk7JPE9w0
 5aDhHLVNArr7c7TUj+IyQeqmOv8cIxL/CC6010wD4lTUxN84mMiCZQwq/cIJrcMlf2ZhXVN4Mey
 8fLMtfjVqZH5KBG7oEWuqshy8++zpVg9/aeRMbIrlojgDQkRB78qUtnxQzND1+IyyC5cz0y+siC
 X92rPhTbd0pAh+xWRgvlXJKN2DioOgUzfYAkgilH+UvpyFAYZn+0CWlherj6y+MzvoZRsTyE7Yc
 B7RTh39eiWd6m/297TrSLZLNepfqX4pxPGZVy5JHB16vehu6vuul2cKzuzOz+/av0jqV4vWzWjN
 DWpu1YEvyV1zf1LcbVuWPTQrKTBS/pvkVIFiCpQ6DsAbCbVd2TxusUJeppNYyKytfDW7BlYzgUR
 oQ4K9uZvjDLZyrQFug7DKSiXPOTUZEIo3C/G41zkeAoR9Pi7N6f06CWIMpNnzpSfeIQhC93pV5/
 VSexgALxZINdCZ44lVVrr2EhxWrn/7pO6C+Nqo7B4tAEEqttiQDQIbSwT1ry+goRtN5zLhE=
X-Received: by 2002:a05:600c:3f0b:b0:4bd:87f3:b2c9 with SMTP id
 5b1f17b1804b1-4bd9e0f3097mr63430115e9.3.1797590748529; 
 Fri, 18 Dec 2026 02:45:48 -0800 (PST)
Received: from dokken.dev.6wind.com ([185.13.181.2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm31554035e9.2.2026.12.18.02.45.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:45:48 -0800 (PST)
From: Maxime Gouin <maxime.gouin@6wind.com>
To: shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com
Cc: dev@dpdk.org,
	stable@dpdk.org
Subject: [PATCH 1/1] net/ena: create Tx queues before Rx queues on start
Date: Fri, 18 Dec 2026 11:44:24 +0100
Message-ID: <20261218104440.257682-2-maxime.gouin@6wind.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218104440.257682-1-maxime.gouin@6wind.com>
References: <20261218104440.257682-1-maxime.gouin@6wind.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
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

On AWS m8i instances, the device stops delivering packets after a port
restart: after dev_stop and dev_start, the Rx queues get no packet and
rx_missed_errors increases, with no error reported by the driver. The
first start after the probe works. The state persists across a probe of
the DPDK driver, only a probe of the Linux ena driver recovers it. The
same driver works on m6i instances, and the Linux driver survives an
ip link down/up on m8i.

It can be reproduced with testpmd: port stop, then port start. An
application that restarts the port on an MTU change that toggles the
Rx scatter is affected too.

The driver starts the Rx queues, which posts their buffers and writes
the Rx doorbells, then creates the Tx queues. Writing the Rx doorbell
again after the creation of the Tx queues, with the same tail, restores
the reception: the device seems to lose the Rx doorbell value when a Tx
queue is created afterwards.

The Linux driver creates the Tx queues first, and posts the Rx buffers
once all the queues are created. With testpmd on m8i, either creating
the Tx queues first or posting the Rx buffers after the creation of all
the queues keeps the Rx working after a restart.

Create the Tx queues before the Rx queues.

Cc: stable@dpdk.org

Signed-off-by: Maxime Gouin <maxime.gouin@6wind.com>
---
 drivers/net/ena/ena_ethdev.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ena/ena_ethdev.c b/drivers/net/ena/ena_ethdev.c
index c2d0194e51..8fecc8e0ff 100644
--- a/drivers/net/ena/ena_ethdev.c
+++ b/drivers/net/ena/ena_ethdev.c
@@ -1390,13 +1390,18 @@ static int ena_start(struct rte_eth_dev *dev)
 	if (rc)
 		return rc;
 
-	rc = ena_queue_start_all(dev, ENA_RING_TYPE_RX);
+	/* Create the Tx queues before the Rx queues, as the Linux driver
+	 * does: some devices (e.g. on m8i instances) stop delivering packets
+	 * to the Rx queues on a restart if a Tx queue is created once their
+	 * buffers have been posted.
+	 */
+	rc = ena_queue_start_all(dev, ENA_RING_TYPE_TX);
 	if (rc)
 		return rc;
 
-	rc = ena_queue_start_all(dev, ENA_RING_TYPE_TX);
+	rc = ena_queue_start_all(dev, ENA_RING_TYPE_RX);
 	if (rc)
-		goto err_start_tx;
+		goto err_start_rx;
 
 	if (adapter->enable_frag_bypass) {
 		rc = ena_com_set_frag_bypass(&adapter->ena_dev, true);
@@ -1429,9 +1434,9 @@ static int ena_start(struct rte_eth_dev *dev)
 	return 0;
 
 err_rss_init:
-	ena_queue_stop_all(dev, ENA_RING_TYPE_TX);
-err_start_tx:
 	ena_queue_stop_all(dev, ENA_RING_TYPE_RX);
+err_start_rx:
+	ena_queue_stop_all(dev, ENA_RING_TYPE_TX);
 	return rc;
 }
 
-- 
2.43.0

