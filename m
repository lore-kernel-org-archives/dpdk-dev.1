Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D16606A681
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d9897YpF
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4A8AA4028D;
	Tue,  8 Dec 2026 17:36:12 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by mails.dpdk.org (Postfix) with ESMTPS id 4DA264028B;
 Tue,  8 Dec 2026 17:36:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796747770; x=1828283770;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=QTtxSdUTfGGWRpHkcrFOsNjYqPQBJQbExAJTuqNR1/M=;
 b=d9897YpFCZYrW8zs/z2V5tGEDAJrQEpg2kWWdhhieOuUtOhV3An35JF9
 Ed0AXiKvXxYG/qTHgME36Kq6oCp9ZJtQBucA2wuXc2cLRMs0bJDCH5qLY
 SnQj2JDvyG/YUW3z1UXcwA18m6MG8A87GW0OgH3kCVuExDu0xVw/JqPku
 89iIpLlIqyOKwP/dmjuR7PMY+DS4skvn1+VLzFe9aRF9Eea/Qm/PZBnJV
 m5irxhBcN1HFWn0C9tU8h0v828z0/yCZMWlHDb14qs2/i6ndS+h8CiJXl
 Mzm06a5k7Uwzz80EU7YJkKEmikbFtFdaN/JEGItgTnvCIq6+f85B3hI/I Q==;
X-CSE-ConnectionGUID: aMmrNeMjTPK2WN/eNC2xdw==
X-CSE-MsgGUID: rxmCwI3uQ6iOORQbHbO+0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5637073"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5637073"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:36:07 -0800
X-CSE-ConnectionGUID: X6MgFwPgRpWGNua4lraznA==
X-CSE-MsgGUID: pcnuJDKySYiP4CWOvz59ZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16765874"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:36:06 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:36:05 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:36:05 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.16) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:36:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlM4w1avkRENQsMeUyIlc+bFDt6PMRSI86T/YaDEe4U0ZsekDFgBXgzt2wyzXoJCYxLRuirI94h/Hgv+ujKmYw+bJef9Kp+vLkfWnNdvHg61Lu77D1iqpPwJl1bzobmu3gtY8mFgdSxZVhve0AlUY44lVpXSKw7mauo6IJxSDNFvZvGVmlCWp8ydy93ZRHuAyQQt5uggUfZC7k1cEbncNfZYTLggJk32DmgcMsDnpPR+1Hc0ZwfulfH4lv8+C7X1dRFeUQkLhsn/xOPW68sk8dHDGT3jiD0xIawlTZeFB7PmEQst9y+XTHjIdoBVDpcX3fYMMVdOVR1HnY6p/fi+nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QTtxSdUTfGGWRpHkcrFOsNjYqPQBJQbExAJTuqNR1/M=;
 b=UJ85pRYd/CJEBWMpxd3ukRTjGTmDdFVZc5ZRSDqiweG/z88JeIpXDzSoEVgQOzEZDY5oTWm8/TDvC63tQDsnazXkqDE3b+ox8w5GyueGmaFaDJIj8TpDO50/yN4EaQ1So5IFoFwaArsy2LQnyYVNySodo/dQ8BZyCQMrD/PUajEmV4b3Mo3CgAahgciSjhe7L+zOZOI+tcBFw5HsSuinL4P9awzfyBiZH5Weql/gGvPl4Z0DP3kE9qGRbEgmQbLYu5Hg2s+EY5yruOs/mrhhvRGJjxL2fhp41EMHKLs2aaj7hGM57lpjLXz2u15hd1nT5F0sPlbvhtlyltliDplRaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by PH7PR11MB6331.namprd11.prod.outlook.com (2603:10b6:510:1fd::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:36:00 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:36:00 +0000
Date: Tue, 8 Dec 2026 16:35:55 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: "Mandal, Anurag" <anurag.mandal@intel.com>
CC: "dev@dpdk.org" <dev@dpdk.org>, "stable@dpdk.org" <stable@dpdk.org>
Subject: Re: [PATCH v2] net/e1000: fix VF multicast hashes never removed from
 MTA
Message-ID: <axgx68SmBEtR33Pj@bricha3-mobl1.ger.corp.intel.com>
References: <20261116101306.814093-1-anurag.mandal@intel.com>
 <20261206011014.1282458-1-anurag.mandal@intel.com>
 <AT6PR11MB04452646CB17926498234D02D1E4482@AT6PR11MB044526.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AT6PR11MB04452646CB17926498234D02D1E4482@AT6PR11MB044526.namprd11.prod.outlook.com>
X-ClientProxiedBy: DUZPR01CA0103.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::15) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|PH7PR11MB6331:EE_
X-MS-Office365-Filtering-Correlation-Id: 51b6d3d1-93c5-4c61-67eb-08df5549577b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|6133799003|10067099003|22082099003|18002099003|261021130227099003|261102123227099003|261022113327099003|56012099006|261021135927099003|261028144727099003|261021133027099003|261026135527099003|261021123027099003|261026140227099003|261021121427099003|261026121527099003|261026130827099003|261022075727099003|261009223027099003|261022105027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: SgwKTOwstl4oojDY9a75khz+kRJG9lfYZ2FOWhKPPZjrUzymL9aqEjF22wCde06NJ94pArC5YHf9XhzVGh6454bSxJRAUehGJ6GPfPVJ0m7qmK3YwhZTcik9jSox7S9npfBmt544mmFiFaFAgQtJY7t9WVfExA3WQHW1tLma2R9XGbWvtz0JqAQcsBzN/BWLp6IAsTD1IQP/kCIXtsa8PcyZcHHDIU/ED8RpF0mKIiotDlSokjrOmQkjPnFth17DKCtdsBo57g3WmdkxeeEiPJSQ0CdSiAOaWpTlNg5cxu65PMtXlUQ3P/acsQt8xIpcHItyCiG5+LmPsSSQoj1gJrEp6J/Bkshk6mVvqAsIxOI2jum//AD86Urr6+r2n3suvOxXgLj6kWpm43avg/c8WDfhyN2qpfDAF9hw9L0cdu2TWgeNtIUd4XWVfBoXZVo+V1KISE/dhMImw+0ktX9bPLTUVhNVI6q3VAWQ1eaHWA8L0vAF1O9kurKlGIQ62VJKXDQO1B/EDawMArfHO3K44AalXdBKdYzNv0dggIAh2ZJHcfksqbQ70gUCA7URlQ5kydUL2M10MVAXzu7U+ZVZtdmREozMDIOqD3V9YiVEG9zftAVWeHAdwVYJdKo7kp7cBZ4jKTEpJVhTdlTt261sVGUdc2RVQHPdfRV/OWlKp5Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(6133799003)(10067099003)(22082099003)(18002099003)(261021130227099003)(261102123227099003)(261022113327099003)(56012099006)(261021135927099003)(261028144727099003)(261021133027099003)(261026135527099003)(261021123027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261026130827099003)(261022075727099003)(261009223027099003)(261022105027099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rHFnb7K9Xw0IzT+ZcZlyktBwSA6vaNlhJkE2gnu6cSmiCzLgr9O61cOabmU1?=
 =?us-ascii?Q?Frf5BxdGiaZW/YrU1ceWC1fcx2xouuBvOkgsAPsomXSZUsgwIFcgMr+ahLgW?=
 =?us-ascii?Q?z6E8R0BRrwqTJQpB42akwikYnFopIHvamwkFC5A4oq74vEZKqDjCu3EVLI0a?=
 =?us-ascii?Q?xyJJuP1azweOnjr3ma6fSMQnM+TqnCu2Iurs25PlOtncJWAwNkUuXwykCCVu?=
 =?us-ascii?Q?VgRq1FxRCCVeDoN8WLMcO6To2T9/c1+RfKuN43PLLwntIm6GRu2JbNmQ30TL?=
 =?us-ascii?Q?zv2ojTOjLiB2NzyB6P0qWdRSuJ7OihG1808lhLIEWdnQ2OarOC1v79Ddi3vK?=
 =?us-ascii?Q?oNqvtp+WIt9zWv538ALEtANqjSnuFtV0BSZrfUcFN9OQNn73KXEZSzTa3I6Q?=
 =?us-ascii?Q?FkHW+9IhkCiznSSodLk22wLVsylOSEXtoArz6zDpmC/cpOo+Oy0pMCE1f3qm?=
 =?us-ascii?Q?rdiz9Qj3LMgLqVE05D77RGyZtphzwCWIQreVvxCK1XW2PYn7lewj+ZAInhU1?=
 =?us-ascii?Q?+NobmdtSwm+TPGVuYNA3+dyNFv/enbdCXvN7+ALlbZ5PrXN5/gBB5JbR8OrG?=
 =?us-ascii?Q?PpPEtw1aTmSXIlOJtHfLHyr1EtgUxIlmWlnjBVLBgFEHBacf0roRhnNyOmhX?=
 =?us-ascii?Q?dL57LmlQXxp8i3deKGsGUhjVMCQlSliTbjHqqsXFpNiuh+TkexrE7N0dhbss?=
 =?us-ascii?Q?blXSxiMoPKytG630l+GvlWYsKATCUJhx1aWiQjbUVThb5NXF8JguG9BvFgJu?=
 =?us-ascii?Q?FIVwlWCTmbhG1FpvmDUM+PPkQJo377Pd19/Z3EdvLtOXXJBlEjEFncI5tiEe?=
 =?us-ascii?Q?ceZj7m6gBatVulNGMZWIB0U/LnSZm24HRGqhA8geJ9Ic5oV+vUcb8f4b1bJ0?=
 =?us-ascii?Q?Ix6UV3pMI+a049HOmGN//GV19NCF6zAqBeEy43Gwhhq3cMw4iJBIyNGXOddY?=
 =?us-ascii?Q?azgiNEqWUoj7x6MMqZTBuADM5s+Nf+fJKp795+Zhugkydmd9P7dX95QgD8V4?=
 =?us-ascii?Q?hYflsAeaFyw1K1Da7lqD8O5Qn+Bxv0bxANvEIiZK3AWClCaGVq7zqWWHTgoZ?=
 =?us-ascii?Q?ztyBlSC/BA4kgXppjNgJ5HlqwKU6DZpJaZdOJthJ1IceOREb9jHN0FPDXTqv?=
 =?us-ascii?Q?cFNGg8YjXSdO3yZkX3rfX9UPul6sXSyi+I8/ovJTga6ddmIGZAZ3mvaOZQDR?=
 =?us-ascii?Q?IEfu47OIkjoqKhvELBA54F9y7XTz850m8FGP8SdwVxJ8d7g2jDGwM8t65wkN?=
 =?us-ascii?Q?UXIzKGLHy0gCkCICx6Rq3PLCSDys/V9KPegbP8auDt4V1Mp77a0CpyDgvgmB?=
 =?us-ascii?Q?3vPdqCdhtxDmrXNJw6IT/3R3Wjp9ezFkrQN95Ax1139etfpywGo7uMoaIP5K?=
 =?us-ascii?Q?Rf7fbxQODXLf3CBjnpEPEB/zrLosLhMPfSxb60PTmn781SxsEl/5UNqOYweD?=
 =?us-ascii?Q?zSQkQpS4DtbKVNZk9Lz1Ga19XcWgnF7JshW8pGXio/FprBij1ZOb4YLflVoH?=
 =?us-ascii?Q?RW/sF3Z65pzAs9jQty0pKRRc5OWPmYno0gFsY8mKzYChiUzKY40u3WffRW5f?=
 =?us-ascii?Q?cnjwsJ4dYhw+HKD1aYWtH0p5VPOZttzAQZYH9JZFjEtKJ7v1WrBptz/CmIzb?=
 =?us-ascii?Q?uwz0ug3fjYXO0pwiyodQ5U70xqYSXKa6MkBdr852C9v82eXVn9tOXcK5IVDm?=
 =?us-ascii?Q?qu+mOaTUP+2vcggKetXIBNd9xCOgHZuI1NXNP4i1BSPwq3SS0CMJ9zLzfAAL?=
 =?us-ascii?Q?rc9UQnWlwmfD7/wTtgEAK1/1BTSgvNY=3D?=
X-Exchange-RoutingPolicyChecked: UYk0IShNCx1csvRhUY2MfQqDEpL1EQQKlQi+PwHJsFJRVL8mLXhFIx9LcMIK1aqKPHJ0WxJqkBlesjkJ5Wc3q1KQ5dHW1ritkmDDBj4PyRZ5ukC/7/Lu2TJmvmqUUwEXHEfU2nrSD9EDagZIo7lez2g3wpajJZpQUWPvRoclGUZkm1q/WsIHYmPabQIhKOuHb1bGZvcqK+3Cg4Y6lxgVLgpkM2alY3YwUI58l6cMG9IokJRSs1M8RIGJ0g9JyLybcezephiCxjh7qANBzMXx+eQJyMcptobM1enjtAjHRl05/nrF7ryBxBAZzOBa9KOU3pdJL04x8rINgSYSWnJzoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 51b6d3d1-93c5-4c61-67eb-08df5549577b
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:36:00.0305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4u25IPrEVEVPwYJS7j4kRYwnV20AGbAsnXgVGq6ZfnSmpc/wrRWAVLxGFeqPP5o6KGfskVQTUr7zb1hCyTrf760iIW/0MfITUajPi3mUwbE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6331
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

On Sun, Dec 06, 2026 at 06:44:35PM +0000, Mandal, Anurag wrote:
> > -----Original Message-----
> > From: Mandal, Anurag <anurag.mandal@intel.com>
> > Sent: 06 December 2026 06:40
> > To: dev@dpdk.org
> > Cc: Richardson, Bruce <bruce.richardson@intel.com>; Mandal, Anurag
> > <anurag.mandal@intel.com>; stable@dpdk.org
> > Subject: [PATCH v2] net/e1000: fix VF multicast hashes never removed from
> > MTA
> > 
> > The igb PF set each VF's multicast hash bits in the shared MTA but never
> > cleared them, and saved the list in vfinfo[0] regardless of which VF sent it.
> > Hashes a VF dropped therefore stayed set, even after an empty list or a VF
> > reset.
> > Conversely, setting the PF multicast list rewrote the MTA without the VF
> > entries, so the VFs lost their multicast groups.
> > 
> > Store the list per VF and rebuild the MTA from the PF shadow list plus all VF
> > lists on VF list update, VF reset and PF list update, similar to Linux kernel igb
> > driver.
> > VF messages are handled in the interrupt thread and PF list updates in the
> > application thread, so serialize them with a per-port lock, and write the MTA
> > once on PF list update so that unchanged VF entries are never cleared.
> > 
> > Bugzilla ID: 2081
> > Fixes: be2d648a2dd3 ("igb: add PF support")
> > Cc: stable@dpdk.org
> > 
> > Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> > ---
> V2: Addressed Bruce Richardson's feedbacks
> - lock VF/PF multicast list changes and the MTA write against
>   the mailbox handler
> - program the MTA once on PF list update instead of PF-only,
>   then merged 
> 
> >  drivers/net/intel/e1000/e1000_ethdev.h |  6 ++
> >  drivers/net/intel/e1000/igb_ethdev.c   |  6 +-
> >  drivers/net/intel/e1000/igb_pf.c       | 77 +++++++++++++++++++++-----
> >  3 files changed, 74 insertions(+), 15 deletions(-)
> > 
AI gives a warning when it now reviews it. Please review and see if this
needs to be corrected before patch is merged:

After a PF restart, multicast reception depends on the next VF mailbox
event. igb_ethdev.c:1326 reinitializes the hardware, which e1000_base.c:75
with E1000_WRITE_REG_ARRAY(hw, E1000_MTA, i, 0);. The PF shadow survives,
but start does not replay it. The new igb_pf.c:251 later executes
memcpy(mta, hw->mac.mta_shadow, sizeof(mta));, so a VF reset or list update
can unexpectedly re-enable PF groups that were absent immediately after
start.

Clearing the hardware on start predates the patch; restoring PF groups as a
side effect of an unrelated VF event is new. Replay the combined table
under mta_lock during SR-IOV PF start, before enabling receive. The
regression check is that an unchanged PF group has the same reception
status immediately after restart and after a VF submits an empty list.
