Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03432606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gri53kjO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 37C9B427CB;
	Sat,  5 Dec 2026 21:53:05 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 379AB42791
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:03 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so1165630a91.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503982;
 x=1797108782; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pCyhR1KjTx5metlmQohrrCjOm14YVD/tzHmzIIqVN7U=;
 b=gri53kjOUOeKawiNxe2OjkrpJsF0IGCLRa2gnu6xV3vYN6rOzqdPMgTe+9ikfdqDU4
 C9dKiCXqf0Z0oA+MkPdCaU8pbXqY+kXRF0yGkW7zfBuets/9sUF+wVuwH5pjMJEQ4H05
 +5VN+fNDtChGV4amOUSv+9/EJTV3uqPMu2OQD6mAzsl2jfSsN9ATQwOsSYEUM684ivH8
 JQTONs28YNCCoc/gxh4SKe69GPCeH+Aqa18AU0LGSA9xvGqy12+2/hstJUScYi42syhf
 4VeMbpzwaOaCrxL4Fy0W7y/04bL70ypRICuBdWcAEsuH25ny9FVoqrKxG4dZtcyEewoS
 +75g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503982; x=1797108782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pCyhR1KjTx5metlmQohrrCjOm14YVD/tzHmzIIqVN7U=;
 b=IAsk13OtvZONVtITI31Pg9GRToiug+1Eg0Lt5Q+JEeFVVd7qu8bnhqZh3vhU5+nupP
 aqch1Hxi+IQhFSqwLRoBiWCKz2fCNMzF7/l6eauhXP54vz8nmYXgtqzy2v9EE9joCwfb
 D5BwDs5k/vg3vxYfQpImdr5M7b+xwU+F+gpDZAA0d5GVH6GYxycDb/miWyec+v0/izGW
 7whDhT6F0Zr+JQpBeuvFSxxcQfqn91qjFo4HaR0JySleT8TEi2MUBYIfysSqsjWirDRZ
 qEB2nQYEdg0ArcBZqXhwO0sy7ARTZHxaSvq0wMbrSLKa6oRRe8BseqNf2HePopZlArb/
 jxJA==
X-Gm-Message-State: AB4q+uGxRqluYrIYbZBiCIeZsVY5feKIL3o0fCFc+8Qpo7TiDg9prScm
 UtXg44rkENJYCTwQYHNFpGxkYc6KpcDP8vfhvX0IWE1tdGhz0+jfdwllW5HPxDMBwrWkFamc+Tc
 35Zc5yOo=
X-Gm-Gg: AZFdTZeTySMf8hn/MPYbU2yHjyaaMIsC5qfxs3p1WcTcKOrylWAo+2smpL1bStyM4CX
 OePi94foEAT7RqwQXH/h98zacOQI8MtIIPXA+Fe3bSe1gvzGRSUL3ZVfnTpMKy8yOw79j08EVNl
 6jo18CZ0/rpg/+pPBrfhFqlrkMohIMOJS10P59HI/tObgfVqD8ubUzBrX1SO4Z9p8Bv9SGK0ryU
 KyXIRKf11mdfYebD4V9Gz7c7auMA38HH5YdeIqEEjr8s0GvZukS3tP9DWrZ/jHjn1kUFCcyhE3/
 6AjA1w35DBRLjVqLQppnqQb75lzgGFRhOVNerhLgiXzaFPSAmn03m6LgJI7lmyotFmr60Ko+No6
 mwOmhERZmT0sO2q9xT0UTEvDMEHny1oicXokMgBMsOsf0iP8pmGTmMqfHX+SrnJUcYj1w2rIea4
 s5u2PuN6c+zvbxMJnWikZlX00EIpodtobAS3/ss4qbQPSjPoW1GL/FMjd+0vtYplCLdz9BkFpaT
 IgGiXjkGDPz8sQciI5UHnpgrxwmLKUAfG5Ig2bJ4R2rc3zfharNcOqEBtQaTt4vSypsYQL3rJfM
 x6Pq/0sYLrD9J/KlgaSRQ/SJqLopIueH0Ie8kmY56LyTSqDO4LL0hYaRtDbvjnh1Cx+v
X-Received: by 2002:a17:90a:da8e:b0:3ac:8af9:4a6a with SMTP id
 98e67ed59e1d1-3b5e06bf3d5mr5488010a91.42.1796503981705; 
 Sat, 05 Dec 2026 12:53:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v5 32/68] net/iavf: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:03 -0800
Message-ID: <20261205205221.1131118-33-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

parse_u16() ignores the end pointer, so "8junk" is accepted, and assigns
a u64 into a u16 without a range check, so "65536" wraps to zero. Zero
is still rejected, as it is the unset marker for quanta_size.

parse_bool() checks neither errno nor the end pointer.

iavf_parse_watchdog_period() uses atoi(), which cannot report an error
at all, so a malformed value becomes zero and the negative check never
fires.

no-poll-on-link-down, auto_reset and enable_lldp are booleans, so make
the fields bool and use rte_kvargs_handle_bool(). That is every caller
of the local parse_bool(), so it goes away too. A bare key now enables
the option, and the usual spellings are accepted.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/iavf/iavf.h        |  6 +--
 drivers/net/intel/iavf/iavf_ethdev.c | 55 +++++++++-------------------
 2 files changed, 20 insertions(+), 41 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf.h b/drivers/net/intel/iavf/iavf.h
index 0c98ae28e1..4650b5dd7e 100644
--- a/drivers/net/intel/iavf/iavf.h
+++ b/drivers/net/intel/iavf/iavf.h
@@ -324,10 +324,10 @@ struct iavf_devargs {
 	uint8_t proto_xtr[IAVF_MAX_QUEUE_NUM];
 	uint16_t quanta_size;
 	uint32_t watchdog_period;
-	int auto_reset;
-	int no_poll_on_link_down;
+	bool auto_reset;
+	bool no_poll_on_link_down;
 	uint64_t mbuf_check;
-	int enable_lldp;
+	bool enable_lldp;
 };
 
 struct iavf_security_ctx;
diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
index 10069feae2..4a5ac0bc22 100644
--- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -3,6 +3,7 @@
  */
 
 #include <ctype.h>
+#include <limits.h>
 #include <sys/queue.h>
 #include <stdalign.h>
 #include <stdio.h>
@@ -13,6 +14,7 @@
 #include <stdarg.h>
 #include <inttypes.h>
 #include <rte_byteorder.h>
+#include <rte_kvargs.h>
 #include <rte_common.h>
 #include <rte_os_shim.h>
 
@@ -2399,11 +2401,10 @@ static int
 parse_u16(__rte_unused const char *key, const char *value, void *args)
 {
 	u16 *num = (u16 *)args;
-	u16 tmp;
+	uint64_t tmp;
 
-	errno = 0;
-	tmp = strtoull(value, NULL, 10);
-	if (errno || !tmp) {
+	/* zero is not accepted, it is the "unset" marker for this argument */
+	if (rte_kvargs_to_uint(value, 1, UINT16_MAX, &tmp) < 0) {
 		PMD_DRV_LOG(WARNING, "%s: \"%s\" is not a valid u16",
 			    key, value);
 		return -1;
@@ -2414,35 +2415,13 @@ parse_u16(__rte_unused const char *key, const char *value, void *args)
 	return 0;
 }
 
-static int
-parse_bool(const char *key, const char *value, void *args)
-{
-	int *i = (int *)args;
-	char *end;
-	int num;
-
-	num = strtoul(value, &end, 10);
-
-	if (num != 0 && num != 1) {
-		PMD_DRV_LOG(WARNING, "invalid value:\"%s\" for key:\"%s\", "
-			"value must be 0 or 1",
-			value, key);
-		return -1;
-	}
-
-	*i = num;
-	return 0;
-}
-
 static int
 iavf_parse_watchdog_period(__rte_unused const char *key, const char *value, void *args)
 {
 	int *num = (int *)args;
-	int tmp;
+	uint64_t tmp;
 
-	errno = 0;
-	tmp = atoi(value);
-	if (tmp < 0) {
+	if (rte_kvargs_to_uint(value, 0, INT_MAX, &tmp) < 0) {
 		PMD_DRV_LOG(WARNING, "%s: \"%s\" is not greater than or equal to zero",
 				key, value);
 		return -1;
@@ -2513,8 +2492,8 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 	int ret;
 	int watchdog_period = -1;
 
-	ad->devargs.auto_reset = 1;
-	ad->devargs.no_poll_on_link_down = 1;
+	ad->devargs.auto_reset = true;
+	ad->devargs.no_poll_on_link_down = true;
 
 	if (!devargs)
 		return 0;
@@ -2548,8 +2527,8 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 	else
 		ad->devargs.watchdog_period = watchdog_period;
 
-	ret = rte_kvargs_process(kvlist, IAVF_NO_POLL_ON_LINK_DOWN_ARG,
-				 &parse_bool, &ad->devargs.no_poll_on_link_down);
+	ret = rte_kvargs_process_opt(kvlist, IAVF_NO_POLL_ON_LINK_DOWN_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.no_poll_on_link_down);
 	if (ret)
 		goto bail;
 
@@ -2566,15 +2545,15 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 	if (ret)
 		goto bail;
 
-	ret = rte_kvargs_process(kvlist, IAVF_ENABLE_AUTO_RESET_ARG,
-				 &parse_bool, &ad->devargs.auto_reset);
+	ret = rte_kvargs_process_opt(kvlist, IAVF_ENABLE_AUTO_RESET_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.auto_reset);
 	if (ret)
 		goto bail;
 
-	if (ad->devargs.auto_reset != 0 && ad->devargs.no_poll_on_link_down == 0) {
+	if (ad->devargs.auto_reset && !ad->devargs.no_poll_on_link_down) {
 		PMD_INIT_LOG(WARNING,
 			"no-poll-on-link-down=0 is incompatible with auto_reset=1, ignoring");
-		ad->devargs.no_poll_on_link_down = 1;
+		ad->devargs.no_poll_on_link_down = true;
 	}
 
 	if (rte_kvargs_count(kvlist, IAVF_ENABLE_PTYPE_LLDP_ARG) > 0) {
@@ -2584,8 +2563,8 @@ static int iavf_parse_devargs(struct rte_eth_dev *dev)
 		goto bail;
 	}
 
-	ret = rte_kvargs_process(kvlist, IAVF_ENABLE_LLDP_ARG,
-				 &parse_bool, &ad->devargs.enable_lldp);
+	ret = rte_kvargs_process_opt(kvlist, IAVF_ENABLE_LLDP_ARG,
+				 rte_kvargs_handle_bool, &ad->devargs.enable_lldp);
 	if (ret)
 		goto bail;
 
-- 
2.53.0

