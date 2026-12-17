Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7676606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=GX3RGQLM
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 695A24041D;
	Thu, 17 Dec 2026 17:35:48 +0100 (CET)
Received: from mail-wm1-x362.google.com (mail-wm1-x362.google.com
 [IPv6:2a00:1450:4864:20::362])
 by mails.dpdk.org (Postfix) with ESMTPS id 8714B402C4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 17:35:46 +0100 (CET)
Received: by mail-wm1-x362.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so8387725e9.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 08:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=6wind.com; s=google; t=1797525346; x=1798130146; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6t4JqqgATxFDiDTpvkDN4ptZfMPUU3W72RKVPyPwL9I=;
 b=GX3RGQLMGXj6LC3I81KL7lGr0DH9PvnblV43+Np04gQoA510xyXIibN2PaeoSoC7CZ
 HcAXWNLOlGcyTwmQ020Jvmld9RVA4dMsfEcRxn4QCkf7K05hWuhHqP4eNWzyNc6OU+gM
 C9iS+xslK3B0DMKKv4fgnsF7G5AVqQ/ifZ1Sg2ajbZgcFJnGwybmyjR6IEzbEm/IzbRB
 gbdM6mjXvEj/BZdUa+dfx8CR8r3YGkiuy/OKkE07otnCe/In9+zUpxLiztzBRIY3iqks
 0pCgg90fcBLSa0TXwmvN1/tE8OrQPO8S2P95qkVbocvmmIU0ARmp1dnb0Y1clDXNyE7K
 vWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525346; x=1798130146;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6t4JqqgATxFDiDTpvkDN4ptZfMPUU3W72RKVPyPwL9I=;
 b=wiXoyT/KIs11d1vNnYV5cD7HLesggWajNUhfVriNcqVoEp0Ftt1AbyEdAwMsGmnoEy
 bfshobwNRRME7ZTlctflgT+Nl0XXCt472rDb5oI3LPqxuYWE5WvACgpv9Ph+mHLGygwp
 bveaPxAOsvDkU25tF9FNbTOmPlcKTT4QoRjLnFSkbRbohqa5ioxRSjmCeO973n8dQSPw
 so3t+8X3cMVJsQXfMTRVvsS5xs2ymcCEx0gUMYOcEF4L/XohkSJ9/Yq42/SxWFY+9PA4
 RJOZ+tpcdfUk/k4porQ7K4upiefV5JQMhVZbLuwOANH99bkWgMqAS9C6Ybi+C3sDooes
 bPyg==
X-Gm-Message-State: AB4q+uHR5ZZcv+CLPqUCnXCgjUlrvoEVmeObJIhDWEyQGC79ude4yQVl
 itzhqvFHVNzhmP/BXEyMc8J2p4RdAu24Wv7f5bJFHqTNRCt2DDOEXVLIGSRPdeHTHwKJxFDccSK
 4OMAWonjtHfwfoLjIz9ZR4/4mlR4ELMKTB4AsPsTExoYJ
X-Gm-Gg: AZFdTZdnWr/sVynItcbtg9vKeT4GzFLBdLCDGuCXVdGzVpjR77EwmLtGbcWW36OBFLS
 QpUAae9A1hjxnlyRmvmyN9wAZzOLXeFtKTtaTqYKXUXIsMes6WMLBzYe5IIyhpakuXGqkXw7xYd
 ZsjNR6I8TyqFJIzlNzAo5sBfFoO2aNM/MnKkoz0eckJqYUc9hVW5b6/PtkoX3J4k0HjUlGHARxG
 LiD26lESo+SLgWE03meuMPjFvYRx4/IjJteXMVmXBG1i+13vEPtRiUxdf1HarnToEXwVQ2WY2i4
 UTFLCkxWeVotMl7i8Nb01vpB9iWLDksuPrdhCHhg2Lf2VEy0TIhReI0u60b5E7ETtpQFOPdVEZE
 1lRBXUF651go2oHuBIXCzA6Y9v84fBeuHNqsfTW0dZ9tf+766
X-Received: by 2002:a05:600c:c08b:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bda2c51d6bmr8890095e9.14.1797525345952; 
 Thu, 17 Dec 2026 08:35:45 -0800 (PST)
Received: from smtpservice.6wind.com ([185.13.181.2])
 by smtp-relay.gmail.com with UTF8SMTP id
 5b1f17b1804b1-4bd8be1973dsm36053585e9.3.2026.12.17.08.35.45; 
 Thu, 17 Dec 2026 08:35:45 -0800 (PST)
X-Relaying-Domain: 6wind.com
Received: from localhost (racerx.dev.6wind.com [10.17.2.3])
 by smtpservice.6wind.com (Postfix) with UTF8SMTP id BCE0310976;
 Thu, 17 Dec 2026 17:35:45 +0100 (CET)
From: Matthieu Ferreira Rivier <matthieu.ferreira-rivier@6wind.com>
To: Thomas Monjalon <thomas@monjalon.net>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>, Yong Liu <yong.liu@intel.com>
Cc: dev@dpdk.org,
 Matthieu Ferreira Rivier <matthieu.ferreira-rivier@6wind.com>,
 stable@dpdk.org
Subject: [PATCH] net/virtio: fix in-order Rx of batched used entries
Date: Thu, 17 Dec 2026 17:33:24 +0100
Message-ID: <20261217163325.222499-1-matthieu.ferreira-rivier@6wind.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When VIRTIO_F_IN_ORDER is negotiated, the device may return a batch of
buffers with a single used ring entry. The entry is written in the
used ring slot of the first buffer and holds the id and the length of
the last buffer of the batch. The previous buffers are fully used and
their used ring slots are not written.

Since Linux v6.17, commit 45347e79b544 ("vhost_net: basic in_order
support"), vhost-net negotiates IN_ORDER and does exactly this for
every packet spanning several mergeable buffers. virtio-user requests
IN_ORDER by default, so the in-order Rx path is selected with a
vhost-kernel backend on such a kernel.

The in-order Rx path reads one used entry per buffer: it gives the
first buffer of such a packet the length of the last one, and the
following buffers stale lengths from unwritten used ring slots. The
packet is then dropped as a runt if its last buffer holds less than a
virtio-net header and an Ethernet header, or else delivered as a
corrupted mbuf chain with wrong segment lengths and pkt_len.

Track the batch like the Linux virtio driver does since v7.0, commit
f6a15d854986 ("virtio_ring: add in order support"): keep the used
entry of the batch being consumed in batch_last, read it only for the
first buffer of a batch, give the previous buffers the length of their
descriptor, and the last one the length of the entry. As only the
length of its last buffer is known, a batch does not span several
packets: batch_last is local to a burst, shared by its two dequeue
calls since the second one completes a packet cut by the burst size.

Also stop reading the id of possibly unwritten used entries when
flushing an in-order Rx queue: in-order descriptors are at the same
index as their used ring slot.

The packed ring Rx path does not handle batched used descriptors
either. It is left unchanged: vhost-net does not offer
VIRTIO_F_RING_PACKED.

Fixes: e5f456a98d3c ("net/virtio: support in-order Rx and Tx")
Cc: stable@dpdk.org

Signed-off-by: Matthieu Ferreira Rivier <matthieu.ferreira-rivier@6wind.com>
---
 .mailmap                         |  1 +
 drivers/net/virtio/virtio_rxtx.c | 32 ++++++++++++++++++++++++++------
 drivers/net/virtio/virtqueue.c   |  4 ++--
 3 files changed, 29 insertions(+), 8 deletions(-)

diff --git a/.mailmap b/.mailmap
index a0096fb97ad1..eb079e7313fc 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1096,6 +1096,7 @@ Matthew Hall <mhall@mhcomputing.net>
 Matthew Smith <mgsmith@netgate.com>
 Matthew Vick <matthew.vick@intel.com>
 Matthias Gatto <matthias.gatto@outscale.com>
+Matthieu Ferreira Rivier <matthieu.ferreira-rivier@6wind.com>
 Matthieu Ternisien d'Ouville <matthieu.tdo@6wind.com>
 Mattias Rönnblom <mattias.ronnblom@ericsson.com> <hofors@lysator.liu.se>
 Mauricio Vasquez B <mauricio.vasquez@polito.it> <mauricio.vasquezbernal@studenti.polito.it>
diff --git a/drivers/net/virtio/virtio_rxtx.c b/drivers/net/virtio/virtio_rxtx.c
index 1afb68bc69d8..6590479ec40d 100644
--- a/drivers/net/virtio/virtio_rxtx.c
+++ b/drivers/net/virtio/virtio_rxtx.c
@@ -40,6 +40,9 @@
 #define  VIRTIO_DUMP_PACKET(m, len) do { } while (0)
 #endif
 
+/* in-order Rx: no batch of used buffers is being consumed */
+#define VIRTIO_INORDER_NO_BATCH UINT32_MAX
+
 static const uint32_t vhdr_hash_report_to_mbuf_pkt_type[] = {
 	RTE_PTYPE_UNKNOWN,
 	RTE_PTYPE_L3_IPV4,
@@ -207,7 +210,8 @@ static uint16_t
 virtqueue_dequeue_rx_inorder(struct virtqueue *vq,
 			struct rte_mbuf **rx_pkts,
 			uint32_t *len,
-			uint16_t num)
+			uint16_t num,
+			struct vring_used_elem *batch_last)
 {
 	struct vring_used_elem *uep;
 	struct rte_mbuf *cookie;
@@ -219,9 +223,6 @@ virtqueue_dequeue_rx_inorder(struct virtqueue *vq,
 
 	for (i = 0; i < num; i++) {
 		used_idx = vq->vq_used_cons_idx & (vq->vq_nentries - 1);
-		/* Desc idx same as used idx */
-		uep = &vq->vq_split.ring.used->ring[used_idx];
-		len[i] = uep->len;
 		cookie = (struct rte_mbuf *)vq->vq_descx[used_idx].cookie;
 
 		if (unlikely(cookie == NULL)) {
@@ -230,6 +231,23 @@ virtqueue_dequeue_rx_inorder(struct virtqueue *vq,
 			break;
 		}
 
+		/*
+		 * The device may write one used entry for a batch of buffers. It is in
+		 * the slot of the first buffer, and gives the id and len of the last one.
+		 * The previous buffers are full. Desc idx same as used idx.
+		 */
+		if (batch_last->id == VIRTIO_INORDER_NO_BATCH) {
+			uep = &vq->vq_split.ring.used->ring[used_idx];
+			*batch_last = *uep;
+		}
+
+		if (batch_last->id == used_idx) {
+			batch_last->id = VIRTIO_INORDER_NO_BATCH;
+			len[i] = batch_last->len;
+		} else {
+			len[i] = vq->vq_split.ring.desc[used_idx].len;
+		}
+
 		rte_prefetch0(cookie);
 		rte_packet_prefetch(rte_pktmbuf_mtod(cookie, void *));
 		rx_pkts[i]  = cookie;
@@ -1210,6 +1228,7 @@ virtio_recv_pkts_inorder(void *rx_queue,
 	uint16_t nb_used, num, nb_rx;
 	uint32_t len[VIRTIO_MBUF_BURST_SZ];
 	struct rte_mbuf *rcv_pkts[VIRTIO_MBUF_BURST_SZ];
+	struct vring_used_elem batch_last = { .id = VIRTIO_INORDER_NO_BATCH };
 	int error;
 	uint32_t nb_enqueued;
 	uint32_t seg_num;
@@ -1232,7 +1251,8 @@ virtio_recv_pkts_inorder(void *rx_queue,
 	seg_res = 0;
 	hdr_size = hw->vtnet_hdr_size;
 
-	num = virtqueue_dequeue_rx_inorder(vq, rcv_pkts, len, nb_used);
+	num = virtqueue_dequeue_rx_inorder(vq, rcv_pkts, len, nb_used,
+					   &batch_last);
 
 	for (i = 0; i < num; i++) {
 		struct virtio_net_hdr_mrg_rxbuf *header;
@@ -1315,7 +1335,7 @@ virtio_recv_pkts_inorder(void *rx_queue,
 
 		if (likely(virtqueue_nused(vq) >= rcv_cnt)) {
 			num = virtqueue_dequeue_rx_inorder(vq, rcv_pkts, len,
-							   rcv_cnt);
+							   rcv_cnt, &batch_last);
 			uint16_t extra_idx = 0;
 
 			rcv_cnt = num;
diff --git a/drivers/net/virtio/virtqueue.c b/drivers/net/virtio/virtqueue.c
index cf46abfd0681..f744aed2ea0f 100644
--- a/drivers/net/virtio/virtqueue.c
+++ b/drivers/net/virtio/virtqueue.c
@@ -101,13 +101,12 @@ virtqueue_rxvq_flush_split(struct virtqueue *vq)
 
 	for (i = 0; i < nb_used; i++) {
 		used_idx = vq->vq_used_cons_idx & (vq->vq_nentries - 1);
-		uep = &vq->vq_split.ring.used->ring[used_idx];
 		if (hw->use_vec_rx) {
 			desc_idx = used_idx;
 			rte_pktmbuf_free(vq->rxq.sw_ring[desc_idx]);
 			vq->vq_free_cnt++;
 		} else if (hw->use_inorder_rx) {
-			desc_idx = (uint16_t)uep->id;
+			desc_idx = used_idx;
 			dxp = &vq->vq_descx[desc_idx];
 			if (dxp->cookie != NULL) {
 				rte_pktmbuf_free(dxp->cookie);
@@ -115,6 +114,7 @@ virtqueue_rxvq_flush_split(struct virtqueue *vq)
 			}
 			vq_ring_free_inorder(vq, desc_idx, 1);
 		} else {
+			uep = &vq->vq_split.ring.used->ring[used_idx];
 			desc_idx = (uint16_t)uep->id;
 			dxp = &vq->vq_descx[desc_idx];
 			if (dxp->cookie != NULL) {
-- 
2.47.3

