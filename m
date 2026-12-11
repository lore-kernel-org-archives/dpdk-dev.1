Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48049606A329
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=wvARvEfj
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1605B402E7;
	Fri, 11 Dec 2026 12:35:52 +0100 (CET)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010027.outbound.protection.outlook.com [52.101.56.27])
 by mails.dpdk.org (Postfix) with ESMTPS id A648A402E7;
 Fri, 11 Dec 2026 12:35:50 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZFvFh5O+5Jp7XSwWa5TbX/bNov/lc5tayjZ6aaEkfuhVIl6P5wTfEJeMruE+D/yxbbSONuEsvz1aqocMS2QNgDGHBeN6OE82fvKD96y+qYQNqudf4MjMyNoDjmJspfcBWR5NE0Jxmsd8HsNRoWYA0y2Kgtho11+9usrI5vIk+e24jTY1G7vSWmfldG3YM5XKu/k59iF/xUh+YKWxl9lVgl2KVagzrAJJGC3DHQbs8ELkZYrNtO47+h7oZOnLsgRdiFy5GOYULEo2ucwssfnr6l/96r5AeU29PivVKXnwJnsi9hoduCt7cjYvNAqrTWpDOZGB8lsu1ll/9Ixu/r8/dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lgwU2b6iJBkz1gcrbXd4Qi91jtKWsboj9MmDxVuOzMI=;
 b=FYKL8M68fENlDS9mbQ4PGgfsRwm30IgYApcGQWsUD3jBgQW5RiApSil8o9ffBHv++UQzkEgoPlCqgndYMyD0NOm0XfjW8vF+pgrWniPK7meWH31FHR3Qk3/VkvLYAtTglSl0XO8NAREHEWGzyuvrah2CdNh+lt03iuRGp7t6iTz7X9fNrFVggYVp5tJRjf/TpC5QA0zKr8h7X0TzUt7IeVF7+3lq4kfzjuDd4n1rG+PUCJlpqa8/nkbqodCSZr3hynUInk9I6YPOULLyZ3av8ray4KALXfgGgyn63hz8B3xWI+fgabkjzRRscfPOJDY8LjbtzgLFtXKcYDuNy3ZRjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lgwU2b6iJBkz1gcrbXd4Qi91jtKWsboj9MmDxVuOzMI=;
 b=wvARvEfjRvOjS7RhDLiDpJgPOGi8DBHplJvc1Uf5GlQPQZpGnKYgbjmL7/BuYrGqWndKqd8sGAYlcElQeqWf57xarDyIN4U6tInBC8rxKlvdPJJuW9s7TKORFWl+xIuXIU/gGRS7KUWUOfQY0eQIfe6WCFPr6ugHt/L8iUZsWQDUUSQRMNGDrM1nKXe/wrssHDonor1bz3gq66LUQXZyHUn9wOH3t+HoE8H5mdRYSFg38MlBrF/o6v152OeR6hB9Wm1bRrdjHkG68oKkrv3cqpWv90Vuvf19LecXUxr8uV72ZokM+JSlhuQ2ddqknrZubAEw20hR7SMlMTszi/ai2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 BY1PR03MB7922.namprd03.prod.outlook.com (2603:10b6:a03:5b6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 11:35:46 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:35:44 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: hkalra@marvell.com, bruce.richardson@intel.com, anatoly.burakov@intel.com,
 Cheryl Bansal <cheryl.bansal@altera.com>, stable@dpdk.org
Subject: [PATCH] eal/freebsd: set errno when kqueue creation fails
Date: Fri, 11 Dec 2026 17:05:30 +0530
Message-Id: <20261211113530.1597961-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0009.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::14) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|BY1PR03MB7922:EE_
X-MS-Office365-Filtering-Correlation-Id: 71ee5ab5-1056-49e6-6525-08df577ae4a3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|55112099003|261028144727099003|10067099003|56012099006|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xIgE0nGBRpC5GNURCMdFCXO6oD0FRgNIK/c7ZYrWlCYB7PKnG8oosJ6erxF5seBbeEmf8a4E1oO/Z0p8uKE1LYXhSMoYWTAQDsm/+WYOvypC71EuqBU1SClnkBlH0ittrmEqjBD4JdYuE5LGPNxGPShHPcrwx5I/sghEjsm/oc5QjcJA+RmPxhDTcPthHD9zUdrxUKf7qAIkAnq4Eaw4OxYiAw7164EsbF3yjQ2kdCMi9VoK0j13PCKlJituy+g4FlZvihFpXAfQH4uDum8Q0sNZfB93f6OIKXZYiVfnFMOo90tNgD7/Y7QURR7qmrAjY2ruWfhsWPmtwz9dxha2jIryWs2I//5u6mjzJuZXOU7IadcePkCTHtNZtTfJV0L1logPAGOtheOCVMGnHeILVMKT91CG1jU1qmw8ECtviRJzS9m+Ta00rTnk+57kNI1h6Y4NUGn9skvs0VToufX0jsTkxsmM/nO5cM5mFb6+lzSOangjjZe53/KM6kuH0XfrmL/m1bJKUevcBN5FURax2wAwCNBuvcWei7dX+e0HJeUVHbEY9nBjxccu90pfHZg1aZjedgJbPo2j6LbWzcAS37FmWRSx1ofNV98WBIrreDSdfH1NWp0TOVULfPKVi6nI72GJcWvN1HKxtN9M7we7Ff7ho7CJ30nJexJKONkoZA0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(55112099003)(261028144727099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8t/E8UPMB7YiFr8IQ1vg4LqAbu3/hRZVvQ9RJjfS13CtRBDfYz/tSJXXlNkj?=
 =?us-ascii?Q?ak6KUXIluoFhe1zCqocnez5C2qtP+Gyehghc1NmV1U4PlSXKpOCa2ROpqD4H?=
 =?us-ascii?Q?asHWzeJMg9/aHZb3knen7p/rjQtDClUIC7NvB6d9Sog1l6+fIIpAIaJvfU70?=
 =?us-ascii?Q?/8uHlm2sJsSfiPu8TnnTZst8vEWddLVr7amplfkG7u+K4LRNlDyg+rdUIpf6?=
 =?us-ascii?Q?8xj9j3rgaxbjVHO7rNVISNjOWaW5C3ZXGP7saR67+gESYHxZ6UFbFuHvOcxl?=
 =?us-ascii?Q?P13Nx+lIyEBiJPw1UM2og50/JbKDryzzIFbKO/7RBoPDXpDMXoViflQmLcZl?=
 =?us-ascii?Q?Y1jE5JABh5RBONgq/F4otZ+D6oSEtY5n1+9irQnZYGlixlP5POvI0rzK5kv3?=
 =?us-ascii?Q?dK5RTSn4jcPJOQ265NPIYyv9VxVspPzl4Poz3WVN0lQP1gpi3KoM5N9cdbh8?=
 =?us-ascii?Q?JlWUhuW9qKlrwVqp1Uls555Vf3a0eSOBSRkSb+IA4Z1FU1f1UaG8kxWx5wJ+?=
 =?us-ascii?Q?2q6i3qRbLqToPVydkdG9yZIKYhjBQJh6ujFbc7zVh0NQIipj6GQFuU4Fo/5y?=
 =?us-ascii?Q?A68KC7Iqg+hfhviV08u+6Xxgi8tMqfi181ZD6SKBaj0Kvw2FW7qo8GFxoJUb?=
 =?us-ascii?Q?avePU8sTzVJDyYAlDkIQf47t3wRM+aVl6uMSMkojfU1kTMZYPwb+qwpJyLio?=
 =?us-ascii?Q?+/LhD615prKgHC2mFOgFvgCsj39Zll4FPhsL2QkJ03PVFWsBSeg20Ndu7vb0?=
 =?us-ascii?Q?EmwJeyxNUlM2GKOYRcAUqV+FX2/t+NtSZ+w9wgnv6R+zUPiYdLbsfN4rE+06?=
 =?us-ascii?Q?hWMSJcgUOxzwE/IFv9t1Ii8dTEiaK9/tn22IQe3VyDcdZwip6KohFxq0Xw8i?=
 =?us-ascii?Q?YNOs0lnr1CUUDpbecLfsQcHY9Utm5XJaQdHu3+7afSSly7r8aJ1ChT7RieXg?=
 =?us-ascii?Q?fTK0GFWl/nZt4y0RKeFCopFayBMWJUXn10xKpRfedHPZKsmIEdddezYDQidk?=
 =?us-ascii?Q?dSGh7p+IqBqKdscyrRR4q0O83sde78E2hk39gKxKuRBxQXwUfZlEvN3ULVDs?=
 =?us-ascii?Q?XPSXKe6xgK24i+FkBKvCH9Gi4/Jk02O0ARrNlcXGv3SDW268RB28PnBFHurN?=
 =?us-ascii?Q?B2Mf/EqpB9hjo713afUGTcmyx7RKiXOxk6FiBzkPmD/40Nhu33ou8q0UVrIs?=
 =?us-ascii?Q?a4i//2LqL3npy8ubhqY2YuMP0vd5B4nrrvx2SMjyiysKo4OCnj//uZu7xacJ?=
 =?us-ascii?Q?1qF/ilHbdRl0N3mhYybufYlpbqGHJYtnxFo++y4ikBvfV0gTbelvxD9ChGGW?=
 =?us-ascii?Q?RV3IDD7PN3aEH++skffZoX+Idlis3JB37B0ojKJ01DSVTGpFqFyYOF0vKcKi?=
 =?us-ascii?Q?XutCGMVf6LFg1DSDGxxl9R75kI/lT1JiaocSn7TC+oQQjG3XbvOk3MDX6LyF?=
 =?us-ascii?Q?py5Xeqa+DEurVTaVtLWHli5oPUdtG5QCe7LxDAKiEZjphd0MjOzIVqLq/hfF?=
 =?us-ascii?Q?g775mJupqdz2SOxlAIomf0cSfRliRW+kqwK5r1zIsfg6ZKTSV7dAFv1om9K0?=
 =?us-ascii?Q?efCa38DPNbxaTuvl9o0LAoTSp11FQzKntvyLL+ChFg9wRB1E3fjC58l4g+ns?=
 =?us-ascii?Q?8RCzfKoUkdG/GBdE6lYdGn2gz98Z0ddrgY822qSOZ5CBc9GUEd8ohDGRV8tn?=
 =?us-ascii?Q?g2QhZVhDaoMUVIUHixdwEKy6ozmf/Ut+ip4M7VwxhNABXLVS+plBIJXBJBAp?=
 =?us-ascii?Q?jMawpc3EGg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71ee5ab5-1056-49e6-6525-08df577ae4a3
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:35:44.8318 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 85opAemZr5YG0jAlVkPLY6Y55HCp/4HO2f1Awz21jETdVx5kU6IUUnc6EdtXGD6kMfu8FMaepnNsCsUvgSyAzfS4688fmpSLLsL0BYy8hv4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR03MB7922
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_eal_init() is documented to return -1 with rte_errno set.
rte_eal_intr_init() returns -1 when kqueue() fails without setting it,
so the caller observes rte_errno 0. The Linux version sets it on the
equivalent pipe() failure.

Set rte_errno from errno before the error log can change it.

Fixes: 23150bd8d8a8 ("eal/bsd: add interrupt thread")
Cc: stable@dpdk.org

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
 lib/eal/freebsd/eal_interrupts.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/eal/freebsd/eal_interrupts.c b/lib/eal/freebsd/eal_interrupts.c
index b29a2b174e..304abd99bc 100644
--- a/lib/eal/freebsd/eal_interrupts.c
+++ b/lib/eal/freebsd/eal_interrupts.c
@@ -633,6 +633,7 @@ rte_eal_intr_init(void)
 
 	kq = kqueue();
 	if (kq < 0) {
+		rte_errno = errno;
 		EAL_LOG(ERR, "Cannot create kqueue instance");
 		return -1;
 	}
-- 
2.43.0

