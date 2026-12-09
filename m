Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCE9606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PCsDkW7D
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6102A40281;
	Wed,  9 Dec 2026 17:10:15 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id E589E4026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:10:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796832614;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vos68THzxWSZ7FO6YT9g1c1eYdTgi8NuvPKqaIKG3Lc=;
 b=PCsDkW7D9JZEHnAXogDE58dP/j2aO3sgsxtGlt/sfZoEQ9y3NoCEH9kUKNgnFH7Vn7fT4u
 wpNxebvmrGNNDn5S3F4a+F89zEry9ftR/DUnp9+4BCASzxEaQw+7LHV9itHFwSE6pSzS7W
 X/EvYGVuTW6QRtQVmw5CUdbTs6EQUEg=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-320-C05wA5O5MMqlwSeQudolNg-1; Wed,
 9 Dec 2026 16:10:10 +0000
X-MC-Unique: C05wA5O5MMqlwSeQudolNg-1
X-Mimecast-MFC-AGG-ID: C05wA5O5MMqlwSeQudolNg_1796832610
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DDC0B18FE803
 for <dev@dpdk.org>; Wed,  9 Dec 2026 16:10:09 +0000 (UTC)
Received: from ringo.home (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 271AF1956064; Wed,  9 Dec 2026 16:10:08 +0000 (UTC)
From: Robin Jarry <rjarry@redhat.com>
To: dev@dpdk.org
Subject: [PATCH dpdk v2 0/5] hash: fix RCU reclaim and multi-writer issues
Date: Wed,  9 Dec 2026 17:09:52 +0100
Message-ID: <20261209160951.504224-7-rjarry@redhat.com>
In-Reply-To: <20261209140808.476751-8-rjarry@redhat.com>
References: <20261209140808.476751-8-rjarry@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3lRv30OFAZ5ViyJFCAdqbHB-OeuWQTWTr7R6EKWIpQE_1796832610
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were found while making grout learn bridge MAC addresses
from its datapath workers. The FDB is an rte_hash table with lock free
read/write concurrency, multi-writer add and integrated RCU in defer
queue mode. Datapath threads add keys while the control plane deletes
them and reclaims the defer queue.

The first two patches fix memory corruptions. Key indexes and ext
buckets are returned to their free rings with single producer enqueues,
even though rte_hash_rcu_qsbr_dq_reclaim() can run concurrently with a
writer. The free slot cache is indexed by rte_lcore_id(), which goes out
of bounds in non-EAL threads.

The next two patches fix deadlocks. Replacing the data of an existing
key pushes the old data in the defer queue without bound, and once the
queue is full, the writer synchronizes with the readers while holding
the writer lock. A writer which is also a registered reader then waits
for itself forever. Replaced keys are now moved to a new key index and
the old one is reclaimed like a deleted key, so the defer queue can
never overflow. This changes the API behavior: overwriting the data of
an existing key may now fail with -ENOSPC when RCU is configured with a
free_key_data_func callback. Freeing through RCU is also moved after
the writer lock is released, so that a synchronize in SYNC mode does
not block all other writers.

The last patch fixes a double free of key indexes and ext buckets on
delete when integrated RCU is used without lock free concurrency.

Each fix comes with a unit test in hash_autotest that fails without it.

v1 -> v2:

* Fixed CI failures on Windows and loongarch64.

Robin Jarry (5):
  hash: fix concurrent reclaim of RCU defer queue
  hash: fix free slot cache access from non-EAL threads
  hash: do not wait for readers when replacing data
  hash: do not wait for readers with the writer lock held
  hash: fix double free on delete with RCU

 app/test/test_hash.c                   | 470 +++++++++++++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |   5 +
 lib/hash/rte_cuckoo_hash.c             | 201 +++++++----
 lib/hash/rte_hash.h                    |  12 +-
 4 files changed, 607 insertions(+), 81 deletions(-)

-- 
2.56.1

