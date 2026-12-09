Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C102A606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=yizo/Am3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0wn8aNNS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9FFA640B97;
	Wed,  9 Dec 2026 17:01:57 +0100 (CET)
Received: from fhigh-a5-smtp.messagingengine.com
 (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
 by mails.dpdk.org (Postfix) with ESMTPS id 2DB9740B91
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:01:56 +0100 (CET)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 471E41400071
 for <dev@dpdk.org>; Wed,  9 Dec 2026 11:01:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 11:01:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1796832115; x=
 1796918515; bh=Vy9mWpzuTWRDYjaMe8LTxbN6fGSVSCUxv8Hr2rMnzhk=; b=y
 izo/Am32dZbc9SLeVQRI7l6Oql+Qip1aCEWmwA0kNrbOhv1RXhB7CsYDYo7A3VLE
 M9DtJHGG6yfsT4yGDkOtvxufKM+kaxrC3I8IcSjl7zO4Wbjptu5oIgwpN/6um01J
 hNKu/5WgwelZyT/iJPRriVlUdOhZjF/el18GyfC+p4foPsmOPfGy5F4CCcbfsqyy
 1mBwh3t02jiUV1a3a2/dm3rolgOCgo5aWwtKnzu1xAm+VHmn+FDrTTmMCsMZbLZT
 XG24SQA+k0V26ZHbSzgq0D5OP6cZh1BVUHoMKCHkLzZ2MiOESqcdm7HBuDEcn5B1
 ur4nFcj+usVsHdrss7iPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1796832115; x=1796918515; bh=V
 y9mWpzuTWRDYjaMe8LTxbN6fGSVSCUxv8Hr2rMnzhk=; b=0wn8aNNS9+dwHbxiS
 dclptyi9OSdpViHLFpFOWS2z9OXBUz4hSBFMXDtStTy3Q/1sXClBIJUGh7M/uu7T
 vUfxxcUYrav56XIOMFiLVthzqkF8thAuseVkJDswmTGlVajOoZBEh6Ac1f2mDYxx
 BS7a6c8fpfz0V8EfcBRiYxb2mzlT/dEvSbgFMUdQ5kXEkc0I6zNYmBGRBnl9yATf
 4B95M2aBHEZlkOsP2f9fm6I7cJfUHxw2i7Hi4tBL/4fbsgidtEPui7V7rmttb6sE
 mysdNlZYf1dYHH/ko4gpCDemiM7ZXviP6Yf1Y7EGrdlYyhSqD/iJEnKe7LtQ4M4d
 TS9xA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796832115; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:sPhnYWc4sXEP5D2RBVexM5zUqL9AXy4LHbNRbQygUCI1vGb
 nDFz2Rcow6oAlglvsSWEDQRpC1FLPhKoh1s6JULCJAXp3eoEovRySJxQAvv1sz3W
 59VpDEV2e1DUQTv2W0NNTgCUH5TorgrArMwy5ve3u767zH/SFRK4HH1IOW6N0w5g
 RcvWSu0VhiQ6EB1DUICj+w0ORX1pD+IcHeZrvq+b7M2frkmn1Ja6ZTT/xU9Hmeab
 9OoNnIw6x9VdjiwPpiLAOPRPi6Qj3Ud6acXRs3iPJMoyMun/SEpBm/yg/u3pdHh0
 AWHvQVtxNJ6r4MwFMSGpTCWRsZXPlQy8aMR5DCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:azhpIZak4+6Vhd7BuoeFZT2Es1tXhb9V3XsbbFyAwNA=:ZDF9esT+JpEbPnbv69nswZS5klMnimmgqg/CLaPvsvg=;
X-ME-Sender: <xms:c3sZaydyuaStpNpooZqP16RHFgNyqcHL3l7TZgf9TQq7ozbLue6JKg>
 <xme:c3sZa4iRI4_TOmcgvac7PEbT576SHt-kOoikcVJBNvT0yl9HqGhwNrijmb-qpiUuN
 lk2B_8wHP2GJfyXSUAzMdM69MtzZP8qCe9uNFCeCD5L35XJL4RtUZA>
X-ME-Received: <xmr:c3sZa2QwRA90Z8zBY7_XwHX45_un_OsO2UTfOi2iZHigYnuTWSrwXGpJ-C_ueX1ckgewqutfKxG4Lkd5SQXmQKuj2yQ->
X-ME-Proxy-Cause: dmFkZTE7eF8guVX+np2l4lr7gP/Nlh0VskOXBVTuuULH+QOKlAiJjMRuWEFFgRqffD0fIH
 kztbAlTicdTbqcQYnr9j/W2Xn8sLMgVnLeevSTDLwRD9G1CI80FTrTJsb1OtNd39eVSJfi
 FWtGaGa/4QqCfc3P8M4Obv7HqqdfPm6DeypZOA4woIrUgnWHSciFOT81sbnrhrawX0G9mU
 /OsFnYzYuVOnm+D86ZlSJJwaY6xBxaiaoNKAFUMC6DurzKb7qrO6pFC5b4p49jQI60Y+Vf
 grknj6tlrbuFa1+nifOpFjQihUDsiLbRk1jEYM51wvSaEsgtDNT9gS91Nyew2dERs2RtSl
 ClryAJX9yFPBPAOnpR7ESdcxnopqujPSZzIL8ACUD0JyzTEiFfSKFWBdJrRpODWloQ3G6J
 fFzQW+zGs99YC0oOsGOheelXRf5W04rY5SX/0C27s9adX8p1X7v6nvpyps+oarEEKnGzTX
 u187pQesJZVkQVNx6E7utaiGJ2ntBD6mxovsEj9pXb8Iyl2AUK8tnSKBZ/f+c/OHStQ9ir
 wKs+8FWF2ccbatEyZ8HFTZm4CZKpwuBfKfo7PmVCnxlyjC09epIbAMQSw910lAqrrxBtTH
 7y0LS2lYDNsY8W6GOAkEzqPA8etcDmngPf0KLYuTCghGbPZHVUbQKWr1LWPg
X-ME-Proxy: <xmx:c3sZaxwSRvAwq5k5DgUa4wz4KuA737aXYW-bHsu3nK1TC-14zQfg6A>
 <xmx:c3sZaxfUM3AEiD5Y19h2hUuoWm5JJz61uqq395Al9WWYyM0NyEDM8A>
 <xmx:c3sZa9JArPWuvHHcj5l86Se0XbEU9hRPrmkRnC18bmSHc8XKXAiJkA>
 <xmx:c3sZayHD8iNZQy8RL9tXb4JovheY6Jbs-chzPOZLOCrO32Asf3jg0w>
 <xmx:c3sZa-r_h5s--_TWCp_3o8XBl7Kvm_BW2bXSf_hDkeR2pzya_UROz3pk>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 11:01:54 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: dev@dpdk.org
Cc: Dmitry Kozlyuk <dmitry.kozliuk@gmail.com>
Subject: [PATCH v2 1/3] ipc: avoid copying hotplug requests
Date: Wed,  9 Dec 2026 16:18:12 +0100
Message-ID: <20261209160138.1144689-2-thomas@monjalon.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209160138.1144689-1-thomas@monjalon.net>
References: <20261103170717.1243319-1-thomas@monjalon.net>
 <20261209160138.1144689-1-thomas@monjalon.net>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hotplug IPC request parameters were built separately
from the message buffers and copied later
into rte_mp_msg.param before sending.

It is simpler to allocate the whole message
and write parameters inside it.

This also prepares hotplug requests to better use the available space.

Signed-off-by: Thomas Monjalon <thomas@monjalon.net>
---
 lib/eal/common/eal_common_dev.c | 50 +++++++++++-----------
 lib/eal/common/hotplug_mp.c     | 74 +++++++++++++++------------------
 lib/eal/common/hotplug_mp.h     |  5 ++-
 lib/eal/windows/eal_mp.c        |  8 ++--
 4 files changed, 66 insertions(+), 71 deletions(-)

diff --git a/lib/eal/common/eal_common_dev.c b/lib/eal/common/eal_common_dev.c
index 39d5745142..faa09114cb 100644
--- a/lib/eal/common/eal_common_dev.c
+++ b/lib/eal/common/eal_common_dev.c
@@ -268,7 +268,8 @@ int
 rte_dev_probe(const char *devargs)
 {
 	bool do_mp = !eal_mp_is_disabled();
-	struct eal_dev_mp_req req;
+	struct rte_mp_msg mp_req;
+	struct eal_dev_mp_req *mp_req_param = (struct eal_dev_mp_req *)mp_req.param;
 	struct rte_device *dev;
 	int ret;
 
@@ -281,25 +282,25 @@ rte_dev_probe(const char *devargs)
 		return -E2BIG;
 	}
 
-	memset(&req, 0, sizeof(req));
-	req.t = EAL_DEV_REQ_TYPE_ATTACH;
-	strlcpy(req.devargs, devargs, EAL_DEV_MP_DEV_ARGS_MAX_LEN);
+	memset(&mp_req, 0, sizeof(mp_req));
+	mp_req_param->t = EAL_DEV_REQ_TYPE_ATTACH;
+	strlcpy(mp_req_param->devargs, devargs, EAL_DEV_MP_DEV_ARGS_MAX_LEN);
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
 		/**
 		 * If in secondary process, just send IPC request to
 		 * primary process.
 		 */
-		ret = eal_dev_hotplug_request_to_primary(&req);
+		ret = eal_dev_hotplug_request_to_primary(&mp_req);
 		if (ret != 0) {
 			EAL_LOG(ERR,
 				"Failed to send hotplug request to primary");
 			return -ENOMSG;
 		}
-		if (req.result != 0)
+		if (mp_req_param->result != 0)
 			EAL_LOG(ERR,
 				"Failed to hotplug add device");
-		return req.result;
+		return mp_req_param->result;
 	}
 
 	/* attach a shared device from primary start from here: */
@@ -326,7 +327,7 @@ rte_dev_probe(const char *devargs)
 		goto skip_mp_notify;
 
 	/* primary send attach sync request to secondary. */
-	ret = eal_dev_hotplug_request_to_secondary(&req);
+	ret = eal_dev_hotplug_request_to_secondary(&mp_req);
 
 	/* if any communication error, we need to rollback. */
 	if (ret != 0) {
@@ -340,10 +341,10 @@ rte_dev_probe(const char *devargs)
 	 * if any secondary failed to attach, we need to consider if rollback
 	 * is necessary.
 	 */
-	if (req.result != 0) {
+	if (mp_req_param->result != 0) {
 		EAL_LOG(ERR,
 			"Failed to attach device on secondary process");
-		ret = req.result;
+		ret = mp_req_param->result;
 
 		/* for -EEXIST, we don't need to rollback. */
 		if (ret == -EEXIST)
@@ -356,10 +357,10 @@ rte_dev_probe(const char *devargs)
 
 rollback:
 	if (do_mp) {
-		req.t = EAL_DEV_REQ_TYPE_ATTACH_ROLLBACK;
+		mp_req_param->t = EAL_DEV_REQ_TYPE_ATTACH_ROLLBACK;
 
 		/* primary send rollback request to secondary. */
-		if (eal_dev_hotplug_request_to_secondary(&req) != 0)
+		if (eal_dev_hotplug_request_to_secondary(&mp_req) != 0)
 			EAL_LOG(WARNING,
 				"Failed to rollback device attach on secondary."
 				"Devices in secondary may not sync with primary");
@@ -425,7 +426,8 @@ int
 rte_dev_remove(struct rte_device *dev)
 {
 	bool do_mp = !eal_mp_is_disabled();
-	struct eal_dev_mp_req req;
+	struct rte_mp_msg mp_req;
+	struct eal_dev_mp_req *mp_req_param = (struct eal_dev_mp_req *)mp_req.param;
 	char *devargs;
 	int ret;
 
@@ -441,9 +443,9 @@ rte_dev_remove(struct rte_device *dev)
 	if (ret != 0)
 		return ret;
 
-	memset(&req, 0, sizeof(req));
-	req.t = EAL_DEV_REQ_TYPE_DETACH;
-	strlcpy(req.devargs, devargs, EAL_DEV_MP_DEV_ARGS_MAX_LEN);
+	memset(&mp_req, 0, sizeof(mp_req));
+	mp_req_param->t = EAL_DEV_REQ_TYPE_DETACH;
+	strlcpy(mp_req_param->devargs, devargs, EAL_DEV_MP_DEV_ARGS_MAX_LEN);
 	free(devargs);
 
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
@@ -451,22 +453,22 @@ rte_dev_remove(struct rte_device *dev)
 		 * If in secondary process, just send IPC request to
 		 * primary process.
 		 */
-		ret = eal_dev_hotplug_request_to_primary(&req);
+		ret = eal_dev_hotplug_request_to_primary(&mp_req);
 		if (ret != 0) {
 			EAL_LOG(ERR,
 				"Failed to send hotplug request to primary");
 			return -ENOMSG;
 		}
-		if (req.result != 0)
+		if (mp_req_param->result != 0)
 			EAL_LOG(ERR,
 				"Failed to hotplug remove device");
-		return req.result;
+		return mp_req_param->result;
 	}
 
 	/* detach a device from primary start from here: */
 
 	/* primary send detach sync request to secondary */
-	ret = eal_dev_hotplug_request_to_secondary(&req);
+	ret = eal_dev_hotplug_request_to_secondary(&mp_req);
 
 	/**
 	 * if communication error, we need to rollback, because it is possible
@@ -483,10 +485,10 @@ rte_dev_remove(struct rte_device *dev)
 	 * if any secondary failed to detach, we need to consider if rollback
 	 * is necessary.
 	 */
-	if (req.result != 0) {
+	if (mp_req_param->result != 0) {
 		EAL_LOG(ERR,
 			"Failed to detach device on secondary process");
-		ret = req.result;
+		ret = mp_req_param->result;
 		/**
 		 * if -ENOENT, we don't need to rollback, since devices is
 		 * already detached on secondary process.
@@ -513,10 +515,10 @@ rte_dev_remove(struct rte_device *dev)
 
 rollback:
 	if (do_mp) {
-		req.t = EAL_DEV_REQ_TYPE_DETACH_ROLLBACK;
+		mp_req_param->t = EAL_DEV_REQ_TYPE_DETACH_ROLLBACK;
 
 		/* primary send rollback request to secondary. */
-		if (eal_dev_hotplug_request_to_secondary(&req) != 0)
+		if (eal_dev_hotplug_request_to_secondary(&mp_req) != 0)
 			EAL_LOG(WARNING,
 				"Failed to rollback device detach on secondary."
 				"Devices in secondary may not sync with primary");
diff --git a/lib/eal/common/hotplug_mp.c b/lib/eal/common/hotplug_mp.c
index 57a5c0bdfe..3cc1901bee 100644
--- a/lib/eal/common/hotplug_mp.c
+++ b/lib/eal/common/hotplug_mp.c
@@ -86,42 +86,38 @@ static void
 __handle_secondary_request(void *param)
 {
 	struct mp_reply_bundle *bundle = param;
-		const struct rte_mp_msg *msg = &bundle->msg;
-	const struct eal_dev_mp_req *req =
-		(const struct eal_dev_mp_req *)msg->param;
-	struct eal_dev_mp_req tmp_req;
+	struct rte_mp_msg *mp_req = &bundle->msg;
+	struct eal_dev_mp_req *mp_req_param = (struct eal_dev_mp_req *)mp_req->param;
 	struct rte_devargs da;
 	struct rte_device *dev;
 	struct rte_bus *bus;
 	int ret = 0;
 
-	tmp_req = *req;
-
 	memset(&da, 0, sizeof(da));
-	if (req->t == EAL_DEV_REQ_TYPE_ATTACH) {
-		ret = local_dev_probe(req->devargs, &dev);
+	if (mp_req_param->t == EAL_DEV_REQ_TYPE_ATTACH) {
+		ret = local_dev_probe(mp_req_param->devargs, &dev);
 		if (ret != 0 && ret != -EEXIST) {
 			EAL_LOG(ERR, "Failed to hotplug add device on primary");
 			goto finish;
 		}
-		ret = eal_dev_hotplug_request_to_secondary(&tmp_req);
+		ret = eal_dev_hotplug_request_to_secondary(mp_req);
 		if (ret != 0) {
 			EAL_LOG(ERR, "Failed to send hotplug request to secondary");
 			ret = -ENOMSG;
 			goto rollback;
 		}
-		if (tmp_req.result != 0) {
-			ret = tmp_req.result;
+		if (mp_req_param->result != 0) {
+			ret = mp_req_param->result;
 			EAL_LOG(ERR, "Failed to hotplug add device on secondary");
 			if (ret != -EEXIST)
 				goto rollback;
 		}
-	} else if (req->t == EAL_DEV_REQ_TYPE_DETACH) {
-		ret = rte_devargs_parse(&da, req->devargs);
+	} else if (mp_req_param->t == EAL_DEV_REQ_TYPE_DETACH) {
+		ret = rte_devargs_parse(&da, mp_req_param->devargs);
 		if (ret != 0)
 			goto finish;
 
-		ret = eal_dev_hotplug_request_to_secondary(&tmp_req);
+		ret = eal_dev_hotplug_request_to_secondary(mp_req);
 		if (ret != 0) {
 			EAL_LOG(ERR, "Failed to send hotplug request to secondary");
 			ret = -ENOMSG;
@@ -142,9 +138,9 @@ __handle_secondary_request(void *param)
 			goto finish;
 		}
 
-		if (tmp_req.result != 0) {
+		if (mp_req_param->result != 0) {
 			EAL_LOG(ERR, "Failed to hotplug remove device on secondary");
-			ret = tmp_req.result;
+			ret = mp_req_param->result;
 			if (ret != -ENOENT)
 				goto rollback;
 		}
@@ -162,17 +158,17 @@ __handle_secondary_request(void *param)
 	goto finish;
 
 rollback:
-	if (req->t == EAL_DEV_REQ_TYPE_ATTACH) {
-		tmp_req.t = EAL_DEV_REQ_TYPE_ATTACH_ROLLBACK;
-		eal_dev_hotplug_request_to_secondary(&tmp_req);
+	if (mp_req_param->t == EAL_DEV_REQ_TYPE_ATTACH) {
+		mp_req_param->t = EAL_DEV_REQ_TYPE_ATTACH_ROLLBACK;
+		eal_dev_hotplug_request_to_secondary(mp_req);
 		local_dev_remove(dev);
 	} else {
-		tmp_req.t = EAL_DEV_REQ_TYPE_DETACH_ROLLBACK;
-		eal_dev_hotplug_request_to_secondary(&tmp_req);
+		mp_req_param->t = EAL_DEV_REQ_TYPE_DETACH_ROLLBACK;
+		eal_dev_hotplug_request_to_secondary(mp_req);
 	}
 
 finish:
-	ret = send_response_to_secondary(&tmp_req, ret, bundle->peer);
+	ret = send_response_to_secondary(mp_req_param, ret, bundle->peer);
 	if (ret)
 		EAL_LOG(ERR, "failed to send response to secondary");
 
@@ -363,20 +359,18 @@ handle_primary_request(const struct rte_mp_msg *msg, const void *peer)
 	return 0;
 }
 
-int eal_dev_hotplug_request_to_primary(struct eal_dev_mp_req *req)
+int eal_dev_hotplug_request_to_primary(struct rte_mp_msg *mp_req)
 {
-	struct rte_mp_msg mp_req;
+	struct eal_dev_mp_req *mp_req_param = (struct eal_dev_mp_req *)mp_req->param;
 	struct rte_mp_reply mp_reply;
 	struct timespec ts = {.tv_sec = MP_TIMEOUT_S, .tv_nsec = 0};
 	struct eal_dev_mp_req *resp;
 	int ret;
 
-	memset(&mp_req, 0, sizeof(mp_req));
-	memcpy(mp_req.param, req, sizeof(*req));
-	mp_req.len_param = sizeof(*req);
-	strlcpy(mp_req.name, EAL_DEV_MP_ACTION_REQUEST, sizeof(mp_req.name));
+	mp_req->len_param = sizeof(*mp_req_param);
+	strlcpy(mp_req->name, EAL_DEV_MP_ACTION_REQUEST, sizeof(mp_req->name));
 
-	ret = rte_mp_request_sync(&mp_req, &mp_reply, &ts);
+	ret = rte_mp_request_sync(mp_req, &mp_reply, &ts);
 	if (ret || mp_reply.nb_received != 1) {
 		EAL_LOG(ERR, "Cannot send request to primary");
 		if (!ret)
@@ -385,26 +379,24 @@ int eal_dev_hotplug_request_to_primary(struct eal_dev_mp_req *req)
 	}
 
 	resp = (struct eal_dev_mp_req *)mp_reply.msgs[0].param;
-	req->result = resp->result;
+	mp_req_param->result = resp->result;
 
 	free(mp_reply.msgs);
 	return ret;
 }
 
-int eal_dev_hotplug_request_to_secondary(struct eal_dev_mp_req *req)
+int eal_dev_hotplug_request_to_secondary(struct rte_mp_msg *mp_req)
 {
-	struct rte_mp_msg mp_req;
+	struct eal_dev_mp_req *mp_req_param = (struct eal_dev_mp_req *)mp_req->param;
 	struct rte_mp_reply mp_reply;
 	struct timespec ts = {.tv_sec = MP_TIMEOUT_S, .tv_nsec = 0};
 	int ret;
 	int i;
 
-	memset(&mp_req, 0, sizeof(mp_req));
-	memcpy(mp_req.param, req, sizeof(*req));
-	mp_req.len_param = sizeof(*req);
-	strlcpy(mp_req.name, EAL_DEV_MP_ACTION_REQUEST, sizeof(mp_req.name));
+	mp_req->len_param = sizeof(*mp_req_param);
+	strlcpy(mp_req->name, EAL_DEV_MP_ACTION_REQUEST, sizeof(mp_req->name));
 
-	ret = rte_mp_request_sync(&mp_req, &mp_reply, &ts);
+	ret = rte_mp_request_sync(mp_req, &mp_reply, &ts);
 	if (ret != 0) {
 		/* if IPC is not supported, behave as if the call succeeded */
 		if (rte_errno != ENOTSUP)
@@ -420,18 +412,18 @@ int eal_dev_hotplug_request_to_secondary(struct eal_dev_mp_req *req)
 		return -1;
 	}
 
-	req->result = 0;
+	mp_req_param->result = 0;
 	for (i = 0; i < mp_reply.nb_received; i++) {
 		struct eal_dev_mp_req *resp =
 			(struct eal_dev_mp_req *)mp_reply.msgs[i].param;
 		if (resp->result != 0) {
-			if (req->t == EAL_DEV_REQ_TYPE_ATTACH &&
+			if (mp_req_param->t == EAL_DEV_REQ_TYPE_ATTACH &&
 				resp->result == -EEXIST)
 				continue;
-			if (req->t == EAL_DEV_REQ_TYPE_DETACH &&
+			if (mp_req_param->t == EAL_DEV_REQ_TYPE_DETACH &&
 				resp->result == -ENOENT)
 				continue;
-			req->result = resp->result;
+			mp_req_param->result = resp->result;
 		}
 	}
 
diff --git a/lib/eal/common/hotplug_mp.h b/lib/eal/common/hotplug_mp.h
index 7221284286..c12a957935 100644
--- a/lib/eal/common/hotplug_mp.h
+++ b/lib/eal/common/hotplug_mp.h
@@ -5,6 +5,7 @@
 #ifndef _HOTPLUG_MP_H_
 #define _HOTPLUG_MP_H_
 
+#include "rte_eal.h"
 #include "rte_dev.h"
 
 #define EAL_DEV_MP_ACTION_REQUEST      "eal_dev_mp_request"
@@ -47,14 +48,14 @@ eal_mp_dev_hotplug_cleanup(void);
  * request to primary process, this is invoked when an attach
  * or detach request is issued from primary process.
  */
-int eal_dev_hotplug_request_to_primary(struct eal_dev_mp_req *req);
+int eal_dev_hotplug_request_to_primary(struct rte_mp_msg *mp_req);
 
 /**
  * this is a synchronous wrapper for primary process send
  * request to secondary process, this is invoked when an attach
  * or detach request issued from secondary process.
  */
-int eal_dev_hotplug_request_to_secondary(struct eal_dev_mp_req *req);
+int eal_dev_hotplug_request_to_secondary(struct rte_mp_msg *mp_req);
 
 
 #endif /* _HOTPLUG_MP_H_ */
diff --git a/lib/eal/windows/eal_mp.c b/lib/eal/windows/eal_mp.c
index 6703355318..66b6e7c98c 100644
--- a/lib/eal/windows/eal_mp.c
+++ b/lib/eal/windows/eal_mp.c
@@ -118,15 +118,15 @@ request_sync(void)
 }
 
 int
-eal_dev_hotplug_request_to_primary(struct eal_dev_mp_req *req)
+eal_dev_hotplug_request_to_primary(struct rte_mp_msg *mp_req)
 {
-	RTE_SET_USED(req);
+	RTE_SET_USED(mp_req);
 	return 0;
 }
 
 int
-eal_dev_hotplug_request_to_secondary(struct eal_dev_mp_req *req)
+eal_dev_hotplug_request_to_secondary(struct rte_mp_msg *mp_req)
 {
-	RTE_SET_USED(req);
+	RTE_SET_USED(mp_req);
 	return 0;
 }
-- 
2.56.1

