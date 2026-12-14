Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA1A606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=c7SL7nL/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 073324064F;
	Mon, 14 Dec 2026 07:13:37 +0100 (CET)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012040.outbound.protection.outlook.com [52.101.48.40])
 by mails.dpdk.org (Postfix) with ESMTPS id EC1A0400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:13:34 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k6OO1e35WrdP42tguzCxTJa36E9dOgLMq2zmDBMJHhmte1H+27rZWuw6cL9ZhzLAyLv9FNe4LtLuw74wyAVvAOof29nlH5lnXc/4R4hCKar/domngg4DlpTBNHnId/n9QW55VdXN+FNlftPWV7UPG0K74K0CPGnIP5StlMi+OkSh4sd5jP+tGAOFE/dHSH7QBEQRkZBGGLhnL5fH59YW77k2E+KLdEY845O0Iaoqk80XETu+qvVisD0LfsQJja6YnbFOJc4PEuBg0kSOYUrQ8cTAAn43oRjCs4bbgDcbpxE6TDb0gR/MfquUGyG1hxvaroGbnkz+luZqhfhiwnX6nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=APoMRcbOUlP1jC/s/vvIniX0Zra8GKCN/3XhkLdiU18=;
 b=aKgUf+tQt1MjVg6s4H8dewipB5QOobmdCsqaEiA8fnbJ65zhOtvmqP7GDM0k3TlD+zNllHK78Y18R4ssXFCQ/E4Gex/nICXLo5qG1gpbqwJJKhKv7/aquPFyHnLC3bMKo+vkAa8+uUuWt2tgK/V2u62MHLxsKthq8+bBhs/Mr7K2/9GGjRzzRus/yW7J1ZZ8+jjEwJCA8nhNMtF7185wQI8FLF5RGw54tWTknuw4nzOJysoFRLU+/d1wcsc5RJ0eMQ611mPXRB4Vwx1Nr0U/rfc5uuyb56occRjy0ofR+BUdVDsTYUOtR+KWGOB9E61noVoEq6K/OHYAI4bTJ6u7vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=APoMRcbOUlP1jC/s/vvIniX0Zra8GKCN/3XhkLdiU18=;
 b=c7SL7nL/zMG+vzM7IY0iEPXsz05MOtbp3Dui1fS4Zuu2gkWu735nZUhJSvg46qJ0TLXvLdqO7z2TXW4oigg2HKa3jYoIIa0Mxe04eCOuzgLzYhIGoKLzrujqbp38v0ZfgPALzTR0jrTOkPci+wMcQI85tYZJ6i1on9dILGYBgxEccumtxH6wSCFtwKnpxz8bbZNtVHj5OYXrXnI0W2gAIUnAHGIdJUrpvUyMjTGq2qqaqV1GkY6bVLthv9fZ/BgGhyesy4wcykRqcHkm84/YdVEZDscbf/MpfUa8RPSiRdxVniVC+rcMUWiUePUc27zEHDzQkOVc8zIncJ8RZvJf+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 PH8PR03MB989186.namprd03.prod.outlook.com (2603:10b6:510:3b2::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 06:13:30 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:13:30 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org,
	stephen@networkplumber.org
Cc: bruce.richardson@intel.com, arnon@qwilt.com, david.marchand@redhat.com,
 Cheryl Bansal <cheryl.bansal@altera.com>
Subject: [PATCH v3] eal: set errno when shared config init fails
Date: Mon, 14 Dec 2026 11:43:13 +0530
Message-Id: <20261214061313.2579684-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211113445.1597286-1-cheryl.bansal@altera.com>
References: <20261211113445.1597286-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0024.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::12) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|PH8PR03MB989186:EE_
X-MS-Office365-Filtering-Correlation-Id: 789c1c8e-2630-4d47-2dd5-08df59a95fd8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|55112099003|10067099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: HJkF0tueCFPPbtGp0FLpfLD1ccjqWgghzGOTGPOjyj7dWk5X+T8xhMBRLOxSk92ENgFkkufbq/hGdH00Y5Uuc1JVLeWWpzMVWQ1RjuGpsyclDNw0cK9ZZnMNw1WqLKgfBRmrAzXGzEDWjn/DIyRybzDknAhXmxXVSGBkWtp1b5wDuJwBnxMaXqKzUK9rUDB1+zSHfC/806APKOCDZDysFFDu5pkcNx//et40NHtRIlRuegJOU1Fs0Yz4oL1OPkVtPYAJYvie3NeqwpqqZeKGcfkuWIcODU1ltAfSgaacgO3UIMbnapx5yM8MNfiheHLPIj+GionTZ0AlrZWS1c5fHKmGCuN1oel26jHuajRqVdPIKxmVzk0xhHZXClo0Ab137EJ0yE++l7Uurxh94PHdVzNl+VFYjJ5hyu737OVc+o6hdNyW8bl5W3Rd7c54zjp8ZjJB1DpDCRPae1stvT/kEsw/I2WgnJgzHzwU+S1M0hT49vuxqk66goITdRaSR/p6ieM1HwxBo+vnYwlcLXVUL/857B5+U1TVTaYVYWqnmPJ/2x7hqETNaTrnYGW5rrPfutvbTEgN6mE8dxzQofZ59yA9LPJG/kd4R4Al7lTgeG0jyxZIE78Osiqv38d3aTTwvLCgYNAQ/sZoFRIZZqOAF8fx5BLkEizHGQecBUXABH8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(55112099003)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OOtLVmekOhzhHSFXVuIsuz+owi/IPjtbB74DrtfGV+DVaASOU8MLVZk+sIHR?=
 =?us-ascii?Q?v3xG+eepeTcEs/L6/yGGEtrxAujz3Bb6lm08TEm5FvEGXc6canD0+spZ8NFb?=
 =?us-ascii?Q?teptF6jctxqEsA6OMxurLFQZG4N4o4PMBivnMqfr/B3bP7t4aCDaOxJVhfKt?=
 =?us-ascii?Q?0ZTsoKuhiBf9uEoE+irJGdP5JCvx8cUJX4nJG4JIjiyifCCYjEVT7DM7Q/PC?=
 =?us-ascii?Q?bE2HZer+Z2sbYmORmfIREUe38YBBRe2oj1RPqFHYdlxuy85Mmn9AUWFcJ9ts?=
 =?us-ascii?Q?vU3TBysIq/0fzvi2gLVUA6oIK0GX1kYqSZF6P99ijPmouHqmI1IX/1dtfZC8?=
 =?us-ascii?Q?mMls+v92S/FtqpTAlWomeaLbw36AjSYI+e+oTa3OEhMT2CnHy8VJR+rZ6fWn?=
 =?us-ascii?Q?r6cfdYI6/otI1id7SlnCnHsB4vposHMs4gDYJy9pMPUbi0JN9RuUQQGLpnQ0?=
 =?us-ascii?Q?6iFzcAUMvQRqdQqe2eqM62/+YmKK3DDRUVL5YKSmeEMSKuVwcZ5weFpUF/10?=
 =?us-ascii?Q?VoCrwfrCHpdTr2h4wDwotzPRJeB8a6L6AAyOc5qQ6AS6B136VZL6xCiSXGQ6?=
 =?us-ascii?Q?XsQ7kChEzawm0uj6oqa3SUBkHDuF2k5aRUx6jj9lPxn+Y/EXA1IR0ga8NsEm?=
 =?us-ascii?Q?NctPzkOfwlfFizrC2SaX4/GLHd4F/F5qNVE2riss0LHMsiblV+ZQE1cekOEz?=
 =?us-ascii?Q?kj+pkq2JtX35YZ7J2Ekk264cHd0LOHgpV/Z7K55PcwAPhrEMbPn6gIEg9rf2?=
 =?us-ascii?Q?kZaNX9FOZK7aNln73m/5m7tAL6VJ9SnpNmLDwdMdFUttQPmEO9eOUxul9o25?=
 =?us-ascii?Q?zCqt1957XwWBFC9NIh6VHMhJOJO7Ao8m3Bd5LUdWdSPTYcD4cp9/RQcD6A1b?=
 =?us-ascii?Q?Y7IJuw/M671hiFF1QaNdfeKEyXRx+FjJ8YpWUMlpxXjaxYKSocPgsC7B6Zlz?=
 =?us-ascii?Q?oAZBs95HCiPyKiJTh71g5wdQGYZJhAezeqh0sFi5RvGpbwPM7u5J72X2Ga8r?=
 =?us-ascii?Q?rt8HZqUWA5mUbSjRGRWJ57anyIYgO1hVrI8WMWakesvDvIdXeA+RIpwsxqSL?=
 =?us-ascii?Q?kLz3b8iLb/AhbTBv4tq1NJkUi6jveGfdlyG9MML/VwiJloqfZVswAJp53wa2?=
 =?us-ascii?Q?Ryok5twjUgTyWX6q6JKWhOYK0KAJPlgivK58zujc/itUUTCx41lRzpfQwIBx?=
 =?us-ascii?Q?8/40+PIs5+2WGyghQ3wrln2oGS4oVgOtiyZIkbihxWqqD657/q5Dm8yTYA8P?=
 =?us-ascii?Q?7wTTOx/tcFfmfJV3XCcapl01coJbXmUXLFbF7yZ1I8lTv8z2+bqREOMpMVS6?=
 =?us-ascii?Q?U7+lUerY3csT8kRzmg7aRD91WGXKh4/j4Zx0QyvB9Vk9lZ09BOEupRdhGOWA?=
 =?us-ascii?Q?OMOWn6selxz2Ybu2dcEtSvcfO/A+eUfYIUN2kPuOQCESz8VIXGEOxoxoiy94?=
 =?us-ascii?Q?76xdYRef6Q0Guafx02Tk0wDUfG96Rtu+4bV+Zzhqu/NJ45I/Yx9GnQxjYs6c?=
 =?us-ascii?Q?ixVXoHcYZqJkUqUTZYYj50eiegzCjkh9fqd4WOrpUFOjHr6drq+2/ifwpkhm?=
 =?us-ascii?Q?EoyIC/W/fA7SAWaeu8YvWjZIVz7oIFCz6HSvpXTj1uO0ORBOQBym3oGd9gzm?=
 =?us-ascii?Q?UfNlszKsAkpm8D3fMJYyjJHsK7Eipcwlc898TAiMSyNTeKxG4VuPiI1kWCoT?=
 =?us-ascii?Q?YjI9UAPel22LcGJB5MqGPOdMUD/AUGoJ8z7vdAb1UVW9lL2xNvgJvK9EKYub?=
 =?us-ascii?Q?0CsKC7wu5w=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 789c1c8e-2630-4d47-2dd5-08df59a95fd8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:13:30.4647 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zr6twzDkSeHjJKexfBCgjSvVjH/cCJmgq6CpSif9c1ySK3ekXH9bO6wSrJMyaM90bijCNPC3sh+eaDUgwFZLfWOhtUdtlUbshtICWtI1ANg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR03MB989186
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_eal_init() is documented to return -1 with rte_errno set.
rte_config_init() returns -1 without setting it, so a second primary
process fails the config lock and the caller observes rte_errno 0.

Set rte_errno at each failure so the caller can tell the causes apart:
 - config lock held by another primary process: EBUSY
 - open(), ftruncate() or mmap() failing: the errno of the call
 - secondary process cannot map the config at the address used by the
   primary: EADDRNOTAVAIL
 - primary and secondary DPDK version mismatch: EPROTO
 - primary process disabled multi-process support: ENOTSUP
 - invalid process type: EINVAL

Document the new values in rte_eal_init().

Bugzilla ID: 2156

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
v3:
  - drop Fixes and Cc: stable, this is not a backport candidate
  - use ENOTSUP instead of EACCES when the primary disabled multi-process,
    so it cannot be confused with a permission failure; document it
v2:
  - set a different errno for each failure instead of one for all,
    using EBUSY for the held lock as suggested by Stephen Hemminger
  - document the new values in rte_eal_init()

 lib/eal/freebsd/eal.c     | 11 +++++++++++
 lib/eal/include/rte_eal.h | 15 +++++++++++++--
 lib/eal/linux/eal.c       | 11 +++++++++++
 3 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/lib/eal/freebsd/eal.c b/lib/eal/freebsd/eal.c
index faf5f0e911..e3e4a3203b 100644
--- a/lib/eal/freebsd/eal.c
+++ b/lib/eal/freebsd/eal.c
@@ -120,6 +120,7 @@ rte_eal_config_create(void)
 	if (mem_cfg_fd < 0){
 		mem_cfg_fd = open(pathname, O_RDWR | O_CREAT, 0600);
 		if (mem_cfg_fd < 0) {
+			rte_errno = errno;
 			EAL_LOG(ERR, "Cannot open '%s' for rte_mem_config",
 				pathname);
 			return -1;
@@ -128,6 +129,7 @@ rte_eal_config_create(void)
 
 	retval = ftruncate(mem_cfg_fd, cfg_len);
 	if (retval < 0){
+		rte_errno = errno;
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
 		EAL_LOG(ERR, "Cannot resize '%s' for rte_mem_config",
@@ -137,6 +139,7 @@ rte_eal_config_create(void)
 
 	retval = fcntl(mem_cfg_fd, F_SETLK, &wr_lock);
 	if (retval < 0){
+		rte_errno = (errno == EACCES || errno == EAGAIN) ? EBUSY : errno;
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
 		EAL_LOG(ERR, "Cannot create lock on '%s'. Is another primary "
@@ -159,6 +162,7 @@ rte_eal_config_create(void)
 			cfg_len_aligned, PROT_READ | PROT_WRITE,
 			MAP_SHARED | MAP_FIXED, mem_cfg_fd, 0);
 	if (mapped_mem_cfg_addr == MAP_FAILED) {
+		rte_errno = errno;
 		EAL_LOG(ERR, "Cannot remap memory for rte_config: %s", strerror(errno));
 		munmap(rte_mem_cfg_addr, cfg_len);
 		close(mem_cfg_fd);
@@ -193,6 +197,7 @@ rte_eal_config_attach(void)
 	if (mem_cfg_fd < 0){
 		mem_cfg_fd = open(pathname, O_RDWR);
 		if (mem_cfg_fd < 0) {
+			rte_errno = errno;
 			EAL_LOG(ERR, "Cannot open '%s' for rte_mem_config",
 				pathname);
 			return -1;
@@ -203,6 +208,7 @@ rte_eal_config_attach(void)
 				PROT_READ, MAP_SHARED, mem_cfg_fd, 0);
 	/* don't close the fd here, it will be closed on reattach */
 	if (rte_mem_cfg_addr == MAP_FAILED) {
+		rte_errno = errno;
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
 		EAL_LOG(ERR, "Cannot mmap memory for rte_config! error %i (%s)",
@@ -244,11 +250,13 @@ rte_eal_config_reattach(void)
 
 	if (mem_config == MAP_FAILED || mem_config != rte_mem_cfg_addr) {
 		if (mem_config != MAP_FAILED) {
+			rte_errno = EADDRNOTAVAIL;
 			EAL_LOG(ERR, "Cannot mmap memory for rte_config at [%p], got [%p] - please use '--base-virtaddr' option",
 					rte_mem_cfg_addr, mem_config);
 			munmap(mem_config, sizeof(struct rte_mem_config));
 			return -1;
 		}
+		rte_errno = errno;
 		EAL_LOG(ERR, "Cannot mmap memory for rte_config! error %i (%s)",
 			errno, strerror(errno));
 		return -1;
@@ -307,12 +315,14 @@ rte_config_init(void)
 			return -1;
 		eal_mcfg_wait_complete();
 		if (eal_mcfg_check_version() < 0) {
+			rte_errno = EPROTO;
 			EAL_LOG(ERR, "Primary and secondary process DPDK version mismatch");
 			return -1;
 		}
 		if (rte_eal_config_reattach() < 0)
 			return -1;
 		if (!__rte_mp_enable()) {
+			rte_errno = ENOTSUP;
 			EAL_LOG(ERR, "Primary process refused secondary attachment");
 			return -1;
 		}
@@ -320,6 +330,7 @@ rte_config_init(void)
 		break;
 	case RTE_PROC_AUTO:
 	case RTE_PROC_INVALID:
+		rte_errno = EINVAL;
 		EAL_LOG(ERR, "Invalid process type %d",
 			config->process_type);
 		return -1;
diff --git a/lib/eal/include/rte_eal.h b/lib/eal/include/rte_eal.h
index 7241f3be5d..0987be920b 100644
--- a/lib/eal/include/rte_eal.h
+++ b/lib/eal/include/rte_eal.h
@@ -88,12 +88,18 @@ int rte_eal_iopl_init(void);
  *   Error codes returned via rte_errno:
  *     EACCES indicates a permissions issue.
  *
+ *     EADDRNOTAVAIL indicates a secondary process could not map the
+ *                   shared configuration at the address of the primary.
+ *
  *     EAGAIN indicates either a bus or system resource was not available,
  *            setup may be attempted again.
  *
  *     EALREADY indicates that the rte_eal_init function has already been
  *              called, and cannot be called again.
  *
+ *     EBUSY indicates another primary process holds the shared
+ *           configuration lock.
+ *
  *     EFAULT indicates the tailq configuration name was not found in
  *            memory configuration.
  *
@@ -103,12 +109,17 @@ int rte_eal_iopl_init(void);
  *
  *     ENODEV indicates memory setup issues.
  *
- *     ENOTSUP indicates that the EAL cannot initialize on this system.
+ *     ENOTSUP indicates that the EAL cannot initialize on this system,
+ *             or that the primary process has disabled multi-process
+ *             support.
  *
  *     EPROTO indicates that the PCI bus is either not present, or is not
- *            readable by the eal.
+ *            readable by the eal, or that a secondary process was built
+ *            from a different DPDK version than its primary.
  *
  *     ENOEXEC indicates that a service core failed to launch successfully.
+ *
+ *     Other values are the errno of the system call that failed.
  */
 int rte_eal_init(int argc, char **argv);
 
diff --git a/lib/eal/linux/eal.c b/lib/eal/linux/eal.c
index 278504237d..0f83a959c9 100644
--- a/lib/eal/linux/eal.c
+++ b/lib/eal/linux/eal.c
@@ -198,6 +198,7 @@ rte_eal_config_create(void)
 	if (mem_cfg_fd < 0){
 		mem_cfg_fd = open(pathname, O_RDWR | O_CREAT, 0600);
 		if (mem_cfg_fd < 0) {
+			rte_errno = errno;
 			EAL_LOG(ERR, "Cannot open '%s' for rte_mem_config",
 				pathname);
 			return -1;
@@ -206,6 +207,7 @@ rte_eal_config_create(void)
 
 	retval = ftruncate(mem_cfg_fd, cfg_len);
 	if (retval < 0){
+		rte_errno = errno;
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
 		EAL_LOG(ERR, "Cannot resize '%s' for rte_mem_config",
@@ -215,6 +217,7 @@ rte_eal_config_create(void)
 
 	retval = fcntl(mem_cfg_fd, F_SETLK, &wr_lock);
 	if (retval < 0){
+		rte_errno = (errno == EACCES || errno == EAGAIN) ? EBUSY : errno;
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
 		EAL_LOG(ERR, "Cannot create lock on '%s'. Is another primary "
@@ -237,6 +240,7 @@ rte_eal_config_create(void)
 			cfg_len_aligned, PROT_READ | PROT_WRITE,
 			MAP_SHARED | MAP_FIXED, mem_cfg_fd, 0);
 	if (mapped_mem_cfg_addr == MAP_FAILED) {
+		rte_errno = errno;
 		munmap(rte_mem_cfg_addr, cfg_len);
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
@@ -273,6 +277,7 @@ rte_eal_config_attach(void)
 	if (mem_cfg_fd < 0){
 		mem_cfg_fd = open(pathname, O_RDWR);
 		if (mem_cfg_fd < 0) {
+			rte_errno = errno;
 			EAL_LOG(ERR, "Cannot open '%s' for rte_mem_config",
 				pathname);
 			return -1;
@@ -283,6 +288,7 @@ rte_eal_config_attach(void)
 	mem_config = (struct rte_mem_config *) mmap(NULL, sizeof(*mem_config),
 			PROT_READ, MAP_SHARED, mem_cfg_fd, 0);
 	if (mem_config == MAP_FAILED) {
+		rte_errno = errno;
 		close(mem_cfg_fd);
 		mem_cfg_fd = -1;
 		EAL_LOG(ERR, "Cannot mmap memory for rte_config! error %i (%s)",
@@ -325,12 +331,14 @@ rte_eal_config_reattach(void)
 
 	if (mem_config == MAP_FAILED || mem_config != rte_mem_cfg_addr) {
 		if (mem_config != MAP_FAILED) {
+			rte_errno = EADDRNOTAVAIL;
 			/* errno is stale, don't use */
 			EAL_LOG(ERR, "Cannot mmap memory for rte_config at [%p], got [%p] - please use '--base-virtaddr' option",
 				 rte_mem_cfg_addr, mem_config);
 			munmap(mem_config, sizeof(struct rte_mem_config));
 			return -1;
 		}
+		rte_errno = errno;
 		EAL_LOG(ERR, "Cannot mmap memory for rte_config! error %i (%s)",
 			errno, strerror(errno));
 		return -1;
@@ -389,12 +397,14 @@ rte_config_init(void)
 			return -1;
 		eal_mcfg_wait_complete();
 		if (eal_mcfg_check_version() < 0) {
+			rte_errno = EPROTO;
 			EAL_LOG(ERR, "Primary and secondary process DPDK version mismatch");
 			return -1;
 		}
 		if (rte_eal_config_reattach() < 0)
 			return -1;
 		if (!__rte_mp_enable()) {
+			rte_errno = ENOTSUP;
 			EAL_LOG(ERR, "Primary process refused secondary attachment");
 			return -1;
 		}
@@ -402,6 +412,7 @@ rte_config_init(void)
 		break;
 	case RTE_PROC_AUTO:
 	case RTE_PROC_INVALID:
+		rte_errno = EINVAL;
 		EAL_LOG(ERR, "Invalid process type %d",
 			config->process_type);
 		return -1;
-- 
2.43.0

