Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED3960A6F6D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VqnOsNms
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CB3EC4028D;
	Tue,  8 Dec 2026 17:02:14 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 3CD644028B;
 Tue,  8 Dec 2026 17:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796745733; x=1828281733;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=XJYpCpBXJO+EnLd/5UeQAwidKnwZgT7hquyRk6TA8uM=;
 b=VqnOsNms6P1qvcBKSpnGvBBZVtHjFAf68uzg/adeBFxUHl4DVbBr+y7Q
 2PoYIQki9tnIxSnayrzMlk0n95TnGrAJsSIAc8pFPHhg5sZSFkNqQOCJg
 3RMD2wa9uDB29+vMAqRMlbhuaA3XmnksDpYPJ+qLqNLHv5QuhlAKiudba
 r6oPuLp9LHVW+V3tJlIqZeeETtS1GBUovuFrMvvxdUxIWnUIF+nII0u83
 dCxcG0pYyj1EH4S4tfhWh+n5PKdofLWBdJJ8Z0z2elU/1o9OcPUMdUFx2
 Mm68BUE8hR/+1+k64Ve99DGvMiWsUFeSvhfDquh1bbAoQWfTmX2Mop5zV w==;
X-CSE-ConnectionGUID: DgT+INBiSre4B347lLcEcg==
X-CSE-MsgGUID: Bv/GWME4RNuO44MYXfsCrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5582241"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5582241"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:02:02 -0800
X-CSE-ConnectionGUID: Ys8Q6WEsQ8OAxdrmYDFRzw==
X-CSE-MsgGUID: ApPmGC69QXqdoG20tXJe4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15132072"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:01:51 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:01:50 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:01:50 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:01:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tsMG12HX+xTH+axPG6DneKZ7FYb2hlwo6HLqMIr091j88FhLBSwpweSGuYrSoTic1pM42o1H59R3iw3G2ga/B14uWTmtfkUP9hF/c4890asS1SWJSOsGKh4M7g/4OLz2x4ScCS+m/atL9lyDkseYr6bg9dWsXIKNgZIUEmBGF3HCvaMwigNPy2VVOMxKMUPiN3C7n9/m+kdSEovbW0ISYQzXcy3ShHvulue2zkBiCvJUxlk8bg8mgZwCeheCr7jRVmwgwK59a0RTsHTsO9vgquNT/ODxkOyRAmt7bH4VYPVW76tCmnJimkuWHAbzPzgOecBLgxrMfmSQCJp4QxkiFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XJYpCpBXJO+EnLd/5UeQAwidKnwZgT7hquyRk6TA8uM=;
 b=NxL6uzofcb4cXQHl7mJpXOlLO6uTT+//nKxDwYJ9aFOl4GB6Q0S7SiiySMFIA7Yw61YbYY+f+QLpTklmrYL98n6eqaF+4tqIKIDhojAlUzyWfWQwUr92QaQ5k1tb7qBvsTKpfzrQzr60r8Cqm/2mvySG8PDvtxd3t//750MCp8Q0iz65add1fNQNqy/hSpYtHdUMNwf5PuAhZiv1g4TPGMcMM5HNkUHT+LQdfc1TAsNnoeq/dFC8G9IJor6Cw6KJH7tp5R0OzxvAvbBWhI5rXk1CPp8u/++LtVqrKQ7tpiK+ppNZ6mzDb9hpooQ4OSXnnjK1+X9FSNEoWrCOWI4SmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DM4PR11MB6213.namprd11.prod.outlook.com (2603:10b6:8:ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:01:40 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:01:40 +0000
Date: Tue, 8 Dec 2026 16:01:35 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Anurag Mandal <anurag.mandal@intel.com>
CC: <dev@dpdk.org>, <vladimir.medvedkin@intel.com>,
 <anatoly.burakov@intel.com>, <stable@dpdk.org>
Subject: Re: [PATCH v2 8/9] net/ixgbe: fix VF use after free in interrupt
 handler
Message-ID: <axgp3xtV0g91Znfd@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1796122038.git.anurag.mandal@intel.com>
 <29aeb943f4cadde69d0a090170b623bfe0acc48a.1796122038.git.anurag.mandal@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <29aeb943f4cadde69d0a090170b623bfe0acc48a.1796122038.git.anurag.mandal@intel.com>
X-ClientProxiedBy: DU2PR04CA0158.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::13) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DM4PR11MB6213:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a8b1642-6751-40e2-af5b-08df55448bb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021123027099003|261022113327099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: QXbJ9SPO5icSedaYjWJydVUUy4AIlp7tDkR0+YMwjylW83Qp5+gB6bcM9z6vwMOWbHlpZ2cKTtzHFfK8IalJc6l0HIdrWn31rUcA14fnrdAKt8LgRBS8IIbtuAFFZ4FdEj0EhKdQ4qmXJ730Kf7PZrAkMXkyzuxYAASwqpdren7ImbMGTrXyAMQ+Pxpo9qWK/J7ugiwwyRKn8MbXaCFZhHksn9ykv+CM0wgQG43DzGTTK1t//J28mrPFWyrE9ISXA9LmGX4PEpB57sYzjV3mL3ipgfiCLxW2h9YPqyB/iHxqp4Dms1M4QceIq2ijWeWUrT8RZTA5o+fY2xprFJzoJxNB4nhcvke+VAjxMx7IpUPJQULuvbrZf7CmZZGkiojZA4f9RJSugYI9OeitOFKYQfaddzj+/vtAD3/+OQ8Y2u8pYI+34Wl4ptlIyZbAInipgjY9RmhjgdiXJ/9Y6bNCsOr1+blTlbXxog4MM7XFRfHee46PG2g4PC5sdR5RTl4xyn9L1ca7n5s37mghjP6roqznwXRW1w0sSxbKZwHDjDAGUhR2amTI25iu9IpH1fBOkJR5sclVhwkeaB5Y9QWjUEbfyBpVwUde1E8DQL2mUANLFXuRxrhWsR3DkV0oJwtUXgtHU0aN3KiS6v+5Fyx1mPSwA/kgsLO4vFhY3IEqAaQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bs0Y8h8rHWmL9zZReud9gun6F5eQIgHlkjgZ3uSf79UnQ68TxQfp4RpM645h?=
 =?us-ascii?Q?zsum5x30WXYX5XMAvh+vG5ywxIsqvjs8SWYRyoBT6zEh6SkpqZggIlltPinJ?=
 =?us-ascii?Q?qcezyYa+UR3SYx3v32kv5jjBFJwndXwoWYfs73o+ordvbo6X7U+ai5YDDE+Z?=
 =?us-ascii?Q?PBbgdUMq24t7BprxCLm/e01JJeWMEMUOfSu1SPCq53ZCfa2SyGWvaWgRlGof?=
 =?us-ascii?Q?jjc0HUM5clRO0KQShozpSywtmYzeUQobbsCUWmxgxbIeoHfnQa3oaCkCWovi?=
 =?us-ascii?Q?r6H/W0oC1iKi5upvm+wPPPcCmYv/QQ18FO+arH165tpSZFzhp8j6D+sFhA9n?=
 =?us-ascii?Q?Mg6mg2WQORBQMf0/HbMbUMNeEr2xRehayFMMqGEV77nSabCfZVRtAIy3zWsE?=
 =?us-ascii?Q?rj7LviVbcGsAfNWYzJY8MzUBZre/SC9kv7bQemQI2mE3OpJeNyfQ+p8LO2Y6?=
 =?us-ascii?Q?w75PDv3kjV1tPUcboZEe4Mwjt6VzYEL0ybqjVbE5xKQowtmlpyNWPMa4UYql?=
 =?us-ascii?Q?+hfve/HkW71Y9n4/jz87G0kKB2J9+P8Fcmv0XF8hSvY5B6HaqeDKfWHc0s5J?=
 =?us-ascii?Q?0Hd7linuc4OLM9rKzzR4m2uzDj9mEEViivAcX+YD14PJl83OeU22v5RgSD6R?=
 =?us-ascii?Q?Ry6JlLTKgAZosJFL7c0haYoQRpJ1tBokJcXZzqeF4G+t28pdfchiS3sZ8+l+?=
 =?us-ascii?Q?hkYwLKnETqg0SEDp+EEKOseSgAr4MLJculwAGTBDslqdXpR8gjDZcNt5mXDU?=
 =?us-ascii?Q?Ng0qqdN68tUrdD59jxaiy35dkp/2g/F3u3IVPBajU+0UQinKWXei5WnbAmAA?=
 =?us-ascii?Q?7E42JVTJErQ1mqiKiytwXSlvLsGqKlvaBlDCF1W7G+E9pC1ZWN+RbUXkC/YO?=
 =?us-ascii?Q?b+kt1aDXFDx6Bnuz+MUssmY0bV/KV5MHUqKti9uwjoiy2ScyWZIcHD53k2+v?=
 =?us-ascii?Q?FI/QO8tGkoFYqkLKVv0XPluoilm/MBwKbY+rA0ngh4gui+EmD/tHo6FL3iFw?=
 =?us-ascii?Q?pChpGiPLKeR+6U4KIWW1NtEaTynWKUl6Sr3k4PYTl3jDEjAHMV6vErJ0FU58?=
 =?us-ascii?Q?dtEvHr++6uzv0dAwcTBXL2Xo9DYnZU5GEgMMcwrtC3c0v2dgQOQMriOu1alP?=
 =?us-ascii?Q?CAfvTPEYtEcM0cg8/y7pU6OJbTfQyAYXl2MEvRqq16kS8jSdGY2V0703t/6Q?=
 =?us-ascii?Q?9M/rBrNmiIq8WI4bWSoiwXmIn/eQi/ANLtXlspO1yx7UwGiTM1FwLDhkCMeY?=
 =?us-ascii?Q?IsmfxC/fSrAQnLShV+pXtAOnQTwZL/dGj4fwrGV6G8IEF/xm+mFbwpwiY6ok?=
 =?us-ascii?Q?cKcegu+nLMuuGADmQAjfkcBM/iHcL6q77rEpFtsKtY0CGmIOflNutXcSKb60?=
 =?us-ascii?Q?gLCCGHILFNRHBdny3if0sKQXyc8XcteOjUQQr1DJM+KzKDncTgPb90NtLbaU?=
 =?us-ascii?Q?du82PsphlKLgy8K2DMtZs/RE+ZdqokPRgcskW0OtbD74hRskYhTqyBUe51S3?=
 =?us-ascii?Q?w0iJMFzzEVKprRFy4E6/EAwlllBCpj1Jct8a3SWYmG7AExzdnFB5FdyGcSAk?=
 =?us-ascii?Q?i6dVVcJNVHrcO7nfUY4z/3S5BvVzxmdIHWm/hXon5MvjP505vj/CwDYdHHCl?=
 =?us-ascii?Q?tnIHleBBF9KT7xmLga/95s7VDZthwGthN+TPDEXJsFPzNwNDH4EWfhS7cK45?=
 =?us-ascii?Q?h92FpStnPexYozHEoz2wmIG3PJnjRj+U0hoLc1we9M25obciKo2eQeN9xkpm?=
 =?us-ascii?Q?nKUJF8ArvGqLYoguSKTkGgL7eqyIBzU=3D?=
X-Exchange-RoutingPolicyChecked: CJdS935oDhD45+g1Kp7ei3iW8udIms+0pGfw8JBlufMPIhimVyJhlfz2cTmoSsMHqGuYK1mRwAgZFdwWJqp89CvME3Xtzk7D5V8OjOnBjzw7l2i6ui1UL2r78OcmmfZ6LOMk6nBjOI4RFsTOkgkYLcSOMiHKOPqeiv4faL1socPD1dPL4e03Nni4f+/S300m4hnJY94UfUdgPmYDpue8OgT36kggddT3M7wKwmbiSg1r8SJ0aUqeF8lTPvS3PdgfJCEhO6QZsBx32uUq9bBjbY+AUzg9VrwUGhXvu2YFIh02aZNJ+OlkQ44tELDARgWdg3IdYIbhaOCZY0tyEBS6FA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a8b1642-6751-40e2-af5b-08df55448bb1
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:01:40.2232 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1oyW+PDRXgPrazud8ynMimonD7JSTC9JwaSJ2veEp/km/6qWfn2toQwXD07ksUI02/YdzteYOjOd/cBZF/niYyVFHTpSJERhCVPRexoDMEU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6213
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:55:19AM +0000, Anurag Mandal wrote:
> The VF interrupt handler reports a PF reset with
> RTE_ETH_EVENT_INTR_RESET and then keeps using the
> device: it clears the mailbox flag in the private
> data and re-enables the interrupts.
> An application may close or detach the port from
> the event callback, which releases the port and
> frees its private data, so the handler then
> accesses freed memory.
> 
> Report the event only once the handler is done
> with the device.
> As a result, interrupts are re-enabled before
> the callback runs instead of after it.
> 
> Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---
>  drivers/net/intel/ixgbe/ixgbe_ethdev.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/intel/ixgbe/ixgbe_ethdev.c b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
> index 4181bbcd17..003fe32891 100644
> --- a/drivers/net/intel/ixgbe/ixgbe_ethdev.c
> +++ b/drivers/net/intel/ixgbe/ixgbe_ethdev.c
> @@ -7714,7 +7714,8 @@ ixgbevf_dev_allmulticast_disable(struct rte_eth_dev *dev)
>  	return ret;
>  }
>  
> -static void ixgbevf_mbx_process(struct rte_eth_dev *dev)
> +/* return true if the PF requested a VF reset */
> +static bool ixgbevf_mbx_process(struct rte_eth_dev *dev)
>  {
>  	struct ixgbe_hw *hw = IXGBE_DEV_PRIVATE_TO_HW(dev->data->dev_private);
>  	u32 in_msg = 0;
> @@ -7726,10 +7727,11 @@ static void ixgbevf_mbx_process(struct rte_eth_dev *dev)
>  	if (in_msg == IXGBE_PF_CONTROL_MSG) {
>  		/* dummy mbx read to ack pf */
>  		if (ixgbe_read_mbx(hw, &in_msg, 1, 0))
> -			return;
> -		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET,
> -					     NULL);
> +			return false;
> +		return true;
>  	}
> +
> +	return false;
>  }
>  
>  static int
> @@ -7753,20 +7755,21 @@ ixgbevf_dev_interrupt_get_status(struct rte_eth_dev *dev)
>  	return 0;
>  }
>  
> -static int
> +static bool
>  ixgbevf_dev_interrupt_action(struct rte_eth_dev *dev)
>  {
>  	struct ixgbe_interrupt *intr =
>  		IXGBE_DEV_PRIVATE_TO_INTR(dev->data->dev_private);
> +	bool pf_reset = false;
>  
>  	if (intr->flags & IXGBE_FLAG_MAILBOX) {
> -		ixgbevf_mbx_process(dev);
> +		pf_reset = ixgbevf_mbx_process(dev);
>  		intr->flags &= ~IXGBE_FLAG_MAILBOX;
>  	}
>  
>  	ixgbevf_intr_enable(dev);
>  
> -	return 0;
> +	return pf_reset;
>  }
>  
>  static void
> @@ -7775,7 +7778,10 @@ ixgbevf_dev_interrupt_handler(void *param)
>  	struct rte_eth_dev *dev = (struct rte_eth_dev *)param;
>  
>  	ixgbevf_dev_interrupt_get_status(dev);
> -	ixgbevf_dev_interrupt_action(dev);
> +	/* the callback may close and free the port, so it must come last */
> +	if (ixgbevf_dev_interrupt_action(dev))
> +		rte_eth_dev_callback_process(dev, RTE_ETH_EVENT_INTR_RESET,
> +					     NULL);
>  }
>  
>  /**
> -- 

AI Feedback on this patch:

(net/ixgbe: fix VF use after free in interrupt handler): close from the
first of two reset listeners still breaks dispatch. The patch fixes the
original ixgbe access: mailbox cleanup and interrupt re-enable now precede
the ixgbe_ethdev.c:7791. But ethdev_driver.c:221 evaluates rc =
dev_cb.cb_fn(dev->data->port_id, dev_cb.event, for each matching listener.
If the first closes the stopped VF, ethdev_driver.c:298 executes
eth_dev->data = NULL;. The second listener therefore hits a NULL
dereference before its callback starts. This is a pre-existing ethdev
defect that leaves the advertised close case incomplete. Make dispatch stop
when the original port is released, or defer release until notification
finishes. Cover two listeners, not just one.
