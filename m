Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D96A606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 15:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=E58bGItX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7B92940279;
	Mon, 30 Nov 2026 16:09:20 +0100 (CET)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011001.outbound.protection.outlook.com [52.101.52.1])
 by mails.dpdk.org (Postfix) with ESMTPS id 1CD034026E;
 Mon, 30 Nov 2026 16:09:19 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DOGwviRuSixtvkyEO5fUN2+ch/pbkh49Bpi1MzjNgk0OQ7pL9KX6X0ulr+acN7a/7cB+xn0y4YEMZf4NdngoOEHVtdhKlu/a3vshkOpZMFbrGIOWrpMKSJlL4YojqlZygBgdlAEOEj7c5SuaxC7Fll0jZNqPQOP210nfp9xogdwCE/Pz/90LIFf4U7xVtRqjuZ2Zb60eUOTcVbGeX6DnBDjX+CW9l96oHt/Q9xfe6urA2zxjeluE2GVy33l5pJg33nksAgRFn00caFZxyfea7CwACfeIBoKb3Uvef2v/g+U+ymHUne9uRtdmkiJ5m2zbfKi87MslsOEafnAJUJbQuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4l1kL1ErDyRK9Lil9AbYSx5tj6BMFOBTi3042Mdbf1A=;
 b=fsxFgBQEEG9CH0KeI2uGRY6d5fbVhpA1rE3JButUnOufNG511vwkdVZBpN/CGkkxt++pg8cX4gs1grr1xY4GQoaCFnaS/+iJzJyZE5n9fhf4TQUH5X4t1PSPNOTIbn/AVvBvDprlwuZhtO0b9B5ArvqEgWFhOetKOM90BVngW7gm1KsWFpzWwOkyg0Ha3MaXStL4xLbJshoVNajKQU6vkmW54EcLOjl1/53PqaloHyC+G45hnOhdIGFpQCYcmQeYgqWJZSSgInkJkW5buz1wBzwfGE/Tdh8KtnWauSPHS6r9jyX1W0uGlRs1ihqxCRKblMICgBC1fAgbygjx9OsPRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4l1kL1ErDyRK9Lil9AbYSx5tj6BMFOBTi3042Mdbf1A=;
 b=E58bGItXZthu4+yDiaoPJE2GE6KfxqJylINmql6u6ujjPyEx91k7qhV10w4BSSXw1GFLaYEkk7psFIit/iUpL17Hx1l/0zIHtsbyDulAabPVoamCSMKrp3nkhgZtXBCuJTcYM+AgiHPl/wErfbdonMxfxm9B5wBB347ICbdOQpEZTsobIiDUcQ79k3L8pt1FvYoJuX1r17nDURzhP8T5h4zMH0eYLxzxLP0N2p9l2Ljt5Eq/QdGEq6hmiztfoUYTYJ1GYqLyyEqdb5IqYrnp41hNw+HrLeLya53B/TXFyUXZp1NXDL9qRSgULZux1orL0FQyhyKsQzHD6QZ6NsGlLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH0PR03MB998621.namprd03.prod.outlook.com (2603:10b6:510:11b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 15:09:12 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:09:12 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: bruce.richardson@intel.com,
	david.marchand@redhat.com
Cc: arnon@qwilt.com, dev@dpdk.org, stable@dpdk.org,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH] eal: set errno when shared config init fails
Date: Mon, 30 Nov 2026 20:39:02 +0530
Message-Id: <20261130150902.2562849-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0026.apcprd04.prod.outlook.com
 (2603:1096:4:28a::17) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH0PR03MB998621:EE_
X-MS-Office365-Filtering-Correlation-Id: 38d3d421-d098-4094-39b0-08df4ef3e3ed
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|55112099003|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|261021135927099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|18002099003;
X-Microsoft-Antispam-Message-Info: GPUQ0qVNNfgYzMkBPEkmSFBkVrOkTCK/oaqHXa2jEzCo216enBCMeyZAMD/5LZKSLVmWxElNB0oext5iJ+lLCk+rFnO4V+CNNPIEpWTf0HjJ/mu+DFXZto/f+k0EHpPNpTj9RWC50KlJgzF8J79Rs1Fy0RoaJafwWXV3Fg1BuZYKbGqQQ/dhyCuHMlRPVrh55NKKBu36rzZwv0ounc0d1Yizv9cU6wFYYHrNLmq3DWfDsBryubxmTTurPX10b8jhiMlS0N20jOW7aUgF5NFOZegLoPSBdVLNkkOPsfX4PW3i6XRhE2uC2DyNp6neCkkkaxrvSYUYnCwRbBf8JKTGA+UyXgn1jiv0mmPsko9asP9HwJaha9LKoJj2HAjq0lf72AKRFI5SV0EvknnQDg7nhlEoiKkkrnwJgGUKIh0Q1mjizQrCJMuoHdOEna1zDVZFTQJdzew8osU9fdgC1cTGY6AF38UCQkmwxK/eVnKgnRM5k5IL/KOTHOqOjXm6GAeMWKeCA53sZuHKO7UXUCG+dfVCUF+nLTcHd27J5x3Nm/E3lqNAWmq3mbBli6J9Wbks9X4v2Bt8VNG0FzNrRI3PB/fyfB8+lD98MJ+/C0wKzSlQVLH+restGQTUqo2jjrjxxIwG3GQzYdl8qYaghwUWUA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(55112099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261021135927099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9sSg7pNV/JUpZkh8aXNArlb4Rir1ihghD50bPqKEsgbEUuhHArCk8I2etjap?=
 =?us-ascii?Q?MXcpX9HQeXLHaeCU9FZQlPR+C0ysmcBfUIlFi2YT1vGuSvc1weve8IR1/Juh?=
 =?us-ascii?Q?NbzJBJd8/ObO9QthXhAi0RCUAItY2Pl27Zy24ZPZIHAI6EjZqcpy9a0hHiue?=
 =?us-ascii?Q?qKL2hgPJ/TLDXoQaNYOLC8oYw/io4883z1RRC6sZdFPDNhjqyPoZZbnu+S6R?=
 =?us-ascii?Q?McmIm4l+VG0R3WzcIt98731BqV7qkxfEBF/iVvwpwKoQJ368dZjixd6y3+/F?=
 =?us-ascii?Q?JpaOT8SWzwqVJp0ynfOperJXpRtlDIPxIPEr9BQfanByfR2JzpQB9cOxMjXl?=
 =?us-ascii?Q?AxXkbRxcMCRIz3NGT9ZkSmKV/cWAexgCN/I9zRHdQg32Vx0eoSS5I3gxP9oi?=
 =?us-ascii?Q?cLWSyvqzDtWUseAmGQi+KFiEs7W9RglGrr0V4HMLMDzu+c/V7Q8dVMlGn+hD?=
 =?us-ascii?Q?BSJs9wcSur4BSLwFTnRxDufSBQAMc20pUbTSCQY8kKFocCDyObF+Egpy/5Rz?=
 =?us-ascii?Q?LIiA5fZCHKV/EA4vHHeFkaTH2B09WqfbqxHhAATb0wtKf8WLJeijlPK+ov9u?=
 =?us-ascii?Q?GAJzluaWcFc38XpNiKhBwCB6Hrs6Qaw1xMJQ5AwqVhtqzbIAlXsrT71tjPd5?=
 =?us-ascii?Q?rCZ4Gt57G5N0s2gzzo+3iUBv2c6XE9JogYLIXFmn0aDUpGQJp5nFrdHLUbcG?=
 =?us-ascii?Q?ahlR/XdSe57Pwshtcjo8uyRAqFbwKOgcX6J/lLpTl60o0UkMIomzBGMdc/4B?=
 =?us-ascii?Q?KSEjh84Ae5PP09Z2Fu5nhULObTVTji7R7XRp02Qs2OlL5AlNLSzazwWhRY6Q?=
 =?us-ascii?Q?2rahzIm+yDb9Q9e/bZ7QX1eE8EAzkk6Kjf/W8l/GqGkV64ZLHpzT2sInyIHD?=
 =?us-ascii?Q?zgW1qBPorynnlcAbJ/qVc7HHAdyvZoJO/SRxss9/RFo+6qvDbmlDK3ho6Fmx?=
 =?us-ascii?Q?QwYYmlNr+PNiVwZ0WkrdGHIe3/6IaLeOgeWsUdZSy4uJb6xw0mFIrsY8y+FL?=
 =?us-ascii?Q?HYqVdUSZy8SZQF4wli59X3V/kUuuUf1i3HGVngzn2/RTAAgRPB6VwXSAytLg?=
 =?us-ascii?Q?BF7sV4pO42ty2Nsh+eJ8JpToVYVlGTq08TT152TqeCjbhbxfQlKY5vdK0AF9?=
 =?us-ascii?Q?7OMdm5lwx2T/qQoKJ5q6LlcK4SlYbCgFjYbskckhvztn7gyolLNqLwC3LHL+?=
 =?us-ascii?Q?0jsCXBMq9+WpY73PHsVCaZHVJr8CwiUhpbZwy4I7ii5Nb79wAKK2eqVNaDb4?=
 =?us-ascii?Q?OzwaswKBS+WS3A0fTmFwJyRRpk5mD1N6UhoLRTwFV9/smFh8LllpD0Tj1+vP?=
 =?us-ascii?Q?1vP7P1Qs3//v8owucVuoejLZEs7N/w+EyPgC+w+v3f7mxHuS1K1JMuzIYR1m?=
 =?us-ascii?Q?Y5vCmvtdR9qaaB5LbHiwe9epFjePzyuGVVBoZKZTyenuKWYyIq83O9aDtqnp?=
 =?us-ascii?Q?yNSO+NyJbZ0gk22QjSCf4PFDMzfGSuQFyhVGWjCLEiLUvX+gp51DMRKHHa3M?=
 =?us-ascii?Q?Qd/AfPBQD0TlXi5GY1qS9XlxJraNkTodaF9cJrgMJt7PHqoxC8IL/NmDxWkz?=
 =?us-ascii?Q?dJQwWwIgRFiQjAd3pxYeTvZbcJyfg6ZMP18W+CG3FS7fj3Xld5OXPTOCMBlQ?=
 =?us-ascii?Q?0H8m4lT0ov3P8E2IWnpiEHqeJQmPqcrLP+SbyRnvy6jbVp2yGelPoWoOWCE7?=
 =?us-ascii?Q?Jegv0HCb11st5WOwLRAcOGvTX8dIThHRZmBPgKpe5liRcZ5FEbnuZpg6bsnu?=
 =?us-ascii?Q?x360LBIciOSSA0UEbWKlZhBJoMxqQj4=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38d3d421-d098-4094-39b0-08df4ef3e3ed
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:09:12.2699 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z9lFiIKmshbHk5tXUiyp4cX+mF6kk08Q8jUyBvjygDWZhmnpof9iGKSro3VPT5xztb8nE7UAhWS95oTmSfIneFbH6YmO3KWPZu3+Ep5ZZQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB998621
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_eal_init() is documented to return -1 with rte_errno set.
rte_config_init() returns -1 without setting it, so a second primary
process fails the config lock and the caller observes rte_errno 0.

Set EAGAIN at that failure. It is the code returned when the lock is
held, and rte_eal_init() already documents it as a resource that can
be retried. The same assignment covers the other config init failures,
which matches the one code used for each later init stage.

Bugzilla ID: 2156
Fixes: 4e8854ae89fa ("eal: do not panic on shared memory init")
Cc: stable@dpdk.org

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/freebsd/eal.c | 1 +
 lib/eal/linux/eal.c   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/eal/freebsd/eal.c b/lib/eal/freebsd/eal.c
index faf5f0e911..5383639e10 100644
--- a/lib/eal/freebsd/eal.c
+++ b/lib/eal/freebsd/eal.c
@@ -498,6 +498,7 @@ rte_eal_init(int argc, char **argv)
 
 	if (rte_config_init() < 0) {
 		rte_eal_init_alert("Cannot init config");
+		rte_errno = EAGAIN;
 		goto err_out;
 	}
 
diff --git a/lib/eal/linux/eal.c b/lib/eal/linux/eal.c
index 278504237d..03ccca2424 100644
--- a/lib/eal/linux/eal.c
+++ b/lib/eal/linux/eal.c
@@ -649,6 +649,7 @@ rte_eal_init(int argc, char **argv)
 
 	if (rte_config_init() < 0) {
 		rte_eal_init_alert("Cannot init config");
+		rte_errno = EAGAIN;
 		goto err_out;
 	}
 
-- 
2.43.0

