Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A03606A33F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EjxHJPft
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 61D2342D66;
	Wed,  9 Dec 2026 00:04:22 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 74CFF42D76
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:20 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f11330e550so2462455ad.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771059;
 x=1797375859; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iQzsiJvltsPvAo7Gb1k59hD1OPf+rsQ0zsge2A8VTFE=;
 b=EjxHJPftJGEIU9f0sQl3tW6+g3i/FKUEZ4+maLc10ioezgrgyk4Kuoiwji4k3LtXfr
 0xt0dh/FC0odOJJwco3CZ53PatRE/aVzWO8yh9gBtXlHKvH0ed4UF46IaN5Fv/sSoGra
 /24iJliDKgqKtKnsGsrNSKc7sxA3butrHN4Zz1TqepItCXUJ/zMbK2SmIVHMY3h9BGSD
 VC9eK1F/NwnB/Vz8PIiAhjnMJU8yMSzNgpwQUvlB03xsoNWo4RV8WdsBuWrsnLeY7Itq
 orRlfFCGb8iRgVNE/UAkxzhBq1R7c96AyEq1lDmi1S5JjNaex+B9zncIozRVKMgy7BgX
 RzHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771059; x=1797375859;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iQzsiJvltsPvAo7Gb1k59hD1OPf+rsQ0zsge2A8VTFE=;
 b=e5KVx07QiMRnAbQ6738PqEST3H65V7HEJXb0TyLME6PrncVI9GV6LLnt1uRPo91guE
 lDu5ziZK9lEm966S8at984NgifIz74BZEziF0QhvGgcD6Ii9umTabqNEGBvkgPQxzsp3
 Kq9nNvA1vur/m/k0Bf70bjMW4V2nxnHZqj/HhDKF8MAe+9yetO/3V4gqbLGx9utLCd3r
 hq21qSC8baUqE0jcse6Nfr/dtNMBttPyd/vJpFXKnEcVDCxQ8DOz8ZmOTGquz8+tr6ff
 yLI5mV2CEXc6WrSQFlRV/A4e0CpOJEHtGSk96gqLnN293BmXfVClu0oplzTX2Ah7pC7H
 CKwQ==
X-Gm-Message-State: AB4q+uFI/mzd2RznNJluZ5TbDVpKuSPEMXpAXVJWrKEYL40ylONx3uBs
 rWpNwEwDu15CNFiGeHIO3RaMBfmZhdDF/0900drywg1blN5MYegpUOn77X5S1hrWOqjlXZGTGx0
 kZ+HvYqU=
X-Gm-Gg: AZFdTZdLv2KZvx1ty/t3dXbYu1xemYe5VpegyMGw8e1Q/MN11IjXiMgXU9d4rNAXRcH
 b4ONJ+egmr+C6ZLBqZz5gDeXMg5cogkcCeGsQfKP4uz2OhngpoMdL/MQyoEHjZ90Wb+BLP0sJ7t
 PeMQ1PMHChnub7EXKiRRJfPPjmWff8l4wD24ya0hS1YjMbxfPb9LBlgYm0DNp3J0zyLVHT30b4t
 wWwbZgHHCH2riedGBX+fh8xEO8Y0ZuBpLf/sgOyYlZ5BliCqM3ipqJ45LWEwT9JmLQSCp/qtcT/
 iZHP+9SMGzYcfbaj9yY/+O9Clmzkzt846ipPgzYcstqf5fOHZVSX78SvTjQvlJiaSHfhXBJMx2C
 ZigvEd7Y+LqrpiXkkg+t9nSvXVjQCJLRpiUZRa3hIutaAyLH/vTPp9ofcT8ACJjv8v8Aj7q82qy
 8YupchpY61hTu7zBJvPLIRXWrqRziXyIX+A8AZHr8BvFDPjI1LKG1mL5x9ORKhfjQErdjFKGPWa
 4fkW9tH21OR2eqMUN/CnPOe0x3oHgGgEAyeQmlcEtl6pd+bTvu2k4G+lTBWeXHiQj55oA6WTDv5
 3Yoy3Cw/JCw7KDeZPW67ulpgKg9hVqgJRCloHbHg2B+FErIvz3ifTQyss9X8I6jWtsH7Pw/4J3+
 n4lWa69ZvdJpJUA==
X-Received: by 2002:a17:902:fc86:b0:2f0:a8b5:431d with SMTP id
 d9443c01a7336-2f42c421e3dmr7499855ad.21.1796771059008; 
 Tue, 08 Dec 2026 15:04:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:18 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v6 19/68] baseband/null: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:03 -0800
Message-ID: <20261208230338.1352062-20-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

parse_u16_arg() does not check the end pointer, so "max_nb_queues=foo"
is silently taken as zero.

Both handlers did nothing beyond a range checked store, so drop them
and use rte_kvargs_handle_u16() for the queue count and
rte_kvargs_handle_socket_id() for the socket, which checks both ends of
the range so the open coded upper bound test goes away with it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/baseband/null/bbdev_null.c | 50 ++----------------------------
 1 file changed, 2 insertions(+), 48 deletions(-)

diff --git a/drivers/baseband/null/bbdev_null.c b/drivers/baseband/null/bbdev_null.c
index 2c267b06e2..7b66877feb 100644
--- a/drivers/baseband/null/bbdev_null.c
+++ b/drivers/baseband/null/bbdev_null.c
@@ -202,46 +202,6 @@ dequeue_enc_ops(struct rte_bbdev_queue_data *q_data,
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
-/* Parse the socket id, which is an int and may be SOCKET_ID_ANY. */
-static inline int
-parse_socket_id_arg(const char *key, const char *value, void *extra_args)
-{
-	int *i = extra_args;
-	long result;
-	char *end;
-
-	if ((value == NULL) || (extra_args == NULL))
-		return -EINVAL;
-	errno = 0;
-	result = strtol(value, &end, 0);
-	if (end == value || *end != '\0' || errno != 0 ||
-			result < -1 || result >= RTE_MAX_NUMA_NODES) {
-		rte_bbdev_log(ERR, "Invalid value %s for %s", value, key);
-		return -ERANGE;
-	}
-	*i = (int)result;
-	return 0;
-}
-
 /* Parse parameters used to create device */
 static int
 parse_bbdev_null_params(struct bbdev_null_params *params,
@@ -258,20 +218,14 @@ parse_bbdev_null_params(struct bbdev_null_params *params,
 			return -EFAULT;
 
 		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[0],
-					&parse_u16_arg, &params->queues_num);
+					rte_kvargs_handle_u16, &params->queues_num);
 		if (ret < 0)
 			goto exit;
 
 		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[1],
-					&parse_socket_id_arg, &params->socket_id);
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

