Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B0A606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 11:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=KF3ujUCm
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C1EDF40288;
	Mon, 30 Nov 2026 12:11:29 +0100 (CET)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022074.outbound.protection.outlook.com [52.101.126.74])
 by mails.dpdk.org (Postfix) with ESMTPS id 9598840279;
 Mon, 30 Nov 2026 12:11:28 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RqoScLEiYqUoNKQ66yBv9KgIHMLNfv+gHmwjGll6L1XfMpEY0UXuNOLWbq28eDGX4AJyO1QAGPpKUEd9/N/2mCCqTAZOgw1fIfMNclKaul9+jblo68E7lgagsUA1gh2O16DqUhMCx4AriHK125qS9NJdlKXtHSljC2isZ0fUo51fn0NmtLvxum6Ez4LOCzSR/dNZCqgSzjH8tus4+1QuyO41FkgGmPY6I7LbtK9eDg7gh60rcj4vuZO/5gtTZt8a3rSyjgIhnKB8G9zSlENWLpeh+T3pE0yLJTA8wDahGchZfhtMf07nitXfc3It8VcY7Pd/9u8bgRJ90ELFGj2rJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6zI6S0dWONbbShrVT2N4qJM+sO0HN4elhfa5dz1yeps=;
 b=n62jRuTIQ6yHDn0RMN7Pyjmw/wC1pQVKO6Q/0Mgq7BAz4H+3vDjmRgUQfqVfsRSuE4EgPvnVXZyibC74xsgMdM4S5AFnrmwgDtlRrE3Sz1HoRSLRcc2cgVRBKYHXSJxwGKfQ/gtP9Ga3ikDg4xGJctZcowoFjNFFsHH7+3UJrWBklfpGbqSVQcOqAw4ePfcwptL1yUZjxAQH2wvtg6T0qfrKOsNflc9GDXk44C3F7RI6DhZQHebq1lE2L4bMmo63nIdJogIq4198PQ+dCiAJUOD/zpyJA+981y1yNADXHHhBs+4kTL8OVfsrHuL8I8y8ZDqCsOCrOOIyZyCnGWFBRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6zI6S0dWONbbShrVT2N4qJM+sO0HN4elhfa5dz1yeps=;
 b=KF3ujUCm3nnOUWbn6qcn5XoBeCE2z2BtUOJSnFfLaKxS/p9CZ/TOOohk+m86m2Dmw+zjmOV2lf+9lDCS0FfAjYM4nl2x4qpwnRC84iUtEM77sGhBLtSAYhwE81vnLLLEm6T9NIRwdkXt3D4cAGLAOQjyR/tgqEMq2Jr6ZGiuqrhW5O1b4qUsNJK2Hf8pMzdy/KhsiQsrmt/L6WrSbMmVRKXOwsKjM7jZrXsJEmpuTkg1KDVQ8vpK370LhWommoixDg6LUmjDVZIe64f82oY27AZ3//HhawlwY9HRbD0Q+ZXYRa+hRKM6Ns/xAQ/snBOS4E1GVODfdxUs35aMbofYHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from KL1PR0601MB5567.apcprd06.prod.outlook.com
 (2603:1096:820:c5::14) by SE3PR06MB8641.apcprd06.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 11:11:23 +0000
Received: from KL1PR0601MB5567.apcprd06.prod.outlook.com
 ([fe80::5d45:e82a:e0bd:49f5]) by KL1PR0601MB5567.apcprd06.prod.outlook.com
 ([fe80::5d45:e82a:e0bd:49f5%6]) with mapi id 15.21.0688.008; Mon, 30 Nov 2026
 11:11:23 +0000
From: Sunyang Wu <sunyang.wu@jaguarmicro.com>
To: dev@dpdk.org
Cc: anatoly.burakov@intel.com, david.marchand@redhat.com,
 bruce.richardson@intel.com, thomas@monjalon.net, stable@dpdk.org
Subject: [PATCH v3] eal/linux: ignore ENOENT when unlinking hugepages
Date: Mon, 30 Nov 2026 19:11:02 +0800
Message-Id: <20261130191102.39432-1-sunyang.wu@jaguarmicro.com>
In-Reply-To: <20261129171247.50172-1-sunyang.wu@jaguarmicro.com>
References: <20261129171247.50172-1-sunyang.wu@jaguarmicro.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY6PR01CA0017.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::10) To KL1PR0601MB5567.apcprd06.prod.outlook.com
 (2603:1096:820:c5::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR0601MB5567:EE_|SE3PR06MB8641:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5d514403-6fc0-4e3b-80fd-dc9e96b34588
request-id: 78b70f7b-f5ad-4da0-988b-08df4ed2aa76
X-MS-Office365-Filtering-Correlation-Id: 78b70f7b-f5ad-4da0-988b-08df4ed2aa76
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|52116014|38350700014|56012099006|10067099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|55112099003|22082099003;
X-Microsoft-Antispam-Message-Info: G/kUCA+TVX5CsBgiKwc0mEATGu1ND10tbKtZvWh3oITK1uFWa+iBVLUNuFJpMJfiDOs1snv9hEYLjMTILy+shUyjQf345A69DS7lAJyIEv0Ygf0HDxwqOHrPXsnvW30mKX1tWSnmnNu8NfZ9DxaBYr5EfPKVnVtU7HVZtkxKuo4ixI0yaJxgAgt+V88WrLwMDu3uYtkmsjY1A1iYnQAZTHCoI34UoMm1mtAPsPDHZiR8k9yYK2mMxI9wMyFwkhR8DPexmjpx6NJB+e2xLTst49n3MQWyDjlXeKWun2GeYAf798tqoAOFeY2fykIVo/6CCwiMq34wALzagSVzH24vg9cBuvz1mKIHvNWKHT0eZRzjodJZD1EmUs4znbxGsK8u/nEbvCMML2QoXA+oZQT3w7mYVgnhSh+KRT/3vhI/oLLU5XJzbZVyO3+xUgd/9anpn8OA+P9QkehgqeuObZzW0a15fsg5o1DMftL0iXFZWnlVGPP+uhlwgfNTK65txTVSTYyKuQ1j6KOQnfZU//Uh7yeIfWU0IRe0+BKjActyseiDhHVCLMh5fLMIZPyJWUxxGaze+535zAnNQfU6aFcdQQV/PgT5+QtJZzFTw6kDHMEc36tpB2xaP3N9RmztGdZEaKsKL6cU4YnennKqeTyaY0IoCx/WKUDdxw1RXIx/VyXE9sGKCKiAYg13CYu5VXdqKT8ObEujWdMzklxrujM/0gksLkfGmP+I4jitjSvmzZk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(52116014)(38350700014)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEt3WDRDbUJBS01uNW9PMlU3b0pzZXFXZXQwbE9KTmY1TmtFdWIxVHFTMHlw?=
 =?utf-8?B?dVVpSnJBaytSRUt2NlpCajNnQWc1T1lkNXdvSlRKRG5VUjdmQzVpdjNtN1NK?=
 =?utf-8?B?dkV4TkpoVmk1b3BWY2pLdTdsdE1GWjA2NGJkRzgxVUlIOGJZbFVHNkphdndZ?=
 =?utf-8?B?YkZSZjBwWDFIeWU2eTNZakZSOHFFay94SFFTdys5TmdPbnR6dis2QzdNSkFl?=
 =?utf-8?B?djEySDNCTWpMa0F1d0pVckxsTythY0VFM2RwUDFTNDU2dkxZcnQ5ajVLRG02?=
 =?utf-8?B?Q3N4VjdTWVNvQ2x6bU9vcmZhR1BTdGlaSWtaazdwUUw3dXJockxRbWxXam85?=
 =?utf-8?B?TVRRQkNMelVpRVJjc2lscWNqM0hiY05Jclo5N2YyK1EwcUpWcEZzUXZKQlAv?=
 =?utf-8?B?Vkp6cnRWbFYvU0Y2dFJ2YmNqOFR6eUM2cTg3Q3NyOVRhMjd0dnhPMlIxMTE2?=
 =?utf-8?B?a05tV0N6TDhkZTN1VDRNeS9xSndiNFZYajl2Ky92MnFJN3VWZ1piTXMzcGRY?=
 =?utf-8?B?S3h3M1BGdmFGNjlCVkk3d2owVmp2T1d3bnRlVE41OGs4S2Q4VnIyeGhIeTF3?=
 =?utf-8?B?R0EvYmYwSnQ0NmwxRjE0Mnlta0RTUFgrR0ZtTkd0RUpMWDRFaFBWNWM0UGQ5?=
 =?utf-8?B?TUV1bERMcUFDcDFmcmgxdndyMVpQSUZ2c1VTbUgrL3dsaFVXcFBUakVLWEhD?=
 =?utf-8?B?Nyt1OWI3QzZwTTg4bG1wZUNLRU5RYmJGc3JOVUI3VVIySE9QOGl0TTJKNGRs?=
 =?utf-8?B?bGRFSG9GODFRcjQ0NWUyTVhZZHFFVGwwS2xSOFBtY0RaaXNEaGxONjgwNDFw?=
 =?utf-8?B?aEFVdjJuU1NReWJmWVU0bVJBaXI3eVBqZEhuQm8rczljeTN3Z05laVJIUTlx?=
 =?utf-8?B?MGlIRjNMY21iVU1sVk16QmxRNHppWlcyQWV1R2N3YVVUV0JPd2w4SGExWXQz?=
 =?utf-8?B?NmxLbTdvdWIvRUkyTUFGbWp4VmRYUm1WdHZSbWxmYTdlN3FnNmF3U25mTm1r?=
 =?utf-8?B?bFRBOHN5eWNIS1k4VDBPUTRPYTJuSG1heTFyOFlLTzNKeHBhRllnTTh0cFVH?=
 =?utf-8?B?a2ticDV6NXU3dndLSyt6NFFKb0xwTW9GNCttc242Q29oZkdySzNvOGY2NTJj?=
 =?utf-8?B?ZnFVUFcvc25kNWw5UnVZZWpiVFJObXcxS1NZUGxqYit0dFJ3ZDc0TGpOOEdv?=
 =?utf-8?B?NWswVk1nK1dkSUxLNlY4WC9QMm9JVUVZSnZ6b3pITjdOZWlMMVJZNTFaaEpn?=
 =?utf-8?B?Vk5vWG5zREVwOVNKV3FDRlFYS1BHSzdGQVhha1VraWRrWUVHQ0Z0WlpWa1lH?=
 =?utf-8?B?WlJVbXR6OGdwbWoyODBrQmllT0pTaDkvdVpqa0hyMjZwbXd5QWJZc0lEMjFV?=
 =?utf-8?B?TldjQnlTL1FuMm9uWUxqd1kxb0VyMDhFYWFjRGptSzAyb214d2JPQ1FDbWg5?=
 =?utf-8?B?ckg5R1ZiekJjWVlKSkhjazNYV0d5ZURwOVgyQW92VVNqb1YwaTg1UVozWFJN?=
 =?utf-8?B?YmFsbzNOSG5FQzhEUytzczU4TzIxbTM2bjR0TURNejBQa2dlN1pXU2xORkd0?=
 =?utf-8?B?NjRNVlkxTGJiQy9aS3pjeUIvbk5rOG4wQW5JSUYreUx3aVIzSktTRDFMRiti?=
 =?utf-8?B?N21VNnVUNHFCTmVjRXpxZ1czUlVtcjgrSncrQ0pJUVBqU3lVQUhmNEhHYWhq?=
 =?utf-8?B?aWFsK3NLbHdTcnl2TzJIQmhFNU80dExVTlE2TDVPeHJsUXQ5UXA2aVVPTjM5?=
 =?utf-8?B?UU9pL1RvcTFNTHRFNHlucmlFZDRnRXV4M1ZDRXV3WEhsWkVLQ1ZPM01UVHlE?=
 =?utf-8?B?dktScnR2KzVhSFY0TkpVTUZOZUI3T3I4SjJCSVQzaE16OHgzTHhzcUdvNVBR?=
 =?utf-8?B?Yk9qbjdjdml5TjVFdXFBOXQ0OVNDdVpIa2M5RUE3d0dWa1hEUndlNlRJZUpQ?=
 =?utf-8?B?KzN5V0puVUtMZFA0SDJnRy9vVmF0TXhRSnhMZE5rWFpFbExiOVBtYmNaL2Nm?=
 =?utf-8?B?a21vamlpbllvSXdheFJiTXF3Rkx4Z0xQS1A2d3ZtcUdqbHJKME9FZlBMa3RB?=
 =?utf-8?B?d0x4OVo1M21WUGpaZHB5N1dzcWVuanNzWnhhalpnNks5UHhGcmxVNXFlbTA5?=
 =?utf-8?B?bGJ6VG5mQyt6aEtmZXNmYVowTjlOT0xIRXJyVElrMWZ0WXJncjY0Sk1rNytW?=
 =?utf-8?B?YU1oUkJnM2NmenFTT2o0MXBlVGl3WmZjUEJCTHgzc0pMd2d1cVBtZGIyU0U4?=
 =?utf-8?B?REVGK3JFMjdvbjZFRUxCa282VG9Ed241dFczWTdYc0ViY3FWeGFJb3NPNTRx?=
 =?utf-8?B?ZkRjSzBwOHRTdVpERHNhMGFEZ1lFeHQzYUxrSzZ1K1pGR3FDOGJkZ1BDVFE2?=
 =?utf-8?Q?M8etGrfLl2FMvNcM=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78b70f7b-f5ad-4da0-988b-08df4ed2aa76
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0601MB5567.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:11:22.1591 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hlP8ENlypeSIdov+g2gn3BPigzXjhZXsXS71lS1yRYyr5WR7+KMMnvR7NXktpYeFCruoqDLgHQ+70xPWaBbOTfuObowNmyGySyrr7sMHkQQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB8641
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In --huge-unlink mode, alloc_seg() may attempt to unlink a hugepage
file that has already been unlinked in a previous step (especially
during dynamic memory allocation / memseg resize).

This leads to:
EAL: alloc_seg(): unlink() failed: No such file or directory
EAL: attempted to allocate 1 segments, but only 0 were allocated

Fix this by ignoring ENOENT (No such file or directory) on unlink(),
as it means the file has already been successfully removed, which
is the desired outcome for --huge-unlink.

The change only affects the unlink_before_mapping path and does not
mask other real errors.

Fixes: 44dfa8a17109 ("eal/linux: remove support for Linux < 3.17")
Cc: stable@dpdk.org

Signed-off-by: Sunyang Wu <sunyang.wu@jaguarmicro.com>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
v3:
* Compare unlink() against 0 explicitly, as suggested by Bruce Richardson.
  No functional change.

v2:
* Use 12 characters of sha1 in the Fixes tag, as checkpatch expects.
---
 lib/eal/linux/eal_memalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/eal/linux/eal_memalloc.c b/lib/eal/linux/eal_memalloc.c
index 8bfcbb1469..8de62db0c4 100644
--- a/lib/eal/linux/eal_memalloc.c
+++ b/lib/eal/linux/eal_memalloc.c
@@ -551,7 +551,7 @@ alloc_seg(struct rte_memseg *ms, void *addr, int socket_id,
 		}
 		if (internal_conf->hugepage_file.unlink_before_mapping &&
 				!internal_conf->in_memory) {
-			if (unlink(path)) {
+			if (unlink(path) != 0 && errno != ENOENT) {
 				EAL_LOG(DEBUG, "%s(): unlink() failed: %s",
 					__func__, strerror(errno));
 				goto resized;
-- 
2.55.0.windows.3


