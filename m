Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126AB606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eu3GRdvt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 34E4A40288;
	Mon, 30 Nov 2026 10:44:12 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by mails.dpdk.org (Postfix) with ESMTPS id 6D11C40279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:44:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796031851; x=1827567851;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=g/dM/Jn4pCZz47G2g77bT82B7vzv3IYNbNLeZpdVdkc=;
 b=Eu3GRdvtlNFWARR0jRToT40/7+7SVqSgS7hQ6QO5sszCy2Uvolx2NmWJ
 zm+8UwzJu7UuLn59xTLkknNdanYy8MBIjrXtumCRysdq8t4gEHKXrpOkN
 Rlun+/nZOOzTiX0ESeijqJcfthXyCaHliECSXffIsZ8KM+5kpZRgGZ5s2
 Q1UIsbhEe1nanGmGH8qYCpGlTw0RdpkyxfsARMjoE2U0mgcyalU2dUCi8
 7fqNhWZCoCTerTh4f18vclaupkjJxqrltMT3vxcQl0e7jf06C/ssnCkmY
 ey33Nx+BN8OzfhcIxaiAC09iFUYduexxVzWEyZIDHIP8xlGhN/2Uwkkdg w==;
X-CSE-ConnectionGUID: QmLbsV9ASBeojA0lBGZYiw==
X-CSE-MsgGUID: 33u9PbqLTd2YB8RCJeQH1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4759725"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4759725"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:44:09 -0800
X-CSE-ConnectionGUID: gLAZAputRqumxE1zcrSVPA==
X-CSE-MsgGUID: YVz+cRJRRK2orAYxihgFgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="14648022"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:44:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:44:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:44:08 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.67)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:44:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VerLa51dqUGdmpp4ABWxoNNOkGH+YCIsb9zTXY465X46p0XmbaX/uZo0bBGLzfduFY8awI8Jo/060vmGVIIfBhdy8txl5ioRbjN1B3BJkMkcddLduELbvSJ3xqbPv8xJnQuabBfVOtp52OpxiTE9UVxnUVWdbm5Zz+0o2Y10pzLeG1xQbVRDwp32Yv+tn0SYVFk/SXX85dJmbseU3/X00E2l73it977vIpbhsfdJD1u5qq1PniD1wUOEEgcUGJXiP/7WSTiCb377tcc70nTsArGuat6VVrpGqCGBQFm1odgGmmvwmqUJzwNnom+RkTNBThnSBKmj5mycKFsWZqH4gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g/dM/Jn4pCZz47G2g77bT82B7vzv3IYNbNLeZpdVdkc=;
 b=H3Y7dzgevNY1TYbexFG+52I1jBiaTvu9sCtp9C9x+wG7T2b3VJ28SWvd8dZrjyKZ8f/iHRF/EiDVIi4VVAZgvdCaDvjkJ4t5BXpC7DBHGPQN2jBR1QxWOkt8MGbAOaskt/m4reSU+Qy/PcDBwcmXHeAJ90+tWpRYSzAJKQ5h/6kQ1WvkCOPRakg/IvUN/ZlXlZopBhIBbsRF9vKOtH//9HkhdDjh7RJassJB30SCLIyk1z+rpV1gR+6ARthx7JhVy2CRq4cgajvTQaH1nqGNit8vbcMpfA2vqEKoWJASDtVn5E6lJyBKiMvxvhlZ2IskluOeXzvLFZCCBGYK9wZO1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB8479.namprd11.prod.outlook.com (2603:10b6:510:30c::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:44:00 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:44:00 +0000
Date: Mon, 30 Nov 2026 09:43:55 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: <dev@dpdk.org>, Rosen Xu <rosen.xu@altera.com>
Subject: Re: [PATCH 28/37] raw/ifpga: disable unreachable code check for base
 code
Message-ID: <aw1FW1ZuXs1zpZIE@bricha3-mobl1.ger.corp.intel.com>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
 <20261130002752.2342213-29-stephen@networkplumber.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002752.2342213-29-stephen@networkplumber.org>
X-ClientProxiedBy: DU2P250CA0010.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::15) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB8479:EE_
X-MS-Office365-Filtering-Correlation-Id: 559e8df3-4eaa-49ef-0341-08df4ec6760b
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: vXuWMQZCsGESKdtEbw2zVLuy0gPx/P2S2agGuOjU4lm/xEoBXKJFgp6TbNVA9Q5rJDo9nD3LDcDF3uN3JZiYsA7rWt9BH1ygGiWkvtoyw+nKH2+uNX2MXFQRucVicgQZKsq1vspm6y4sc+LZGEcziggFQ8R35t545/KFWfrSpq4ZRxjZ5/DDSboIEhF9BcNyR0UeAcD51UsC/Ow8uR/gPYpFznPRnCOJqJIO3HmftEmW4ePw6v3zWiBE/yd1ECIHYtoTC7/YPF9TtOtR5zFRvecQlpaZsjNGtFjBkBajTgrOJJSHPaSD7Xh3UtZ7UOIMBHxkw9hhfEmlhEcesQBLMo56pC+YpyRFyoR9GbxA4d3COmWAb3DLC1r603smJbHV1wKoc3xFAyxF3eqBk2k66pMjh+OCnjeRlHDUGOCfXzwwAadfr8s8XDRpjtvwxm9X9i5MH/EVHMUgkU1SswIATPl943cREoyzyiEB1li6CO/IY559CUKiCypRBxr5auxquICbXcqzKs3Z0TiT7mNIGUR/MlJp1j4bG0OosRjP1UvXC7DkdHJfXuw1TEoQa00JE3lLZmnl+m8viayOASUn8YAtEVFIMR5kYrABco9+nj1kg2ovCgzkjiyebLN3p4Ck/hC9rmdcyjhwtSIr4zkisUZEY7E1gITYllSyqcR/Buo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ynb23WhTxB7euU99WqeX/bS6Vvh7aJ/5y8uvyaOyIcDQjKqPGk3s8+DSrOTP?=
 =?us-ascii?Q?+n4bs9gJeYKwhgbTdhgE2jreat/gAeq/eqhjkdtFx/QfBoU5H5Qub8MA3Nzn?=
 =?us-ascii?Q?FZuhGpnrOwrBLMTRQ9N+OC/p/YcPbVIEbNcEqyA7Se7gGFJFpkL5zNSpVqAF?=
 =?us-ascii?Q?JaXjSOKYPdDMIcvWCB8mgkYbeZ1GIE+0g8JvmEBrfe/nAK00IXOQwmU3RFI4?=
 =?us-ascii?Q?dX2jE6yBSt43+NI/5w0MlV01o9+Yeg24s9+bnUljEANoFjqyvQb4LK0axyB8?=
 =?us-ascii?Q?Z2DfLM4JFVUF2rSKJq2XSMmM9dolPRcl6z+kmsmfWqi0LsMK57G4gjfUnNqs?=
 =?us-ascii?Q?gwtI3W0pZa3ZPHd7wxbTFn2Lp8jHrYVwHa+rZdxqMPFGBwVFnK2rbagVQhmb?=
 =?us-ascii?Q?I3zAYgrD2DYQi8lnn5peoZvSJAO6EeA7YLXbbbzi5rmixmUtVj2Ox18iD31s?=
 =?us-ascii?Q?PKQjRv7/L2N5e7om0T7LwJa0DDUerEepcjdUqk4xkOgtYanu3XdHzx2Pjfgg?=
 =?us-ascii?Q?IXN/DfV02WB2tI4mjp9pFgvgufyA6whQl6LFdc96qcXsle3zysMJyHv2C07G?=
 =?us-ascii?Q?RLX1QEenKrgTZiQuSd2zK4Qg+iImtNHhu13fwMSJ1cV4M0UE0im9y3uYrZf0?=
 =?us-ascii?Q?q2Dxx/Gwy62PDTK4ySLHqMRklpNVyx7pybgd1jbqDcxSZFqOtmWCsRdpkDkC?=
 =?us-ascii?Q?qxwNDnynSRo20arnYwIXGQ5CSTkodCVIq75RrPN8SLw9bV3QZ0OFnNJeWpwk?=
 =?us-ascii?Q?ZSs1ohVZWCIWmjTBdySOmsfLhVjLMVI3C4nwlkzfGjgT3M9o/6tINk7nfsbP?=
 =?us-ascii?Q?s75/FMvKMApJXC3Bzyyywy+uro2Qd7oFQDZVzsIyeTUB9JgRl+UOvAiizFd9?=
 =?us-ascii?Q?mqBlNG4OURpBNaCWGDsOjGwVF3+ovFe7n/47Gb942Vak+65DRVKNDDPu8xBS?=
 =?us-ascii?Q?I4mY1WqvSVC6AmLUnVtpJbZTolkWfDI4e4puqWyXlP48bQ5UoEZsK4vPW3d3?=
 =?us-ascii?Q?Ldb7T+SYKj/ftUxUj0bHK2jzjyaIlfdUHQ/E4Kd6ZUGD4p+SDNiOKdCXna9A?=
 =?us-ascii?Q?MvH8/ky8VabEp23+q0+JsHjOsa3Hwd4jVjO5vxFDxPc7jAhQpp3hMkynr9T8?=
 =?us-ascii?Q?8Q5FF6jXrHVXBahDeJL+5qnoQutCjb/XRmkTFwJ917AIKmvHvKW1gwH1OJ1E?=
 =?us-ascii?Q?eV+zDmL7tL+0PlJtkX3RrjhpkAxU+q8QwPXYCD0iHa/TcdhDfz4OH3ZM7iFZ?=
 =?us-ascii?Q?Dx0pZcNC+i5PDtr1v91kmso9X1FF7HYi06F2Xkt0hMKemGZA8WJugMgnKzoN?=
 =?us-ascii?Q?d97lXqBTfxEWPRd8Lh75z25DNhb4ZnxvQnCbqJXZsDOdF095a21SLSEPivN9?=
 =?us-ascii?Q?RLjk5+s4wPC4F4m9y/WdNVF0P3Y6hprnBeDXF1G+zstSi2BIayXxGt0Vm+KC?=
 =?us-ascii?Q?XnNxxdId5bnQgj2MtRhlvfOel+Gkx6ySyGRHlEWi16xCVnbvCoFo6xjn+Tn/?=
 =?us-ascii?Q?thCtKa2KAs0kfM1XqtLlVMQAlBpe5362UBY6AU4HKvnt1xPCgDUTFHwrRA+P?=
 =?us-ascii?Q?8luMnSMz7TmBnozBHnEbpnXISNYjrmyW3VrhzLJZR5sRrpGuK87w4lALnJUj?=
 =?us-ascii?Q?9oZkONlgvq5oTJCDv87aszLwyvsFk9VXmdJNRdLJz6smbwDMCnX6xNapghUS?=
 =?us-ascii?Q?mfJWzwggSaFRy6+Ex5L/M4+/N0q7PA7CGZevPj+RK7m5/qflrvHYY5iqIuvM?=
 =?us-ascii?Q?vsUJM17t2Yu0f3D4UXhpfLVggxKhUcw=3D?=
X-Exchange-RoutingPolicyChecked: mVVdGQ4rN6E4TYoo+Zs469uB5H0De/HC4LTM936F4O9SuQlTpQSHJVoXr1D5mQlmWz1ZrWcBnJv//zPYH5bwFBsWq/PrNjF+CSgS/V5nWCmoR+2vUTkkW32IUyXcFOqkSPTCkv6Gnp1zjKBb9gHMsdk9qR1rxewhotcS2PVf76AjLiW4rGzkN3RNzsl80YgUj/UdIylAkVZki8T3rfp1hLSCHuWzke55Z0rut1GISPeCbrb/j79O9hOk4TzxeazkiDzCyLWabqd5T3CzaLxF0vvbycGlaqMbOBc7K9CZTpzSoFN9nkS2F9KRT0a+EEVEH/zuTSpnBoQK6Q5J22VF9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 559e8df3-4eaa-49ef-0341-08df4ec6760b
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:44:00.1951 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: onNwc7Jt2BIy1wqIDDxx55BHatNaNNkOqFGh3oT4Lv+dcVWyvnM+ohNpMIiK+Q7CuKUPmmnV4wByDViS0NkrZtInIx4Zoo6rFnxNBeozKgI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8479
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

On Sun, Nov 29, 2026 at 04:27:13PM -0800, Stephen Hemminger wrote:
> There is unreachable code in the base/ files imported from the
> vendor. Add the flag next to the -Wno-comma already disabled for
> that code, so the driver's own sources are still checked.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  drivers/raw/ifpga/base/meson.build | 1 +
>  1 file changed, 1 insertion(+)
> 
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
