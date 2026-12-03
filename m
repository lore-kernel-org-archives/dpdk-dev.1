Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85273606A33C
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=dYLL/b3g
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0914A40E41;
	Mon,  7 Dec 2026 11:56:51 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id 397B4402D6
 for <dev@dpdk.org>; Mon,  7 Dec 2026 11:56:49 +0100 (CET)
Received: from pps.filterd (m0050102.ppops.net [127.0.0.1])
 by m0050102.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id
 6B7A30ro2922208; Mon, 7 Dec 2026 10:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=apr2026.eng; bh=79bSmpSDb
 iUVqXXJkPPi76IMTLYybw86JlFvnRkZeac=; b=dYLL/b3gzS2cC6HVBzfNBYdYQ
 CwBG5ghGFv5o16UcqUWaY7XFxPm9t9k0fgViuXMl8j9uefngecMWTbuu/s3sJjfo
 bImplUs4Zb2JOsVZxY6Jb+PnYyFzwOKTCzeeROSabhCSweYjMllB61qZ3t2bV5aB
 7UBTDdshx8oVbAQY355sSjKTOzkf7LRJQ5KNw/Y/4EBPnBMQ8U5Xli4pLS/kmnky
 2Heyz4zxsX7yu7tz558xsYhYXObgF4j20kTllqkrnGZSrmeDEq4EcR6eIV2MQdjB
 c4XnYZgQlfWUZrJ6JxWZ6Sr65JrH61Qjv0RQX+MvObKZCzk9J2BHZkaPkGRqA==
Received: from prod-mail-ppoint3
 (a72-247-45-31.deploy.static.akamaitechnologies.com [72.247.45.31] (may be
 forged))
 by m0050102.ppops.net-00190b01. (PPS) with ESMTPS id 4jcbk2v644-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 10:56:47 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint3.akamai.com [127.0.0.1])
 by prod-mail-ppoint3.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6B7AhEAE030134; Mon, 7 Dec 2026 05:56:47 -0500
Received: from prod-mail-relay03.akamai.com ([172.27.164.88])
 by prod-mail-ppoint3.akamai.com (PPS) with ESMTP id 4jcetxbpnk-1;
 Mon, 07 Dec 2026 05:56:46 -0500 (EST)
Received: from ubuntu-26-04 (prod-aoa-dallas2clt14.dfw02.corp.akamai.com
 [172.27.166.123])
 by prod-mail-relay03.akamai.com (Postfix) with ESMTP id 328D9204;
 Mon,  7 Dec 2026 10:56:46 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>, Thomas Monjalon <thomas@monjalon.net>
Subject: [PATCH v2 1/3] mailmap: add new contributor
Date: Thu,  3 Dec 2026 06:54:10 +0000
Message-ID: <20261203065412.26062-2-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203065412.26062-1-nhudson@akamai.com>
References: <20261203065412.26062-1-nhudson@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2612030000
 definitions=main-2612070032
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX48GsREUuOdNI
 bHtKWlwY6YXJP0Q33XI7YIWqGdLYVkQJvRX7/1wa3ojcmh3LRSLMz2DMxm01uUIMQBhfpqWuirL
 AEBVtKAJRr6Wk7SWso38B86HqnHOiUk=
X-Authority-Analysis: v=2.4 cv=Z+R5j3RA c=1 sm=1 tr=0 ts=6b1690ef cx=c_pps
 a=x6EWYSa6xQJ7sIVSrxzgOQ==:117 a=x6EWYSa6xQJ7sIVSrxzgOQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=Pq72nHwyFlvh3xMh7ENp:22 a=X7Ea-ya5AAAA:8 a=QyXUC8HyAAAA:8 a=7CQSdrXTAAAA:8
 a=0FD05c-RAAAA:8 a=ByBwikQxUwpQDpVA218A:9 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=l1rpMCqCXRGZwUSuRcM3:22
X-Proofpoint-ORIG-GUID: B0GUzuWf3SXdZJYD-vpMYTJ6zFmigbAB
X-Proofpoint-GUID: B0GUzuWf3SXdZJYD-vpMYTJ6zFmigbAB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX2EpfDoFYN4SQ
 4dAlREqgE7pcGzSSupJ7+OHywhC+D0v9rj/YDGDMlTpNbso48d3KKhRVKdC2X6+PAg+7fkRx9ac
 JpVOwYqJN7MPjevdqlRTHuzebBK3ccVNxmeOG6RoWFEOo30PY/rnL2a3than72XH2OSX+0uVOgm
 Dp2PMSHeWYLZgae/uhwxiWooxcSVoXPkGl16E3xN+lERbwgBDNNNAiUJWFoy9HDHdkR2D1n0ixW
 06ddlfHjOxmww73p4y+ZCfcV7fOmh7LZAX7hlDt4LSwpXoslF+DdRs6CYjQG/IF+nBwJ5TW968A
 8dhRuZ2OZH9FChzdZrINVkzmGgRt5VBx3Zcwoux1varfEhT7ovWmJ3qHwHFTGs8EphjSb6eKkSt
 tCa7JkoOV1tJBKAT3DNSLkz+JtCct0UaCcDhGx6eXmLeneu2n2WeAtUQBiuO6Mb58f75VAkNz4a
 T68ZBHqQM6D3LAYktLg==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11988
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 phishscore=0 suspectscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_96_XX,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add my name and email as a new DPDK contributor.

Signed-off-by: Nick Hudson <nhudson@akamai.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index a0096fb97a..245040ed6b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1226,6 +1226,7 @@ Niall Meade <niall.meade@intel.com>
 Niall Power <niall.power@intel.com>
 Nicholas Pratte <npratte@iol.unh.edu>
 Nick Connolly <nick.connolly@arm.com> <nick.connolly@mayadata.io>
+Nick Hudson <nhudson@akamai.com>
 Nick Nunley <nicholas.d.nunley@intel.com>
 Niclas Storm <niclas.storm@ericsson.com>
 Nicolas Chautru <nicolas.chautru@intel.com>
-- 
2.54.0 (Apple Git-157)

