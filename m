Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9177F606A333
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 20:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j5x+5eCG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E41E240E8A;
	Sun,  6 Dec 2026 20:59:55 +0100 (CET)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by mails.dpdk.org (Postfix) with ESMTPS id 300C540E30
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:54 +0100 (CET)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8e0fb8ca55aso220004b3a.3
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587193;
 x=1797191993; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7v2VZNG7ULf+h6BkIpdO+TWsw3N4YZBy2e1LDvY1ZGk=;
 b=j5x+5eCGdXqKeNseuGfAGElGJLthgD8/rM9sMiq/ymB0yRwccfgRavB7oA+qgJvlWH
 pUi4a02JTOrEBZgDAs36DQkrC/3Ox0vWCTictkaJyimCnDzmLpmL8QzWJx+AfWvD26rT
 As0mSHIE3hT+QZbPNPpo2+Aqk8Ayeq4mSt0lDyp7fIQrDRm0AOsliFLnwTAFEIgADSgo
 es0h7mTpW9BnE6LV2ZLDAPhW8/6Nu/aq9zqiZ/MijqfWZRQIZ9Xerqj2DBO+I3KrJNJt
 3Q9mzUrmKU+yLkK3T1oQo7W9tabhe2uTFaID62OKr3zXnApC7nnH/TS01n/VBQKLWkNk
 ZN3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587193; x=1797191993;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7v2VZNG7ULf+h6BkIpdO+TWsw3N4YZBy2e1LDvY1ZGk=;
 b=0iRPSp0kCjfmLhN+WbUW6rcu2CqsYwU33lzYlBWkrCajMIr/diKPwK9Rars54WhnPh
 +J33T8LKcIYlCajvh0NQofLMWMJS8q+Lw16kogsLgYMncTsscLkyfPuqi0UM5wR8m+9q
 bjsyYr9Tsjeb9YXH/6bNnaoF0sEy1AQp5ioC0QkhNT0qxli0r57RFr2mkDTGSXmqtdVJ
 3ZmA+3D26bNTB7naCDh5n4PD/Zgu9Ph4Mk+dkXcH5SBCo553zBxIz5PiXr3j9/PYN0g6
 GSR/ggJeoCkNLkLYBo/lGD60Y+zdPWLkRT1rv5/zE1hKub0tI3SxpDDITnXC50RkFpcs
 brug==
X-Gm-Message-State: APuU4Z+Oc9+qgg9ZYlgLMdhVFX43IqfZ2SUxMp6k3NJw4Eg2Tm9FfVuC
 eXjPWkqsEJv2/FvIuOKnpVtKXlXTiVVIa9ka0pqOJzeN7jBDSFkDu+//RlcRE9nCDfehvIJmIZa
 ioqsCZOQ=
X-Gm-Gg: AZFdTZeIi/pMPTMI/Zj/K8S/eB9avD22XM9GiC+xECBdnAqthXKAVWwdqPq14AS8dZ1
 V1/F6azAWlCl6wodAPexSUaKr4GGwPOHFIvD4vQDHYsiyhOM7lXNPu2MpMwJAIbpj+q3EtkTGkQ
 yZ4Mrk6SbZYaj5IvJWCWHpG61Bfl2a4Y9MDC1O5ECXBLc9G4wH6xjRHspjOHiykvVAnFKYEmERo
 +3Y1v4/UA6lRbPnqSK9W3xxlOKz7vwNWHXDAt4vqXU7+v4AUEfcBP+ss/7xf5dVDOjviaBcnRIr
 K9o2RqkqZkg+LPi8fXnMLjnlyEXl0GgQTQIdqJ6mr1A5WmNxaay3/c7zk31yBmwEn3UC4vXhuac
 EN20q2U+EAULJDz6le9/+TlPGIkyWHsbw04TT7IP251gohyAxgOd7/DQPGstwWDJ3RjrshkXpxm
 liqs7k1IOmcjCZQQ5WSlT6HDq34VTmUDPnhGDon8oTdelNMQpRpsXugJPYCa7VyqJUaVZk53VIz
 se0h6QjXWE00W/YnzYk1PGgV+2ffGsjiqnlpnZNufXWhTEURinT4gEj+rtCSb3R9xAy+W8QzW1a
 JQIccDdC0KMPMbQqfvoZ8yJxQaDWycDNWqFOjzI+ssQToB2rhuPP5Zu4DfoMXvdgc/i2
X-Received: by 2002:a05:6a00:929f:b0:8b5:94e0:91a2 with SMTP id
 d2e1a72fcca58-8de2cb4c36cmr7778356b3a.10.1796587192654; 
 Sun, 06 Dec 2026 11:59:52 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Naga Suresh Somarowthu <naga.sureshx.somarowthu@intel.com>
Subject: [PATCH v5 8/8] test/pdump: check secondary process result
Date: Sun,  6 Dec 2026 11:59:13 -0800
Message-ID: <20261206195937.3185438-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206195937.3185438-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261206195937.3185438-1-stephen@networkplumber.org>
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

The test passed even when the secondary failed every pdump call.
process_dup() returns the raw status from wait(), which is positive
on failure, but the caller folded it in with ret |= and test_pdump()
only treats a negative value as an error.

The client secondary also never called rte_pdump_init(), so it had no
IPC handler for the requests the primary sends it.

Check the launched process for any non-zero status, and initialize
pdump in the client so the enable and disable paths are actually
exercised in the secondary.

The secondary used the port id global, which is only assigned when
the primary creates the ring port. It was left at zero, so the
requests went to whatever port probed first. That is the ring port on
a bare machine, but not on a host where a virtual device such as
vdev_netvsc is detected ahead of it. Take the port id from the device
the secondary attached to instead.

The test needs a secondary process, which cannot attach to a primary
started with --no-huge. Mark it NOHUGE_SKIP, same as the multiprocess
test. The secondary has always died in EAL init there, but the status
handling above threw the result away so the test still reported
success.

For the same reason, labs that cannot run secondary processes at all
and already exclude multiprocess_autotest need to exclude this test
too. It only appeared to pass there because the dead secondary's exit
status was discarded.

Fixes: 086eb64db39e ("test/pdump: add unit test for pdump library")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_pdump.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/app/test/test_pdump.c b/app/test/test_pdump.c
index f1c9bd9d7e..05f9a3928e 100644
--- a/app/test/test_pdump.c
+++ b/app/test/test_pdump.c
@@ -56,6 +56,12 @@ run_pdump_client_tests(void)
 	struct rte_eth_dev *eth_dev = NULL;
 	char poolname[] = "mbuf_pool_client";
 
+	ret = rte_pdump_init();
+	if (ret < 0) {
+		printf("rte_pdump_init failed\n");
+		return -1;
+	}
+
 	ret = test_get_mempool(&mp, poolname);
 	if (ret < 0)
 		return -1;
@@ -73,6 +79,12 @@ run_pdump_client_tests(void)
 	}
 	rte_eth_dev_probing_finish(eth_dev);
 
+	/*
+	 * The port id is only set up in the primary, and the ring port is
+	 * not port 0 when another device probes first.
+	 */
+	portid = eth_dev->data->port_id;
+
 	printf("\n***** flags = RTE_PDUMP_FLAG_TX *****\n");
 
 	for (itr = 0; itr < NUM_ITR; itr++) {
@@ -119,6 +131,11 @@ run_pdump_client_tests(void)
 	if (mp != NULL)
 		test_mp_free(mp);
 
+	if (rte_pdump_uninit() < 0) {
+		printf("rte_pdump_uninit failed\n");
+		return -1;
+	}
+
 	return ret;
 }
 
@@ -192,7 +209,9 @@ run_pdump_server_tests(void)
 	snprintf(core_str, sizeof(core_str), "%u", rte_get_main_lcore());
 
 	ret = test_pdump_init();
-	ret |= launch_p(argv1);
+	/* process_dup() returns the raw wait() status, not a negative errno */
+	if (launch_p(argv1) != 0)
+		ret = -1;
 	ret |= test_pdump_uninit();
 	return ret;
 }
@@ -220,4 +239,4 @@ test_pdump(void)
 	return TEST_SUCCESS;
 }
 
-REGISTER_FAST_TEST(pdump_autotest, NOHUGE_OK, ASAN_SKIP, test_pdump);
+REGISTER_FAST_TEST(pdump_autotest, NOHUGE_SKIP, ASAN_SKIP, test_pdump);
-- 
2.53.0

