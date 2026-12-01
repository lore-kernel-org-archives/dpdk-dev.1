Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE98606A320
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 09:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BoAIs364
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 50F8B40430;
	Tue,  1 Dec 2026 10:00:57 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 0A92C40289
 for <dev@dpdk.org>; Tue,  1 Dec 2026 10:00:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796115655;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0RzY/pGrF0i6/cZrtHWuytcQplhWl04yGU1DQ/br7K8=;
 b=BoAIs3645laqUIXK82z+ouP9K3BSDpFOBA1t+g515XMN7QvzLdNsEmGxjkpnht0oBeQwWf
 EvpPhWENGVd9OuyVTMlttkXgzQZcy6e2MB/GdyKG2aHHre15yPpLReXkML/sloaVvj971m
 N03a9ZP8qopGl0lHsoJ1nMb/zSCPztU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-194-S5JidLyePFy_sgwYucG2LA-1; Tue,
 1 Dec 2026 09:00:50 +0000
X-MC-Unique: S5JidLyePFy_sgwYucG2LA-1
X-Mimecast-MFC-AGG-ID: S5JidLyePFy_sgwYucG2LA_1796115649
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2C95E195E90A; Tue,  1 Dec 2026 09:00:48 +0000 (UTC)
Received: from ringo.home (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D280518011F0; Tue,  1 Dec 2026 09:00:45 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org, Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 =?UTF-8?q?Morten=20Br=C3=B8rup?= <mb@smartsharesystems.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Cc: stable@dpdk.org
Subject: [PATCH dpdk v2] ring: assert wraparound enqueue stays within input
Date: Tue,  1 Dec 2026 10:00:35 +0100
Message-ID: <20261201090034.387274-2-rjarry@redhat.com>
In-Reply-To: <20261130123100.247604-2-rjarry@redhat.com>
References: <20261130123100.247604-2-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Zn2knehSHdxEX3skoEU4HqgIqC8rmSVNomoMumfi3Bs_1796115649
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GCC 13 at -O2 reports -Wmaybe-uninitialized for a fully initialized
24-byte item passed to rte_ring_enqueue_elem(). The acquire fence
introduced by commit f2f3cf6d098a ("ring: replace SMP barrier with
acquire fence") exposes GCC's inability to infer that a valid wrap
consumes fewer than n input words before restarting.

State that invariant with __rte_assume() inside the wrap loop instead of
adding a condition to the loop.

Fixes: f2f3cf6d098a ("ring: replace SMP barrier with acquire fence")
Cc: stable@dpdk.org
Signed-off-by: Robin Jarry <rjarry@redhat.com>
---

Notes:
    v2: replaced loop condition with __rte_assume()

 lib/ring/rte_ring_elem_pvt.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/ring/rte_ring_elem_pvt.h b/lib/ring/rte_ring_elem_pvt.h
index 3d680749ad96..77a2efafe119 100644
--- a/lib/ring/rte_ring_elem_pvt.h
+++ b/lib/ring/rte_ring_elem_pvt.h
@@ -47,8 +47,10 @@ __rte_ring_enqueue_elems_32(void *ring_table, const void *obj_table,
 			ring[idx++] = obj[i++]; /* fallthrough */
 		}
 	} else {
-		for (i = 0; idx < size; i++, idx++)
+		for (i = 0; idx < size; i++, idx++) {
+			__rte_assume(i < n);
 			ring[idx] = obj[i];
+		}
 		/* Start at the beginning */
 		for (idx = 0; i < n; i++, idx++)
 			ring[idx] = obj[i];
-- 
2.56.1

