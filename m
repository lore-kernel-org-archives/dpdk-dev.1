Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9194606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T/1XiEOs
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 361054062C;
	Fri, 18 Dec 2026 16:41:47 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id DC9C24060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 16:41:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797608506; x=1829144506;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=iWIsn6j8/cJucZg0nTF5zmpna2R8dIjFKiW1PWAcqMk=;
 b=T/1XiEOsyH62Eg7+iUXQ0JssGwa5s8/DkJo+mgaRY1YJ0fGcQN8Czoz7
 oK1uNS21OeSwXb35b1K3ssbsCNM3PQGrIxN9BsQYnehu+S4B0MpjDTWz1
 KOaFdrI5kh0a5uXYNo032vKwbdVJLro0iS69YqqdEWRuf5qyqOMHYIwW5
 8UOTSJpNAFzDO5E26AsaHNkOKhwB1hJlS6FVORGwmoGO5oRxFZeKBKKHT
 hU34+AsmDkrSIhjVYeJHsNXSw+nAG4M49ntuIEm34Da7jg8D3LiE5uOyi
 1pPPoDkiHWWPZqTCoyujHcZgEksI5Li01dqbVtJA3Pbo/s/Z7lMWa86EB A==;
X-CSE-ConnectionGUID: tcf86YNvQwS1PP4DFwdAVw==
X-CSE-MsgGUID: RFV0qZr4SqCPMTs3uPBjxw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6651215"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6651215"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:41:44 -0800
X-CSE-ConnectionGUID: /zgFSlusS/280rkjpnoN7w==
X-CSE-MsgGUID: BI/LHSpfTTqyRYX+WjuJuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17796375"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:41:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:41:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 07:41:43 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:41:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AMPoYtoN3SFBpUc9LxPFRhrPPEDjZ1bO9+WoVeUrkm4LiMZcZBLors3Whgk8sovcqrgWg5fLQZ62pgGRA1RlqjWk/X5uYTt9szbs+jqTOhT6McGJV9Xyklk2N92Vgcxc1Q5GWvqr7Bjw+GZWxkVlWvODumZLJualiJbeQpzcBIWSxlIJ9tc+pB3eD27+9iLfqoQIPJlvXxyl7gmkRYFAi4HQyX3pI9c4o+Am/PWw2ubxGXsRz8YqWXdP9tnIP6JLWQ9BbnGsMpOvdKVZhJIC1FNXuzLhdBQhftR6piQYYiK8Zqv1MOTUFVvqYE67ER2x60DfhNoiX2zxcUfO1BgalA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iWIsn6j8/cJucZg0nTF5zmpna2R8dIjFKiW1PWAcqMk=;
 b=RNV0TX5RM7OKv8LOjZxAnoGRYfK6p92Jh3QUunPSj79KIWiDnjJt5TKCCHl+nKRBbjJ18K2fTsYiZc+LzevbMnW7DQEoxcJOxiVDqH2L5CrtktLbfdXsjXp5K3M+Gd3qk3+Tp5Fcg/6oYGu9d4aUDB1zrCopgN3W162KKuwFt3pUku051r8WMkk9DhiAwXg6iUO4ItbVyOwV7fplQakuuM6M46KqBZhJVousw1L7nGLhs1HdwWbwZaADMD89sUMxSu1M3j00X3uqZW4UkzZ4lJWLPhb+oIHymT7KgAxxdHifhxMA0gMGKUQ2A1ZXHQM9G+1pHUJqFpQUT91GN6OdgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB8066.namprd11.prod.outlook.com (2603:10b6:806:2df::18)
 by DSVPR11MB9719.namprd11.prod.outlook.com (2603:10b6:8:352::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 15:41:40 +0000
Received: from SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9]) by SN7PR11MB8066.namprd11.prod.outlook.com
 ([fe80::983e:d43f:94ff:21f9%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:41:40 +0000
Date: Fri, 18 Dec 2026 15:41:34 +0000
From: Bruce Richardson <bruce.richardson@intel.com>
To: Radu Nicolau <radu.nicolau@intel.com>
CC: Anatoly Burakov <anatoly.burakov@intel.com>, <dev@dpdk.org>, Akhil Goyal
 <gakhil@marvell.com>
Subject: Re: [PATCH v1 2/9] examples/ipsec-secgw: destroy flows before
 security sessions
Message-ID: <ayVULg6NtzsSkjnb@bricha3-mobl1.ger.corp.intel.com>
References: <cover.1797602093.git.anatoly.burakov@intel.com>
 <6034298eebf4bc02d15738631c8098bce431ab8e.1797602094.git.anatoly.burakov@intel.com>
 <ayVExQzeA7EfEYlG@bricha3-mobl1.ger.corp.intel.com>
 <7334f65e-5ae9-4f7e-9b64-db218c95bb60@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7334f65e-5ae9-4f7e-9b64-db218c95bb60@intel.com>
X-ClientProxiedBy: DU2PR04CA0088.eurprd04.prod.outlook.com
 (2603:10a6:10:232::33) To SN7PR11MB8066.namprd11.prod.outlook.com
 (2603:10b6:806:2df::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB8066:EE_|DSVPR11MB9719:EE_
X-MS-Office365-Filtering-Correlation-Id: 94a2ff75-07d0-4e02-ce12-08df5d1d68a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: XzeTZwxA0Blsb3TOOjzeECc9QYBd+/OcJX6ZpIkjGCKHHewec1LWuafj1bwfC9BzMPksSy5N8LmPAUpGV/xB8N6ak7UQp8zh2lqO6Y1yPITpu0/UG1mjY1FXzEoQxbGEeaVDsowL0GujRqieAvLMb76Vb+OYvyKuHXYFDsqugV5BvfWNdSwMvkStJisf3EzvGX46PjrpiJoDylFa58GvQpR5JJSzPtRQovmm3bIYcl1fNh8A5ETgs+RohCr9hHRkUP5rX4Smx4V7YjCy6qZzOjULQIm7GtRlxRpXSxuE+UOS1HvCM1Zo8dqHXDNOrrIJuQKbjDzsKTEZv6nleTo+BG4FU1NlI6EuO/lAKIu5cZSNnnxpwl6S0LRN7COkbr7KTO2nL6vATLucRm8uCQ6kdbFTTsEAUQOqyWBtr++0iE0nH79xC04FP/V+tU3oEc5zsjJKcWOUV8K+rYbOhKZFJXu1KQi2PEQEyX3mfbcj6RC/oMbKmiRLKDDaJjgf12RDvPIeV4Rxc1qr689pwYn/UKvQjRBcTtyJ6F6z0EmsDvFuHZxQzE5V5fEmq5QuKhy5QcXkZAT8ik32K4LhqyqmhHSNFD7aWy/ckJx4OWVM3AO1uC0+uzp74KhTvkTCLiT2ciqEn2F1POzACEgkA3KqL6WToPJI6QpmBqJOM8Mfp9M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB8066.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AfzHstnMnLV6UbGHMxxJu1mAbjJCl7IApzw4FnYUb/KK7YjypXyyylq327Bi?=
 =?us-ascii?Q?ftu8ZnLE7vYmhS0VT8gLm+RPFX4Na9l/PYJavnSLiws73kYda3q2jc28Nr09?=
 =?us-ascii?Q?HNF7kDvVWE+XPIxCTMlux6M7rNbo4DsUavTUa22TT+GVP67cOeJFmGnFNZsB?=
 =?us-ascii?Q?au5SD8lO55hGhnxZf+LNcCgfDGZQ6s81Z/ekC3HM5RxI5YecyWf5Vj0EJEGd?=
 =?us-ascii?Q?zX16GKQL1qygOsywmpEyIPWPIJTzYmHkXKO3gfLWOJqu32+KgzfOUNbQhOVf?=
 =?us-ascii?Q?4GeKqqKMUIOqOd7gcqkQQSC+31R5AM6Olc1IrpgQWKoNQC2JEoG52K5+carC?=
 =?us-ascii?Q?1jxE0NfIH04ha2OtwI6X/QnLhAz/1R3n/NDrDFt3GW6a/x8IWRXIn7W4JXwZ?=
 =?us-ascii?Q?rRek89zJc5QAG5hpy4sIDwDhUTC5W0aZ1BJIDoURXiySGGlUWyhMEvBef5DW?=
 =?us-ascii?Q?7ZC2my48AWfFEf9dBkLBBeKwbaj8kRLmFZK/66Hfh6SAMEvbpNyxZF7hcpJC?=
 =?us-ascii?Q?zsWcNtXkdpzz1wYu4n1rCuxy5dIlh63qnUlWy4zbhqJJVikmNETrdAFrUeKz?=
 =?us-ascii?Q?1RfLjlAmE14iMKEAJ2eM98+uZLLYBmuEDlNZ8KUr8ymUvP4FsLqQ1UJnBWZZ?=
 =?us-ascii?Q?XHhwClRbbhZweDTpXkvXZR73j/VtZk2t50oiLbdYRJWkshG6oAegJpgRU63P?=
 =?us-ascii?Q?WVYiVYVDuL2CGpxHHZWTsy9Vrcun9SzRQqXY2E4V4dms3C9al6jTRgtTEIJH?=
 =?us-ascii?Q?n7TPKXOWtcNiJSM2sY8RnNHQzTfkpbUMF/YBEh3u5BOsvVovaLt4yPw2zBvG?=
 =?us-ascii?Q?Jku+8hT8rJ8/ITGSWg3RKiA6FVnz3szVx7yt1yPTZTOEhr7NepPluxb1YEpK?=
 =?us-ascii?Q?RQKPQ8HUdHiS+z/0OvwTRVdL67Ox06urE3abrqzlnKdcKl5rvLsQK+pn1NzB?=
 =?us-ascii?Q?WQiS6/LY6F4B4GXgh3xvWRLG1cdRdfcUrF7BNC3FkSGlpqTV4GeTwC05TX05?=
 =?us-ascii?Q?j78m7gGKqgixx/FZOZ9PQb6YUVTHbHnZkxkEirybiCSgPVzcy7z7jWToUHHD?=
 =?us-ascii?Q?6Fegtq9K3SBCHfKea9ID/M/sW86s8AWXR93fEFRv6gjMd+Yau9HhoLMvFyiV?=
 =?us-ascii?Q?vedkQQXfU+Bny4BIy7akwlvqSUPy96w7NjH0fE5b5t5W5g2WmKatf6r2qXRr?=
 =?us-ascii?Q?mzx7KfWB+FVi2j1nuZdOYbMZN42TNrg5zifACDYEOAqtzS7TIWzmO9UAfNpB?=
 =?us-ascii?Q?p4YQdfTlJRLKGiU1hiFSNXZVSSB5mUBEPpE7VTjMTrs1ozrvCyEeYJ12e7OE?=
 =?us-ascii?Q?TVtB3I7eqWUxMZPRpJGNG5bEeZulouA1itAA1Thl5afB9KpERGN3xHCjNn0Y?=
 =?us-ascii?Q?8d1sgqYGExlMQLais+htrHQ66dWQcuclV9GcjyUrqjwx2O2ZSHaqNwqd3hxt?=
 =?us-ascii?Q?iqNIeKROIV1r8fU9jFVgJ8bYuxQJGsAXMcRauPi5NyC0UI23x1HOezMqZ3y2?=
 =?us-ascii?Q?DLUOBLqJEEOeJTDIKQY3tcaeBlRY3cL6OIjE4tPoNq7TK81XbvJlhtid6BWO?=
 =?us-ascii?Q?6t/ga8XK2yYFo7guEFN/4Ob2kbC2y5YjTfyYG3P3Zqh7aTg+yPUKdsm7HytL?=
 =?us-ascii?Q?ZmbposwKuXm/ROvd6pSZZAp0NjzfXNn4T5wvB67rTSqgkUA9mg/iGDoEWttI?=
 =?us-ascii?Q?mkVBijaknQQTbYLfeW8WL3IjMMb9BlUPp8u6jItR3y+pJ/BZ5rmjkkPDJ3fG?=
 =?us-ascii?Q?jD6afGzx79b7C2n7Hw/FlBUMo+6bCGc=3D?=
X-Exchange-RoutingPolicyChecked: D5eDcMCfiC4RDDAu8nX3JtmLzE+ngWOOosF6eQ+kHibdYORYBYYOYn0+0fCAVW5mBRulhpFnpIxrODqRov3P8uENIVT5/rbr7/iC+kuoPPj5R/m6RvVa8/a1mB8JZ0Cd+V8WD1GC2EXdivA3YqAXdjMBoZZ6tF1QhmoJHHj6tbaS30+Omjy+fM6XqftKtQCSpkLtr5s9N382N217DEAY7GoSYeuOrf0eaaD5BrrfsJ5oI51uMqyj0X02dEM1g9C8QyYfYPDvOEKjrGQkAv3YlOrzZbkgPf/DoLGWqLCymgcEqOuW/gqsA4djEDw4idEqAe+MNMSq3MIOq5tIpaKCrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 94a2ff75-07d0-4e02-ce12-08df5d1d68a5
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB8066.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:41:40.3182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kCRP/86hiNHVdd7zgixVyCe2GK8HpDPkLSmO1nSnxJ3ezZUgF9uIw+Djjlh3a1Nx3OaaLPofXCZiLNSbvDqJ7ByP4YNzuAE//4+BYVq7V38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9719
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:37:33PM +0000, Radu Nicolau wrote:
> 
> On 18-Dec-26 2:35 PM, Bruce Richardson wrote:
> > On Fri, Dec 18, 2026 at 01:55:55PM +0000, Anatoly Burakov wrote:
> > > A flow with a SECURITY action still references its session during
> > > teardown. Destroy the flow before freeing the session, and keep the
> > > session if flow destruction fails so the reference remains valid.
> > > 
> > > Signed-off-by: Anatoly Burakov <anatoly.burakov@intel.com>
> > > ---
> > >   examples/ipsec-secgw/ipsec-secgw.c | 13 +++++++++++++
> > >   1 file changed, 13 insertions(+)
> > > 
> > Is there any way this can be enforced in the libraries? While we can fix it
> > in our application, we can't guarantee that end-user apps won't make the
> > same mistake.
> I don't think we can, IIRC flows and security sessions don't necessarily
> have a 1:1 relationship, and they are created and destroyed independently.

Should we/could we add a flow-reference-counter to sessions so that a
session can know if it's being used by rte_flow rules? That should allow us
to report an issue with trying to delete a referenced flow, while also not
mandating a 1:1 relationship.

