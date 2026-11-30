Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E595B606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HK1tTuGD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BCA0E40682;
	Mon, 30 Nov 2026 09:32:14 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013040.outbound.protection.outlook.com
 [40.93.201.40]) by mails.dpdk.org (Postfix) with ESMTPS id A25904067A
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:12 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iri4kIptRqONocU2ogHAG0zabWdwkNHxF/n46NRezI/tldtFxTvu3FuGJGX9/b/w1dfR8CC+lz4D2DDAUw707s2jh1MgdLGhmLqFXJIWWkgDoF9bfw+L/B13St0REUwrnl5ldFcqhOIF5/aHH1lacHXF4XqjWdzAwkkvHYXtVZC79UP9jgTEJP5wf0/7Y75qbZ8rRwZ4oWjGcfU78uuUQlAYqS2YJxJh0zsxierJLHvTp2v1zxiIaQOg0sn2QKo9V+SGSLdMQKWvIZgXd5rLZb65KuvHyBlyuM5D2/65d/HQlHVxdyXzoxogSdFea+LumBgdEfjAva2FSsLpdWz07Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X8IPnQ6ktwUWuyfADoDPdZuryr+8U43hpmtVfYV8ncU=;
 b=pZEi/sun34VUYGyPZPZflqoFilS1QpcgLv01q6kVNOvR58n2kB0RY8Gur5eVgfQxCk3kK4V8fwfnFDTN09mP/5AMZFQEwMfSPZAhW8gMDamE+sRYipC+Y/kFSx5xTCvjZnHg29Ao1+rk+r82Dqr66xoitwVgbDEJ4n9vU65MmBO/JH1eFcV9qaP1T60ViVVOFE3lm7xvyQqCIr6lnywnNBvAkiGgdPJyDmOe5tn5Y06vICjpGrGXa3RvYaae2TtBzTSB8JuSnMABmmDxrOvTWhNmwYHuojAnMMPQPdB6hbnkDevzugUCFL7q/LwK1K62sPCPBAEm5YgqC+im/BJdIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X8IPnQ6ktwUWuyfADoDPdZuryr+8U43hpmtVfYV8ncU=;
 b=HK1tTuGDHdD1SdDQ8ymGQ/r1aKuQrAtorZ+s7HjLRQnW2+tDurCns4A7oLUBS0pxeGKUf4+wlp8RlqWsluFCcO4K7CB8um66aCQ4tvkNf/R9tNRXwt6SLSjJ63SDQWv8fQo+yJLQWC90ephWIZdnYm2y+aYdTcQVC2ffCg07Am6RaqxqFgriZP2boIPH5dR5SVDzbeuhc4jKm0dmx9C6X3hZFR2W3QEdhRFtJwz1eJHTgLMJoTeC0c28Agv2gYPObLAUkoPGcDy0VdhXASwei/mLXjGi8kIbKkGkpZfyyb65aQo0QwgzLH4BHl4WW1yDDwDBjBmCdnvTG6aZK92CSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:32:10 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:32:10 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 05/12] net/softnic: fix minsize build
Date: Mon, 30 Nov 2026 14:01:36 +0530
Message-Id: <20261130083143.1629652-6-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083143.1629652-1-cheryl.bansal@altera.com>
References: <20261130083143.1629652-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0051.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::6) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|CO1PR03MB7940:EE_
X-MS-Office365-Filtering-Correlation-Id: f54a0db3-9d0a-42e3-9055-08df4ebc6d18
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: C2+g6Is3WBMPB//w/HIZ7mWpbrpyhoCfW6YyO+adghnwZdgqbkrZ35gmhcEUKpKe8VyplqYqjfJQ37kqAFQtA/u2uOE3lmoNM5z+ntbsqTSkTedrp7TOjVhK5FSfe1QK1WrRgZ6SaprwB2NYPK1oVnDzZn8BJI2v9D86VbVkQZ+B7AvlICdYLYw/adkhdMVd0wX4sJPgsStDN4+xphOsq/71VYAnY9+qObBsW+x8Ny0nTGx4VJYd0BN9h09IL4cRQ7l8OaZQb8RE6vAsxNepURImY7JMItrmbKtQeYJ7QKVNkaSNce4cV2b8uvrvHKL7txnQmVNPiJqdTSFc5p2WDOe+qKUzWFRSbqqvW97va4QZzVpUn/lpbXvgdHTS6XaLVAp0VgHzN2DrtD3xPbvNptGmCqRyAV8EFZt2/odMPSAT7j+3dxOtKHWnF1DSIpseL8B2/r+MN/CpZ5Bb/CPwffbooo/QFpXiSAuynzhnJGJi0i6nde/3nuxt1F4Dr6G2CgLbAcUw2ZPFYDRx6iQJztxE3IVspD87xU2bfx1qN0NnVD1kNPiR4NCPovUwwZorQsQYJKWfDz8Kv1ZbSgCSwvwpnPGFyqjpXLi6j3tmNDdnXLgSHB9mSBGPtMkll4HzqeTZyC2knLu6Hldp56mFlE0rwhVmgc60VWyHNgob6NY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/MLW6u2/cfKtL9PU+CX4Og4liBHzABiDlud1DAQJT/BXzIHhrnIf7FZ3XR9C?=
 =?us-ascii?Q?Z0wDLUTKfW0PachqZH743DveWg3H8jEIF0MqsbPHOwG29meKwdyVYqkCJKFY?=
 =?us-ascii?Q?KKINvjVjD/wXRGW2UGyHtD41DEGJYLtgBI19lPGYBbjLoXai+UWoDqM5jh1m?=
 =?us-ascii?Q?OVupj8cgqjcdq0lU/lIxPOW7T93d0FVK5rrNK4tUV88qqzOtycov1ZqRJkQK?=
 =?us-ascii?Q?r6FqvVKi5nKD8WQbp6NcBapDxtg062Lr3Rwb6dF73GK9uvj+3OHZELF8ac3z?=
 =?us-ascii?Q?jd6aBQu58+ad6J63NHYhDNvLVdmbbqTdDDpaPfbAOmFksRop7UWmdsVPUafB?=
 =?us-ascii?Q?DH/fofKYOsAp73b6iYmizU42+UFPNAWa+7X4SBeU741lf3huh/+2WrTuWib/?=
 =?us-ascii?Q?peSiGqOsSdCeOjg6rMXutCLW9+MrTPmkAMpKMX4JR+tRrxHVX5hJn3ngfcrm?=
 =?us-ascii?Q?i6mO/U9lSgJ2ityfdYPDnOd8biKaJstmi7EPf6o2GG3DJ3/n1IqbCopsVU7c?=
 =?us-ascii?Q?UMuDrfdl55M5arUWOiFuumhjFNXdpR7knyL4HOxF2P9dXKrPR/ZO4A4+V8Fj?=
 =?us-ascii?Q?aBK9P/0IralX7UO7w2IzckpI908hzOrSysWk9ZU0R435X8f7kgZibdjU88uL?=
 =?us-ascii?Q?2nVwRYTUtfEAsDCju6Ap5huSQZnHClUwoujnXPOsxM401Yj9YWewqugSayW0?=
 =?us-ascii?Q?+MlOdudufCDsfHtD3PxLyncM0F3i50uRPUTjx/5oK23lIeKFVVML5i3GuP6j?=
 =?us-ascii?Q?nzYe5fuLOlOHlb/dFL5XZRguin5aKr5Yo47EbExXIEaLofL0fP2ilNNinO54?=
 =?us-ascii?Q?xsJ2qkymotfWEUa7cB7HAe4cXrgTDIZFDGRkiFN+Icl947NHVlo23BIFXP71?=
 =?us-ascii?Q?mH2RE7IImfQV4k+g6o1ZFYCclIzAbtSQCnT9N4dIOkq6CxE5A/oITEoHNDH0?=
 =?us-ascii?Q?vYWzL3CuCptHcZ4SWG3tDr5jrIjdpRuxuczXvoQymGNJ0dVmBGRSSldIsB88?=
 =?us-ascii?Q?vm0ulJfVby/W3QaiDss3BhTtitwEo7758jbfpDwH4SK+vMDB1PRLoMk3R0z1?=
 =?us-ascii?Q?InXeX9mY1WQAC30BImZnScijn7KHPjHCQh9wMAEI8D/p9ZRYBpPVZa/TTzH7?=
 =?us-ascii?Q?SmYWO5G5Jp4FlLnkNURTaCIKz3D8at6dGFPRYTTv4W7zyN/rFNBRAYIYBP4l?=
 =?us-ascii?Q?9kRT1TyB/0ufZWWMoYYa6QxtswdqJkEUitkCH28zZ867D9rqWTnX2rHX8cwn?=
 =?us-ascii?Q?i4fxkyZqAtZKWh75CVlit8Yv0NPRyuA8qxe8wz0Ji+CBwqdnVm0z6bvMI6IK?=
 =?us-ascii?Q?u0i30gppsPmQqiBscuyczKh1JSAasw5hqQ46CFEKigLOWBroNFzWEovIVM+p?=
 =?us-ascii?Q?adxyI0UIZXV5IawiA99nq1Sjal1fNudatn0KgxgPaXgt83FIQOGu9RypD3+V?=
 =?us-ascii?Q?+TSMiKJA3LfAqm9gw8ELKuk4ZAOlHf6hzARcaw9Qnx0HpuxABbD81RyQdnR8?=
 =?us-ascii?Q?ZWppd88RqSjmezyO9tRZ3rYbSMkcKIKPuqwGPwfcEGGl9uZa2vgX5vX34Mv+?=
 =?us-ascii?Q?8c+vhLMgYk9jK+6OYiO/FhCpSQVfLBProL1xbt835MeRoSgMLMWRkB4HLKuw?=
 =?us-ascii?Q?0nsw41+5CJ+iwQXT+PphaROmssDBxRmAbrakBp7BAnvms294XWCvi7Svrz2Z?=
 =?us-ascii?Q?jPgq6C2p/yiovpMBUHcbOTHmJQVBQbUM2V9i9sDyTDRImlEfzmMHq+wxQDLl?=
 =?us-ascii?Q?sGaJzLwU2Q=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f54a0db3-9d0a-42e3-9055-08df4ebc6d18
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:32:10.3719 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yJ1f/gEq8QytryUaDK3ZAtFPxmKAygtZMyNOerNPwFF7y0qUm8sA2Ng7f2Qej8gwmbrWCfbXGSP/pBy+gh/5cLCtCnKUScdRV9QFUkb/osM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB7940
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

This error is seen in build of type "minsize":

drivers/net/softnic/rte_eth_softnic_thread.c:275:16: error:
'rsp' may be used uninitialized [-Werror=maybe-uninitialized]
drivers/net/softnic/rte_eth_softnic_thread.c:500:20: error:
'req' may be used uninitialized [-Werror=maybe-uninitialized]

It looks to be a compiler issue because the ring dequeue status
is checked before the values are used.

The variables are initialized to allow compiling with "minsize" option.

Fixes: 70709c78fda6 ("net/softnic: add command to enable/disable pipeline")
Fixes: 5719a615dc02 ("net/softnic: add run API")

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 drivers/net/softnic/rte_eth_softnic_thread.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/softnic/rte_eth_softnic_thread.c b/drivers/net/softnic/rte_eth_softnic_thread.c
index a6d47c8b33..1e7fa4cf65 100644
--- a/drivers/net/softnic/rte_eth_softnic_thread.c
+++ b/drivers/net/softnic/rte_eth_softnic_thread.c
@@ -259,7 +259,7 @@ thread_msg_send_recv(struct pmd_internals *softnic,
 	struct softnic_thread *t = &softnic->thread[thread_id];
 	struct rte_ring *msgq_req = t->msgq_req;
 	struct rte_ring *msgq_rsp = t->msgq_rsp;
-	struct thread_msg_rsp *rsp;
+	struct thread_msg_rsp *rsp = NULL;
 	int status;
 
 	/* send */
@@ -425,7 +425,7 @@ softnic_thread_pipeline_disable(struct pmd_internals *softnic,
 static inline struct thread_msg_req *
 thread_msg_recv(struct rte_ring *msgq_req)
 {
-	struct thread_msg_req *req;
+	struct thread_msg_req *req = NULL;
 
 	int status = rte_ring_sc_dequeue(msgq_req, (void **)&req);
 
-- 
2.43.0

