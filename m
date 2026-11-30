Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0712606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdSdj+oV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D39240279;
	Mon, 30 Nov 2026 17:20:42 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by mails.dpdk.org (Postfix) with ESMTPS id F222E4026E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 17:20:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796055642; x=1827591642;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=rezS78nNqIfBrb34O4vJWMeXEXu4M1CajOVoBsk/rkU=;
 b=mdSdj+oVdzZYkxK5nXXCehjc8jBhldUS4z6QZ4Hf50X2dQwuahlhyG89
 RlinxdcCZ/Gxo79BU/pUCDuTwju2CCPmAGNJm3XKl3dNIkq4cZj97Fc6L
 uIVd2ndheYmrjLaJ3TZhE16MCeAfQI9Hi7AvADY+epopbK+jtLeb/dj2V
 dRhB9s/cYggvdg0c3WkYs0yQ9ZtXf19ali48Gbfaz8kZ++gJ565H2D3Ye
 fUxEzatEj3MitNUGTALt52V5VWm/7CkygCaLNtO8d0h7B3fvl9vsjWWnD
 pyt6er6kCfnvFGxudeo3+PxlYptRJR6nyAG4WAA2q67WCops2LsWMX0v0 A==;
X-CSE-ConnectionGUID: bOnUE/JGSZmjcwrhUrAo8Q==
X-CSE-MsgGUID: 8IFI33sRTxe9tvR3LTrM1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4899503"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4899503"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:20:39 -0800
X-CSE-ConnectionGUID: OwTrpqV+T3W/aWNIXEUSLw==
X-CSE-MsgGUID: 93C2qn5FS0SZZheFXWypHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="14726656"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:20:39 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:20:37 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:20:37 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:20:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3f0tUw9xJ21FHRaFEVPLCI4kgZKqf66f27MqXXr8F3SEgV/yRqerqwVIc0bn37El7fH6Gqm365bPA8hQH7cTPxpPyVUGfxUlxvr8djv82vAYaBbS0CPXKJ2jJp3sWzUoGaLDtY7UpaH3G9eSsGSEj+6fZY7fhy/wdQUhcIe8lABtoTMLqw3qY85ENs78gBwyWFgIL7pmsglb1m/NIjnch74TPwwFYi8sEmu99TxhtQ+y1JSNdZBXaq8Yrv7trC1paEKW5Dz1kUU+KLnFzxTcDIXGbVS+cm2oUZ4IscDGe2pCsDlva/9vG8mgPjqIRkgdnsann52SNFWQWUCcWlHkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X24J6UD6/6JWCazSrtlQL198RiMQeYI6gYn3VR7a3dY=;
 b=LytQsR9CcrBYPWWC4wapDRUHD6MeasYHVUEwXlaqikKGvs6UJNMAIQBuMvc9oNaVKPJ4Lw4uwe7Gg/LJuLH50L0r3LHYzeJwPCkoPgr+XJq1Mub6NJSg/3v8j6TPVVSeBsPtkBNpV6efSiRZ0ICZy8beJitkOjGsCCBsbCTrRlso/i0BqNuc4rTSZ/wFehclI/BqLY07tvJ4E99tWIOn9/8ufaOvUv8i8vKLO/CgDWgbLU+d7+5ebkIbQv06FzHaxYO/xTEVYa57ku+XekX2ftrNoZP+X8vRgK2GAqjSgBVZypLiNlKABkezfx5q0KkvE/XibjW9/5Hqof4jbQNEcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DS0PR11MB7288.namprd11.prod.outlook.com (2603:10b6:8:13b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:20:35 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:20:34 +0000
Date: Mon, 30 Nov 2026 16:20:29 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Georg =?iso-8859-1?Q?M=FCller?= <georgmueller@gmx.net>
CC: Vladimir Medvedkin <vladimir.medvedkin@intel.com>, <dev@dpdk.org>
Subject: Re: [PATCH] iavf: cap max_pkt_len to what the pf reports
Message-ID: <aw2iTQunuFRzcWlg@bricha3-mobl1.ger.corp.intel.com>
References: <20261126170503.1365081-1-georgmueller@gmx.net>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126170503.1365081-1-georgmueller@gmx.net>
X-ClientProxiedBy: DUZPR01CA0038.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::12) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DS0PR11MB7288:EE_
X-MS-Office365-Filtering-Correlation-Id: 3299ff27-b6e1-4c08-0a86-08df4efddc93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: xxejI0kafEz4IBqjbm+O2G0bnC/JhSGz0ECor8J+Dfp8ObAsjKiSrrwn+FnEomIj/oCimW8hBXXHw1NcJdvf5kqol8JnsdZ7lRh2MpaK5YS73pWIysU1xJlj4/6G1Cm9GBRIKQtyQ1qhvCAyW9LkDvp2kIQ3VXwVdbE7vvs7uApWfNEs4UCZCHK62nXE8ocmEKLtxzzFJP4ffccDPP/8LvPMsx82ppehmnrK0RkHM394r4OGW3PIlIk3acyl/cFttKZ75sxBeN8CVXtL7MsQOySVtuqBBYS+a4p4zqNg/jZSawEYfYTVxLV65NVNYKTdib3Fca+O3M9iYWPZxEbDoWzFka6VcCO45C2JvSbCY+w1A8TCg3d1+GUZoHL7wvVa6w3aYPzyQ4FP6L/IrJVeq/BmA9NJ2DLEHrSiXxFuIzApkGNjBt0CaX876/3HzbPhxENKJY6/zWGbDk2X0kVdSPO3sxPifx9Mtdn3tKL51evvaSi2/lt8adODnMySDg9HjObW3GX/X67Z07N1QXBGIwaeijMQ5sK7Xb8N+Dunuz8UZdCpryxm6UQomul2OmaS7So/bs9jH+L62E9UJF4wvMsBPKJrLxK7K4zPS9glo+bWqh9rQKwPmNqBmtpcY7Z7Yb6F29DP15Qs9yE15isA61q1a57e8HVUx7oztvTzU2s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?TF+mhvgWrsNsizOqTKvv1OnTaH9WbgHPBAqLXez9FtbgKhmHu96s/nbn8s?=
 =?iso-8859-1?Q?P37PA+Rceb/A1CRqDF4r7bw82x3lUGUtUJOZYqRf+XL33WYlL6K2VLoRUb?=
 =?iso-8859-1?Q?kXup/GjkmAEf96+YEAAhcAj4oanxRy0YULTZh/3z/sB6rUlNuOI1DPvTNH?=
 =?iso-8859-1?Q?S/SUpHOzFQTumxe8uRDV2t/Ghd5T7Cm02RrMr7bWoa4VKkO3L0o7XjE1sl?=
 =?iso-8859-1?Q?1g6cE8+Q2K0nJEMCixlp9gyyJgTMJrs/KRjJ31H7E2hGy1gDA9/O4Urv2H?=
 =?iso-8859-1?Q?M8imtikM2mxhr0V2MG8BwZOFp1mqWknSPJgwUUTViIMHN7QLrGkxrhmEhD?=
 =?iso-8859-1?Q?57m4SFpU7O+7uM0BTqShzn3PqLbKSRyb+vqiycBPkiV+6+GiCj9zekIvkP?=
 =?iso-8859-1?Q?lC6ux+4n3Ff44S8EdAOyqJu9no10Z9Kh7LVD6RlsQxGfNuqyHsFtDKMZAq?=
 =?iso-8859-1?Q?uK0HOfBEpAYSEYmpVomf0/A8+ELe8+Jnd/rsZ/9zYlD/SBMnoNinu2u1UD?=
 =?iso-8859-1?Q?8BFJJjue5FEDF0bueQVCTsubQcO1hrDjYagG3dspGN3QwBlLRrfzDNWmB/?=
 =?iso-8859-1?Q?PZFZiGsgRcK0T07U7oJUXOpQ/rttiyIxL+XhoPKsqV4Huf8RAaM4lFQ3p1?=
 =?iso-8859-1?Q?pQ8Qn44x4BeU/KhsBvxRGCV++j956RadNTW9Degu28Mj7pB1rVj25LlV6r?=
 =?iso-8859-1?Q?D3HPkB73b1fZl5u0kkDWa8W5iiKWKRHnZyUwF9MEOVrHg/ephHwib2qTja?=
 =?iso-8859-1?Q?XcKLMFT4ZfKzP+bW4vgTs6viT6NkD2XZmaUUDLBogp2FGpPSCTBvFe+rvf?=
 =?iso-8859-1?Q?XWahGOz7CYVPFxHuuA/KKU+xxGthERNiRgn4RyN8TwhOo/dAeb65YnzwlP?=
 =?iso-8859-1?Q?BgUgiONjquaNI0RADOtcutKDBe8kkrwj10H53fdaBGKq8WaAQ7IRh0uEU6?=
 =?iso-8859-1?Q?26l0l8wo/yBzuczP3X1xtvAOdsfZlvtP7Yqx1U6s58k2l1+QAEyVe4ND4G?=
 =?iso-8859-1?Q?BESYVg4JCa77WWr3rxZxycpvOzpXcxm3RB/baj9GG0pP2OffSoLsKFMbHP?=
 =?iso-8859-1?Q?4PqfVLizq6XHe3vir5G24s92CCvA9Hupt0VF9X+n8q6tswejesVijV4rw5?=
 =?iso-8859-1?Q?4aY4JjtoxHFD4PYX1w6GE171RocEkT8rLbw7wPV6oQIBwjq+Z1IaBsjq3J?=
 =?iso-8859-1?Q?JuTIaCFaGy19KkJRhauxy7H18XsL33tC6Vx19Yo545ApAcgqWImrVM6VpU?=
 =?iso-8859-1?Q?5YT+IvfGwSa6dWUfDffJHXgm2HLwoVyxMaYjznqDMGOy8wZtwUrfoUG2uQ?=
 =?iso-8859-1?Q?/IMebyyGuwsdugxk43thhdG2RXrF2efIBXL3S4Sc2RoTFukOHdFOY8wD2z?=
 =?iso-8859-1?Q?G+1DmWX5gdKpRoRiTEaKWm9VrTjMQQxGi7psFXXRf9PVjfQxrWqKDTfbi8?=
 =?iso-8859-1?Q?OMV9MeWuhj24O3xuDXr8diLii451DgUCgDhE8y4v4G0GALrpNhcQiFMoip?=
 =?iso-8859-1?Q?9F73bv64PQWjAlOUPtskogGGzcgvE14VuY56e9KhAvylkcSDt66NsjMAJV?=
 =?iso-8859-1?Q?oByy9kLIIdBMoRAhKq6n/U83m4/8+aboWYGnfjJrHNf2wS3dC5wWavDQ2E?=
 =?iso-8859-1?Q?cBZTa1vKVFDb5sqihicqVVSHvAMwiUC1p4IvqV4S0ruvvYF/EfMfQ0DhLv?=
 =?iso-8859-1?Q?8JR2RVc73MmB2C+E2oAGSdkG4puYe/8T1JKWirG7jZVwhWcqLH25rqlV9L?=
 =?iso-8859-1?Q?NZBAF2IORGNvj3zl1lFDxEk5Encp0Xfyg1VAoCLCyIoGj96UmuIs3ukOlq?=
 =?iso-8859-1?Q?0Fo9HXuH+b8gp2kxK5R85fLG29L2n0M=3D?=
X-Exchange-RoutingPolicyChecked: PoM77b4IF+H64MK0unvGgKATGZ7AYgi5hxKvz9NMDVLn81OLG04a7t81R/LfYHFmpDCA1lDbmaO8B6cNpDBMFnlD2bYBr75oG/Y1iTvZo4wJtKMeXY6akjYl8skd8gdAYmdRtGbumlXgrAXogZE/tkgWadKfr6hQ8S1j4LCiCZDMfqfVWV5H+WeRBRde/AYchzkJkUtSknE6uAmgAPxuUyudsNQ6AmBU/wnvCiu6COzsAytqdmrvhyfkIuHjvPiN9rwekQBjvmqjMsrrblQp/RbtMACutlLDNH2X0AWmpcfLpfG1WyBDQC9JsLoFvoVBhB2VDMXYKMV6qpn3uFCBRw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3299ff27-b6e1-4c08-0a86-08df4efddc93
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:20:34.7408 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: audd1nMwhVqIsv+OsFOFc4uTSE72UW+FWAqBGsmqxv8iLe8Uno9GremYnzHm9GaBECD0b9ERGRplzFmURRRv1u9GKMHvwR87yqaQLpKB9fE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7288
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

On Thu, Nov 26, 2026 at 06:00:55PM +0100, Georg Müller wrote:
> Linux PFs report the max frame size in max_mtu of the VF resources,
> minus 4 bytes for a port VLAN, and reject VIRTCHNL_OP_CONFIG_VSI_QUEUES
> with a larger max_pkt_size. With a port VLAN on an ice PF and an MTU of
> 9702, starting the port failed with "Failed to execute command
> VIRTCHNL_OP_CONFIG_VSI_QUEUES".
> 
> Cap the max_pkt_size sent to the PF to the reported value, like the Linux
> iavf driver does (399c98c4dc50 "iavf: Fix set max MTU size with port VLAN
> and jumbo frames"). A reported 0 is ignored. ice adds the port VLAN tag
> back on its side, so frames at the full MTU still fit.
> 
> Fixes: 69dd4c3d0898 ("net/avf: enable queue and device")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Georg Müller <georgmueller@gmx.net>
> ---
>  drivers/net/intel/iavf/iavf_ethdev.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf/iavf_ethdev.c
> index 10069feae2..dd0f4cfa9a 100644
> --- a/drivers/net/intel/iavf/iavf_ethdev.c
> +++ b/drivers/net/intel/iavf/iavf_ethdev.c
> @@ -1046,6 +1046,9 @@ iavf_dev_start(struct rte_eth_dev *dev)
>  	wb_on_itr = (vf->vf_res->vf_cap_flags & VIRTCHNL_VF_OFFLOAD_WB_ON_ITR) != 0;
>  
>  	vf->max_pkt_len = dev->data->mtu + IAVF_ETH_OVERHEAD;
> +	/* the PF reports its max frame size in max_mtu, 0 if unknown */
> +	if (vf->vf_res->max_mtu != 0 && vf->vf_res->max_mtu < vf->max_pkt_len)
> +		vf->max_pkt_len = vf->vf_res->max_mtu;
>  	vf->num_queue_pairs = RTE_MAX(dev->data->nb_rx_queues,
>  				      dev->data->nb_tx_queues);
>  	num_queue_pairs = vf->num_queue_pairs;
> -- 

While I agree that ignoring the PF advertised limit is a problem, I don't
think this is necessarily the best way to fix things. Silently clamping the
MTU/max_pkt_len at start could lead to an app expecting one packet size to
be supported, but having a lesser one in practice.

Instead, I'd suggest that we should look to use the PF-provided length as
the max length reported by the driver to ethdev (and app) as part of the
port information. That would allow rejection of unsupported pkg lengths at
configuration time, rather than silently truncating at start.

/Bruce
