Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75F1606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fzBovlIK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3555F40EE4;
	Tue,  8 Dec 2026 10:32:31 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by mails.dpdk.org (Postfix) with ESMTPS id C9DE040431;
 Tue,  8 Dec 2026 10:32:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796722350; x=1828258350;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=V5vx4mLdBrjhjXlhor5gfmdzWKYTOBcuqumkonaNtoU=;
 b=fzBovlIKgNQveiCY+2kDsGlXubcWJi8deGKE5BXKTuAcmSpn+prRR8Zf
 kHOmghl/3uyaL4C3xJm5TMxIg1FJAZz54Z7DhWSSm3+IJ1Btv1XB/K6fj
 7RMiPgXUzUyo7TOIQfgfV3RUhQWpTdcH5EXwK3tFaNkUbsdETtq57F+3c
 rYv1mUXT5yZOtbXAcrFyPlSWR4pRbKHGv/pJyiFu1Ar/lJwmZr8IJlj8r
 dj3j2mFhCMRtyTTd/I5afxxaZ9nbbo0S3AJ1zUe2wiHaw/lBJI4plE3yR
 mkPrPIcPvqJkWr9DDHbR9BFada/tdsdYe/bdHg0FM51gwiysHEKO2dTDU A==;
X-CSE-ConnectionGUID: 9OmXhBZQT2ON0rgoFWQteg==
X-CSE-MsgGUID: IEARUOs+RRWsL6V1jq5RjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5666316"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5666316"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:32:10 -0800
X-CSE-ConnectionGUID: FnSp3DkST1uELf8j+VlHqQ==
X-CSE-MsgGUID: sOCSgvsLTfGi0GAaRjq1cQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14973735"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:32:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:32:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:32:08 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:32:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bxj0zsCcSTgc9kIfr44dsVpikp10JYs35tAuP2bLYt9dyP7RfeTrl3s7QRhnXHpEhoGlHduSJo9u52U1VFHup34Xys8TxIzPwo+NlRqvJmrJ3FuSkwH/S0EsBA224ZeR6Qx8RJ59BkuuZclAUcz19wG/f5PraVhe68zQCL9cDJyPDVw4JJJWgiFYjg+dKXNdWXSsORu2LFpHFq2VrJ2PYJsDBcXjSpVdoJIW3iJg0S9oWfB7EMKPptw3HT7OKvK1JtJVQ6XfmMtLL7otWu3xgcT1otYEvH1VdxOTBV2+m5qMuBidDFon1QwkNGLJLBVYEcm1rm9jD2GLKbcZF8qa6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V5vx4mLdBrjhjXlhor5gfmdzWKYTOBcuqumkonaNtoU=;
 b=h+/Fd+eyYA1ChxAkz6LYXZqkKkStKzpks+yFl1LeGjA2wH40Q19vIscP4yVA9XV+fcuXQW3mvZat1/5xbqVJzOtDoFMhnkiZ0Oevqb3LNfarwcbXEWMCpBTe35Zsh3MjlzDIscIjWsJXztJksOt8o2LmdfpBUzaI1djCRCtP/mh44W4l/It/7cCRJI2SZAlMd7kiXkEZNWPAsxcf7VhRIKx7aAy1ZY3p1ZUeDhLMjp9X/uTKxQA2luFVb3VdBwC8okka2F+UxvHFKYkVeXAjqJMbe40eOOVerwoTxoIDIXfeM6s7eGOy1m5SnaOdEkL7zzevdPQL42dOI++8nkOHVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by MN6PR11MB8147.namprd11.prod.outlook.com (2603:10b6:208:46f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:32:00 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:32:00 +0000
Date: Tue, 8 Dec 2026 09:31:55 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, <stable@dpdk.org>, Nicolas Chautru
 <nicolas.chautru@intel.com>, Amr Mokhtar <amr.mokhtar@intel.com>, "Ferruh
 Yigit" <ferruh.yigit@amd.com>
Subject: Re: [PATCH v5 04/68] baseband/null: fix socket ID parsing into wrong
 width
Message-ID: <axfOi850-zddqMOS@bricha3-mobl1.ger.corp.intel.com>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-5-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205205221.1131118-5-stephen@networkplumber.org>
X-ClientProxiedBy: DB9PR01CA0023.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::28) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|MN6PR11MB8147:EE_
X-MS-Office365-Filtering-Correlation-Id: b23656bc-5c6a-477d-e305-08df550e1c84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: qYDKtR1Rg5fWXW8nRVo9t707SkTbcdThRhtDRwcShNzZj/WC/ttRJIFdde8ffEgfsBdZQj0pRGX24Z7x5kTg1mWN8tT9FutzKRvl3WjD91LsS+UenpOXLtfswl694T3xIo5SO1e5XU/c2IHGD3bG7SeK0BetKYp+r6HE5Accy0eV2wiRc4Ib0pV7hca6qh9TFLESlIGKzBL3bD+fWbu+n3P5txHKO/ZCKxdXOzW36jp0VWIyQYuRi5HcjDM/NNICwnbAAdVjfB6dFvK6dFnZ+pWvxjZUGiOxPweTQ++FeFV5MF1Q+cglDSrfJ1RAO7fbTMh4MKeRx1VfZgYXb1prCRcP+wma3zR8Iji8qYpAYvPR7TCkhSoUSFuf5J5YFbTpU2D5fH9uWKMjzkXh2wVUjLaHXljf5fBKv1+ilivvM4BmnMMQD8MzRfk9P/C5NyAj+LovAc4r6PbBkDTnnJdx/QJkfktpf5LfHFbI/F1U9T0wx5a62WO2UCzUibsBxCxW3bN/W3gJhejrH+Z659e2qzrDa0BDGd0ioCcf9aFEJmuUn8E7ZDDx1munY4YP1U79QiNgVuz5DOym5Smo7RxQu2FhAEKPlGugZti49RwNDXSt6AZQfjAGaHyZPceNU97HMVr+gjLJ5OgkAqksZl9VGIcJnNoImE9BWQigDgZsFzI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Nom/iCxWrghTWKVnjOT1pLlQ/0bmdZfH0rzGd2KEfjmfmljw81/CflSP1GkO?=
 =?us-ascii?Q?q3fwWV7p5l+O6u/HHHLHoaez+ciuaL6AseJU+1tuMxwXIKNK48aP+NFbGL99?=
 =?us-ascii?Q?iJjolJvZf3agS4Yy9hqhs9ESt524YVNg/gwgW+4ckTIW6hKdr9+NzaziNfdq?=
 =?us-ascii?Q?UhWVRTPGGOQJYqjat6vXPL2SocqKznkSGpULIf5p9PODaCxOKe5G8BjhI201?=
 =?us-ascii?Q?UjkDnHxSDjxQjtobeoF0A2nPikC2YdOUAa8ctT3977BfZTb5rdU1A21tc8TR?=
 =?us-ascii?Q?rMnbUiMc9T+eiZeEOOpgMVIE5nBgy6hFgOgSpd2Woj9fwmiGmVf18an2gVp4?=
 =?us-ascii?Q?AtrgKXocOAaHM2fTpnqyxqhJDkV1fPhbF+SyzVojOcL3qlRV3z/lrbJ6iTzI?=
 =?us-ascii?Q?ma73+3jaRLinKmIsbI+QAVArBFzV9OeNTrIhP4IgCGxC8gFCLLoDTD9v4yA1?=
 =?us-ascii?Q?sCP0uLkEHj1E+DolTOlReYJKsGuBhYDo7m4F1OgFKyufwsPOck6ZnRtpIkDv?=
 =?us-ascii?Q?yjtM+/Ib8AlGSre8Knmfrciqy2X8PRwhMnzhi4O7CpfePAUNqbq2Bya5DkNJ?=
 =?us-ascii?Q?OdhpzOrw/aKnNQX/rIB5MmQpZvFsr8OvJLmzUHlOiVHLLoHJmp/ndmDAFL91?=
 =?us-ascii?Q?WHDC079QNWLSINyeYlf23FtLhNlqT2xXFO3C9Y890e4iprf4TBb0lRrwOs+J?=
 =?us-ascii?Q?/JR/NgPlgjmvDDfpJqeMxbsxBtlOs0ALbJ4xaCgaFVfdLj769wy9RZbuee0r?=
 =?us-ascii?Q?FSVAK6ZbsS7FFwKVaYHu2SThIcxfSXYEqs266tKddgliJ35bBccQBpvTS/CL?=
 =?us-ascii?Q?/EtaL4qg6/ApNpfqe33dzSTowtM7bfdBykaheMF34lNl0txfcJq/uV7GrvA0?=
 =?us-ascii?Q?eivoVpcINGFQcp1ij0X8tZ+WtrRq7BmWC32er+IulbX49tsSDmDA9mMofzo6?=
 =?us-ascii?Q?jsp50v5jdun56sdIZ6f6JIWnrPn4G36lcZ063tvlJW7ThHui5EW4ipfmgrux?=
 =?us-ascii?Q?K5qFr8G+pz+4WFU1oeJwiHGDCf7uSzyYF2v24WMmnmZsdme2bPm50TGhh89z?=
 =?us-ascii?Q?2JyLJLcEa7EE6CINKp+w4CrgXp8nO9Z3CCjAba4LPq50CTQR1EDB/n0OlsgP?=
 =?us-ascii?Q?A78BWF1E7+bF/FriPe+pDw+jgnanzlOUlnPUla8FidnPKS9uizfPcHr187NQ?=
 =?us-ascii?Q?Ys9c/UUwSro5yOgHUqk4NDxypHDWCsqy5ZeeUISBifT/o2nd17K7JbFmIAcE?=
 =?us-ascii?Q?/l9QAYrk3kvrKvSQmim+K8JKM134l//K981wPlaK78HDCJiyp/GNFOsWv39x?=
 =?us-ascii?Q?47ehJlW1U8hSKRb/3AqZa5EJx68LY+Ex0z7rFsIsylbWklY5NoMprUil4s3a?=
 =?us-ascii?Q?W445AOBr8x6eXq/i0UaFgrDpxnrGM642B678nYoHRgWomLRKsYjX0UlVihJK?=
 =?us-ascii?Q?cJvKxJ0AzIgyGe8P1F+QqBjIuhjWEyDhcp/g+025E+eRbomm9PEkqjV1yPED?=
 =?us-ascii?Q?wsz1z7/C9Zk+PxWIZrld3hUbHuKDlAXFLBOHl1arqH9aoo1v1HR9BnkUGK0W?=
 =?us-ascii?Q?UrgUI5kDILOXOgLNgfDne82AsF8i2evOOr60knP/IvbfEB+ClWpJ1k1T39fK?=
 =?us-ascii?Q?b+HcOBTDh9MI3xxU83qhlYBnkNQ10Imi+8J9pVR22DdLQZziLjRrKkO0Imy5?=
 =?us-ascii?Q?VDt6uUY2Mhx5T9NV7jsHwMdSvTv5AyavhPrxmrTn4A6Jw5RhAVQ7dA/IgAY/?=
 =?us-ascii?Q?oS6bPcb0vPC1zcIn3DiHdbMD3GYMyD8=3D?=
X-Exchange-RoutingPolicyChecked: RX3Jpr7NguOvuXp+rxmqSmnx4nIThyifhJNCAtp5PdfjcBxCupZuUXGq2NN5BiPoevnjbkE804BQE8Ju0aVcS0EWBQF3kJ01xH8Y4+eszS+S+TxF41M2z+4ySyG3j8vUNSM1lZD3n6iC5SGdCtwcOT9lCHl9XW8Bw/TlZC0TJeK4gTD2Ij/yZBSjYU/wuQ/reqwLc4o4wcPa6ieeODeMD8cGuZWWCXMKteAVA6InXXFlTGrd3cw2skU4W9k7VwiyzGL8eKvzZWclMiatJWW6p+CXt/ukVTy+ms2vJ1H0LEemYv8lEqmENstelcxLpTKu7XpZWiLkQy9fwfC4xvf6XQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b23656bc-5c6a-477d-e305-08df550e1c84
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:32:00.8118 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fpHhpb5RjlIhPBp6eMKMxERbN4B/7Nby7I1FgcfbD2GvrK3lavDrIQsoOe8HgqhrHuM9zpeUd1Q316sXqbwVZWu+a2uQM+6Q+iEGyabieXY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8147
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

On Sat, Dec 05, 2026 at 12:49:35PM -0800, Stephen Hemminger wrote:
> parse_u16_arg() stores through a uint16_t pointer, but it is also used
> for socket_id, which is an int. Parsing that argument writes only two
> of the four bytes.
> 
> The existing range check also only tests the upper bound, so a
> negative socket id is taken as valid.
> 
> Parse socket_id with a handler of its own which stores an int and
> rejects anything outside -1 (SOCKET_ID_ANY) to RTE_MAX_NUMA_NODES - 1.
> 
> Fixes: 7dc2b1589440 ("bb/null: add null base band device driver")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  drivers/baseband/null/bbdev_null.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/baseband/null/bbdev_null.c b/drivers/baseband/null/bbdev_null.c
> index d359bdcb5e..ec93c2871b 100644
> --- a/drivers/baseband/null/bbdev_null.c
> +++ b/drivers/baseband/null/bbdev_null.c
> @@ -221,6 +221,27 @@ parse_u16_arg(const char *key, const char *value, void *extra_args)
>  	return 0;
>  }
>  
> +/* Parse the socket id, which is an int and may be SOCKET_ID_ANY. */
> +static inline int
> +parse_socket_id_arg(const char *key, const char *value, void *extra_args)
> +{
> +	int *i = extra_args;
> +	long result;
> +	char *end;
> +
> +	if ((value == NULL) || (extra_args == NULL))
> +		return -EINVAL;
> +	errno = 0;
> +	result = strtol(value, &end, 0);
> +	if (*end != '\0' || errno != 0 ||

Caught by my AI review: To avoid accepting an empty string as 0, maybe add
in a check for end == value (or explicitly check value[0] != '\0' above)

> +			result < -1 || result >= RTE_MAX_NUMA_NODES) {
> +		rte_bbdev_log(ERR, "Invalid value %s for %s", value, key);
> +		return -ERANGE;
> +	}
> +	*i = (int)result;
> +	return 0;
> +}
> +
>  /* Parse parameters used to create device */
>  static int
>  parse_bbdev_null_params(struct bbdev_null_params *params,
> @@ -242,7 +263,7 @@ parse_bbdev_null_params(struct bbdev_null_params *params,
>  			goto exit;
>  
>  		ret = rte_kvargs_process(kvlist, bbdev_null_valid_params[1],
> -					&parse_u16_arg, &params->socket_id);
> +					&parse_socket_id_arg, &params->socket_id);
>  		if (ret < 0)
>  			goto exit;
>  
> -- 
> 2.53.0
> 
