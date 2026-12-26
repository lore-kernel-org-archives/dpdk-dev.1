Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965C6606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 26 Dec 2026 06:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=akX2ZEvi
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CE3FE4018F;
	Sat, 26 Dec 2026 07:10:59 +0100 (CET)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012060.outbound.protection.outlook.com [52.101.43.60])
 by mails.dpdk.org (Postfix) with ESMTPS id 467044008F
 for <dev@dpdk.org>; Sat, 26 Dec 2026 07:10:58 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o/o8t+D0qgXm96eZKBcRa1ZzTF7q6eS1I/1R0gFKUc5cIRsPXrDp3IxPGDEixN5plP3RJaCX2/ZbH1vD2EZZnrUeRJ6rqlZaP9pJ59eXGci1ssZuPnKaLqiKMgy2hC6pqyn5EUT43afhMSd41Y+7Oa8KneoozUrqnW8mwrLUmKGGPQEPQPz4q18444Gckyz3tBlTIAFd3dMOsav7Zn4afVdvERiu7MZS8jk5lyvDIn9fPzsFomzkgytvrMOSHCb26jFCKuxIqipEDNk2ZxXLc3AiDk6cM4d4ef8VLdUHVppSL02e2ltHdSpaCm2fQqVaZ4EDCE+qI+xB3BugkyZHgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uu9Q5Ruj9pI2HJYWNCKuR3V0MI06XIZIrw0vUH+uogw=;
 b=R7dUUlYzYN+DgdFivKKKllWOhuOF+xVIjvmWh2j0jstNopYartmzjFaXCmcKlde0pszzWp+jD649EKpulNHhTO/cjWS5mmQsCN4mLHoyUt1cCHrPljX7APNeyB4VcAQCGKqE34Z3vXV7WoTfIetxW0Iyp6S0hKnyeOXa96Bu24h5X1ZgFwpEigRguR+lyzVpEAV5cGZDR8lsn5hc9z5pH8fZ75lUsaB4gFVlis+KIXsWlkQtCN/5qs+qMvB+WOTM0mW76JOJfds16MmdtM/fgmPnJDBXam1EuNk9sZLPlF39svtsExoWTIt8EZ4UWkb/Ldi0/T+r85AXL4Evoa5pOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uu9Q5Ruj9pI2HJYWNCKuR3V0MI06XIZIrw0vUH+uogw=;
 b=akX2ZEviw39xmO7qJPdHKEo6eGNB9xFjNMrOKnuv9rzZUxrOD8TWXN93XqZYG0uJaotOcDZvwB8B9U0rVBVtQphprCwawdL44Iu4kYTAab/vMcyclCTAViACsxA7RUUVQG0S+y+eegdOjQpyELEvo0oZcQP4vwsdxmneSCF18lgyoIYNvV4mF4hQPpxVR5Rnpy1PXJpuuu0Zes2QK3yiS3OpsjgxwqzpRl7xxAeePs3YBdbgVdmGm8+KPE1hRRWy3sp/RPguOeRR1v0TcfWsdYhtvzJ3kTm6Svq1MGbyH/DxHMChzpAJjuAqVsvfwDuW4VddKRi5SjENab1+NFxvcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 BN8PR03MB5122.namprd03.prod.outlook.com (2603:10b6:408:da::24) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Sat, 26 Dec 2026 06:10:53 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Sat, 26 Dec 2026
 06:10:53 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: david.marchand@redhat.com
Cc: chenbox@nvidia.com, nipun.gupta@amd.com, stephen@networkplumber.org,
 dev@dpdk.org, Cheryl Bansal <cheryl.bansal@altera.com>
Subject: Re: [PATCH v4] bus/pci: let drivers select the BARs to map
Date: Sat, 26 Dec 2026 11:40:43 +0530
Message-Id: <20261226061043.3414558-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211110723.1563137-1-cheryl.bansal@altera.com>
References: <20261211110723.1563137-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:194::13) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|BN8PR03MB5122:EE_
X-MS-Office365-Filtering-Correlation-Id: e0c3dec9-ffb1-44cb-77d6-08df6316fef0
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|261223233116899003|1800799024|376014|10067099003|261026121527099003|261022075727099003|261009223027099003|11063799006|56012099006|55112099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: utXD+UpgtIZGwGoesOww3NZUSW1ZIdqkZQCUfrKaugeEEH9X6ihSdR3BTUJp/2/LtZaEuvRH1YZEE+idvmiaws47cqvU72V1S59xo6iOqP4h+OHeQh7WVaruijvWQy2dnbN8M5EOO3bphhIR5EvzPVKqjIWTViKtz6uBoNGYk4n9Fj70eulGBI6Ygsz3Ui/eMbIalwZr8Peo5buu70o0m7SfCiYj/bOn3AOGmVCuffLdsLeB8oo67k8mOJarylQMC6nlRLnr3oP8m8HX4Zr05iXyB3TjjJkduguegz+nPYPaGqbOt+ga4X4HiSesGWvZumGI4AOPyIuHqZcy/NQfDVqClKgWKqTAu282d3L+3lDqdCmAPjCgPfnCuLCIL6P2J6JzFob5SToFy0lPyn2UjijkALadCHZqklmoa/MdY0tQOk1zxaJkZQRmnvSWk853zq0YRRPsaIgNpGMRwGIrNTAMnxmUdv8kM9Dqgma6zFqhX8gp/0UapZ/WDpIT1q+h4eky1tsZQZdNbCeWisqdir4XHOuG4q2KV6JhrESsGjhkHPUl7AJ+xSpUGDO7FsDMg3bdVU01X4119alhVTUZHgqlvxx5JIjan0yrZ7wb8X8fdOxr/XnHbC5pDV9G1Toa
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(261223233116899003)(1800799024)(376014)(10067099003)(261026121527099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006)(55112099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XlqIGXkJZEhNhuDWd5xoMOCuD2ILDHry2Ii+viRoIhJfdKiBogVRYtkOTo3A?=
 =?us-ascii?Q?fVsqcdzBvN+7kHQP7DLHy8yGlluDldlGcVePk1HTrK4tMp5hMQPWBvgbnCtk?=
 =?us-ascii?Q?D/bmdNqS4RjJhQKf6xF6SASJcrsiuyJZhz5WjcCiOly994h9DZQFb0CUsH/d?=
 =?us-ascii?Q?Hw3BiaF6q8ThMsH6wCAIf+q4wPF/3OXrhxXTSDkSzXfIQZiZnZJluvo5xfqX?=
 =?us-ascii?Q?ZuMJ4bIRuDGO7MqyE0w2BgMek7i2ctsqPl5y6kTcdKZXFgAA8y/oCKbFNtwq?=
 =?us-ascii?Q?G0HNVSffY8RzpXJ5RNFEpJ3CUf2deIvMShiMtR5BtfGSm+riChUN/IGzYIol?=
 =?us-ascii?Q?v3/t65WVK/2f76lSb5dRVlqSrkM1vBPlrgAwuSRiCj9/ofzZp2PrbSmA5kUO?=
 =?us-ascii?Q?VX/X86Ud4WmsxX4D2UV/zNBTH80GsVeoHWkRWJLsT1c5WFMqOFy+rQyWQqsa?=
 =?us-ascii?Q?9r569JjMQXDvOh178YdQUbliIJi8vt5cRbIQa0bb9DOUva3rA/WqBb1GYwlv?=
 =?us-ascii?Q?bOaa/6fjCkTAT9kluliGvAYTABqspHEAjIGqKj50StwWuC5mO4or91D5nyr0?=
 =?us-ascii?Q?8/WWftf9HFQ8C5ikMbpYKOIdlDp8fCXqJbK8Usl1rXCPexdRix2XX5HriQ9F?=
 =?us-ascii?Q?zPifHdvURF0zw/crOdPE1279s3dTkC8J9Q9FjUrkiQPxGK6q8ozmdr0nqrlS?=
 =?us-ascii?Q?uHlSbmf1n26apCUNFxnSRD9x1xuPsC/eHKc9K6HGDTDvMaHB/vfXcudqx6CW?=
 =?us-ascii?Q?69+POs/CRw/6Ce4tCB43fVw8+W2w7fhBSbE6VV6dGH7BeuWohsSJoVFX3yH+?=
 =?us-ascii?Q?8REnQ/B4OggYuWq5ubx5jLhAPA/FlrEWd96M6J0w2m2k/73YePzzFfn4u5ga?=
 =?us-ascii?Q?jbTfusWah30Px8+1zVjssAhkB7EfrRZyOojLnHCAUb5ae6paIh2QHMQpCoN3?=
 =?us-ascii?Q?71pgiv/HsaeRTj9TnSXpu75NqJPqQwqoAkZ7TOJgrLj009Kh+Ht9bX/osX1d?=
 =?us-ascii?Q?HMDoU0blKU2e5HBA1kdZpFuHv0SjL3UgfjPt5Z83B1e5uB24Ub9EEQLc/bWn?=
 =?us-ascii?Q?ZmEB15pNg5QKSMujc+mx5ERDdHRvPZYVIEDu2qVom1lJKIPUT5e/wrp5eSv9?=
 =?us-ascii?Q?uCK7OpIGPlp4AGYJezbVWvG8NiOzmQUp3o+o87TJgHdTq/0J3hFFt3bgkpmX?=
 =?us-ascii?Q?AzjrkoHB/HndvXjCnDmwcKQWvjEz619Q+gZrNog6DCoUG8IJDxyoYYTqa9nz?=
 =?us-ascii?Q?eS6HpYcDuU3OA2oypOmzB9uIFnrRTtEuiAMfNhnkhqn9AMMxfG9FzwiKLMYG?=
 =?us-ascii?Q?kQz7A43sv9BsKkee/Ntx2ZPI3ZTdLgoUYf51owyc6iW1mVdLdyScqVj+1bAJ?=
 =?us-ascii?Q?8aiLlTiWruvscMu7rCb3XaUdATVik2REbGESJDSmE2jKYewKXcfsGsv1Qut1?=
 =?us-ascii?Q?zQsjQBXKSq/f0l6vSRxasz7ypJeC+nXTazjLiSC3VnTR//zLPHjgpr1hGblu?=
 =?us-ascii?Q?2RcrezrrG3xzHUnJwCnebAB6MiOTSs0wvuZK7MXmvJ4ZHslHDFahT5s9TXnS?=
 =?us-ascii?Q?e9/od9Ik8rixElR8cfP0WK2pp4gj2UdaywJGia2ug7WiL1QtHk9Tf5cvWRTJ?=
 =?us-ascii?Q?S7xIFpumuesVQa8eQyzx6YwUBsDNEeBKSsBYREYv0jSjGaBuwwG1CbHzpket?=
 =?us-ascii?Q?HszIzro5sbN3to9yGD6eDBnl9I3LkGin+RFBVwlfrhl2QHxa03+gJ9iFHsB2?=
 =?us-ascii?Q?4i81R5og1g=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0c3dec9-ffb1-44cb-77d6-08df6316fef0
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 06:10:53.4657 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nEM7aZ75RpBbPY62H+JDCPvwUFaoDamhDnzuKvgZ79LOBQ1Ex7Tq/TSb1tadAWuEuegNSC7kIiSaQOklulR1DC/OISdObzyI3Bpo88Qssbk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR03MB5122
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

Could you review v4 when you have time?
https://dpdk.org/patch/174094

It follows your comments on v3:

- A driver provides an optional get_bar_mask() callback in
  struct rte_pci_driver. The bus calls it once, in the primary process.
- Drivers keep RTE_PCI_DRV_NEED_MAPPING, so the bus also unmaps.
- The mask is passed to the ops map hook and not stored in the device.
- PCI_BAR_MASK_ALL replaces the zero mask and pci_get_bar_mask() is
  gone.
- UIO remap only checks the BAR address.

I added one thing you did not ask for: a uses_bar_mask flag in your
struct pci_driver_ops. With it, get_bar_mask() is not called on
Windows, where netuio maps the BARs during the scan. Please tell me if
you prefer another way.

v4 depends on your patch "bus/pci: factor kernel-driver dispatch into
ops table": https://dpdk.org/patch/173824
CI could not apply v4 for this reason, so it has no CI build results.
On top of your patch, it builds with gcc on Linux and passes
checkpatches. I have also tested it on hardware on Linux. I have not
built it on Windows or FreeBSD.

Do you plan to merge your patch for 27.03?

Thanks,
Cheryl
