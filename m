Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19003606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 08:34:11 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4BC4B402E8;
	Thu,  3 Dec 2026 09:34:08 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id B7D9D402A7;
 Thu,  3 Dec 2026 09:34:06 +0100 (CET)
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jg7Fl3Tg6zVcB5;
 Thu,  3 Dec 2026 16:34:03 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jg7Fj0lghzVcB5;
 Thu,  3 Dec 2026 16:34:01 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
 by maildlp2.hygon.cn (Postfix) with ESMTPS id 3BA8531159D0;
 Thu,  3 Dec 2026 16:32:34 +0800 (CST)
Received: from kk5.hygon.cn (172.19.22.47) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Thu, 3 Dec
 2026 16:34:00 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: <maxime.coquelin@redhat.com>, <chenbox@nvidia.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>, Liangxing Wang <wangliangxing@hygon.cn>
Subject: [PATCH] net/virtio: fix packed queue device event address
Date: Thu, 3 Dec 2026 16:34:10 +0800
Message-ID: <20261203083410.1889097-1-wangliangxing@hygon.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The modern PCI queue setup uses the split ring layout to calculate
the Device Event address for packed virtqueues. For queue sizes of 256,
512, and 1024 descriptors, the extra split available ring entries fit
within the padding before the next 4 KiB boundary, so the computed
address matches the packed layout.

At a queue size of 2048 descriptors, the extra entries push the
programmed offset from 0x9000 to 0xa000, outside the allocated vring
memory.

Derive the Driver Event and Device Event IOVAs from the offsets of the
packed ring pointers initialized by vring_init_packed().

Bugzilla ID: 1800
Fixes: f803734b0f2e ("net/virtio: vring init for packed queues")
Cc: stable@dpdk.org

Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
---
 drivers/net/virtio/virtio_pci.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio/virtio_pci.c b/drivers/net/virtio/virtio_pci.c
index 44e4400af7..baf4f7413b 100644
--- a/drivers/net/virtio/virtio_pci.c
+++ b/drivers/net/virtio/virtio_pci.c
@@ -427,10 +427,18 @@ modern_setup_queue(struct virtio_hw *hw, struct virtqueue *vq)
 	uint16_t notify_off;
 
 	desc_addr = vq->vq_ring_mem;
-	avail_addr = desc_addr + vq->vq_nentries * sizeof(struct vring_desc);
-	used_addr = RTE_ALIGN_CEIL(avail_addr + offsetof(struct vring_avail,
-							 ring[vq->vq_nentries]),
-				   VIRTIO_VRING_ALIGN);
+	if (virtio_with_packed_queue(hw)) {
+		const struct vring_packed *vr = &vq->vq_packed.ring;
+		uintptr_t base = (uintptr_t)vr->desc;
+
+		avail_addr = desc_addr + ((uintptr_t)vr->driver - base);
+		used_addr = desc_addr + ((uintptr_t)vr->device - base);
+	} else {
+		avail_addr = desc_addr + vq->vq_nentries * sizeof(struct vring_desc);
+		used_addr = RTE_ALIGN_CEIL(avail_addr + offsetof(struct vring_avail,
+								 ring[vq->vq_nentries]),
+					   VIRTIO_VRING_ALIGN);
+	}
 
 	rte_write16(vq->vq_queue_index, &dev->common_cfg->queue_select);
 
-- 
2.43.0


