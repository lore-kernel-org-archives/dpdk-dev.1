Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8397C606A32D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 21:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iftodo.ai header.i=@iftodo.ai header.a=rsa-sha256 header.s=resend header.b=cO+ynWps;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=eQUKI07L
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BD6B1400E2;
	Mon, 14 Dec 2026 22:22:42 +0100 (CET)
Received: from a3-25.smtp-out.eu-west-1.amazonses.com
 (a3-25.smtp-out.eu-west-1.amazonses.com [54.240.3.25])
 by mails.dpdk.org (Postfix) with ESMTPS id 4DAF6400E2
 for <dev@dpdk.org>; Mon, 14 Dec 2026 22:22:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=iftodo.ai; t=1797283360;
 h=From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=LRkT2eueI+xSoUmd6HC1oxI1CnHwsDHwNjiNodoJVns=;
 b=cO+ynWpsxuCKisoWvJFC/+dI/Ie2qJeQ3kbwDViXj3IJHPwOFzx/zDpvm/yaewb7
 wOPgqLCfFf+RGry4PsEwDXG/K9hx/M3UTLic75cmChNVK+mnktSd7vxmOGnC8SdGLSS
 Klk1BsNHvg7FcX0l/FmUftweO1WPQHcI3DKXv1jc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1797283360;
 h=From:To:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=LRkT2eueI+xSoUmd6HC1oxI1CnHwsDHwNjiNodoJVns=;
 b=eQUKI07LypkqLrGTPMBsYAZtLvDUEbe+gvnO6s7AouoGaMiSAV6/diUJ6SwwHdjO
 2TmRkPQwsiiffwm+t16y+nwaR//Y3PW17fGU/atnX2u/H4rwUGn4W+UXJgJtFvMbv4H
 7S/DHUXrSsu/AOws0+cHvlv1e5mfbBNBBwPwyhmE=
From: racehunt <racehunt@iftodo.ai>
To: dev@dpdk.org
Subject: [PATCH] ring: finalize last stage in soring dequeue start
Message-ID: <010201a2766faf15-de99dcb7-f42d-493c-a125-4fbe87f2caa8-000000@eu-west-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 21:22:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.eu-west-1.yw92Xm3yLVByBJ3FJpR/Xktkubzo5ZnJdBIIqY6jC5d3nELoKygjm5nvS2NkdfHMiJmgN0+GAw3X+pcJYI0pCTTyaFHoDM1rYoAeYDqzNpxVNS4h9i1LdHi9SMYqAb9CZ++7lb5rrmWO3xAWb9XpKQdr8yjHnE9tVcfFOoFk+dM=:1.eu-west-1.duyiEkLYPi4nGdRFd7LaGmAjRWieZlOvGu1wIBVR/Ks=:AmazonSES
X-SES-Outgoing: 2026.12.14-54.240.3.25
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From 077ad951173aa595dee9c80ca535941ed780790e Mon Sep 17 00:00:00 2001
From: SLIME <37593074+viftode4@users.noreply.github.com>
Date: Sun, 13 Dec 2026 16:33:17 +0000
Subject: [PATCH] ring: finalize last =
stage in soring dequeue start

__rte_soring_stage_finalize() is a try-lock:=
 if another thread holds
the stage tail sync, a releaser returns without =
merging its FINISH
state, and relies on a later caller to finalize. =
soring_acquire() and
soring_dequeue() retry finalize when nothing is =
available, but
soring_dequeue_start() did not. A consumer using only the
dequeue_start/finish API can therefore miss the last released
elements until some other release happens.

Retry finalize on the last =
stage in soring_dequeue_start() when no
elements are available, as =
soring_dequeue() does.

Signed-off-by: SLIME <37593074+viftode4@users.=
noreply.github.com>
---
Note: found by schedule-control (a delay injected =
inside __rte_soring_stage_finalize): with it, dequeue_bulk_start(2) returns=
 0 forever while plain dequeue_burst returns 2; with this patch it returns =
2. Threaded repro: 2 stalls in ~6000 rounds without, 0 with. Only built, =
not run through the DPDK unit tests. Made by SLIME.
 lib/ring/soring.c | 49 +++++++++++++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 16 deletions(-)

diff --git a/lib/ring/soring.c b/lib/ring/soring.c
index 45292c0..db53729 =
100644
--- a/lib/ring/soring.c
+++ b/lib/ring/soring.c
@@ -409,13 +409,33 @@ soring_dequeue(struct rte_soring *r, void *objs, void=
 *meta,
 	return n;
 }
=20
+static inline uint32_t
+soring_dequeue_move_hea=
d(struct rte_soring *r, uint32_t ns, enum rte_ring_sync_type st,
+	uint32_t num, enum rte_ring_queue_behavior behavior,
+	uint32_t *head, uint32_t *next, uint32_t *avail)
+{
+	switch (st) {
+	case RTE_RING_SYNC_ST:
+		return __rte_ring_headtail_move_head_st(&r->con=
s.ht, &r->stage[ns].ht,
+			0, num, behavior, head, next, avail);
+	case RTE_RING_SYNC_MT_HTS:
+		return __rte_ring_hts_move_head(&r->cons.=
hts, &r->stage[ns].ht,
+			0, num, behavior, head, avail);
+	default:
+		/* unsupported mode, shouldn't be here */
+		RTE_ASSERT(0);
+		*avail =3D 0;
+		return 0;
+	}
+}
+
 static inline uint32_t
 soring_dequeue_start(struct rte_soring *r, void *objs, void *meta,
 	uint32_t num, enum rte_ring_queue_behavior behavior,
 	uint32_t *available)
 {
 	enum rte_ring_sync_type st;
-	uint32_t avail, head, next, n, ns;
+	uint32_t avail, head, next, n, ns, =
reqn;
=20
 	RTE_ASSERT(r !=3D NULL && r->nb_stage > 0);
 	RTE_ASSERT(meta =3D=3D NULL || r->meta !=3D NULL);
@@ -423,21 +443,18 @@ soring_dequeue_start(struct rte_soring *r, void *objs=
, void *meta,
 	ns =3D r->nb_stage - 1;
 	st =3D r->cons.ht.sync_type;
=20
-	switch (st) {
-	case RTE_RING_SYNC_ST:
-		n =3D __rte_ring_headtail_move_=
head_st(&r->cons.ht, &r->stage[ns].ht,
-			0, num, behavior, &head, &next,
-			&avail);
-		break;
-	case RTE_RING_SYNC_MT_HTS:
-		n =3D __rte_ring_hts_move_head(&r->cons.hts, &r->stage[ns].ht,
-			0, num, behavior, &head, &avail);
-		break;
-	default:
-		/* unsupported mode, shouldn't be here */
-		RTE_ASSERT(0);
-		avail =3D 0;
-		n =3D 0;
+	n =3D soring_dequeue_move_head(r, ns, st, num=
, behavior, &head, &next, &avail);
+	if (n =3D=3D 0) {
+		/* try to finalize some elems from the last stage, same as =
soring_dequeue() */
+		n =3D __rte_soring_stage_finalize(&r->stage[ns].sht,=
 ns,
+			r->state, r->mask, 2 * num);
+		avail +=3D n;
+		reqn =3D (behavior =3D=3D RTE_RING_QUEUE_FIXED) ? num : 0;
+		if (avail >=3D reqn)
+			n =3D soring_dequeue_move_head(r, ns, st, num, =
behavior,
+				&head, &next, &avail);
+		else
+			n =3D 0;
 	}
=20
 	/* we have some elems to consume */
--=20
2.43.0

