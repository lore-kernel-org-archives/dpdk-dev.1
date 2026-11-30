Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63241606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=abHWJfaS
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5B1E740288;
	Mon, 30 Nov 2026 09:32:02 +0100 (CET)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013008.outbound.protection.outlook.com
 [40.93.201.8]) by mails.dpdk.org (Postfix) with ESMTPS id 1A0AB40279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:32:00 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d7pFHLzVDJJG2EeH/qSDX95P/xIXxS5cxGhEmY1OUuDq2KF4kRaBf37wFERiWIBxlVjy0tyfL96pGWJXlHtwOgEqOAUbE81ts69MWUI/vr0EmCyxmG/KRl7xKALJjONkvzeQPT3ckezpWPCs4nl8PrdD/zFDxiNGHRyArVFDShP0f0pXG0XOOhTAWbXO6Dlep42WC4DE1+UaCS23GyZxcga8U9axsssr30Xen8oBA6wDDgnp3SVAXPc3T+59zX+tKDGDjXkvmpakLVSPu1rtwn2hiYPHWa64lQwurlHNSM/ymt1+IzIeP2na0kDsUQd3PArKNrVy8pD+xaMf+D4RUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ukvon2OO+XFoo+fordl/miMcvbCZE+cVXQTHyAWSACk=;
 b=rOuzBIbsKSB4BOoptXyzqIGNanXbzLJ9dg1+fgIl9Rr7yc3oW8QSBIsAwUO0gITNmxP+zuzDEAwKquSgT1p0LyN5XEnDNl9/I7McyidW/yfDcjYDjVc5xF4tJiEuo+FYWcHYJLm1sWh68MliBFnXvQaejPKbGxiM4X1EgWmJM7G5xUowvEIlTPYPrYv/XvDcszEfahR9/b3Ro7klDcy7vhjKOXTx4vVRepC9nDYVZf/BPXOmjS8XAdHaaX9LbGmONGBrFb53Pja+CgP/vQnQX3dPkwItyOSP7Piq0Av4vpBndgf3UKcUIsZ8vmfpZAe+PhuOjpjJVlhUQS+5Fx2c7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ukvon2OO+XFoo+fordl/miMcvbCZE+cVXQTHyAWSACk=;
 b=abHWJfaSg7EetcGjZBJcI1wc3mckpZl/qadWUQh9pjXeBn56EyHWEm/MMt2US7SYZgayrF6PcZiebScxZ0zk0UHEfGTwqETrWNO/fPvSGlZleEhuE+s1sixadZrSKX6ANdCps8CjcrLrZXfwSQDhUMjmtJ8s112PQGyXmHH03atvWCp6hTTUBx5Pm087G3sxWgdzJCjdHAPupEha3sjGrfGQKkDIeWeFtJ2xY4sKKw/W+hkeQ1IICORppv4xLBoq8k0D/iMRD9TSI5XkFwG118ZsA404aaH0keoF5iKSIPCcfHm/CVIpl8s8aLWAdCoa88z2OAaZTI3PovcVe9cz1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 CO1PR03MB7940.namprd03.prod.outlook.com (2603:10b6:303:26e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:31:54 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:31:54 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org
Cc: Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH 00/12] fix minsize build
Date: Mon, 30 Nov 2026 14:01:31 +0530
Message-Id: <20261130083143.1629652-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0051.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::6) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|CO1PR03MB7940:EE_
X-MS-Office365-Filtering-Correlation-Id: db285d9a-6ec5-44b5-184d-08df4ebc6375
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|55112099003|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261009221227099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: LGtcDNrmO1lio5hJWhUFK4HB0lUxbcyp4fNg7w0niTO8N/i8iLXwsp27ctDsUEj09d0ROvomzJlqIG6x3qsa4nOCbFHfS3ZBL2al2HgBnL8z10guj+cwIgy7T983rDQN+/sEF7wMKdcZhqqfar17xzZx9Yc6phwnN0gJFrSg4M/70QJfWmgWjm2JtXJcN3ycgbDVu7nznJd0pKL0txc8BwWF2YsuXBRdaQAU1P6H86WAW1CGKeve81TpeOKF9sQQaQ5Xf52B1Tg3BC9x68rmpnjWACAdUMwX/k72je3cIkRTtmTc28zRLekIylcAHOBUExrCljiC6a+/JrVUZxIf78rQpg3oS0k3WuyWPXonSyouuJb6XZ/yqSeRqSRk6hUXAWPVkgqRdbjHb6y3Rapo9Jl8+j73+OaWHQi1NOW5m5OKj/Q2f1coSUoozHIOhprGKrl4bgq8+Qo5e8jsHgBvdjDFtky6myCkamysZpiNMRHE7miT31tanemq5lCyvoHAGQ8CnZSgOlPxxxpfnUpsrvYJJUvyJLpboidxm6F4qehD6t9XYwt5fHcfVXZGXlMT+AWt4JjMT+yHyIhdMcUPtbOyuRramis5deH2MyGT1nb240mKa23B93Skv042P0kMZKh1khnkYVarbps5sxMLnwnGipU8TzyCj2z7cACPgG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(55112099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261009221227099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eOcx63BaqqRuv5po32LwfI37D28yF3OEuSZ/bSham9uhu1vMkA44f0ukHdRg?=
 =?us-ascii?Q?dviB7J59MCpO9y8vPE99exwHYHSty6/M4WIm7U4hktXdmRG/E17Q9OKxVjUg?=
 =?us-ascii?Q?vi6knxRMj29mTtOw65NlzdtMZqfBX41nn1Ww8gHVDxrPhlCDUhjXcTH/4k6a?=
 =?us-ascii?Q?S2LfAzqeBa0rRVQEo5lJuHmlXSy9QyPolWdF7S/X+GLMx12y3U5UAaN8kQrB?=
 =?us-ascii?Q?Q3yxxpep8RBBrucIQlNVWRisBFBGfaORujE2ZqiUKG+tFfZ6WPUF5pJB1eL3?=
 =?us-ascii?Q?DIYId5GrFl304S1LIEsrBXdd953ia+7IGQV/wT8RykbQu0auWsNw8MNaUPUh?=
 =?us-ascii?Q?KhVinYHHhDosaISKQ7xlCvvnza9EpsuzCz9F++n7YQMGcV3O8xSsL7z7igFw?=
 =?us-ascii?Q?yE2bOkYeIf2sAxYkl/y4XcTPPrjn0Zw9gCLpsNyc1Irj+6Zjjo7CkAuWg5B8?=
 =?us-ascii?Q?FcJ+7m0kvdFqp/smSupUGGtdSHB/+Ma3bgwPvzR0KuFFPEWXc5TRzdQHr67Y?=
 =?us-ascii?Q?o4aQoatFBAv7crTwcGECYmap7mQNbieQy6gS+egSOmY4UsFVVbidXnDccjA6?=
 =?us-ascii?Q?oTDxDiAYpy39yip6NxD7u/RgG/l95q/D7v+BmA7zyrg3V0fl0GeroKazeLHQ?=
 =?us-ascii?Q?jj5zmtqEsz1FWi6Id+OWY1a3QA/g+BRGW0YNGTRtA+UMo13g8pyhaoAKh/Lx?=
 =?us-ascii?Q?Oo4KL/l6iN8DZTEBs7vgjRUc52YWgWZrW8fjPxo/kzndTo2U7WGepVF6aRwl?=
 =?us-ascii?Q?dRJj/V01TO6OLBi43NATGQj7Who8sN04U6+Scgo7F+biH6p9EPhm5NJY4s0h?=
 =?us-ascii?Q?tBJClvxxngmCMkIdd3iMdq36O27oXDGGWpPz27HoN1LWAh9BwCmffqEKq/5I?=
 =?us-ascii?Q?4muqJek+6P47fLdTZ0mkvtVZ77J4WUfhAYV9WG2sJNV68LwkU5Yg8V/+1LWH?=
 =?us-ascii?Q?I6QyiOxs+q8BNJ0Bj/umJleWulEiN7KYanO+b7Z5DgXitAH5TwO7CdWjHldh?=
 =?us-ascii?Q?uO8QTp5tZciRfSa8m4Xye7F9xKGdFAklfub2FBCT5KhiucFfzIJNjFlT/XXA?=
 =?us-ascii?Q?1LBCLM1vaUk9UtFbYeZkEoHhHn1+cb+kYWuRZbqUbY90m0GE0lrVKFXK/DhR?=
 =?us-ascii?Q?d2Ebx7WNXeRS/5vGuGAS+zI2r6aNQFptQ9+tj8t9eRe1ufi4jV6yhVdKO0+a?=
 =?us-ascii?Q?cvrdQk22cJahYwdqhM2pPhb3nnRbc42QAyFvnVYPtMefF4hSuVGi5oBQB5Tl?=
 =?us-ascii?Q?YGPQwTyDTCKc/cwOToJoHXPSyA3i8ekRC1TEY1TodIX94HZTBW1/GRZPXW4h?=
 =?us-ascii?Q?s+rF6SVXChSmAAyDg8FMEnsuQmCTAjCVTp1KfdDKcZh78k7L8ft+b6BMRkC8?=
 =?us-ascii?Q?EFWBuRTbcH73MF/qDTk3db1u4AUTSrzbwhSOyun9zzIJILKUo+FbhIiXm//T?=
 =?us-ascii?Q?Ki5MEsCAooDORQleLrGwJrUPv8xwJEV8IalKvR5qaTCG1mYzfqcWRBF/U4jy?=
 =?us-ascii?Q?/1qOgGmaNhDQ+M9XAakEUvoWCExqWjuodhLvGEcsH1irGTTOKAel/OUwIEeZ?=
 =?us-ascii?Q?NVTMxifA0O1/uowg6kIE7UAnN7HE9GMr0uPe5KyrF6QKvtV4o/qgUSrdZTs6?=
 =?us-ascii?Q?8urMqDP60LH3H3r/LYjkxcbxIwo49g/OF4ladmwuHI+kxiooTCQBoYlJFTqB?=
 =?us-ascii?Q?gLD1IYg6TDEWMTxZZl7a2FA/8AJSi2p54HfBTnlaqlAPlloZ4gDOLs+iGR0D?=
 =?us-ascii?Q?x3hlhVpI3A=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db285d9a-6ec5-44b5-184d-08df4ebc6375
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:31:54.4020 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KdeufJfOtnq6xKbhiehIGF5c5272Dv9Mzh4zUe43qSyYzDxZD+ONV9MiDCfYEG06zfXND3VIGQWs4lZrkebjLeXsDZivjBDsRi8BPKMGuTg=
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With gcc 13, --buildtype=minsize and -Werror, the build fails with
-Wmaybe-uninitialized in the 12 places below. Each variable is set
before it is used. gcc does not see that under minsize, so initialize
it. Behavior is unchanged.

The same warning in lib/hash was sent separately.

Cheryl Bansal (12):
  member: fix minsize build
  mempool/bucket: fix minsize build
  dma/skeleton: fix minsize build
  dma/dpaa: fix minsize build
  net/softnic: fix minsize build
  net/nfp: fix minsize build
  net/pcap: fix minsize build
  net/mlx5: fix minsize build
  crypto/mlx5: fix minsize build
  crypto/ccp: fix minsize build
  common/cnxk: fix minsize build
  test/bonding: fix minsize build

 app/test/test_link_bonding_mode4.c           | 2 +-
 drivers/common/cnxk/cnxk_security.c          | 2 +-
 drivers/crypto/ccp/ccp_crypto.c              | 2 +-
 drivers/crypto/mlx5/mlx5_crypto_gcm.c        | 2 +-
 drivers/dma/dpaa/dpaa_qdma.c                 | 2 +-
 drivers/dma/skeleton/skeleton_dmadev.c       | 6 +++---
 drivers/mempool/bucket/rte_mempool_bucket.c  | 4 ++--
 drivers/net/mlx5/mlx5_flow_hw.c              | 2 +-
 drivers/net/nfp/nfpcore/nfp_elf.c            | 2 +-
 drivers/net/pcap/pcap_ethdev.c               | 4 ++--
 drivers/net/softnic/rte_eth_softnic_thread.c | 4 ++--
 lib/member/rte_member_heap.h                 | 2 +-
 12 files changed, 17 insertions(+), 17 deletions(-)

-- 
2.43.0

