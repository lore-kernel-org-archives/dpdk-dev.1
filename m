Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3C3606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lCt//NzX
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C71F340169;
	Tue, 15 Dec 2026 12:14:30 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id 14FDE400FE;
 Tue, 15 Dec 2026 12:14:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797333270; x=1828869270;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:mime-version;
 bh=svDQz30bJIz3W9NS2LAU+fohGWE/Zd6E+q/jjLVzX7w=;
 b=lCt//NzXq7Wrbz3eVNODIGlQH5DvqZ4/QFuEXiYNIA7bu0ztZcUi9LpS
 xtpzDpWPdme7ZXLPvpBCznyi1vuSSzoMoZrHG2H5r+HzZBaqksIoVwNX+
 US6B7mWJjKv4bqjrIwe5MjYdG6xFEFRaXOXbYLxZAecJr4tAzr8iZ4Eyi
 mochnNW44V4x+rEfNSn+RSLuR8bWkPk8phIfKSoqRSlbx42ulcO5wGNQI
 m/dSj6kLi+7sgbJNrOXGTuQkf6ihd1uEiXt1KWY6K3+evrZFTnzgoVM9W
 PpVc8sf4bRDrmmEzgO4on+/Cww3OEOB/F1qRA8BRGRzl8uagRBnZxwc1t g==;
X-CSE-ConnectionGUID: yqhEvwSOTmyWxkpGK0ozuw==
X-CSE-MsgGUID: FhkOTG4qRRS/LF/rHj3L3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6256454"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208,217";a="6256454"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:14:27 -0800
X-CSE-ConnectionGUID: WppRfz2ITJq0gH8P07ID4w==
X-CSE-MsgGUID: 0y2fgtHYS3qmb09DWcnKHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208,217";a="18621737"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:14:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:14:26 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 03:14:26 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.8) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:14:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DMnU8tMu2Ozzf/R1KX4ld1rup1CVLWAXLTAomQpT+wAY04j+Qbx9UnWYuM4Bk9Y3PU+iz+4xph+Zo8UVGg1tgAmbNUv3qX6MpWZ0fsxong0bcmRcGc7in06Mrr29WAOSy+or9pj2RLjRwmHJMue/NFo30VcUgFbiZimWW2EgqEgq3HbadVcd25P3yf6bP1nNIvjEmxXgbRqrcxwE04RYNRP5dxn+oApe264RPUcPCAAH03O9WYG2mQKWjqLv2N6aLP3wvW9NUikEyCfv8yq50yxQWElbx7Jo8el/MT9HRXP41lfdh2+arrcN3nybULsH7wGHWyZJol1qhQE6uB1Fpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=svDQz30bJIz3W9NS2LAU+fohGWE/Zd6E+q/jjLVzX7w=;
 b=UJjlRHtF8/EQpuJd7zJDhHs26vcMp0H24aoakNICU54dtJRo+EaXVIS5UYvlbTPGvKkX/79TFVCKG3X7zbFTKHanGdjSnwEZ6C9kmhC07laeTL6dvv0c88QrYZ0y3kc+nBinVs4iKE7sJgPYCHFkDhnbTy/5iFnFvt3M1axbdoAMMjVBDVjTI9IHG07GqCShp2lNsv9VPSdzV64dWX4S6Dfjy66p+6UQvtaYVzwUVoopfqBa9hhyEdbeP69Hi3OH5AlcrEVvd8qHnPNGuk6i3ZPVh63++hUTHu1IYfMO0NcCC/sGGAW3qtYCKM5a0gaNKfpdnqikN0iqYlRZOBvU8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LV2PR11MB6045.namprd11.prod.outlook.com (2603:10b6:408:17b::20)
 by IA1PR11MB8175.namprd11.prod.outlook.com (2603:10b6:208:44f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 11:14:14 +0000
Received: from LV2PR11MB6045.namprd11.prod.outlook.com
 ([fe80::1f72:3d49:b6ba:91ae]) by LV2PR11MB6045.namprd11.prod.outlook.com
 ([fe80::1f72:3d49:b6ba:91ae%6]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 11:14:14 +0000
From: "Ji, Kai" <kai.ji@intel.com>
To: "Nicolau, Radu" <radu.nicolau@intel.com>, "dev@dpdk.org" <dev@dpdk.org>
CC: "stable@dpdk.org" <stable@dpdk.org>, "stephen@networkplumber.org"
 <stephen@networkplumber.org>, Akhil Goyal <gakhil@marvell.com>, Fan Zhang
 <fanzhang.oss@gmail.com>, Sergio Gonzalez Monroy
 <sergio.gonzalez.monroy@intel.com>
Subject: Re: [PATCH] examples/ipsec-secgw: remove dead code
Thread-Topic: [PATCH] examples/ipsec-secgw: remove dead code
Thread-Index: AQHdd15IZCUFDv31R0iV+fdbBFqr+7deG/3e
Date: Tue, 15 Dec 2026 11:14:14 +0000
Message-ID: <LV2PR11MB6045FF7D141C0277B2A73E92815F2@LV2PR11MB6045.namprd11.prod.outlook.com>
References: <20261118130951.3254687-1-radu.nicolau@intel.com>
In-Reply-To: <20261118130951.3254687-1-radu.nicolau@intel.com>
Accept-Language: en-GB, en-US, en-IE
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR11MB6045:EE_|IA1PR11MB8175:EE_
x-ms-office365-filtering-correlation-id: 975ed841-26ea-42a5-f5ca-08df5a9c8d92
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|42112799006|18002099003|22082099003|38070700021|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261021135927099003|261028144727099003|6133799003|11063799006|56012099006|8096899003|3023799007;
x-microsoft-antispam-message-info: D+ea+vi2UsbZezwvxoghOHxZHcl50a+/Oa93cIm3u5ESjATM4+eYiuShIIgvnqwc06fyPgFJt2MihOFixJrm3/bPxRS1qspc9iI27fGlnAwdQk6/Wxs26e3XYhEfRdPiknxG5GgilLpThkiE+YJ5IL8rQs5j1VawfA4hu3n6K9HMx1iGh6xQ3e5RfMdtd3Q1PSaB0QV7ZhP7TyVH6UnQcuAsDK3OcahdlldDbSAVlQxwN71NzZLlHZhrTu943BtllWl1qzkrSAIpZMg2aKy6n52uOGViREU8gWULXIyL/c+QQVvQrA5SigcZL7Wn0RR6UlrH5z3lEcV7zxXRjihymNetdwzJ9K7BbtIb7sHig5hBUBqk0KF0MIroEnTFJs4Zq2/jfyxuUvNPQiwnfph9wv6/zXi5qtTTCcLxkQY9V5E4KOwflXGXOTZOawDqQTf+GczBEwth0SohIHICNKpvvz4z0n9IBF/pzbF7wTuNgVVFpTnjkEl79rPmYEO7SDdfx8N6sEM+uL1041Yjl25esyMZ23VzvYRJiY/JYrYziExb7RdM+FyQHyM4OAYjuC1RYRVUAwIY8ocFEGat7htGaAFhqQ5FjsBWvAN2EJqjSZFL8bCu8KxCqMdPky0d74ElgOgK/Pt+23p8ZhR5DB0un7jiOPdbzNDaP9rv7fv78f2nf6MCMQKW4Vns7OaDyIrh7wFK43Iu3TtymkQQOB2VDIGxnRUmZOSeqZRZcXHBYI0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6045.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(42112799006)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021135927099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7fXLyW5QKkVHI8jBvHvCbxkWn/hD+vfB8nYTxgv9hseU+9Hk1527ztXmLuje?=
 =?us-ascii?Q?2ATwNNBa20FHDx+DF9h/Vq9tWkgRg/2VrVPtIUM2Qluce/AAE5rKkmxf9aHu?=
 =?us-ascii?Q?oeuMAtOJrwhJPZ7URBv7soNyd5Meq/o/QgKr/t8kobqkR2E81cY1qGs7huxm?=
 =?us-ascii?Q?4B9VtVN50UCiV1rza119u1qJnG+uzeqS1hfD5fTXptPlQL9a1yiOkmrYdq/P?=
 =?us-ascii?Q?I9LqW2Epc2nNpKY5jaXP0VDjux0JMj4DBrowG01krmBQcOiSir/J6pz7/4P6?=
 =?us-ascii?Q?DMdTFpxadcernskDzvEpvfw7/O82nfSWg1U00BysvhcNSRtaoW7y/HO5aWWm?=
 =?us-ascii?Q?vxRzsRaRbWkQWRiWi22J5vMV0vYoV5R1coLpsFWFEM2JVwjTNcBrZ5kxTZEQ?=
 =?us-ascii?Q?GwBedwyQBvFyHwhOEPSRfRNAGseDw+zJtGxhLkSBg1t8vqS68b06TyLf9ykY?=
 =?us-ascii?Q?xw8Cs4SwmgyIYEHpgXfjuV1pWNLQX2xgZGmIRMfvmqpcJCftagGPxpPMxeMP?=
 =?us-ascii?Q?boN882DA2aib5Hg3b8aRlJTRNyQi6fIeA3Tu9cLaf6Xo0RHujFMGDe7fJoJH?=
 =?us-ascii?Q?NjTceCvkqTMglgR1f1+6v/Iigdyr5/9pLRN58HPMO8BDN2Zwh2L0ZZcfmFuU?=
 =?us-ascii?Q?3nH7iIVl2UargSm9l6V1rbnP8NB4xjuHeBSYZq7imjzjZl7CuIvLiQGJnE3s?=
 =?us-ascii?Q?ut5qw7EQc6pJmFWXog1qxyI7nl3aGk3VnG6AUbn3Ti9+BUWkFsX/ouqh11s7?=
 =?us-ascii?Q?gf2tMLXZgpWC6Ecp3MHgAoiade6gNlcnJro1HnxyP4P5FZOLKoLd5Jn/04kU?=
 =?us-ascii?Q?FqxIQv4eMud/+m/L2iL0DVH/YTtyTI52RViQiHN1oPGOBYf/fqcb0XCuLron?=
 =?us-ascii?Q?2MUFZGfXdRx8UhVLkevxTPBbANXEbswwevGRttQjb+lzrdGYmo/DOHEPA6dC?=
 =?us-ascii?Q?bkKBOeEmAKOLobs0JPyuioCkylF+gAmFxVT9HVddGIu/mAIM/pZq1nnYXvlu?=
 =?us-ascii?Q?09IH9j3SbTBNee/VuBpFzJHdnn2qqeNK/Yn6bfn2eJdxpcxlEi6LyyLYa6bu?=
 =?us-ascii?Q?vuKl8WTAlrlIf5R5EGB/s93uoggMrRqa1miSQ36LOGE8TTwFVSHWlw0DOCvL?=
 =?us-ascii?Q?UGgO4GpygJLhLdLVs8KnLK6Su5l/JigARJIJ77znHjHiL5zDUwX45KMi8XAO?=
 =?us-ascii?Q?gEt9cisnyWNKWhgj7uYY8009QcEU+6avyu+pyFkBdBWBaeJjBtyij7KLWV9x?=
 =?us-ascii?Q?UkbrWi+qp+pJXMHrsvEIACv+n83Wn+IbeHWt8fAPi1QZz9YImr9W1oKj4vIV?=
 =?us-ascii?Q?OVIT5On7WVSAj3Gj1G/jFCMQa7FFVhZxa1fPdma/YQEU2qOIwGBzSYzK1pdT?=
 =?us-ascii?Q?O9F3GOefCOEB04ukynZ7tYDf0hm3Px1XvmHcMsYu9T1NA5b9FGtWFN2wPOUt?=
 =?us-ascii?Q?ZD9d5XmPt+9pbLtR8SHGoMbCTqGJN/pVzf9NTLm2lBkjTLjo2Ef9331i3P2k?=
 =?us-ascii?Q?Yz5+9eI7wAj0HGlpbXHhp/HyoSMyoweWJpxH9q0nLGR8ctUL5q4zUgt44EsP?=
 =?us-ascii?Q?pXe0LG3uFQWfBi7RMuT/ko6qXJQCBLQ4pbimMXdUjfxLUqVQfXqJ+D88Wjnf?=
 =?us-ascii?Q?jY9C1vXNSJbBDLsb3TnAq7g4R34EaRK86834Swq5jzjtkoI3GfPuGcULSXpv?=
 =?us-ascii?Q?o30RVsziQRRS7Lhe+SDSSAn0yjcQojTOT3m8tGChPDp7sz8SKXk2B94lO8Xt?=
 =?us-ascii?Q?zc15mvSC0OE0SiZYYFrgqS9L82lpxVtxBwgTnAVMeoTdlO0AthuxowKebdiJ?=
x-ms-exchange-antispam-messagedata-1: tWipQR/9/DAR5w==
Content-Type: multipart/alternative;
 boundary="_000_LV2PR11MB6045FF7D141C0277B2A73E92815F2LV2PR11MB6045namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: j4Sy7Azcr10MFUVglgwi55hiipH2L4JLaQZNh8peWBrQUgzsQJajewXEFrzQWs5z+TMjoxMdsB166RxIPFlNSEadUfxUrSP5s16Gb2vuTDM7Jvi4Pf8TJus7ifngFMl2aXiGu5QT/jB89BaWKC1xuVSwfxZmVyrVd/bRph9XXPGuYTYMdw5YOkD2eVeF1GewuUBe17o/s3/zjXCKny8bSQdItSPNTgsTgUdMshHp5mHK6veDcn+QX9KklcuGKWCNFkw7OZtdmlc+qDoIYBcQWH0GsSQ2g/FTHiFKZy86GNyKN/PeBv1lx08U9gYytsT/MUn6wfVBss3L5QT6y8JzQw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6045.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 975ed841-26ea-42a5-f5ca-08df5a9c8d92
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:14:14.5425 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UEjJ1q10ADgCXjzUJRROjQtqw6XZ09km5ezofUNdv+Ol1BrkN2QeRq3DobyeoKhFZPgLhZZCsA1zt7I1qhYe4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8175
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_LV2PR11MB6045FF7D141C0277B2A73E92815F2LV2PR11MB6045namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Acked-by: Kai Ji <kai.ji@intel.com>

________________________________
From: Radu Nicolau <radu.nicolau@intel.com>
Sent: 18 November 2026 13:09
To: dev@dpdk.org <dev@dpdk.org>
Cc: Nicolau, Radu <radu.nicolau@intel.com>; stable@dpdk.org <stable@dpdk.or=
g>; stephen@networkplumber.org <stephen@networkplumber.org>; Akhil Goyal <g=
akhil@marvell.com>; Fan Zhang <fanzhang.oss@gmail.com>; Sergio Gonzalez Mon=
roy <sergio.gonzalez.monroy@intel.com>
Subject: [PATCH] examples/ipsec-secgw: remove dead code

rte_panic() does not return, so the goto statements following it
in parse_cfg_file() and the error_exit cleanup block are unreachable.
Remove them.

Bugzilla ID: 2144
Fixes: 0d547ed03717 ("examples/ipsec-secgw: support configuration file")
Cc: stable@dpdk.org
Cc: stephen@networkplumber.org
Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 examples/ipsec-secgw/parser.c | 40 +++++++----------------------------
 1 file changed, 8 insertions(+), 32 deletions(-)

diff --git a/examples/ipsec-secgw/parser.c b/examples/ipsec-secgw/parser.c
index 29c4d3cb3d..fda6384e5a 100644
--- a/examples/ipsec-secgw/parser.c
+++ b/examples/ipsec-secgw/parser.c
@@ -434,15 +434,11 @@ parse_cfg_file(const char *cfg_filename)
         uint32_t line_num =3D 0;
         struct parse_status status =3D {0};

-       if (f =3D=3D NULL) {
+       if (f =3D=3D NULL)
                 rte_panic("Error: invalid file descriptor %s\n", cfg_filen=
ame);
-               goto error_exit;
-       }

-       if (cl =3D=3D NULL) {
+       if (cl =3D=3D NULL)
                 rte_panic("Error: cannot create cmdline instance\n");
-               goto error_exit;
-       }

         cfg_sp_add_rule.data =3D &status;
         cfg_sa_add_rule.data =3D &status;
@@ -460,12 +456,10 @@ parse_cfg_file(const char *cfg_filename)

                 line_num++;

-               if (strlen(oneline) > 1022) {
+               if (strlen(oneline) > 1022)
                         rte_panic("%s:%u: error: "
                                 "the line contains more characters the par=
ser can handle\n",
                                 cfg_filename, line_num);
-                       goto error_exit;
-               }

                 /* process comment char '#' */
                 if (oneline[0] =3D=3D '#')
@@ -478,47 +472,37 @@ parse_cfg_file(const char *cfg_filename)
                 /* process line concatenator '\' */
                 pos =3D strchr(oneline, 92);
                 if (pos !=3D NULL) {
-                       if (pos !=3D oneline+strlen(oneline) - 2) {
+                       if (pos !=3D oneline+strlen(oneline) - 2)
                                 rte_panic("%s:%u: error: "
                                         "no character should exist after '=
\\'\n",
                                         cfg_filename, line_num);
-                               goto error_exit;
-                       }

                         *pos =3D '\0';

-                       if (strlen(oneline) + strlen(str) > 1022) {
+                       if (strlen(oneline) + strlen(str) > 1022)
                                 rte_panic("%s:%u: error: "
                                         "the concatenated line contains mo=
re characters the parser can handle\n",
                                         cfg_filename, line_num);
-                               goto error_exit;
-                       }

                         strcpy(str + strlen(str), oneline);
                         continue;
                 }

                 /* copy the line to str and process */
-               if (strlen(oneline) + strlen(str) > 1022) {
+               if (strlen(oneline) + strlen(str) > 1022)
                         rte_panic("%s:%u: error: "
                                 "the line contains more characters the par=
ser can handle\n",
                                 cfg_filename, line_num);
-                       goto error_exit;
-               }
                 strcpy(str + strlen(str), oneline);

                 str[strlen(str)] =3D '\n';
-               if (cmdline_parse(cl, str) < 0) {
+               if (cmdline_parse(cl, str) < 0)
                         rte_panic("%s:%u: error: parsing \"%s\" failed\n",
                                 cfg_filename, line_num, str);
-                       goto error_exit;
-               }

-               if (status.status < 0) {
+               if (status.status < 0)
                         rte_panic("%s:%u: error: %s", cfg_filename,
                                 line_num, status.parse_msg);
-                       goto error_exit;
-               }

                 memset(str, 0, 1024);
         } while (1);
@@ -531,12 +515,4 @@ parse_cfg_file(const char *cfg_filename)
         sp6_sort_arr();

         return 0;
-
-error_exit:
-       if (cl)
-               cmdline_stdin_exit(cl);
-       if (f)
-               fclose(f);
-
-       return -1;
 }
--
2.52.0


--_000_LV2PR11MB6045FF7D141C0277B2A73E92815F2LV2PR11MB6045namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: &quot;IntelOne Text&quo=
t;; font-size: 10pt; color: rgb(0, 0, 0);">
Acked-by: Kai Ji &lt;kai.ji@intel.com&gt;</div>
<div class=3D"elementToProof" style=3D"font-family: &quot;IntelOne Text&quo=
t;; font-size: 10pt; color: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Radu Nicolau &lt;radu=
.nicolau@intel.com&gt;<br>
<b>Sent:</b> 18 November 2026 13:09<br>
<b>To:</b> dev@dpdk.org &lt;dev@dpdk.org&gt;<br>
<b>Cc:</b> Nicolau, Radu &lt;radu.nicolau@intel.com&gt;; stable@dpdk.org &l=
t;stable@dpdk.org&gt;; stephen@networkplumber.org &lt;stephen@networkplumbe=
r.org&gt;; Akhil Goyal &lt;gakhil@marvell.com&gt;; Fan Zhang &lt;fanzhang.o=
ss@gmail.com&gt;; Sergio Gonzalez Monroy &lt;sergio.gonzalez.monroy@intel.c=
om&gt;<br>
<b>Subject:</b> [PATCH] examples/ipsec-secgw: remove dead code</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">rte_panic() does not return, so the goto statement=
s following it<br>
in parse_cfg_file() and the error_exit cleanup block are unreachable.<br>
Remove them.<br>
<br>
Bugzilla ID: 2144<br>
Fixes: 0d547ed03717 (&quot;examples/ipsec-secgw: support configuration file=
&quot;)<br>
Cc: stable@dpdk.org<br>
Cc: stephen@networkplumber.org<br>
Signed-off-by: Radu Nicolau &lt;radu.nicolau@intel.com&gt;<br>
---<br>
&nbsp;examples/ipsec-secgw/parser.c | 40 +++++++---------------------------=
-<br>
&nbsp;1 file changed, 8 insertions(+), 32 deletions(-)<br>
<br>
diff --git a/examples/ipsec-secgw/parser.c b/examples/ipsec-secgw/parser.c<=
br>
index 29c4d3cb3d..fda6384e5a 100644<br>
--- a/examples/ipsec-secgw/parser.c<br>
+++ b/examples/ipsec-secgw/parser.c<br>
@@ -434,15 +434,11 @@ parse_cfg_file(const char *cfg_filename)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint32_t line_num =3D 0;<b=
r>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct parse_status status=
 =3D {0};<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (f =3D=3D NULL) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (f =3D=3D NULL)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; rte_panic(&quot;Error: invalid file descriptor %s\n&q=
uot;, cfg_filename);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; goto error_exit;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (cl =3D=3D NULL) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (cl =3D=3D NULL)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; rte_panic(&quot;Error: cannot create cmdline instance=
\n&quot;);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; goto error_exit;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cfg_sp_add_rule.data =3D &=
amp;status;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cfg_sa_add_rule.data =3D &=
amp;status;<br>
@@ -460,12 +456,10 @@ parse_cfg_file(const char *cfg_filename)<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; line_num++;<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (strlen(oneline) &gt; 1022) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (strlen(oneline) &gt; 1022)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rte_p=
anic(&quot;%s:%u: error: &quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;the line contains more cha=
racters the parser can handle\n&quot;,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cfg_filename, line_num);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto error_exit;=
<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; }<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; /* process comment char '#' */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; if (oneline[0] =3D=3D '#')<br>
@@ -478,47 +472,37 @@ parse_cfg_file(const char *cfg_filename)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; /* process line concatenator '\' */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; pos =3D strchr(oneline, 92);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; if (pos !=3D NULL) {<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (pos !=3D one=
line+strlen(oneline) - 2) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (pos !=3D one=
line+strlen(oneline) - 2)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rte_panic(&quot;%s:%u: error: &q=
uot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; &quot;no character should exist after '\\'\n&quot;,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; cfg_filename, line_num);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto error_exit;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *pos =
=3D '\0';<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (strlen(oneli=
ne) + strlen(str) &gt; 1022) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (strlen(oneli=
ne) + strlen(str) &gt; 1022)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rte_panic(&quot;%s:%u: error: &q=
uot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; &quot;the concatenated line contains more characters the pa=
rser can handle\n&quot;,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; cfg_filename, line_num);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto error_exit;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; strcp=
y(str + strlen(str), oneline);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; conti=
nue;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; /* copy the line to str and process */<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (strlen(oneline) + strlen(str) &gt; 1022) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (strlen(oneline) + strlen(str) &gt; 1022)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rte_p=
anic(&quot;%s:%u: error: &quot;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;the line contains more cha=
racters the parser can handle\n&quot;,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cfg_filename, line_num);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto error_exit;=
<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; }<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; strcpy(str + strlen(str), oneline);<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; str[strlen(str)] =3D '\n';<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (cmdline_parse(cl, str) &lt; 0) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (cmdline_parse(cl, str) &lt; 0)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rte_p=
anic(&quot;%s:%u: error: parsing \&quot;%s\&quot; failed\n&quot;,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cfg_filename, line_num, str);<br=
>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto error_exit;=
<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; }<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (status.status &lt; 0) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; if (status.status &lt; 0)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rte_p=
anic(&quot;%s:%u: error: %s&quot;, cfg_filename,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; line_num, status.parse_msg);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto error_exit;=
<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; }<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; memset(str, 0, 1024);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } while (1);<br>
@@ -531,12 +515,4 @@ parse_cfg_file(const char *cfg_filename)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sp6_sort_arr();<br>
&nbsp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
-<br>
-error_exit:<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (cl)<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; cmdline_stdin_exit(cl);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (f)<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; fclose(f);<br>
-<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return -1;<br>
&nbsp;}<br>
-- <br>
2.52.0<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_LV2PR11MB6045FF7D141C0277B2A73E92815F2LV2PR11MB6045namp_--
