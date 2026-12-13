Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1114C606A31D
	for <dpdk-dev@archiver.kernel.org>; Sun, 13 Dec 2026 04:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=XiW2WQbJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 988FA4027E;
	Sun, 13 Dec 2026 05:23:34 +0100 (CET)
Received: from alln-iport-2.cisco.com (alln-iport-2.cisco.com [173.37.142.89])
 by mails.dpdk.org (Postfix) with ESMTPS id 032EF400D7
 for <dev@dpdk.org>; Sun, 13 Dec 2026 05:23:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cisco.com; i=@cisco.com; l=5238; q=dns/txt;
 s=iport01; t=1797135813; x=1798345413;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=4vR9U0ReUN1gIPWwOc64r0lgGJw0a+s/P7+ou1E4UrQ=;
 b=XiW2WQbJ+O5M7z6+fRddEeVgh7gSVg625+iLXDYtoR4SJzbJmLQQYhvX
 ed2WsFB1e1X6tUEPRYSLG1v+Wl6PzDgh6luCeqp116dlejXuSx9an3BRo
 spTTBIeBIQGJsuhqtzRkVcxgySLQU0Pi+4IPRhmvOjbUUWWqaz+lQXXFt
 xfWCJeWYvCdg5Rag3ftAjjsrF4yMSry0a/Hi9NyGt8Vc3AZhWq4DUCZhC
 3hZJIuiwVuDyPLTCKzquujdyyBf5XlM1/6JrXY9PukHfEFBjQc4KHuLpZ
 F8XlFEwnc+dd3uSCXOimkOZrrPWJWgS4ELqFXbnqxEvTehL4bN0JpK5// A==;
X-CSE-ConnectionGUID: 9SKNR9RfSnG2euHJRQRPgg==
X-CSE-MsgGUID: NzQCVSdTQy+SPSsetg4GzQ==
X-IPAS-Result: =?us-ascii?q?A0CFAwDiHB5r/40QJK1aHgEBCxIMZYEgC4FuU4IcEkmIJ?=
 =?us-ascii?q?QOFK4h9nimBfg8BAQENAlEEAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBA?=
 =?us-ascii?q?QEBCgEBBQEBAQIBBwWBDhOGXJASAQEBAQIBEhUTPwULAgEIFx4BEDEdCAIEA?=
 =?us-ascii?q?QkEBQgahS4nAwECrmFzAoodeIEBM4EB4D0UAYE4iGIBhWMZhH8nG4FJRIEVQ?=
 =?us-ascii?q?oJqPoRFhBSCMASCIoEMjmSLZFJ4HANZLAFVExcLBwWBJRAzAyovLSNLBS0dc?=
 =?us-ascii?q?AwnEikXER5YGwYFEiAqQENbgRKBA1uBKyZdAQIfRC0VgXYCglCBI10CAUZBD?=
 =?us-ascii?q?gdFUwklPgUSRyQiCBIJARMaLAqBGjU8CSY/FQxbDAsaBRpHCAILAgxyKBEQE?=
 =?us-ascii?q?x0cJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdtBxcnAm09NwYPGQMEgTUFl?=
 =?us-ascii?q?T6CJHx7FIIok26zRwqEI6IXF6pzmQgjqHwCBAIEBQIRAQEGgWg8gVlwFYMiU?=
 =?us-ascii?q?xkP4Ed6PgEHAgcPAoFzkgABAQ?=
IronPort-PHdr: A9a23:JQ26dh8jOgKDyf9uWBDoyV9kXcBvk7zwOghQ7YIolPcVNK+i5J/le
 kfY4KYlgFzIWNDD4ulfw6rNsq/mUHAd+5vJrn0YcZJNWhNEwcUblgAtGoiEXGXwLeXhaGoxG
 8EqaQ==
IronPort-Data: A9a23:3zD52K8F2kNCmUY50/jNDrUDxX+TJUtcMsCJ2f8bNWPcYEJGY0x3z
 mcfXTqAafeJZWLzfd5/ad++oxgE7cCAnNdgTQpprnhEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDtPs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2lnBq4+wLdND1pI2
 qYVNRAvVCm5v+25lefTpulE3qzPLeHiOIcZ/3UlxjbDALN+HdbIQr7B4plT2zJYasJmRKmFI
 ZFHL2MxKk2cOnWjOX9PYH46tOe5gX/8cjhwo1OOrq1x6G/WpOB0+Om3bIONIo3WHK25mG6+t
 FvtwV/1PigLd+en8iGI7n3wqf32yHaTtIU6UefQGuRRqFGe2EQfEBEVE1yhrpGEZlWWUtZbL
 QkQvyEpt6V3rBDtRdjmVBr+q3mB1vIBZ+dt/yQBwFjl4oLf4h2SAS4PSTspVTDsnJZeqeACv
 rNRo+7UOA==
IronPort-HdrOrdr: A9a23:1UaXmaxi1lpxQ1ZYI+4wKrPxI+gkLtp133Aq2lEZdPULSL36qy
 n+ppQmPEHP6Qr5AEtQ5+xoWJPtfZvdnaQFh7X5To3SLTUO31HYY72KjLGSjwEIdBeOjNK1uZ
 0QF5SWTeeAcmSS7vyKrjVQcexQveVvmZrA7YyxvhUdKD2CKZsQkzuRYTzra3GeMTM2fqbRY6
 DsnvavyQDQHkg/X4CQPFVAde7FoNHAiZLhZjA7JzNP0mOzpALtwoTXVzyD0Dkjcx4n+9of2F
 mAvx3y562lvf3+8RnBym/V4a1Rndvq2vFDCMaPhsV9EESstu+vXutccozHmApwjPCk6V4snt
 WJiQwnJd5P53TYeXzwiQfx2iH7uQxeqEPK+Bu9uz/OsMb5TDU1B45qnoRCaCbU7EImoZVVzL
 9L5WSErJBaZCmw3hgVpuK4Ei2CpHDE5kbKotRjyUC3lrFuMYO5mLZvuH+91q1wRB4SprpXS9
 WGR/uslMq+OWnqHEwx+FMfgOCEbzAUAgqMRFQEt4i+1jhbm2088m4jrfZvxEvpMPkGOsV5Dy
 OuCNU0qJheCsARdq5zH+EHXI++DXHMWwvFNCaILU3gD7xvAQOHl3fb2sR92AiRQu1B8LIi3J
 DaFF9Iv287fEzjTcWIwZ1Q6xjIBGGwRy7kxM1S74Vw/uSUfsunDQSTDFQ118ewqfQWBcPWH/
 61JZJNGvfmaW/jA5xA0QHyU4RbbXMeTMoWsNAmXE/mmLOAFqT68ujANPrDLrvkFjgpHmv5H3
 sYRTD2YN5N60i6M0WI9iQ5m0mdDXAX0agAZJQypdJjurTlHrc8xzQotQ==
X-Talos-CUID: 9a23:k6+ns29B2WnouZ1TgMaVvx8vOeYfI0fT93H/eUKlKURTcYetRlDFrQ==
X-Talos-MUID: 9a23:tHhcmAUSNmGxNdPq/Bn+vRpcD8tU2rXtM3g2ipgatJWrJxUlbg==
X-IronPort-Anti-Spam-Filtered: true
Received: from alln-l-core-04.cisco.com ([173.36.16.141])
 by alln-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 13 Dec 2026 04:23:31 +0000
Received: from alln-opgw-3.cisco.com (alln-opgw-3.cisco.com [173.37.147.251])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by alln-l-core-04.cisco.com (Postfix) with ESMTPS id 0397318000184
 for <dev@dpdk.org>; Sun, 13 Dec 2026 04:23:31 +0000 (GMT)
X-CSE-ConnectionGUID: 2ZoafT5uRNS0bmTSa8yt6w==
X-CSE-MsgGUID: EGvDmtA7QJuCGuIeiX2JQQ==
Authentication-Results: alln-opgw-3.cisco.com;
 dkim=pass (signature verified) header.i=@cisco.com
X-IronPort-AV: E=Sophos;i="6.29,97,1794873600"; 
   d="scan'208";a="73981954"
Received: from mail-eastus2azon11010028.outbound.protection.outlook.com (HELO
 BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.28])
 by alln-opgw-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 13 Dec 2026 04:23:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rGh5yFafy3y3yLMtS920HlcwA3tAqg/y9b04Z2qJf8Oa3Ktl5+ZHUtZGNH+wWkvIAyQAUpYXXtBT545XpOqNq3LtCqdbU3L8QQ9YUGEBrm1YzLG03ItoD7qzaDVygvmmjCxpkF1rN3Bn+b5cG7LudGUCuF4Cc9SkCmuxiB2ECCM96GgR8GMK6bJjilTcfJXAMh8HMBOn+hc0gi6JMhA/FHvQn0LoXHvexEcW4xs4m6jQOq8gMRufwLUOppEAi+HV+N1gIBdWspMLYN8nXwzW2YxWE74s7gqDPqAPnZxclrSro+iZgG5ctxqmVOKCElXcnS2BFkwoiLkcj9blGqbIOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4vR9U0ReUN1gIPWwOc64r0lgGJw0a+s/P7+ou1E4UrQ=;
 b=nrF+0TOQcbuwO3jsuQlziP3hJ1PWkDq5hZ7IYebYfXYOSEpI1LkXwiA+PW+a0f8Sv9jfFyLeWCf94fRMzB0xChlIECnUEgwWvllrfFnoU41kjQ6+BJXsCdQjIh7XNqtQ+0PWP0n6wyXod1HZgHFANylsL7pcEajwSBrAE1DrWUVCQdxwDxajZw7Uy06sxUfYadu1u02UU1gzh+fpSgcmATV17si5+dZMncc0ypCNpJ4UL5MiO/t19+NN6DSEeNMiPW+O/2jvEE2ZwXZ7g4nPyzGe4ii0UZlWjLKemI6epcIv0dWqZw/mtX4HMhClOXGvx0wt/1q012i2q8/KK/J6ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cisco.com; dmarc=pass action=none header.from=cisco.com;
 dkim=pass header.d=cisco.com; arc=none
Received: from IA3PR11MB8987.namprd11.prod.outlook.com (2603:10b6:208:574::18)
 by EA3PR11MB986640.namprd11.prod.outlook.com (2603:10b6:303:309::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 04:23:28 +0000
Received: from IA3PR11MB8987.namprd11.prod.outlook.com
 ([fe80::f91f:4301:96d7:1925]) by IA3PR11MB8987.namprd11.prod.outlook.com
 ([fe80::f91f:4301:96d7:1925%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 04:23:21 +0000
From: "Hyong Youb Kim (hyonkim)" <hyonkim@cisco.com>
To: Stephen Hemminger <stephen@networkplumber.org>, "dev@dpdk.org"
 <dev@dpdk.org>
CC: "John Daley (johndale)" <johndale@cisco.com>
Subject: RE: [PATCH 06/19] net/enic: remove redundant flow argument checks
Thread-Topic: [PATCH 06/19] net/enic: remove redundant flow argument checks
Thread-Index: AQHdiZ3Bv75SYB116E63deDFeyLZVrdaX80w
Date: Sun, 13 Dec 2026 04:23:21 +0000
Message-ID: <IA3PR11MB89874F741771AAB1F70A4716BF512@IA3PR11MB8987.namprd11.prod.outlook.com>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261211183019.955767-7-stephen@networkplumber.org>
In-Reply-To: <20261211183019.955767-7-stephen@networkplumber.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB8987:EE_|EA3PR11MB986640:EE_
x-ms-office365-filtering-correlation-id: b55e7701-b8a1-488d-fe4d-08df58d0d21c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|376014|18002099003|38070700021|22082099003|261026121527099003|10067099003|261022105027099003|261021123027099003|261022075727099003|261009223027099003|261021135927099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: 37WKZgBGMoH/h3sezYDgItgKTfvdvyDQkvAlhmuS98XcVx4M8B1H8oFWzoh+/EWTlRZ9j1xMNtt6nr+GhM10jZLxuh+XAWEFFiAMuZBPjB5IX1mSdx2Dm6u+9KnV6h/UswcS9lpxQEU5kcAWkcd2bkrApHO9/iMT7PoZ64G5fgqw9IzrOLJGmrOvpTxnF/gw3WUKtf8+x26wEiFqL3bSBMpqKnsuIbLfNg9K6IbtKTCehzlDQw7i0g/J80zL/oaMDdCN3VEv7vaJUmq0C49BqGBA/ralbcb9BHu6C+4CNWa/7WhZHqqlj82rQMFl7lsKU09BMSBDORnXhm30UeJmsOa1ydzFniuUbZyMIQnSqJ9v46PO4rYmvMO9026tikFBSBfwCw97Iyx9C7J89OBe8+5DyZX1Hdx3Ef11DFd6okpuhHkNDehr9o5Pss7IiPslZm3kvGdKxfiSaRupgO3vp32Da6jLVQA8ISGFL9byukFObgxz46b0ueLf7hIZ1cV+L6uwLUC1VttR7jq0FFqnDlngkgGwr3wrEKledvf3T6IdblKEVHKp8SxjUXzXIH+unfpPS4aq3jw5sbaS1exbcq4p0wq43NKkLDCCVe1ExE0ZJEFBQNGq3yCxK9EidO2ea/erBXKk+rZwAxu2IDALFMWBjfpwro7Zg9HNiQkEwFdU7YCCliuDF9qk6VN4jClfOs525Wpzs9Vauofn2OdCBx7qN6zjxg3uzUBOHvjuOfE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB8987.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(18002099003)(38070700021)(22082099003)(261026121527099003)(10067099003)(261022105027099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021135927099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?AloBztGNJLa7xVlHIq0JTcgg0UyIUMefT2pmpUAt4nxqBqI4sshF9Omq7GYj?=
 =?us-ascii?Q?6GrKM59zzItQEEe4CPFhY+3BS2fT13/SgM/KaWXPbURL4UXcd5hPC6uh3IhF?=
 =?us-ascii?Q?CnFV6DfJYZhnY04rdxflgtrq6T8KV2QjZdvN5MC7ktsJKPGQCytvAqBAuYxq?=
 =?us-ascii?Q?jYSJoM4kS5D+tP4kFoSPTGQxAic2A9/RTnglUq84UVpE7EFjL1Rc4DRc0OiP?=
 =?us-ascii?Q?AKDS919cv/C6ZVyaUnOyDfXeB3CblSVdIumLoPgxHml+XSjllFYl04WU5bUX?=
 =?us-ascii?Q?ue51splmG3RZARaeT2QES0bdMpyxPwkBdAxgnjgLqRNvSDV1itO4icNOSkYq?=
 =?us-ascii?Q?L7Cqzntas6+fwFdBW3OuQVeu2KTRdZEHzbhuFKasr9DQukt7dOgpqkEgqlvQ?=
 =?us-ascii?Q?eF/YawIK2+XnHGpk6vqDOtuFzsDzPqrY99id8wSVAeu8TKWdUhoCfmnFUMZI?=
 =?us-ascii?Q?1ttT2sRd4XWfwJvnEno0rY0hhH6JZuh0PQk4w3n7HH/6dr6h7HnF3z+b6V+T?=
 =?us-ascii?Q?5/bR06TvXKYc1DkXvWFWNJWnsJaf+dM6g1fYnJ2D4/tbxpWGxAUBqqwpzQdS?=
 =?us-ascii?Q?eNrHWZwKJ6+kx2HOF41CjfoE5fxQTTyTOdDngsU/2Tpauw/W9QTdZjEixALg?=
 =?us-ascii?Q?gcwXsvIzPLowVaLfqgEopzEppT1Vh33ywDnIrDHAq5IZQMhbwIJrCzYqDTy3?=
 =?us-ascii?Q?d2xcAarxc4/KHK1jAZ/B11S1dnIO9lQACzTsWJwG2XDr8k6/lZDne1yY1UDs?=
 =?us-ascii?Q?Kjy3XTJMyJIIzZFAq1tvg10bgbwG/qrsdrww503QhZXAQhzHXYkvu3HYjSsJ?=
 =?us-ascii?Q?gS5bVyifzNDEeICPIKpwlHo1Zp0EH6V+m0Yh+Zg/Um9fEAg0t1FRF/WVj9kS?=
 =?us-ascii?Q?8UIwAeUu+H7xa1nro5t63EHNpFxjSvfLEiRxENdZjPhdefU6kXA8y62O7CNW?=
 =?us-ascii?Q?4nwy27D399EmKbDMO5dhgct2JDXoiCvyYYo0++xRjXqpRHIJMy/xd+jcPtJb?=
 =?us-ascii?Q?9NclVkGTm1XVEJRXfKvajddoIu6sEozmbIDMoKDzOBtWiCE5RdMrzR8OVNX8?=
 =?us-ascii?Q?gM64LFBXnrpZkhrAUJ9qIaUG/yYsLc4OsyWz2hsH6XIDXvr7G12UE70d/MUW?=
 =?us-ascii?Q?QqssDb8d8ZdtlZ2I9FfdB5iuiqf/7NC8uHoyKCMfoGpNraA6898qwmQwT1I7?=
 =?us-ascii?Q?0klUktwzwccwIXk2x1o6I2dz/UThakxP8nCdBpURyy2SzqkPqOM65LkT83AD?=
 =?us-ascii?Q?aE859Ky/EQW7xjJwVgZoYDR6HulkbakE2+ZxqsVtBueIxROeRBE7IgTAoL/C?=
 =?us-ascii?Q?Jb7YIiz/U38Ixyk6Od5rnTCI1wJXXzHZAmNSWjsHfOIzAE3M+QWufUpa3p2e?=
 =?us-ascii?Q?oqnkZ0KPcfeITZj6gUzr3N8LdLjfOiN9ZcJ3l/UwtUz5GfF0WaE2xKaPep6K?=
 =?us-ascii?Q?2qQEU1kPxeJbivf9pfjM3ivtAVdydvXcUYk02OqkNWMwyM1u757mft85WQvx?=
 =?us-ascii?Q?K+El9Nw6EezDH6M3AZRskWutj8L+J90de3ofF+2vU3RgsfZ/JZX6jN6ALiMf?=
 =?us-ascii?Q?0ZgaVoN0W6A8zFaUuvomx9OglG+hHi4DNMFW7+BAUPb03DHdWR9ibeF9l60F?=
 =?us-ascii?Q?lfWHX3rvfT6zUOgKNhEFlrsTBm84pbgiaWNaTCXZAhMaiTJgIp4L2tC7w8B/?=
 =?us-ascii?Q?cSVFVx1NF55EvSoDftILDYPY7/q3qsLeVdqG3xC7gN38cQm2+mbPcU46C5tJ?=
 =?us-ascii?Q?kZwi0viWshtyqPKg94UIN3t3fit9lzfb7ktMVO1J2mB8B6w2qIwY?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NFHlPpAMPWuWOuECUlxWi5HFrov3NUqpqaNkGUSElJ8eNq8l09KbOqF4ra9NhXcVKLXRgXcgImAwcT8tQgaTeNzSeu6kk/XoRzWEsZ4onWtRkrb77jjRx+7QKd4rIPruma7T+Jsc09E7JqgbRU7rlXU4naH0SbZPUIv+AO4jluMQXuI39QCHJM1E7G5wGbutrzkVaJbDF0vuIyZVtMLbbIzUz1MODhKCkTL1tLj71xz5XShJViQckVs+hN+CkMuaslQD4P96Sv4shrrFnDHFM68myT3OxY/GhG9qk3nblZLLNeIJTa3m6rqR2wn9nxSq5YxaC3QLuBPvifxthUjwZw==
X-OriginatorOrg: cisco.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB8987.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b55e7701-b8a1-488d-fe4d-08df58d0d21c
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 04:23:21.1231 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5ae1af62-9505-4097-a69a-c1553ef7840e
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UmJh8du+MYaHgkFpHjWxEcV7VsQOi2XF2BniuWBbRcQvRCjFiMoaTWDkULbkFbM9sYBi2yBQ9amC3AjNSOaWug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR11MB986640
X-Outbound-Client-TLS: ANONYMOUS; alln-opgw-3.cisco.com [173.37.147.251];
 TLSv1.3; TLS_AES_256_GCM_SHA384; 256
X-Outbound-SMTP-Client: 173.37.147.251, alln-opgw-3.cisco.com
X-Outbound-Node: alln-l-core-04.cisco.com
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Subject: [PATCH 06/19] net/enic: remove redundant flow argument checks
>=20
> The checking of flow API args is now done in ethdev.
>=20
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  drivers/net/enic/enic_flow.c    | 75 ++++++++++++---------------------
>  drivers/net/enic/enic_fm_flow.c | 51 +++++++---------------
>  2 files changed, 42 insertions(+), 84 deletions(-)
>=20

Acked-by: Hyong Youb Kim <hyonkim@cisco.com>

Thanks.
-Hyong

> diff --git a/drivers/net/enic/enic_flow.c b/drivers/net/enic/enic_flow.c
> index 539b0eb725..0622655b9b 100644
> --- a/drivers/net/enic/enic_flow.c
> +++ b/drivers/net/enic/enic_flow.c
> @@ -1514,56 +1514,35 @@ enic_flow_parse(struct rte_eth_dev *dev,
>  	memset(enic_filter, 0, sizeof(*enic_filter));
>  	memset(enic_action, 0, sizeof(*enic_action));
>=20
> -	if (!pattern) {
> -		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
> -				   NULL, "No pattern specified");
> +	if (attrs->group) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP,
> +				   NULL,
> +				   "priority groups are not supported");
>  		return -rte_errno;
> -	}
> -
> -	if (!actions) {
> -		rte_flow_error_set(error, EINVAL,
> -				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
> -				   NULL, "No action specified");
> +	} else if (attrs->priority) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
> +				   NULL,
> +				   "priorities are not supported");
>  		return -rte_errno;
> -	}
> -
> -	if (attrs) {
> -		if (attrs->group) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_GROUP,
> -					   NULL,
> -					   "priority groups are not supported");
> -			return -rte_errno;
> -		} else if (attrs->priority) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
> -					   NULL,
> -					   "priorities are not supported");
> -			return -rte_errno;
> -		} else if (attrs->egress) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_EGRESS,
> -					   NULL,
> -					   "egress is not supported");
> -			return -rte_errno;
> -		} else if (attrs->transfer) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
> -					   NULL,
> -					   "transfer is not supported");
> -			return -rte_errno;
> -		} else if (!attrs->ingress) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
> -					   NULL,
> -					   "only ingress is supported");
> -			return -rte_errno;
> -		}
> -
> -	} else {
> -		rte_flow_error_set(error, EINVAL,
> -				   RTE_FLOW_ERROR_TYPE_ATTR,
> -				   NULL, "No attribute specified");
> +	} else if (attrs->egress) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_EGRESS,
> +				   NULL,
> +				   "egress is not supported");
> +		return -rte_errno;
> +	} else if (attrs->transfer) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
> +				   NULL,
> +				   "transfer is not supported");
> +		return -rte_errno;
> +	} else if (!attrs->ingress) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
> +				   NULL,
> +				   "only ingress is supported");
>  		return -rte_errno;
>  	}
>=20
> diff --git a/drivers/net/enic/enic_fm_flow.c b/drivers/net/enic/enic_fm_f=
low.c
> index 4b0a513977..38af93ca20 100644
> --- a/drivers/net/enic/enic_fm_flow.c
> +++ b/drivers/net/enic/enic_fm_flow.c
> @@ -2205,44 +2205,23 @@ enic_fm_flow_parse(struct enic_flowman *fm,
>=20
>  	ENICPMD_FUNC_TRACE();
>  	ret =3D 0;
> -	if (!pattern) {
> -		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
> -				   NULL, "no pattern specified");
> +	if (attrs->group !=3D FM_TCAM_RTE_GROUP && attrs->priority) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
> +				   NULL,
> +				   "priorities are not supported for non-default (0) groups");
>  		return -rte_errno;
> -	}
> -
> -	if (!actions) {
> -		rte_flow_error_set(error, EINVAL,
> -				   RTE_FLOW_ERROR_TYPE_ACTION_NUM,
> -				   NULL, "no action specified");
> +	} else if (!fm->owner_enic->switchdev_mode && attrs->transfer) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
> +				   NULL,
> +				   "transfer is not supported");
>  		return -rte_errno;
> -	}
> -
> -	if (attrs) {
> -		if (attrs->group !=3D FM_TCAM_RTE_GROUP && attrs->priority) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_PRIORITY,
> -					   NULL,
> -					   "priorities are not supported for non-default (0) groups");
> -			return -rte_errno;
> -		} else if (!fm->owner_enic->switchdev_mode && attrs->transfer) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_TRANSFER,
> -					   NULL,
> -					   "transfer is not supported");
> -			return -rte_errno;
> -		} else if (attrs->ingress && attrs->egress) {
> -			rte_flow_error_set(error, ENOTSUP,
> -					   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
> -					   NULL,
> -					   "bidirectional rules not supported");
> -			return -rte_errno;
> -		}
> -
> -	} else {
> -		rte_flow_error_set(error, EINVAL,
> -				   RTE_FLOW_ERROR_TYPE_ATTR,
> -				   NULL, "no attribute specified");
> +	} else if (attrs->ingress && attrs->egress) {
> +		rte_flow_error_set(error, ENOTSUP,
> +				   RTE_FLOW_ERROR_TYPE_ATTR_INGRESS,
> +				   NULL,
> +				   "bidirectional rules not supported");
>  		return -rte_errno;
>  	}
>=20
> --
> 2.53.0

