Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED79606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LfyY+1LW
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5555440190;
	Tue, 15 Dec 2026 12:11:42 +0100 (CET)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by mails.dpdk.org (Postfix) with ESMTPS id 41E63400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 12:11:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797333101; x=1828869101;
 h=from:to:subject:date:message-id:references:in-reply-to:
 mime-version; bh=9UA7T+U4EzWVXjRYpGxtxA7TibsuRWd4tCbx+C/tQ04=;
 b=LfyY+1LWd7GmSKXWon3l8FFSF8YiFNBkV/Kb3Lx7FfAhHLhO3wN8v6xJ
 KcV4sAfalvdk8vDD2ahguETHBW4spDSjxgLMAcoODQ9IZKo9QHuS/KX3t
 FDrQ3U0SN5GE1ugX5MfmNt1wVkJC3pqLq24IM8mErPiqCQUXmsbNU7QPs
 22SmOCNZlqhoxsNM3PDq2tU/MnBEpcDBtyGoRCVfrlOm56QsHR9J6BU0v
 InBiAW3TaGCgYQRKZ9CYkZDyPn8Jv3m2k66NixAUSd9XMTYQm18SeP2Qm
 DDjSFoPlviHXTd3HsygaaDACX4WJZaaHyWeu7ODfP/xMBRqBpExPSDf0U w==;
X-CSE-ConnectionGUID: V572/jmCRmCe5vUvuDLgkw==
X-CSE-MsgGUID: kl5eaBWER+GegvbPZOpjGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6256234"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208,217";a="6256234"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:11:39 -0800
X-CSE-ConnectionGUID: tTw1Fz2qQ6KNpuCDnZ35LA==
X-CSE-MsgGUID: vUcvGjKbSeGGrzexZIrAlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208,217";a="18621328"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:11:38 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:11:37 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 03:11:37 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.44)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 03:11:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tr50eyxh1QoYPJZHjetx9cVW4Qydq4uvbR89oI+MaMdMDyzLHbvPNr2AdBxxrsTOBB8oSIeJd9oOAZrf9yxLeML4GqLtbz2zLD0LLm9eyniPMXVR4Kbgl0vxQ60XY4gi9VLLOX6k7cv5bCmaGhlwNXvWuZGlRNy/O+aEXBH7OhIp6TC0Jkfx27dKjacqoKx0uLsV9INl5qCldPTwn2AOPr93HfqXvkxFCUSsH4w/Gy5M6JuuMG+CHBY2MwRMubjOfILyBMez9MewwijwE62ys/gnTFrJfFuY/+Ql2JK6lrhkQE6d9/SNFB/kdQ+KRMOGHPHkPrPriiiIfcGDh8H1iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9UA7T+U4EzWVXjRYpGxtxA7TibsuRWd4tCbx+C/tQ04=;
 b=MRrrLGQyJLyU0/gdOTwywtZuK5maeSXXDXrjbocb7AGKtXrTpRmRhFR0C7NKb50h1a1ZoDVUiUeYgpSKbqfLNUceQip9NCs8OydeRmYf0E/clh8IXCI9gK0aGAXmRRVbdk5Bkq34veyyi2qgFt1defwdqmrqFXQxiPMIK7deTIpcorhaaelUb81zYQnuZUSUKTj4oXhZHc1ONXUlf8gqxbZKIl6bMgsxMKH1wuG04oqgXuImDfcXw/TCfU+Dvs3aS0zAo1rlYdMBeHf8TWZFSMOsuv8C4fMqR4Sv+p3IcWWNzFCGgjNyUfBQ6+XdAGNNS3E+Si7C4QmK0WK5g47BwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LV2PR11MB6045.namprd11.prod.outlook.com (2603:10b6:408:17b::20)
 by IA1PR11MB8175.namprd11.prod.outlook.com (2603:10b6:208:44f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 11:11:35 +0000
Received: from LV2PR11MB6045.namprd11.prod.outlook.com
 ([fe80::1f72:3d49:b6ba:91ae]) by LV2PR11MB6045.namprd11.prod.outlook.com
 ([fe80::1f72:3d49:b6ba:91ae%6]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 11:11:34 +0000
From: "Ji, Kai" <kai.ji@intel.com>
To: "Nicolau, Radu" <radu.nicolau@intel.com>, "dev@dpdk.org" <dev@dpdk.org>
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
Thread-Topic: [PATCH] crypto/ipsec_mb: small performance improvement
Thread-Index: AQHdhw/ScEmhT8D8F0+dwFLULxOtrrdd+9Zl
Date: Tue, 15 Dec 2026 11:11:34 +0000
Message-ID: <LV2PR11MB604571697FA48FF6BE7B09BB815F2@LV2PR11MB6045.namprd11.prod.outlook.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
In-Reply-To: <20261208122927.140035-1-radu.nicolau@intel.com>
Accept-Language: en-GB, en-US, en-IE
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR11MB6045:EE_|IA1PR11MB8175:EE_
x-ms-office365-filtering-correlation-id: 4e564cc9-50cf-4bcd-371a-08df5a9c2e54
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|42112799006|18002099003|22082099003|38070700021|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261021133027099003|261022115727099003|261022113327099003|261022075727099003|261021135927099003|261021130227099003|261028144727099003|261026135527099003|261026130827099003|11063799006|56012099006|8096899003|3023799007;
x-microsoft-antispam-message-info: 0JLLRjhcI+UphaVoyYZ9P6T1+CcJ/CgIZ50fYewox6UMKYsEzns+d9b5Lfy8pqv2KqSDFV6kLFfmhM3plhbuNblo+ib2cJ4Kwc3T7BpuSB2QKNXdKLfFRHcBSJMRqDSW4J0xdrdu4UCZdZoq3OpJNvSFDOB9kUfylFo5nDkyLt2m9Ti3NIVSJ8MZXlkjlnIYEJ5NWUgjhfyan1oQ84yQ5lLyPKPov3malqG9+SYXOGQQB+ACm7EkBEHlskcdPGicqIyKUFasLV02BHwGVXYmWJiyTSTcrembkJOxw6KGgszlXHUgVTPhUBf9poGfXubYK07KN8PRXcmGlBJnMPAmoh0gwLKj6ZOF20l0DxbOLQJw+bKfSD01+hUmqPNiNgqrZ521Bbj7xypvVxoL5zNPdqMXqfi8hwNnyZ6hj7qI7wP1BZw4nocPIRV9LcXqveqDezYYJpDHqnHBIoZR1cu7QBds8g9Smthsd7MX3zxEjwKIXBBzdUlB2Xj90A2crwxdLb1/jRBr/DZC5/R1RFgG8y92eoE8yXKv22zkn9gk2LJVKK1ZJH1pb3TsETpLVsdhau5FLbVi85NuEqxR91nH2nxuKjhUmxe8jxEsJbCZpUG+zqTlYNYgHLjoAICq3dIFvFSzyqynaBUEuVm4UB/P30f/D5MUbc32/W66R9n5AeLzYizWLdofhb/owK3TaCO1QhOvxsHFCap1JhTQapK1rmMJpz71hhwe1DBZS9QvfiI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6045.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(42112799006)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261021133027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021135927099003)(261021130227099003)(261028144727099003)(261026135527099003)(261026130827099003)(11063799006)(56012099006)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?uCIC2AuC8FQ5md/8HPGBq1dARUYRDKsZyhgy8qPnQu+Q6yNGm+mIwcPoTTjS?=
 =?us-ascii?Q?0T1OGTPKwnMB/OcmfGQPCVOjUnlSbXwGBamRX0qWywYqCU9Ps9Ux4TyctQT9?=
 =?us-ascii?Q?KTDhJWaFCWvfSdoaZn/xBFzhHEMbcCofbK8qK15SkXtI3+r3+qv2mfotLN5h?=
 =?us-ascii?Q?DG77mPi1yfIZezs0r7/8bYBERkOgkz92cKdfHpigkDxRU/fzo1rxFU3TIWyb?=
 =?us-ascii?Q?tAbs/pvOuTDkYW7dO8JQ2RaH1TzKQWpcskrStyIFGVqrLWEdUvD1kLcPhpm1?=
 =?us-ascii?Q?kHobLi3VFbuzsSgw/ijX9gR2q5vYLiJrYYXIlNMkl694+VZozq+OiRAf2w/H?=
 =?us-ascii?Q?3NGf8HH8pjB6shoDDJIwmP475xztb7qN76JpMoQbcVK8r4YO29dB9GVET/8J?=
 =?us-ascii?Q?9GWLDbVCDfx4QN8o1X3xlqXcQVWmzJ3/t2kTn2/LPdrgrRDE9hIWcakPY4+R?=
 =?us-ascii?Q?sACL0ipNp5ZusTM9DyQpFS2U9eLzzY6Usd1zc6OqDEN05sYcfJ4XDD9oGNUH?=
 =?us-ascii?Q?mTjm0swKOG+3B410QBv/Ox9TbG3uiI3UvDtrn0POJwTHF0ASoFQhr+ML2pkN?=
 =?us-ascii?Q?+xUYmbeip7VQiVK+8QXxZTkgb4qbhMe/pThseP9laFPOGa22Fnw/Lvgasi/y?=
 =?us-ascii?Q?CazWO9e7Yid8ZnQzFmFgOqN2cb/oOh/7jDMYWJ4BUM7xXBt7XwBDkY4U39xh?=
 =?us-ascii?Q?vsY8KuQpFXrT79ERMgE55AlvhLAga5z9jWRnbBG2Jv3eoWwzGj6+U+1EgFsR?=
 =?us-ascii?Q?j1S7w1I256yKgr1JVIQkxl/3ZFCv2uytxomLR0el2GBMlp7HPsbdbYvpVlua?=
 =?us-ascii?Q?BNLDp2rmNVcbwO81FKh5RgIu8qn9O1MmYj0o70rVLzEFWsoK+NJ3gg/gSFsM?=
 =?us-ascii?Q?a1ZntWq25B6Udv6H/KnxAxm1Hc26ST/MpsqBmFgSgoPdrsdS5aZP4cUtTi7M?=
 =?us-ascii?Q?5XX+cx0YMys8vX3Pt3/BXeUtrMhQa9S5rvrkqgwqiL+zynzkWHnJYiR4mG3W?=
 =?us-ascii?Q?XCMU2mFKZmhif/LFnFlA2xvM1lNilvWnM604FiJ7EGNAPNz2T1WVoJsUrwx0?=
 =?us-ascii?Q?SGzO5i1Ms+gcTxJ0qR2BL5hFLWcXXz9L2hkHePQLPimB72PUddfGdsQR9uIh?=
 =?us-ascii?Q?gDhCGO1KMkcpmM1Q3pEhzo8kK7Cy8QDV1Z1NNRLSxMa9206AUkas4n/L6P2J?=
 =?us-ascii?Q?9E6403TvZf3WO60/zxXORQDnGZtJTP0QBqXz2bG9vjsVZ6fFMH37kxex2qWb?=
 =?us-ascii?Q?t5EXyhCDUjQAa99fV2ize/SoTvmC4Bs2cFpzGhtS9iEC8w7iJxn7NZBSf57o?=
 =?us-ascii?Q?wywjIg6fnHwlwpTiWvShqT7GaD9tKLSYZ+PwAGruOClKZSR9Bwkz2LLNoa1b?=
 =?us-ascii?Q?kpUaF6QeTYNErYVQRICH5krH0RRFekdFopJLCX3ts4lRhpPOGa+EjnoRJyGC?=
 =?us-ascii?Q?KvjQS2Q3///b3F9FTJzP0NiYtjeOTeJ+8KMQEaizPk4WUSwaKVMOpmZesN/Y?=
 =?us-ascii?Q?baWarlbeBI4BnAiARJXO6UqsjpNnJeZss6UlUjc1Q55aXWCt1x5qO1K9BKOw?=
 =?us-ascii?Q?m2h+KGjQQk2ik5dkqEw+rPIwK71YrVtiM1BfmRp+5Jc2icYDmNNaeFyMwSNW?=
 =?us-ascii?Q?3zRa5db2WjDYoUwf1m//Cjh6P7ShHpfVPH2I+amhjHlChQvSWLYU1yWlNUbu?=
 =?us-ascii?Q?LYA/8Oz+Jwt/3QIA6a/kGAIus4OdDQf2D8/UnPh7kPqY67yxOAcifMzNBd+2?=
 =?us-ascii?Q?zGg9Jrm1RiwVOpscej1ttFhPeC1MH4aXHLkZLd7XK/upz6sYV+L2Ey5HID2p?=
x-ms-exchange-antispam-messagedata-1: gqxC0GTX++POjQ==
Content-Type: multipart/alternative;
 boundary="_000_LV2PR11MB604571697FA48FF6BE7B09BB815F2LV2PR11MB6045namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CXcHPhginqmQ/1vnaws7/xqaP0W0lBrd2RY/5fuYsvkPNDxbfkLG4nLTIYsl2z90b22eLC++85u9WsqgR03xYZqO5UKSbx0a30R+gQRDA6M+mUIZnoAs0ZUoxHICivblQQHoCWGogJGN89IRHt6GAWeg92sIf3r95dOFNDJ/FP1UXgRdcq0t4QOXz+9ahuEchquLLyrbJ3kavuILjO5EDIRH5i/bh4J2RFRVT87qqobvNDI0qMZZ2H6DENqFzKyxPZs6kTlMziYWKvPEJE9JECiqGOerp9X+MglMovM/k+vuso4qc8WDCE/NWlDWDKGC74HLTD1+dsiRTuq30KJPkw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6045.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e564cc9-50cf-4bcd-371a-08df5a9c2e54
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:11:34.8497 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Fa/RAtM5ANTKuwKJp3wpawLWwcR0tfgKgg6SxnEV8iY3+2q5SFhpOHY1sXNzTBR2vPqaGaihQzlSAD/8fVV75Q==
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

--_000_LV2PR11MB604571697FA48FF6BE7B09BB815F2LV2PR11MB6045namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Acked-by: Kai Ji <kai.ji@intel.com>
________________________________
From: Nicolau, Radu <radu.nicolau@intel.com>
Sent: 08 December 2026 12:29
To: dev@dpdk.org <dev@dpdk.org>
Cc: Nicolau, Radu <radu.nicolau@intel.com>; Ji, Kai <kai.ji@intel.com>
Subject: [PATCH] crypto/ipsec_mb: small performance improvement

Merge if statement into the switch statement below,
gaining ~10 cycles per packet.

Using __rte_always_inline gained ~5 cycles on each case.

Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 drivers/crypto/ipsec_mb/pmd_aesni_mb.c | 49 ++++++++++----------------
 1 file changed, 18 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c b/drivers/crypto/ipsec_=
mb/pmd_aesni_mb.c
index ab917b3fe4..a084bde36c 100644
--- a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
+++ b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c
@@ -1819,7 +1819,7 @@ aesni_mb_digest_appended_in_src(struct rte_crypto_op =
*op, IMB_JOB *job,
  * - -1 if invalid session or errors allocating SGL linear buffer,
  *   IMB_JOB will not be filled
  */
-static inline int
+static __rte_always_inline int
 set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
                 struct rte_crypto_op *op, uint8_t *digest_idx,
                 IMB_MGR *mb_mgr, pid_t pid)
@@ -1827,7 +1827,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,
         struct rte_mbuf *m_src =3D op->sym->m_src, *m_dst;
         struct aesni_mb_qp_data *qp_data =3D ipsec_mb_get_qp_private_data(=
qp);
         struct aesni_mb_session *session;
-       uint32_t m_offset;
+       uint32_t m_offset, s_offset =3D 0;
         int oop;
         uint32_t auth_off_in_bytes;
         uint32_t ciph_off_in_bytes;
@@ -1947,23 +1947,6 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *=
qp,
         else
                 m_offset =3D op->sym->cipher.data.offset;

-#if IMB_VERSION(3, 0, 0) > IMB_VERSION_NUM
-       if (cipher_mode =3D=3D IMB_CIPHER_ZUC_EEA3)
-               m_offset >>=3D 3;
-       else if (cipher_mode =3D=3D IMB_CIPHER_SNOW3G_UEA2)
-               m_offset =3D 0;
-       else if (cipher_mode =3D=3D IMB_CIPHER_KASUMI_UEA1)
-               m_offset =3D 0;
-#else
-       if (cipher_mode =3D=3D IMB_CIPHER_ZUC_EEA3 ||
-               cipher_mode =3D=3D IMB_CIPHER_SNOW3G_UEA2 ||
-               cipher_mode =3D=3D IMB_CIPHER_KASUMI_UEA1 ||
-               cipher_mode =3D=3D IMB_CIPHER_SNOW5G_NEA4 ||
-               cipher_mode =3D=3D IMB_CIPHER_AES_NEA5 ||
-               cipher_mode =3D=3D IMB_CIPHER_ZUC_NEA6)
-               m_offset >>=3D 3;
-#endif
-
         /* Set digest output location */
         if (job->hash_alg !=3D IMB_AUTH_NULL &&
                         session->auth.operation =3D=3D RTE_CRYPTO_AUTH_OP_=
VERIFY) {
@@ -1990,15 +1973,6 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *=
qp,
          * digest length as specified in the relevant IPsec RFCs
          */

-       /* Data Parameters */
-       if (sgl) {
-               job->src =3D NULL;
-               job->dst =3D NULL;
-       } else {
-               job->src =3D rte_pktmbuf_mtod(m_src, uint8_t *);
-               job->dst =3D rte_pktmbuf_mtod_offset(m_dst, uint8_t *, m_of=
fset);
-       }
-
         switch (job->hash_alg) {
         case IMB_AUTH_AES_CCM:
                 job->hash_start_src_offset_in_bytes =3D op->sym->aead.data=
.offset;
@@ -2091,7 +2065,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,
                  * Adding offset as a bug exists in the IPsec MB library w=
hich is
                  * fixed after v2.0 release.
                  */
-               job->src +=3D op->sym->aead.data.offset;
+               s_offset =3D op->sym->aead.data.offset;
                 job->msg_len_to_hash_in_bytes =3D
                                         op->sym->aead.data.length;
                 job->iv =3D rte_crypto_op_ctod_offset(op, uint8_t *,
@@ -2138,6 +2112,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,
         switch (job->cipher_mode) {
         /* ZUC requires length and offset in bytes */
         case IMB_CIPHER_ZUC_EEA3:
+               m_offset >>=3D 3;
                 job->cipher_start_src_offset_in_bytes =3D
                                         op->sym->cipher.data.offset >> 3;
                 job->msg_len_to_cipher_in_bytes =3D
@@ -2147,11 +2122,13 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp =
*qp,
         case IMB_CIPHER_SNOW3G_UEA2:
         case IMB_CIPHER_KASUMI_UEA1:
 #if IMB_VERSION(3, 0, 0) > IMB_VERSION_NUM
+               m_offset =3D 0;
                 job->cipher_start_src_offset_in_bits =3D
                                         op->sym->cipher.data.offset;
                 job->msg_len_to_cipher_in_bits =3D
                                         op->sym->cipher.data.length;
 #else
+               m_offset >>=3D 3;
                 job->cipher_start_src_offset_in_bytes =3D
                                         op->sym->cipher.data.offset >> 3;
                 job->msg_len_to_cipher_in_bytes =3D
@@ -2183,6 +2160,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,
         case IMB_CIPHER_SNOW5G_NEA4:
         case IMB_CIPHER_AES_NEA5:
         case IMB_CIPHER_ZUC_NEA6:
+               m_offset >>=3D 3;
                 job->cipher_start_src_offset_in_bytes =3D
                                         op->sym->cipher.data.offset >> 3;
                 job->msg_len_to_cipher_in_bytes =3D
@@ -2204,6 +2182,15 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *=
qp,
                 job->msg_len_to_cipher_in_bytes =3D op->sym->cipher.data.l=
ength;
         }

+       /* Data Parameters */
+       if (sgl) {
+               job->src =3D NULL;
+               job->dst =3D NULL;
+       } else {
+               job->src =3D rte_pktmbuf_mtod_offset(m_src, uint8_t *, s_of=
fset);
+               job->dst =3D rte_pktmbuf_mtod_offset(m_dst, uint8_t *, m_of=
fset);
+       }
+
         /* NULL cipher OOP SGL case handled by the linear buffer SGL code =
*/
         if (cipher_mode =3D=3D IMB_CIPHER_NULL && oop && !sgl) {
                 memcpy(job->dst + job->cipher_start_src_offset_in_bytes,
@@ -2236,7 +2223,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,
  * IMB_JOB job structure for submission to the multi buffer library for
  * processing.
  */
-static inline int
+static __rte_always_inline int
 set_sec_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,
                         struct rte_crypto_op *op, uint8_t *digest_idx)
 {
@@ -2381,7 +2368,7 @@ post_process_sgl_linear(struct rte_crypto_op *op, IMB=
_JOB *job,
  * - Returns processed crypto operation.
  * - Returns NULL on invalid job
  */
-static inline struct rte_crypto_op *
+static __rte_always_inline struct rte_crypto_op *
 post_process_mb_job(struct ipsec_mb_qp *qp, IMB_JOB *job)
 {
         struct rte_crypto_op *op =3D (struct rte_crypto_op *)job->user_dat=
a;
--
2.52.0


--_000_LV2PR11MB604571697FA48FF6BE7B09BB815F2LV2PR11MB6045namp_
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
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Nicolau, Radu &lt;rad=
u.nicolau@intel.com&gt;<br>
<b>Sent:</b> 08 December 2026 12:29<br>
<b>To:</b> dev@dpdk.org &lt;dev@dpdk.org&gt;<br>
<b>Cc:</b> Nicolau, Radu &lt;radu.nicolau@intel.com&gt;; Ji, Kai &lt;kai.ji=
@intel.com&gt;<br>
<b>Subject:</b> [PATCH] crypto/ipsec_mb: small performance improvement</fon=
t>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Merge if statement into the switch statement below=
,<br>
gaining ~10 cycles per packet.<br>
<br>
Using __rte_always_inline gained ~5 cycles on each case.<br>
<br>
Signed-off-by: Radu Nicolau &lt;radu.nicolau@intel.com&gt;<br>
---<br>
&nbsp;drivers/crypto/ipsec_mb/pmd_aesni_mb.c | 49 ++++++++++---------------=
-<br>
&nbsp;1 file changed, 18 insertions(+), 31 deletions(-)<br>
<br>
diff --git a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c b/drivers/crypto/ipsec_=
mb/pmd_aesni_mb.c<br>
index ab917b3fe4..a084bde36c 100644<br>
--- a/drivers/crypto/ipsec_mb/pmd_aesni_mb.c<br>
+++ b/drivers/crypto/ipsec_mb/pmd_aesni_mb.c<br>
@@ -1819,7 +1819,7 @@ aesni_mb_digest_appended_in_src(struct rte_crypto_op =
*op, IMB_JOB *job,<br>
&nbsp; * - -1 if invalid session or errors allocating SGL linear buffer,<br=
>
&nbsp; *&nbsp;&nbsp; IMB_JOB will not be filled<br>
&nbsp; */<br>
-static inline int<br>
+static __rte_always_inline int<br>
&nbsp;set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; struct rte_crypto_op *op, uint8_t *digest_idx,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; IMB_MGR *mb_mgr, pid_t pid)<br>
@@ -1827,7 +1827,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct rte_mbuf *m_src =3D=
 op-&gt;sym-&gt;m_src, *m_dst;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct aesni_mb_qp_data *q=
p_data =3D ipsec_mb_get_qp_private_data(qp);<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct aesni_mb_session *s=
ession;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint32_t m_offset;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint32_t m_offset, s_offset =3D 0;<br=
>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int oop;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint32_t auth_off_in_bytes=
;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; uint32_t ciph_off_in_bytes=
;<br>
@@ -1947,23 +1947,6 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *=
qp,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; m_offset =3D op-&gt;sym-&gt;cipher.data.offset;<br>
&nbsp;<br>
-#if IMB_VERSION(3, 0, 0) &gt; IMB_VERSION_NUM<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (cipher_mode =3D=3D IMB_CIPHER_ZUC=
_EEA3)<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset &gt;&gt;=3D 3;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else if (cipher_mode =3D=3D IMB_CIPHE=
R_SNOW3G_UEA2)<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset =3D 0;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; else if (cipher_mode =3D=3D IMB_CIPHE=
R_KASUMI_UEA1)<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset =3D 0;<br>
-#else<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (cipher_mode =3D=3D IMB_CIPHER_ZUC=
_EEA3 ||<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; cipher_mode =3D=3D IMB_CIPHER_SNOW3G_UEA2 ||<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; cipher_mode =3D=3D IMB_CIPHER_KASUMI_UEA1 ||<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; cipher_mode =3D=3D IMB_CIPHER_SNOW5G_NEA4 ||<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; cipher_mode =3D=3D IMB_CIPHER_AES_NEA5 ||<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; cipher_mode =3D=3D IMB_CIPHER_ZUC_NEA6)<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset &gt;&gt;=3D 3;<br>
-#endif<br>
-<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Set digest output locat=
ion */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (job-&gt;hash_alg !=3D =
IMB_AUTH_NULL &amp;&amp;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; sessi=
on-&gt;auth.operation =3D=3D RTE_CRYPTO_AUTH_OP_VERIFY) {<br>
@@ -1990,15 +1973,6 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *=
qp,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; * digest length as s=
pecified in the relevant IPsec RFCs<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; */<br>
&nbsp;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Data Parameters */<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (sgl) {<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;src =3D NULL;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;dst =3D NULL;<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } else {<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;src =3D rte_pktmbuf_mtod(m_src, uint8_t *);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;dst =3D rte_pktmbuf_mtod_offset(m_dst, uint8_t *, m_offs=
et);<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
-<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; switch (job-&gt;hash_alg) =
{<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_AUTH_AES_CCM:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;hash_start_src_offset_in_bytes =3D op-&gt;sym=
-&gt;aead.data.offset;<br>
@@ -2091,7 +2065,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; * Adding offset as a bug exists in the IPsec MB=
 library which is<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; * fixed after v2.0 release.<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; */<br>
-&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;src +=3D op-&gt;sym-&gt;aead.data.offset;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; s_offset =3D op-&gt;sym-&gt;aead.data.offset;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;msg_len_to_hash_in_bytes =3D<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; op-&gt;sym-&gt;aead.data.length;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;iv =3D rte_crypto_op_ctod_offset(op, uint8_t =
*,<br>
@@ -2138,6 +2112,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; switch (job-&gt;cipher_mod=
e) {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* ZUC requires length and=
 offset in bytes */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_CIPHER_ZUC_EEA3:<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset &gt;&gt;=3D 3;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;cipher_start_src_offset_in_bytes =3D<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; op-&gt;sym-&gt;cipher.data.offset &gt;&gt; 3;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;msg_len_to_cipher_in_bytes =3D<br>
@@ -2147,11 +2122,13 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp =
*qp,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_CIPHER_SNOW3G_UEA=
2:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_CIPHER_KASUMI_UEA=
1:<br>
&nbsp;#if IMB_VERSION(3, 0, 0) &gt; IMB_VERSION_NUM<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset =3D 0;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;cipher_start_src_offset_in_bits =3D<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; op-&gt;sym-&gt;cipher.data.offset;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;msg_len_to_cipher_in_bits =3D<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; op-&gt;sym-&gt;cipher.data.length;<br>
&nbsp;#else<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset &gt;&gt;=3D 3;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;cipher_start_src_offset_in_bytes =3D<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; op-&gt;sym-&gt;cipher.data.offset &gt;&gt; 3;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;msg_len_to_cipher_in_bytes =3D<br>
@@ -2183,6 +2160,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_CIPHER_SNOW5G_NEA=
4:<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_CIPHER_AES_NEA5:<=
br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case IMB_CIPHER_ZUC_NEA6:<=
br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; m_offset &gt;&gt;=3D 3;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;cipher_start_src_offset_in_bytes =3D<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; op-&gt;sym-&gt;cipher.data.offset &gt;&gt; 3;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;msg_len_to_cipher_in_bytes =3D<br>
@@ -2204,6 +2182,15 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *=
qp,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; job-&gt;msg_len_to_cipher_in_bytes =3D op-&gt;sym-&gt=
;cipher.data.length;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&nbsp;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Data Parameters */<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (sgl) {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;src =3D NULL;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;dst =3D NULL;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; } else {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;src =3D rte_pktmbuf_mtod_offset(m_src, uint8_t *, s_offs=
et);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp; job-&gt;dst =3D rte_pktmbuf_mtod_offset(m_dst, uint8_t *, m_offs=
et);<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* NULL cipher OOP SGL cas=
e handled by the linear buffer SGL code */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (cipher_mode =3D=3D IMB=
_CIPHER_NULL &amp;&amp; oop &amp;&amp; !sgl) {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp; memcpy(job-&gt;dst + job-&gt;cipher_start_src_offset_=
in_bytes,<br>
@@ -2236,7 +2223,7 @@ set_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *q=
p,<br>
&nbsp; * IMB_JOB job structure for submission to the multi buffer library f=
or<br>
&nbsp; * processing.<br>
&nbsp; */<br>
-static inline int<br>
+static __rte_always_inline int<br>
&nbsp;set_sec_mb_job_params(IMB_JOB *job, struct ipsec_mb_qp *qp,<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struc=
t rte_crypto_op *op, uint8_t *digest_idx)<br>
&nbsp;{<br>
@@ -2381,7 +2368,7 @@ post_process_sgl_linear(struct rte_crypto_op *op, IMB=
_JOB *job,<br>
&nbsp; * - Returns processed crypto operation.<br>
&nbsp; * - Returns NULL on invalid job<br>
&nbsp; */<br>
-static inline struct rte_crypto_op *<br>
+static __rte_always_inline struct rte_crypto_op *<br>
&nbsp;post_process_mb_job(struct ipsec_mb_qp *qp, IMB_JOB *job)<br>
&nbsp;{<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; struct rte_crypto_op *op =
=3D (struct rte_crypto_op *)job-&gt;user_data;<br>
-- <br>
2.52.0<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_LV2PR11MB604571697FA48FF6BE7B09BB815F2LV2PR11MB6045namp_--
