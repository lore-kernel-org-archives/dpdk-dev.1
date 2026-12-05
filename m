Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9293606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=To0oIgSR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 75AED42DDF;
	Sat,  5 Dec 2026 07:26:50 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 83C8B42D2E
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:44 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so11042895ad.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796452003;
 x=1797056803; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=To0oIgSR99eNfmtOvZQqhoHU0LITMQc7NECzxSPRZ3IHfsRALsh1mi+3hMkQ0RjUJW
 WEFfXwUBShS+yikt8gEf+SpTJp1cGs9JosJzOXsIGLVlSx7QUHZa5H3pUngG9jRBgSEE
 Cb1kkPnGDVAUykTmkmw2kSUvyedR2pEH8yWbN5a3DewXPf04eHz1pD1xaJLHCph4P6Xt
 KM7XVGyfqe20dVVdvO5JYtbI92roHszo+c+pfdaR0BH8Y8ZBzkaa3zO8ei6jQmsqa6za
 tMRKP5Iuy0dkRL9wzVMBnULpmYtnVH/BF70o8KH2pyocv/jXl2OnZd0UfBS6j9aHc9zT
 A7kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452003; x=1797056803;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=fGP/SH3e0wEXO+mAGODJLi3OzQCK8lhoTnXl+X5n2QmzRiICUYijUFSSJ8klxmnxFi
 DDbpPp7/jyf7RUPB5oXmB29/ado+XFTm0BOKZb5B/T6r/M6Horx673lV4Ou4Uif4AzOT
 IjNlzh3CK2+ofMC6GQIHurKmz6q+GkNcU0/12MG0OruPW48s1A6YAFWAAt6daLTJuWx7
 IaYEP1igDTrYMtqKVTowdxCVHJBeobEJ7njuk+Jytfp78Xng3ixIiYCMseORRIwam2BJ
 WvUu7bNiwXOwk0zEQ4gj6CSdVA5AyPqntlkUiKud//ANsqtkxtagYVSStdpZagvaeg8I
 +t8w==
X-Gm-Message-State: AB4q+uHXKl6/p0r1GexRhYjbyDPnnuI/rZi6rg2KH65k/cULw3fUkXWk
 ERJ32o3S9BPbKAEIerQJULCq02xmzHYqMXVHHJvtYTnFj4eF5uyW0Rq/2rkxZc/2EPHEViQQIpR
 Pb5QUEr0=
X-Gm-Gg: AZFdTZfCdiAC49TJqbykHecLbvdgxBpNE+p5kj95rqm+3VAguyOblLQuv3l4OP2Vzc+
 WZd0WdcagLP7M50v1xPtt7pEo/IMItT0htW44wLY/oET0zWj2SsAsjFfixb1jHiGj4rkKvKmFMJ
 3T62QD/cBwu98jxSyw2K00HW/f8kGguZD27DMTsOYZ/NvjjU2TvaV1cDfrH++ETNOLFMQBWp3Tf
 Ja5VHmjRp1uF8V6r5W8uJuYKCN0tcRE/0gEFeB2QqGGuzQeW92LZgmkV7zIOuFFAsu1YQV9uQhb
 Z+dK5kVjRk3/CEg0gGFZgL/jOkSkOK59MFCDvBvqOTYVbyCsFMQMIpS1TdPxQCw2CorZDXkggpS
 8pIloX4mEqEJw5e2Pv5Q2h8ljfLy2a5mcqQT3GiROIFl9zLD2WDpodwBtKmdwlXXKuk+PEcRHdA
 ltAIf8FHed4wjZbqyPLUHCdehGMeDYll7sKl0mB6Y6PZ3FWBf8rf7U+L21moshb/d5U4T8amlJi
 GiveEDWpZ9643XShDhyjoOofQ/4I7Mh4T2Qbe0nvznUzzQSn2vCRUwtFPfRnqPxQTWCmhe+EAO7
 pXh3jD86wPc8fifjNsUwAIhH6Rwj7W8KojpTDmf5FDqfGeJbmwiczhE0nQywufTlWarpOWZVGgC
 LjIwGi4z59Ih+gg==
X-Received: by 2002:a17:90b:17cd:b0:3b3:c998:6d6d with SMTP id
 98e67ed59e1d1-3b5e0628800mr3872380a91.47.1796452002996; 
 Fri, 04 Dec 2026 22:26:42 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:42 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v4 60/68] baseband/turbo_sw: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:20:37 -0800
Message-ID: <20261205062551.19553-61-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

