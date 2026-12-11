Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43200606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Vrts9BJ5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4CFF04325C;
	Fri, 11 Dec 2026 19:49:36 +0100 (CET)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 242AA42FA9
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:24 +0100 (CET)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce19ef05986so369917a12.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014962;
 x=1797619762; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=Vrts9BJ5xCsiVFUrnLok9/XiDZ6LWGkar4AdfsoNm+ln+MGX56riAdHUty7CXKhZFW
 NSBeLuEmWQ/ERNB/6YVhKoPSL8BccG5fO8rWJ8GwO/oIdSL8+QvHK1xvRWFBy62sp2wc
 jEizc9kMTEvJx33+wvvtnj1T+GxjVl7oxsCW+pxD30knwSNaLSrjJMNKewlA+Q+PQCV9
 0OGZbOQYLw3G2vwAAJzcGTvKjxNprStgnNon85vgncetEtQhQmaH1D28EQrTywTLqU9L
 o9p/vzCcyxB4ZCAEIRrIHCC3Y+yiRSLgagXSpiidZdtU+47OJQqjukfeZrqdoMilEtWO
 Qilw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014962; x=1797619762;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x6QlUsZFb44i/B04rNbjo9glHV9XBXr2N10flb7B8mc=;
 b=fnRrgjMwLQ5eRQ9oUcGeAAXQDLS4bP2RtpAucO99mDarmt/6s3UVBrxoly+zlLgbxf
 hD0CsR+cBHq7R5FqAf542fW2VFlmYpH5oKHc3mhgIbSItYeej/BpbOeefpRfKJ8pZUrb
 hDt++MZiXd6BCH2T3Iy/49ZnIdL2jbP5EqaX3I0pVdRYylURQZ7znTYb5Q4bR/E6+Zgw
 xYUvSl1IJJ/81fNFCP+pZiVVmW9UB5c4qQkQb/Y5lj+CKocDnj8ar0a0IuCajPm/HwzI
 3k+04br6PawZnIIoWAs8nLNk5zBQyBTya7R2Zqx7zNfZMf3dYfCuxlpc8+aDLto2ZSzI
 86Ng==
X-Gm-Message-State: AB4q+uFIAb+21IyNum53R0cYYUmtMP4qqK7Dvr+CnHwcyNmJVEWBa+qP
 UKZIVjjRIY6O4QlNyd8qbjOXFMehZsk8yIxlHNL65xwFtTMukyEz5Q7jdvZiZXVYZimPrNnluOZ
 6Awp4
X-Gm-Gg: AZFdTZdSvSJjdA3IKRfqH+HQtKjk/ti5EUOD6GBUCtKxYTjNG0oJRGrNoQfrzkBzstr
 3xgf7aafFfLUzq+oscCU0zNGyeCMAvLuI4pz5tnLiwEGQuKF2qOMJtZvDKG8gCfHAqY2csucxKK
 IPhJ99NwU5xajkL1nhUtR1Rhevf5rgpoSwsdP1+2xShJ0mFraxVToZLhrgbehm0OGnm/FGTe095
 8YJMfKr+IHaP393znPsRmnxRY2IXe35mXAxJL7I7D3JKTsP4kaGjCjPKLgdEMetJx3/YwRS1abw
 cYUHWXc5SgEcYSuqMwtxNA2eVw3gff2Djp3D+4nrh7z0nQwgXs32TDbCEk4z4iDK1xz4dH+Sg9E
 ihnfnoxacJ3V+grqwfT5ymrnWxlnWluHjWiDRyWmaBovJnaA6VuMtGsthVspxCCt4YQ6yEVefmD
 jwTNyPw6fe4SgeYpXED1DLN4Ga26TpYNhyl+oUQQuE4AmInD4ANHPFwHX3VbGgjdtIOwpWKeCIe
 NA4u4Obq+8EDeoG75DNDO9Nq+d5d3Ft8jaL/+ox78O4DZ7tiiDeTJej7t0Nf+C7OXjfwIlkRBDZ
 zKRy0udGUXRIU+KYdKIx62MTmGlfgsWJLfTxwaKXdYfbehml8FKdO3LVjYGkLBOgMvZt
X-Received: by 2002:a17:90b:568f:b0:3b4:a90:7f3b with SMTP id
 98e67ed59e1d1-3b8ba80b844mr2994984a91.56.1797014962632; 
 Fri, 11 Dec 2026 10:49:22 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Nicolas Chautru <nicolas.chautru@intel.com>
Subject: [PATCH v7 61/69] baseband/turbo_sw: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:16 -0800
Message-ID: <20261211184829.1063545-62-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

