Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44BB606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M8FVy4N7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8110642E94;
	Fri, 11 Dec 2026 19:48:54 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 4C70D42E5D
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:47 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso689834b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014926;
 x=1797619726; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=M8FVy4N7OouoBhdJf2sByusGWuW9gOPKdNiKfKW3TSnJVRkD51H09SAnElfq65TxGh
 dcdK4XWmaAU+9XG04BZIUaNF5i/QD07k61pdRXzA1NZknO/RVFSAPnEDHCNbtWesQ3n5
 Jmp6W6bzFtJ9JrIvl7rMCanG2Ms5HnUT9VfKyLs7yKNjfVehV5gcCIlPDc2bkS2M7Vr1
 n0HM4Mr4c0c+WPQkuYwQBQ+sUWhpfk6Yunyep8ABr8HEsEJRVXQgdJuPKxp7s9nva3Dz
 T4zR1UU2auba7DDlWDqty/WrgZROvCC19jYQdRcbEwnZNsbjTOL8paE919kXT2pPs7tu
 LXrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014926; x=1797619726;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=QzQi1i7mK7O8HCnjZPGxJBL1v7cf5rOy1EW6qZK3Nocrd+qRSggBNesskLnKtxIbPn
 0vKxPHP8Noi9QvLHCt2ARxZBrnruTQ0UcV2se63tl552gst7sIGgkfVBcHkfmK6n9So8
 OpDcT/xipFz1KyPknDi+6KEtUW03qc8McxAzLFZ8O3O4p8f0356N2yNn4jtEib4ljn4O
 2qjrIgqbN1oAWMiALjJbo260ne2uIadJsdWPOVB+SZAb8j9dp8YRbGWoli51eI8aNkHe
 tdUTqghU7bYokl9g0U+TgXFoA7l5IDzOfP7vj+6f/PYtP4NHsp5A7VgXHKwiXAGcTNaA
 qeEA==
X-Gm-Message-State: AB4q+uHyEXu1G8uGWML8jebruutQd61kwAVELRpwHVkcTclD5H6Alm20
 Lz/yLvT7nI/2r89tFHC3PjL6mHPexz1HWO1wMi7JlBR6qaNzG7Fjgl4jNNvwEWe8bef60pU4Hkm
 iyCC4XJ4=
X-Gm-Gg: AZFdTZf44ya30DobDBM0Nok0EQqOGpkO8eY4hnMkWMltI7VWBQeBAjZ6aCDFgcnrS4+
 2Cjl5NJUgjE5E0By3hoRrdRLJViUIdSJkzczh99Mrj9CRYvjh3lbOOqN9I/OTGkRaWm1zv4MlQU
 OMd4DUIea/a3BB5fe+19fKamUxCSj4oZ5SOJrnlGNXP87qUpMJKk3vWr4X8FnLvuQslnbxOrDJC
 uqUpGXkgYcjNwOuTq77q+VtF+kvyB5dYR2z4JD5dcwSfrIVxfR2HAKCuGTto60b+buIWr1eAbBU
 XwiIGr4s+Zj892ikfEhNQ1BNNFgVxGQQPZe5T5/UIpFOOEB9+pSt5iJO9oaR4lJqbAhOgH+Ch+/
 gpp/HAYjJj3pN2A6ExV6AO+YLT3HJrH6bD/uUZ7STURq1vihH6xhIAuYcdLG78dwlzkOeT875ix
 Z9EoKeS+JRs7jyrkCA+6E1UybCBaPB8rY/HGgAo3w+2k88sGiuyqRZBabCkS/bJ1eENgyysyi1O
 A08LjYrI68rtsAZguihLw+b/F7/7QGdiR3/d0Vl5YbpSzb9wefr38Lao8h/wFAmR/fAoHjWCKVV
 78Y66NDyu8dCgI0gFoWJGQisffaJqx1RJOq5tTXKWmFQylgNFJOmYjO4tRpACGMXQ499
X-Received: by 2002:a05:6a00:451b:b0:899:3439:c8d5 with SMTP id
 d2e1a72fcca58-8e7c69fc3camr4101263b3a.14.1797014925814; 
 Fri, 11 Dec 2026 10:48:45 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:45 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v7 16/69] vdpa/ifc: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:31 -0800
Message-ID: <20261211184829.1063545-17-stephen@networkplumber.org>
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

