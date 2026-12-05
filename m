Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1CE606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ok+uFaRv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D4B6E42E67;
	Sat,  5 Dec 2026 21:53:36 +0100 (CET)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by mails.dpdk.org (Postfix) with ESMTPS id DC1DA42DA1
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:34 +0100 (CET)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so879627b3a.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504013;
 x=1797108813; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=Ok+uFaRvuq6ZQrVCcWUiAXkDDOZF1PhwB1QmkQTAD0uBt82casV/65jmtBqxMvfT7a
 VgfRGkGuBsYX0DU1huuYEIuEJ0D8N3gZ9FFcnGSUR51dPmT9J+V2sn2ja2jxwvm76dWz
 RbK/6vQPVFz7qZQdw0r54ZXCPb+MDgsPq0l6FtRyJOltQ7rTZrk+en5iZFYNDaqHTo7O
 dchyUvVg15fCBU1C86rJExvnC4Id/bokCLck+poc3QJXMt6wo7TR6wfTpemo7FQj32d5
 B0W5zd8eMmvadxV9PwxBjkIw0uZFoexXuVnET/+9BYmsiBFVCJSLQQykESrlBRLRAhEe
 ITsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504013; x=1797108813;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=g2fXbERxzqjJwzP5B6YLT/cMxW2a1f5F61UNJYXkFcYv9ZYinqGEmLzY39n7mjf2/8
 I08BwL2XGw89QhK5mMknH7e4dQaQRsHxiCEPbeuBkrw2JDO3utggY2B1moabtIkzXCqn
 NPoLW4cOULFP09ObGNO+b2kYN3c00vlxhIQtneW3Bbffm2uqFVOpB5I1Ko/3QRHVEhlG
 PD5YRHxwvZg+4EIhVzVBV7HchvUYRdJyhp53nN+9J9CHLu17pjPZpESA23oyF5VBSpzL
 KKJjcl7JI5bRpr1Yv/blPAv2VLrpS3alfBkvENiw2+fVPrbxehA/0ekQEFGh6FhQ7rxH
 Dn/g==
X-Gm-Message-State: AB4q+uGXJdNJHysJmWf2rWpscj9prCbvKD9kNOaFrijM3qm/NIl4SSIM
 w19wT5xWbAKiabsI/u90lw/7bA6brBrZkoPH3PFwBN1GPxFh0z9R+2EaSvEN+xYb6ZR4H4Fw8Q1
 BHllE
X-Gm-Gg: AZFdTZchJiMzFjVx9kpRgeGeWlxiqeAPfeJtSwjyOnEKs3DnPjEMa6hAmHnBBoi003l
 PTVsisY1BQbT8MP4xBagb/ePeM3ltCf+HBczNP3roDZJaQLDKClrjqD3JBacdI13zWJDdj+/7KY
 RpOac/CH27v2XG//S1GjEHePnLOpjw+KyU6F9s7vZ3l9bX+uo9m9LO30AYYTuSFwFrlFPvi/Hnr
 BAjZi6sXiHOkG6hA1OMDT9vKO95z2s8G9YxMSvhnIOUxo1Sr7DJ58qC70LdkhyFKcIxKYix1G7M
 lhSPJbVVwTJCg5xxN+ec56zqfwjPqL3D0ZlszGWY/BhK0XMJW51ZLbaaELK7G92mcGlkCXiqrD0
 Kyuw5noEhEHC5LKJC630AnNdz3tIBEL2hCfx43piAKHJ0sfeAp4XFxe+fIBzsSKJ3vuRO8E7kd3
 r/U2nlRkPtpeaGx1pgpA7zHmANbHOsveqm5iiJuTeqipCmEtocDGQjlaeqsbQx8rbcBDQe/mLbL
 q6IIOF4HEqJFgcPOPeQRKWsYA2p7jbHR16EbztFQelxvg3SKzXY2PHHzneoRDSfzGPuGgrP4KN5
 Pt21oe2hglyMYGaY/PGMXBmgwduDxe8XXKrXVFt8KL71FfQdoMqjkW1rdatn6IuVB4q6
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id
 98e67ed59e1d1-3b5e05d66ffmr5058616a91.20.1796504013352; 
 Sat, 05 Dec 2026 12:53:33 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:33 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v5 60/68] baseband/turbo_sw: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:31 -0800
Message-ID: <20261205205221.1131118-61-stephen@networkplumber.org>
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

parse_u16_arg() never checked the end pointer, so a value such as "8junk"
was accepted, and it used base 0, so a leading zero silently selected
octal.

It was also used for both device arguments, but only queues_num is a
uint16_t; socket_id is an int, so parsing it wrote two bytes into a four
byte object and left the rest uninitialised.

The handler did nothing beyond a range checked store, so drop it and pass
rte_kvargs_handle_u16() and rte_kvargs_handle_socket_id() directly, each
matching the width of the field it fills.

The open coded range check only tested the upper bound, so a negative
socket id such as -5 was accepted and used. The helper checks both ends,
accepting -1, which is SOCKET_ID_ANY, through RTE_MAX_NUMA_NODES - 1, so
the check is now redundant and is removed.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 .../baseband/turbo_sw/bbdev_turbo_software.c  | 29 ++-----------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/drivers/baseband/turbo_sw/bbdev_turbo_software.c b/drivers/baseband/turbo_sw/bbdev_turbo_software.c
index 9d5c505943..afe6e8828d 100644
--- a/drivers/baseband/turbo_sw/bbdev_turbo_software.c
+++ b/drivers/baseband/turbo_sw/bbdev_turbo_software.c
@@ -1835,25 +1835,6 @@ dequeue_enc_ops(struct rte_bbdev_queue_data *q_data,
 	return nb_dequeued;
 }
 
-/* Parse 16bit integer from string argument */
-static inline int
-parse_u16_arg(const char *key, const char *value, void *extra_args)
-{
-	uint16_t *u16 = extra_args;
-	unsigned int long result;
-
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-	errno = 0;
-	result = strtoul(value, NULL, 0);
-	if ((result >= (1 << 16)) || (errno != 0)) {
-		rte_bbdev_log(ERR, "Invalid value %lu for %s", result, key);
-		return -ERANGE;
-	}
-	*u16 = (uint16_t)result;
-	return 0;
-}
-
 /* Parse parameters used to create device */
 static int
 parse_turbo_sw_params(struct turbo_sw_params *params, const char *input_args)
@@ -1869,20 +1850,14 @@ parse_turbo_sw_params(struct turbo_sw_params *params, const char *input_args)
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, turbo_sw_valid_params[0],
-					&parse_u16_arg, &params->queues_num);
+					rte_kvargs_handle_u16, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist, turbo_sw_valid_params[1],
-					&parse_u16_arg, &params->socket_id);
+					rte_kvargs_handle_socket_id, &params->socket_id);
 		if (ret < 0)
 			goto exit;
-
-		if (params->socket_id >= RTE_MAX_NUMA_NODES) {
-			rte_bbdev_log(ERR, "Invalid socket, must be < %u",
-					RTE_MAX_NUMA_NODES);
-			goto exit;
-		}
 	}
 
 exit:
-- 
2.53.0

