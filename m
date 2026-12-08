Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C52606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cT3tstFN
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CE1C6402C5;
	Wed,  9 Dec 2026 00:04:16 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 16585427C6
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:04:15 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so2538835ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771053;
 x=1797375853; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=cT3tstFNWVVSL1Ct71StqZFEjArOsG2pMlqD8s187UcQR6U7h0pNslhaNeXE5O5ILH
 bP2JIWibdzztMSAGlhDp0HKzhW7jmW43qmyVTycoeVh8SUwObWJ2b5iZp/+2uo/eLWK+
 4QZs58HSHG+pRZXHMFsdB+NGNXxmzlKVXYxV+E2dvwm7v95b0HGJSB/5UvMly517dDRy
 KT6Zzst4mGTmCc+EsFgXQI0YYo63yCAZJCDCaF4p51Y96Thn4vQuZj0lFmZ9HVJCYYeG
 3PV2zpcaxYcNUc4uFMU1KeZazwQl+neS5MYQf83Rb7Iq7ZqXabkuS9U0kAleQfBvwV8s
 92yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771053; x=1797375853;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=Z7IPm5/VR4WIS2HkkUyqtkOAr8qOgYWRNwoc3qqZPrYmfOK1B+X1NWXjvm1nFhAIw0
 RPBON9PKxNXBKCcCEVRdFWbcKlAWDs2g72Jusyg0knDYCc9AoeSPheHVdBzW+CL7KsxG
 nbDuM0IidHdpxvEkdGgvxmWL2kFSB8NpHiW5PWau9bwvptF3WskmCFRzW5x4PQx9iCW2
 iJs7f0C8OhtIbIkmrPZJjLCMElorJ6ysCOXAPXE4/7VgyrxRXBXCvf8DRh2YjkXtcp7s
 YaYLWYt7Y39YEqPvIkSS7k9uZHScK/9hFMiSFo+EfQPQhlbCk0KCWCIZoMTFvVZTQuMx
 dpzg==
X-Gm-Message-State: AB4q+uEhEAHlMlfPgbc0+UihHAZcl9Z6IuGKwCrEmyl2KAyo86JWV/sD
 EkeFOOT8voWWTzMI7MDjyKD/e/lItF6MCD2HrTasPklXOhbJuim6ikVQ+3daOx3Hihp/E1jYJwj
 +GX+fL/w=
X-Gm-Gg: AZFdTZeMdiiTFsdAETAHy6XJoAHWejtf3/FNsB45NY0zehUKkbYOqygL36nvbohOE9P
 sjTf3yedHlSSAJNI0oHioxf/hxbOKvV1pR9WxGHRyLbdxKPgBxQTBDHjUT2JeVGTFWphKugDWg9
 yNZ2LQpTRSuJauqR1oUTLSjZB9ij8ySeRvXTlFzdQr9Tn1ek6mUg6XBukH1oHCGxaPK22cWVP+O
 Uta8gI8uuw4w6q9n1PnR0jpXwxyIdQFjN9VvS7WUcVjKuazYTrTHs5QzNiG5FQzKSqZG9i0HYoG
 TDw16Bnb0ROqVT9Sv6ujiv1V58v+OssxxIYgJKY0Gi3SmbcoO06yP5vaYn/ViKN9oki+TTId8M6
 umcgg/U9FmvArLDjWSswLCQfjNi6dJYA5gzrFCeS8gPiXWaus9P/0d7Q+LNlgvW326dc4XSOKfO
 YlIQLstKVo+50snXSjjAvv3pOXjm1/j6ZxMXYmig8Ad9rbMEJ122E3ZMZVWd+h/na9C22/NxWuq
 QXgQLPpz4RgE0431Z6uJuDM5YX/QTj5cszwfEhQWHae+jw3VIWv9HKZBCO41U5RuASbrVsdG7Zs
 ILRDsdsLcz2/szac4K/3I+poqNOJJCvq/LR5jdUMOBRETUEp44mxABnP9/dib6YUcyZ9
X-Received: by 2002:a17:903:ac7:b0:2f0:382c:5597 with SMTP id
 d9443c01a7336-2f42c553a4fmr7459935ad.62.1796771053383; 
 Tue, 08 Dec 2026 15:04:13 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:12 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v6 15/68] vdpa/ifc: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:01:59 -0800
Message-ID: <20261208230338.1352062-16-stephen@networkplumber.org>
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

parse_bool() checks errno without resetting it first, and rejects a
value above one with -1 rather than a negative errno. Both arguments
are booleans already stored in a bool, so the local handler adds
nothing over rte_kvargs_handle_bool().

Use rte_kvargs_process_opt(), so that a bare key with no value enables
the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/vdpa/ifc/ifcvf_vdpa.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/drivers/vdpa/ifc/ifcvf_vdpa.c b/drivers/vdpa/ifc/ifcvf_vdpa.c
index 508174ad39..8ba011dfed 100644
--- a/drivers/vdpa/ifc/ifcvf_vdpa.c
+++ b/drivers/vdpa/ifc/ifcvf_vdpa.c
@@ -1454,22 +1454,6 @@ static struct rte_vdpa_dev_ops ifcvf_net_ops = {
 	.get_dev_type = ifcvf_get_device_type,
 };
 
-static int
-parse_bool(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	char *endp = NULL;
-
-	if (value == NULL || extra_args == NULL || value[0] == '\0')
-		return -EINVAL;
-
-	unsigned long n = strtoul(value, &endp, 0);
-	if (*endp != '\0' || n > 1)
-		return -1;
-
-	*(bool *)extra_args = (n == 1);
-	return 0;
-}
-
 static int16_t
 ifcvf_pci_get_device_type(struct rte_pci_device *pci_dev)
 {
@@ -1636,8 +1620,8 @@ ifcvf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 		return 1;
 	}
 
-	ret = rte_kvargs_process(kvlist, IFCVF_VDPA_MODE, &parse_bool,
-			&vdpa_mode);
+	ret = rte_kvargs_process_opt(kvlist, IFCVF_VDPA_MODE,
+			rte_kvargs_handle_bool, &vdpa_mode);
 	if (ret < 0 || !vdpa_mode) {
 		rte_kvargs_free(kvlist);
 		return 1;
@@ -1730,8 +1714,8 @@ ifcvf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 	list->internal = internal;
 
 	if (rte_kvargs_count(kvlist, IFCVF_SW_FALLBACK_LM)) {
-		ret = rte_kvargs_process(kvlist, IFCVF_SW_FALLBACK_LM,
-				&parse_bool, &sw_fallback_lm);
+		ret = rte_kvargs_process_opt(kvlist, IFCVF_SW_FALLBACK_LM,
+				rte_kvargs_handle_bool, &sw_fallback_lm);
 		if (ret < 0)
 			goto error;
 	}
-- 
2.53.0

