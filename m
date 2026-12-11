Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381DF606A336
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=pxIPLwax
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E010C402E7;
	Fri, 11 Dec 2026 12:35:05 +0100 (CET)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013035.outbound.protection.outlook.com
 [40.107.201.35])
 by mails.dpdk.org (Postfix) with ESMTPS id 6EE3D402A4;
 Fri, 11 Dec 2026 12:35:04 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=msr3t4aF29Qs4HyPbL2IiBWhZkaBoUYp0sLDKIBdGbh7oNU6/38edOw8Hb3mhaAU4ULc3peHQeG4Za+8coltFeYGl8gv/VpX4sRE0G1yfCHB+z95sDZSjd8zdFe6IqLuE2yO4C13l2dMOs/yRfzUVyVyF0c0t8Fk1+cvdItTa/OkPpL2PQ3u4chRBJFAmcco4/QDQ4f8eaclY1dcdRaxfYtFK96TpidyThRkCKQiWv9hzii7TDgnbkozewKrbnaB2RO3857jQyfj3dPQqY4uXbmqf1ww25NS1D2KgrfG/wAnUaEpPosqxi4pE7L0OQo/+j526jwxJZdcxWptcb1Y8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qP2+iF1RUZSmAO2cmaTMwBQNM0bBJIlh/FVg7xOWdN0=;
 b=ikx5UGhB0oakfTSot2KnrPP8u5yOhcAn1y1CMrmvN4ov1Yq5oBDTxfLehilHZYz1zrf+wNZECS+CgzFKtq2RHRNRPZgVAsqmvbBGXpXwUd1X4HosAX9DkUf4aXifnwtTzPYdQDyoidBPSsuCXjJgKg1zz6AcV3NYRdt5Twr/piJS4fUbiw2wMS82TE/EiGfgMJ4SOu8Qqq4c4vioHvjqJjSzaBVEFpQC7YQemOZOA0Eu/xFY1B8URFXrKgdi+CEdTIK5/kw3REPslOqAG4TRFdKeiKDIKwjuK9X+HULpWgkX84EldUhw6CBuG/x8+nuT7XMyvToZxkoKKcTrr05ADA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qP2+iF1RUZSmAO2cmaTMwBQNM0bBJIlh/FVg7xOWdN0=;
 b=pxIPLwax2X7wfnfACKX3dOy8aMHAkf/UdNgsuhgoJFMNSMaRst5bOrbkazb/h92NubigTiLwBwU62HVjhwJuwQNDdGyNVEnLY78Zr3Dc0f6jLtbbPuQFK51L0vyN8TVA/Ba9ImvcVU0wFY1s+TO2Oh9rP6kekP6QmXDxM+o0xdX98w8bvBxw9Iy1TQQYINagSe9CvbgvHCSnnUO/EYfQVx+vXp1XNXuG8zhLG7/DGKPiCSi/Yeug+P16Szi5qoTF0IwHs4XyXoC3ChcNUI3o4WK+H8AQIviUFgW7eLVDSt3ODctVL2XGZekf8K1mSCuOGhT5weirNh1aBbUXkXTEeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 BY1PR03MB7922.namprd03.prod.outlook.com (2603:10b6:a03:5b6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 11:34:59 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 11:34:59 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: dev@dpdk.org,
	stephen@networkplumber.org
Cc: bruce.richardson@intel.com, arnon@qwilt.com, david.marchand@redhat.com,
 Cheryl Bansal <cheryl.bansal@altera.com>, stable@dpdk.org
Subject: [PATCH v2] eal: set errno when shared config init fails
Date: Fri, 11 Dec 2026 17:04:45 +0530
Message-Id: <20261211113445.1597286-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130150902.2562849-1-cheryl.bansal@altera.com>
References: <20261130150902.2562849-1-cheryl.bansal@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0019.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::15) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|BY1PR03MB7922:EE_
X-MS-Office365-Filtering-Correlation-Id: ed7f94ea-d7b8-4f29-5c25-08df577ac9ea
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|55112099003|261028144727099003|10067099003|56012099006|261022105027099003|261026121527099003|261021121427099003|261021135927099003|261026140227099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: WOFWaY3yI7BMYy93phLAnLwhpknm1jBk6vhWXouJrzbMTwdc3pFKJgj/LIICFs0wDndvlkFqyzZ1Mb24hY627Rq9fJX6AOQ7UEKYH9A4NkMIXEvIBEdNAf5U6J55DgZKQkYsgmoFF3T6DZlJs2z8Jry7Rf7T2L29SYmqJ8vy0xkXB+e4+seH7bd+Ep6gBm4dQbANoz0zm59EGWTgHaUbGzvGWwwsRQJnlGjgQrynCJYgsFQPka9wWyTwHIcZmdXhWKf9IVmwRpHa8RhdZOwwCwRiBUxPmh5o227naWUi7SE9a8R2FW7zD74M82cyT7uI4K/8h+9s0vUbqbLXxxDXAqVvVjKF22bRvgJ9Ww5avazycAYmyy7A4/KRZ279LKsiklJBkX9KA4VT6igcZs83bjPBXKYCCI85+BX5bfgI/hU5SQy4eaCsAUWD5RxInArPcNWjhZr+x+7WQ7oDBTwYgWsdGkJZLulUZQDDQGLq5xsaDjuoa8LGd/uKRTYXzb43t2sv4uhuZQOgsS4DK7Sh8QuSEeCHrq3jXw6WZWP5/+XDojQUny0QzHHmdxlJCkfvfmSoFvDndwnozeZeR3mzrHH/SDaL2s5MhjMUQpoHabWj8AtYpiCbJAjyf69MA1dW8lNTY+x15ebmE866W5Z2VXQl7rFYAyOgSdgvWMZSMo8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(55112099003)(261028144727099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261021121427099003)(261021135927099003)(261026140227099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5nV0knCwAo4vMfa/QZmqyjhqqb3pkZPkCsNhXwTdTu/nzvpaVPUEOQOLZjp0?=
 =?us-ascii?Q?tCe1W4x7iDjjNZv23q7xfeIb+/TIKAS6r1jDWOeDTJe5AhZ+W021Mrl3XgeU?=
 =?us-ascii?Q?UK7yqRwVK8oaJs+UGDKqmis+gppMnkxD+uVVTDJzifO6BTCAJOBUgJhO76lP?=
 =?us-ascii?Q?lVk5Aw/RsB1b8dVo3MxQ5cpkH5xukWwyLoy+6rDRppeohg51td4brDMO1CXb?=
 =?us-ascii?Q?h2ogMXxPXP5Q3V3qkooa/KgQy6tAHthsNYKCIBG+nUosFTSeLKHQG/3XQpd9?=
 =?us-ascii?Q?4U2f9nV3eNxYYKaOR10K9c2HgJ3SC8SiH/6sa8D/+zu4kiDWWdSiBEYip/rN?=
 =?us-ascii?Q?pEID8CeWRdapw2SiqJJOlP55njKTOc3aQcCfE8kTdYTk4nvP0X0hIu2NNjO3?=
 =?us-ascii?Q?JsB4elyyOfyLJUAN6Htg7rJDYMilq4SJ4XcaJPgPAb7EJgTZJ7KB86NQt2x7?=
 =?us-ascii?Q?HzYimT9av2pINhouQRqHzK1zGV8rliGDObm8NLnWU4ByNQmiS3umLV0rxWuy?=
 =?us-ascii?Q?HcSB6oBax+MRev0JM0Eh4zkvTpNEa23SkgNvIgWGqe7H9/R72ztgBHC7nF8i?=
 =?us-ascii?Q?ZfaOvAqIDsQzHXFfBRRjJbfSi7eWJVII+swQxnLjSm6AD6vqoOBw1/5+dMSV?=
 =?us-ascii?Q?kfSZQMKZ/CFiHCY+acje0sYME2QVL6F03NgTcy1OAXnAJxFGD4bsJKXHmtJO?=
 =?us-ascii?Q?yODW+RUNc5LWsoUNIlJrSTlPHaVNF21wg+ycB1IUAu6cV7Wxdw4464ZAA8Sj?=
 =?us-ascii?Q?q2XPLjiUDr/IetLHvCdy77K36ORmcxcLfFpch2l5z0QzJW3fn7lpJ+ds47Bo?=
 =?us-ascii?Q?vg/Zy7SuxF+N2C8nbrbreaR1SZzkdqhJvoViM58PGquCi0Bbu44pVmrkmsxj?=
 =?us-ascii?Q?v4QWGgncwk524/b2dEjPUquGDdz1xp6E9JxF0HOF8WDbyzy3xeLJCBZh1iMM?=
 =?us-ascii?Q?ozNs7PFfo7DcYri8FlNhRioyX1Twqa8+HOnwb0r53dZ7FlNubNuM3Vwsz+6a?=
 =?us-ascii?Q?5HqjkxVno4yo3+UusZRIwVh5VhG4Piy0hTSGDfRAnKgCqOeEuACfxwTbx7lE?=
 =?us-ascii?Q?VVIhe2R2hrVDbSLgVRu7NjvllA/Ae1r0cOqmqQl2LKh9KCTXR1wmjTlTTgzu?=
 =?us-ascii?Q?WfxfeyTe0CsrFZubsWVAzP20q3znbBrfayqCL8cxQY0w5c0PxK1uu/yJ63l7?=
 =?us-ascii?Q?qIwwC5lrPr+3nxqQkaFZQA2BnZjoo+zcZnOTHEtYHMb60KUAR+gfHJIr0J6u?=
 =?us-ascii?Q?BD9lquUVCx7faBYrehnUACKTx9lvhRy/p0aekbZHdeZu+ebkV2UDZLKQXccQ?=
 =?us-ascii?Q?8bkATGeKrhHLw5cq2vz0DienGmsZw5zjm35Me67beC1sdEljCPlLEM8nRBJ5?=
 =?us-ascii?Q?BGjl8V8h5OLPwJ4/+2iZ5zZrmzoCxy/8JsTjmxJebvFgEm6xEAHEF8g/p2YF?=
 =?us-ascii?Q?3BAG45RM1E3PHmzsMkzs0JLGQYpo1Qav2PnwG0izMVdbXrl5zlMP3R8mmdzm?=
 =?us-ascii?Q?Pel6ijLFqrsdGb77G/e2WKTr/FChVO0SUruC5aRu5uHD3goumwUKXoxK3s9Y?=
 =?us-ascii?Q?zJa8pLUcYiIg0ItW615mjKRJHV2oDno5zuqdB/y0n6Mt3xdQhxlJmY4UrdwL?=
 =?us-ascii?Q?N7LJi+zWDo5oRQ30wRt0P8zgr6YAeAg0ls2E8s84fGZxTAbKtqK10YH0Dg19?=
 =?us-ascii?Q?UDZTv+8OIku9Prep6mNKoMfrOuD+fpZ1fXdQDuXjv1//dL+XdxOhFOOIEjUD?=
 =?us-ascii?Q?OAtLJvTs4A=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed7f94ea-d7b8-4f29-5c25-08df577ac9ea
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:34:59.8012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HgkP/lkpDV+3ehfuxEUXCWvf/CoaLUUBrZ8Vi6qpxPETT0lm4z3QvRgSA8OYxdDY2MpuLFEnaSdrw9qi/CgSJC7zH3Y5DYts0sknb/MOohk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR03MB7922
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
 - primary process refusing the secondary: EACCES
 - invalid process type: EINVAL

Document the new values in rte_eal_init().

Bugzilla ID: 2156
Fixes: 4e8854ae89fa ("eal: do not panic on shared memory init")
Cc: stable@dpdk.org

Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
---
v2:
  - set a different errno for each failure instead of one for all,
    using EBUSY for the held lock as suggested by Stephen Hemminger
  - document the new values in rte_eal_init()

 lib/eal/freebsd/eal.c     | 11 +++++++++++
 lib/eal/include/rte_eal.h | 11 ++++++++++-
 lib/eal/linux/eal.c       | 11 +++++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/lib/eal/freebsd/eal.c b/lib/eal/freebsd/eal.c
index faf5f0e911..ced6470383 100644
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
+			rte_errno = EACCES;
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
index 7241f3be5d..dc68ea0e4b 100644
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
@@ -106,9 +112,12 @@ int rte_eal_iopl_init(void);
  *     ENOTSUP indicates that the EAL cannot initialize on this system.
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
index 278504237d..fc6fd4fb98 100644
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
+			rte_errno = EACCES;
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

