Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0243606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tOcZ/OuH
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AB26740DD0;
	Fri,  4 Dec 2026 20:50:03 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 7438B40B8D
 for <dev@dpdk.org>; Fri,  4 Dec 2026 20:50:02 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so9115415ad.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 11:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796413801;
 x=1797018601; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SW6I59imZmcFPtVnUk9bHrb1LEnZwi6QUx/aRdoY1GA=;
 b=tOcZ/OuHmqqyK1jNRd0zmrCDP7nxEgzD92HJQsl7iPDaI7XnA5W0FrlUG3kf/CWf9r
 uf2UaGwy9ggG/3kuqz6XNOfjuzQHGxYelP7iTj3R8GYlMD5wMFYNgLJGh+zZe1okZRLy
 Kqopcy2/DCDufUxHzAAwCJYNsA0Warbq/HhprSYqPAiUEHvIHkbUvJyijfnnbawHWFCc
 NFb66ZohWDpmNOzmCdY3rRleBVijYTeW/pJbo6T3gitR7izkqoToZIV14kau8c3bD+Ze
 Me7jSuvzQsG64IEo15gv+/hTwv4hAvaR9gw2oTdWdbDsgUvSFvO/DzmdyJcZC2g+3dNb
 PRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796413801; x=1797018601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SW6I59imZmcFPtVnUk9bHrb1LEnZwi6QUx/aRdoY1GA=;
 b=G2SltWRdF+MsuDFWyDo0C2ed6RkZSZ8ONbD3DwWwkP1ppsXde2bWCi0DxTjEcMGpUm
 +BN0CHZ64U9npgC1/ftyBzx4zBLvy9+A8RotdGDr/hnzwJiCRgIF0OlFxLItZwt8s8CM
 1X8tMNncOAbVatM3nAfuNN8xA+nslmRQuQ0Je3Igxva27JyTLEgbBP9DLJ1rU2qYZ7Og
 UfdnaE8Aiphy83xj5UQk0ZFwHtE8OjYSYkhF81x8r9fXLkDa+WykdkPOJ0p6CSZvW7Nd
 12jCzIEujK/QCXcncGmvYGS5ndnoqpmhtv3eo18FEwdGoi/kBbiMpX1uqMZsP4i9DGoZ
 HR3g==
X-Gm-Message-State: AB4q+uEewxbpDnRz9WAxtEFc1zSRlo6EhgHfKIhvJXzopY1NomxUVEOP
 W/GelPseqOBkh2VrryD7Ru7FeImpNBESMXJTMHJt8d46U9A+nYBew76Uz7QWA6q0C+CuFyxzmg7
 tshvCZEM=
X-Gm-Gg: AZFdTZe7JvVD4RRdtPAA3Drn+lipG51cetMEH0KZJx4xEcwXQJ8uN9zNX2bBkhgztL5
 waqrxuwc2UgjXYpu/QLnozlcOcQmmPIW8ratDk8l37sqnri8pEuT/UZf4VScNsxFUfDqlhL4M2i
 XDVHBEAzdb9tzCXAisJAMPfMwqy4uGcFN5zCJIDchnaQKrc3da1Si29t9J7iqo9i5IgjfjjTeJ4
 xR4Gw20IeI4vHOdrdOGAO2/bUrQA6fdbEo5TwyYnjYpFG7QVWItcznj7qHPogHojmo+zpOzzamV
 Cg2qTiY53sY36DQpIP0cR1bugkXZdqi4IlrP91I0VPeY16CX2FynwPUJIn0drviEL0W19DhEAVD
 TVM8kZ2FSxiJW976hlg1gpHQPwEbSgDlf3H82iRNvkCmXw8DODJvr8jGUx8WRKwW9DAhoRLg6vY
 PAE5dLqHP0fqpiutFIFaAqVxJFJz2V/MqhqoTp0MW/OXbOFbt90XxQMeIrN/ochTcY3EG+ZDBBw
 EiKXzSqpCgjWy964t5ZnGDq39G6PKx0Q/4/BCEFBid9Pf96IAZSkJTlIZb11G8fEZJuq6H0SLyk
 PJC0xJfYgWe7szkV+q7Zyc6oedHpMyr31kDUTx/ES66PcbaW7Fc3CPMRP6kNYPPYf7mW
X-Received: by 2002:a17:902:d504:b0:2df:4dc5:e12e with SMTP id
 d9443c01a7336-2f1ba173275mr26684655ad.27.1796413800826; 
 Fri, 04 Dec 2026 11:50:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791c186sm17627455ad.31.2026.12.04.11.50.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 11:50:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Aman Singh <aman.deep.singh@intel.com>
Subject: [PATCH v2 2/3] app/testpmd: add option to set flow control mode
Date: Fri,  4 Dec 2026 11:43:58 -0800
Message-ID: <20261204194956.803171-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204194956.803171-1-stephen@networkplumber.org>
References: <20261017194856.2950241-1-stephen@networkplumber.org>
 <20261204194956.803171-1-stephen@networkplumber.org>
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

When doing benchmarking it is important to disable NIC
flow control. Testpmd can do this only from the interactive
command line, there was no option to do this from a script.

Add --flow-ctrl=none|rx|tx|full, applied each time a port
is started. Devices without flow control support are skipped.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test-pmd/parameters.c              | 18 +++++++++++++++++
 app/test-pmd/testpmd.c                 | 28 ++++++++++++++++++++++++++
 app/test-pmd/testpmd.h                 |  1 +
 doc/guides/rel_notes/release_27_03.rst |  5 +++++
 doc/guides/testpmd_app_ug/run_app.rst  |  5 +++++
 5 files changed, 57 insertions(+)

diff --git a/app/test-pmd/parameters.c b/app/test-pmd/parameters.c
index 9967e49881..34c9ce16b7 100644
--- a/app/test-pmd/parameters.c
+++ b/app/test-pmd/parameters.c
@@ -207,6 +207,8 @@ enum {
 	TESTPMD_OPT_NO_LSC_INTERRUPT_NUM,
 #define TESTPMD_OPT_NO_RMV_INTERRUPT "no-rmv-interrupt"
 	TESTPMD_OPT_NO_RMV_INTERRUPT_NUM,
+#define TESTPMD_OPT_FLOW_CTRL "flow-ctrl"
+	TESTPMD_OPT_FLOW_CTRL_NUM,
 #define TESTPMD_OPT_PRINT_EVENT "print-event"
 	TESTPMD_OPT_PRINT_EVENT_NUM,
 #define TESTPMD_OPT_MASK_EVENT "mask-event"
@@ -357,6 +359,7 @@ static const struct option long_options[] = {
 	NO_ARG(TESTPMD_OPT_DISABLE_DEVICE_START),
 	NO_ARG(TESTPMD_OPT_NO_LSC_INTERRUPT),
 	NO_ARG(TESTPMD_OPT_NO_RMV_INTERRUPT),
+	REQUIRED_ARG(TESTPMD_OPT_FLOW_CTRL),
 	REQUIRED_ARG(TESTPMD_OPT_PRINT_EVENT),
 	REQUIRED_ARG(TESTPMD_OPT_MASK_EVENT),
 	REQUIRED_ARG(TESTPMD_OPT_TX_OFFLOADS),
@@ -515,6 +518,8 @@ usage(char* progname)
 	printf("  --disable-device-start: do not automatically start port\n");
 	printf("  --no-lsc-interrupt: disable link status change interrupt.\n");
 	printf("  --no-rmv-interrupt: disable device removal interrupt.\n");
+	printf("  --flow-ctrl=none|rx|tx|full: set Ethernet flow control"
+	       " mode when ports are started.\n");
 #ifdef RTE_LIB_BITRATESTATS
 	printf("  --bitrate-stats=N: set the logical core N to perform "
 		"bit-rate calculation.\n");
@@ -1637,6 +1642,19 @@ launch_args_parse(int argc, char** argv)
 		case TESTPMD_OPT_NO_RMV_INTERRUPT_NUM:
 			rmv_interrupt = 0;
 			break;
+		case TESTPMD_OPT_FLOW_CTRL_NUM:
+			if (!strcmp(optarg, "none"))
+				flow_ctrl_mode = RTE_ETH_FC_NONE;
+			else if (!strcmp(optarg, "rx"))
+				flow_ctrl_mode = RTE_ETH_FC_RX_PAUSE;
+			else if (!strcmp(optarg, "tx"))
+				flow_ctrl_mode = RTE_ETH_FC_TX_PAUSE;
+			else if (!strcmp(optarg, "full"))
+				flow_ctrl_mode = RTE_ETH_FC_FULL;
+			else
+				rte_exit(EXIT_FAILURE,
+					 "flow-ctrl must be none, rx, tx or full\n");
+			break;
 		case TESTPMD_OPT_FLOW_ISOLATE_ALL_NUM:
 			flow_isolate_all = 1;
 			break;
diff --git a/app/test-pmd/testpmd.c b/app/test-pmd/testpmd.c
index d6211a9a8a..e1766eec72 100644
--- a/app/test-pmd/testpmd.c
+++ b/app/test-pmd/testpmd.c
@@ -446,6 +446,12 @@ uint8_t lsc_interrupt = 1; /* enabled by default */
  */
 uint8_t rmv_interrupt = 1; /* enabled by default */
 
+/*
+ * Ethernet flow control mode applied on port start.
+ * Negative means leave the device default.
+ */
+int flow_ctrl_mode = -1;
+
 uint8_t hot_plug = 0; /**< hotplug disabled by default. */
 
 /* After attach, port setup is called on event or by iterator */
@@ -2973,6 +2979,26 @@ update_bonding_port_dev_conf(portid_t bond_pid)
 #endif
 }
 
+static void
+port_flow_ctrl_apply(portid_t pi)
+{
+	struct rte_eth_fc_conf fc_conf;
+	int ret;
+
+	if (flow_ctrl_mode < 0 || !is_proc_primary())
+		return;
+
+	memset(&fc_conf, 0, sizeof(fc_conf));
+	ret = rte_eth_dev_flow_ctrl_get(pi, &fc_conf);
+	if (ret == 0) {
+		fc_conf.mode = flow_ctrl_mode;
+		ret = rte_eth_dev_flow_ctrl_set(pi, &fc_conf);
+	}
+	if (ret != 0 && ret != -ENOTSUP)
+		fprintf(stderr, "Port %u: failed to set flow control: %s\n",
+			pi, rte_strerror(-ret));
+}
+
 int
 start_port(portid_t pid)
 {
@@ -3229,6 +3255,8 @@ start_port(portid_t pid)
 			fprintf(stderr, "Port %d can not be set into started\n",
 				pi);
 
+		port_flow_ctrl_apply(pi);
+
 		if (eth_macaddr_get_print_err(pi, &port->eth_addr) == 0)
 			printf("Port %d: " RTE_ETHER_ADDR_PRT_FMT "\n", pi,
 					RTE_ETHER_ADDR_BYTES(&port->eth_addr));
diff --git a/app/test-pmd/testpmd.h b/app/test-pmd/testpmd.h
index 2ca4aaf086..6d4c3e8f84 100644
--- a/app/test-pmd/testpmd.h
+++ b/app/test-pmd/testpmd.h
@@ -541,6 +541,7 @@ extern uint8_t no_device_start; /**<set by "--disable-device-start" parameter */
 extern volatile int test_done; /* stop packet forwarding when set to 1. */
 extern uint8_t lsc_interrupt; /**< disabled by "--no-lsc-interrupt" parameter */
 extern uint8_t rmv_interrupt; /**< disabled by "--no-rmv-interrupt" parameter */
+extern int flow_ctrl_mode; /**< set by "--flow-ctrl" parameter */
 extern uint32_t event_print_mask;
 /**< set by "--print-event xxxx" and "--mask-event xxxx parameters */
 extern bool setup_on_probe_event; /**< disabled by port setup-on iterator */
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..bd772f3c03 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,11 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added option to set flow control in testpmd.**
+
+  Added an option ``flow-ctrl none|rx|tx|full`` to configure Ethernet link
+  flow control.
+
 
 Removed Items
 -------------
diff --git a/doc/guides/testpmd_app_ug/run_app.rst b/doc/guides/testpmd_app_ug/run_app.rst
index 7931d8082d..83a0482078 100644
--- a/doc/guides/testpmd_app_ug/run_app.rst
+++ b/doc/guides/testpmd_app_ug/run_app.rst
@@ -224,6 +224,11 @@ The command line options are:
 
     Disable RSS (Receive Side Scaling).
 
+*   ``--flow-ctrl=mode``
+
+    Set the Ethernet flow control mode of all ports each time they are started.
+    The possible values are ``none``, ``rx``, ``tx`` and ``full``.
+
 *   ``--port-topology=mode``
 
     Set port topology, where mode is ``paired`` (the default), ``chained`` or ``loop``.
-- 
2.53.0

