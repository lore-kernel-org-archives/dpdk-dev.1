Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C86606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ml+JfLIt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8E0AA4027B;
	Mon, 30 Nov 2026 18:43:33 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 0B9E14026E;
 Mon, 30 Nov 2026 18:43:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796060611; x=1827596611;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=gshi1DKD97EgcogFc+ELteqiLeS6o5qSNIZcjeZXFW4=;
 b=ml+JfLItTXCJyApny2Al9wiPwkGJTZnGBDjE+qwGOtr1tWCR4+w2DCHr
 e4MdcKQ/n5IuUOMNcf7xSbXT8KDHxoyMuMX5b84YoXlRapgXkCtQVU9++
 8/Y+JVgTuiq8a37emcFxpd7iQvE+JsIl9+tghPyIgHHafFNW90/5xzZTA
 qyKhfYctD7OpKdfh2IMcf60K30WFUj029+doKO7W8WNl/kN1FN08twqO3
 gvwKZD3ajMmUiwcXRuzLXucBmDmso/0m6Bwaf/IWiB6tpBZb+bNmAqnA0
 OGDdAS6U5t5oV6p8SAP2A+uYyOJXdvEm6BSgfABfE5evLh2abZJ6scHF0 Q==;
X-CSE-ConnectionGUID: Y8ZeBlt/SzeAgAmgTnQRXA==
X-CSE-MsgGUID: cpxinuUmRcO3PjwcTJv2iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4951368"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4951368"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:43:12 -0800
X-CSE-ConnectionGUID: 1jLlIEOlSAyoK/0/IsB+Pg==
X-CSE-MsgGUID: amK2jUNNSiO3u43Ft3J1Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13498028"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:43:13 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:43:11 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:43:11 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.2) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:43:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r06heznJiHhT3ypm9Jul6spkAC3Vd8xHuxMLusCMZoCBpTqX4iCEPqWtLIwMp27HMUshp2xLFOuDspnDQcpfAVZ+MAwvYLr0+hMc/PbX82QxNfVpJsqeMA2vO/igEbNJ0r2TuSJkV12584sJncf8wqxUpRMXK2Rhjka26rtbDSBHYwe4LNtSjSOnm6kMIGEndzr0abEyHWRL6t36yldmtL387t8iw0yiSxtbHHlUmr4Zc/rgBtLADAwAVdfTlaccqyCNwq8ICZNUeIIziLYRQYhYPn8AngCsuKWB+kDydgR9mI2kyRXG0+7E2uWgOU/r+Eywb4ixNcDvEShgLUwd6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gshi1DKD97EgcogFc+ELteqiLeS6o5qSNIZcjeZXFW4=;
 b=BWGdHRuyxtz1pWCAD9hb03kqAQ2KeVzm5jWPCT+n/UFC8gVjpVAuPsUkWZiexzAgwbLcG1RKQ3onWN60uLcw4a8brbyrke6+8wZP9lptgD5w8VWMqFeka2YtpxMczQwomDdslybiUW+QWRYt6FG8n4Lc4ysTyNfQ7Veshg0Oj6z6sLLP7USEoLq562sHuScAF8TqGOWUsZU1jUXqxf2kdJVCGO6UbT3I2o/L2uKiZ6mIx5q58d1MnzfUJEVi3dBCkMe1xTm3avmjpKeCPkO00ivEU13bgQDgu6FsY/H8yOB73ICANzp0ikQ94G3Y6PXt6lICyUIFovc9KkcN2ltuhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by SABPR11MB9939.namprd11.prod.outlook.com (2603:10b6:806:4ee::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:43:10 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:43:10 +0000
Date: Mon, 30 Nov 2026 17:43:03 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH 7/8] net/ixgbe: fix eventfd leak on start failure
Message-ID: <aw21p8e2OKnGTKNV@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1795959867.git.anurag.mandal@intel.com>
 <e56d82011d0c78f5f81eab712859e4834dbff899.1795959867.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e56d82011d0c78f5f81eab712859e4834dbff899.1795959867.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DUZPR01CA0270.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::22) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|SABPR11MB9939:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c216268-60bf-4f24-cfc5-08df4f09662d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|261009223027099003|22082099003|261102123227099003|10067099003|56012099006|4143699003|261026121527099003|11063799006|261021121427099003|261022105027099003|261022113327099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Op8nIQQo6FHrJ56Ec383De3nCn17Lhl/R/DBTNvjEDVPJDhiz5Im9zBBhPwhw8tGWULhyiMCRi2hrGBJ17xLj64TKfO43ocWcyzLQfMn5eWJKIJyjWOVwruMQN1J5BSLTxJF+oUyq5IJOcm/1glJWDfTKvkDFy2E226hummHhzPdW+96ggofYnCzpLRW0t0XI+gGoSXagJkXaMQCZ90AxB3ZwUJzWNZCmDmr++jge4Ug25xvQ1L0fEqdqutqOkgNqWUKswmFNR+u2lH2OkpLLkU9rNwrxqbg/B1qRWba90WQdZV0hR/pfJZ+DI1tDeFnik1LBIp460fE3UJPpJI5YFnesaYGW6NIjrbqxGGcL4XLWCrQVCaXElQQO6Ly1XnzQI/XoqF9dRclWa3DUMKNrFp/sSOWwAiIQldfj19aZWvZCU/hvrJizZ10hCO7UtLb7Q7wzLPS7Vx6pkrXA0tBuUNkwoQSm2tNych1uqDXsCjexJYnu30Ph44Hr3J7fMyaGexaze4WQ2npCWVZwXaLz4UsMWyImZKQTQ2udVKhGBc/Xe5sQ4Gz+hKM8KnZrseb6t8kpMhBamXpS0eovO7iJQMaHHfHAWp/xKwVgpWP34z76REjhdE/Ts3W4g6MQWehVPKW1ar3IOOwMxDGORzKVC3DxJxwJZtLWoBy1H8HKl4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(261009223027099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(4143699003)(261026121527099003)(11063799006)(261021121427099003)(261022105027099003)(261022113327099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kiM9X0Wgfaw4OwfuI+XOGdLye5bUSUZJhARNDXaWJ0N1ae6tajuTMlircMe9?=
 =?us-ascii?Q?vdqs5jQsygzkkbdTPVSWrB4Q5IzicjcXKCmvPDQGMXAxCS4JFX5vC2ewpxuQ?=
 =?us-ascii?Q?FuEzTLUwTEos2MjV1CxfAjADWGk874Y9ErQI9rjG0aL9UVbab1G6RCgNW6Tu?=
 =?us-ascii?Q?Iet6SWnoPkQIQaZkewUdk+g2xDIanfNbXjZOhCMDOrdGZBOvNW/pjofnmg3W?=
 =?us-ascii?Q?H9gTpy/XGlsU3MGE953x8KNVpvp/9JriQx/SDvpNWPu5YjVVxPZwlksl/nzk?=
 =?us-ascii?Q?wpxjPxxgmmnX7jD2c/Gc7O5Y9e6zUEcZD4vO/Oz2bROHX3qAtzmoxZ1hVj12?=
 =?us-ascii?Q?T8qvZjlcdxG2KFDa6n7gJbAuyaZAYFyOgzpbYtLhuAinK6naNU6cDoCaiov0?=
 =?us-ascii?Q?ncXCMB0W6EfYimph19OjxSTbocRb/IxxrzFtc/ma8Y1Fw4hY+5Rl5Unv6CKf?=
 =?us-ascii?Q?ck0nNFlWguMuvZrKrLz09SBmmYYK3Oc8eGIc//SBCItaSBnIuOGxYO5nZh1R?=
 =?us-ascii?Q?o3RcGHsQDz9ZcZgw7z+SF4iLjUOgiyRy2xpLxEcN8wKkZ9SohRrDUjv6b8xV?=
 =?us-ascii?Q?wY+YbGg7zwK0yHzoTa1UrpVYpie4ufoAtIU8BNG3Dejqa+6AzCWNfNrFr2cb?=
 =?us-ascii?Q?OfM2QnHv3HBcmxPVJyNnZHHx/Iz/0vrhsfYFmkfD/Nib83sf2OqOVx4Mp/hy?=
 =?us-ascii?Q?DV88xboFi6tDoQRd2+PLUaPHh6gJnVG9RJvioVNSRBlRugDlt8hKZhfHGH+g?=
 =?us-ascii?Q?LBzLKn9i3pyU25lfqUv/qttXzzwNcEBi//f4SJKNnP9M8POZj6qWbAre3nUN?=
 =?us-ascii?Q?C0zfad5zNMG9xqgpidlN0S3JSHf+ndPC8f76QeOEXR0i8Zohm7Zxl7LXqiJH?=
 =?us-ascii?Q?KzODLNrc3Xa7DlAyagiYujZgAPB4FRJcHcpiSPEXP4cFDSC1ghGPRRqns78N?=
 =?us-ascii?Q?NwGmB8m9lS/FbHEfrucTw3lO9W85/gfUtpgzJXWDlvVaVfaatJ2ecY+cKwcK?=
 =?us-ascii?Q?1yCh79KhfqMNwlJ/ZDEBxeWtUdAefQBbYeyS+m4UY1aJaEhmFyqHQJMOgcnM?=
 =?us-ascii?Q?GEDbCPSCowSW4K13VVPYQVdTZFFhUIXfuXsKfwYavIUjKzIVgmgtidzrVpum?=
 =?us-ascii?Q?ZCU6a2xd0ecrXFsATAFRKOxEnNj9dQaLSwgLiAYPgIIi7LsT473b1N0tJ98C?=
 =?us-ascii?Q?5KDKEi393J3OfhdErJEj9fP516R8i/B+HzFZhwW4o7X7O4fcMg9RDic8QBKo?=
 =?us-ascii?Q?E/xUKO/ZhGwcmcQKZFv406/sM80k19y2Q0OW9RkldENpXkjUjx8KnLXKph9h?=
 =?us-ascii?Q?3ALS+lz4lBDUNvhZ0SosgIfT4RczlxBTqKQ2ByPJskrCurbknMbs0+c+HLi7?=
 =?us-ascii?Q?ttGM/RwVDxWQAtqT2gGbk0brDtDKQV581mmHG239Aii1jDslT5S1DQdafdx6?=
 =?us-ascii?Q?toKf+REr5QKcG9NqCGTjKmbXeMWlAGCx86WxWHa3azUnaBpTGWiVAy2wZri0?=
 =?us-ascii?Q?Dmcfubsz63ldYn8Po8gH/IxGJw+B4Zi7zvq2j9b3zZtpTd/rVBu3kDEa7km4?=
 =?us-ascii?Q?vpTcE+3zM8n9XLnixEGbdDyh7vU/TeU4M0tR1V1e1ezPQb3V5sGr9AbHH0kI?=
 =?us-ascii?Q?6GTttDsQ6Jp/hE6+NjS6yqQIzOOki4HwF3pWt1YsZAlZJiI+OF0RokXp9uUL?=
 =?us-ascii?Q?zQAJIcIfzjddW9LFbbTjByp3sOSstbMl9zzV9xuFdILK/xeQQ9IuGuvnVi2d?=
 =?us-ascii?Q?87DGt1zQOXXk+sL4UgVPvtXxn9mJy/w=3D?=
X-Exchange-RoutingPolicyChecked: etytv8vojQB3/5p968s+utYZcruOZ/NbR/0LxnoLcmRGkmDI0pJhl7vzuEbB9oNqDks/g2XAYkFnjB/CwVqsLwWmAcrmBVKDMewFAcwu6Wg+e8z+K/JuslJyrtmNph8RPUWdcRbZLBj2jRB+0xgqOT5P4R37v8VrNyjo86PlPJeolqX6QuuM0+g+niEvOdnHUMS/E5wO1+9A4CVIizx1sU2X8zZzRtpJtt2ZSN3vLz7g6uhWrSCQzwrwy44FZ9hwUryknhfBTVCGfPXAnaxrbKE4gryD/9F/A1jUe9FtuYLNTs9NKjm9iqysfBMGZFKfSM/Vzy/uuM/hfl3Kuk60bw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c216268-60bf-4f24-cfc5-08df4f09662d
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:43:10.0398 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F2XKu07x9wZXI48m+TsB2jKH/C8fMo45NyXl01X2o8tGE4HVI5V7A8vs+Vx0nU7rBC37qa9cQQ1ZOUr5RYkxnOynEJ9AwFInbI8c3sOTMQc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR11MB9939
X-OriginatorOrg: intel.com
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 01:53:12PM +0000, Anurag Mandal wrote:
> When Rx queue interrupts are enabled, the PF
> and VF start functions create eventfds with
> rte_intr_efd_enable().
> If start fails afterwards, the eventfds are not
> released: the ethdev layer does not call dev_stop
> after a failed start, and the next start creates
> new eventfds over the old ones.
> For the VF, close does not release them either,
> because ixgbevf_dev_stop() returns early once
> the adapter is stopped.
> 
> Disable the eventfds on the start error paths,
> and free the PF interrupt vector list there as
> well, as dev_stop does.
> 
> Fixes: 0eb609239efd ("ixgbe: enable Rx queue interrupts for PF and VF")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
