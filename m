Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7169F606A320
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=Xc0eeNgd
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 634E5402BE;
	Mon, 30 Nov 2026 17:33:39 +0100 (CET)
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com
 [67.231.157.127])
 by mails.dpdk.org (Postfix) with ESMTPS id EBAEA40279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 17:33:36 +0100 (CET)
Received: from pps.filterd (m0122331.ppops.net [127.0.0.1])
 by mx0b-00190b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUBkN1M2097230; Mon, 30 Nov 2026 16:33:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=apr2026.eng; bh=79bSmpSDb
 iUVqXXJkPPi76IMTLYybw86JlFvnRkZeac=; b=Xc0eeNgd7K0DB+gdkBU6i5OTM
 tkAPCpMTxaOCnB8O8aqpD27pEBiZNDuDbT9C+JTjNQszIkTaDPN6rV7uryGMfkF0
 qAQ2URbL3fX3KtTwKvrAseB2dO7DarRLLkUJMdQ9VlCx7uaxDKlAv4n8cUTlhBZs
 1Ds36KVjKhdkpKjOaJJGfN7SsVdrVpOoIZcUWfffGaMb4xYM0tzhmJsISL+ih3HS
 IsqIw0mlFXk+QyaTyETIqxnuK09vfGzVyy7yTBsBixluuDAK9kuxNTUdyfmF4H8Y
 Ms65F84cMoxuzgPEFt3FauhrGgKMIVaMC7KP052BH4oQRTwtNMlHUSYiTXvyg==
Received: from prod-mail-ppoint6 (prod-mail-ppoint6.akamai.com [184.51.33.61])
 by mx0b-00190b01.pphosted.com (PPS) with ESMTPS id 4j7mpvsu6u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 16:33:35 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint6.akamai.com [127.0.0.1])
 by prod-mail-ppoint6.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id
 6AUGMTCf018862; Mon, 30 Nov 2026 11:33:34 -0500
Received: from prod-mail-relay01.akamai.com ([172.27.118.31])
 by prod-mail-ppoint6.akamai.com (PPS) with ESMTP id 4j7u5yghvd-1;
 Mon, 30 Nov 2026 11:33:34 -0500 (EST)
Received: from ubuntu-26-04 (prod-aoa-csiteclt14.bos01.corp.akamai.com
 [172.27.97.51])
 by prod-mail-relay01.akamai.com (Postfix) with ESMTP id 95958E;
 Mon, 30 Nov 2026 16:33:33 +0000 (UTC)
From: Nick Hudson <nhudson@akamai.com>
To: dev@dpdk.org
Cc: Nick Hudson <nhudson@akamai.com>, Thomas Monjalon <thomas@monjalon.net>
Subject: [PATCH 1/3] mailmap: add new contributor
Date: Mon, 30 Nov 2026 16:33:04 +0000
Message-ID: <20261130163306.11116-2-nhudson@akamai.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130163306.11116-1-nhudson@akamai.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11982
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 phishscore=0 spamscore=0 adultscore=0 suspectscore=0
 malwarescore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2611040000
 definitions=main-2611300065
X-Proofpoint-GUID: ER6hg5TI49lAQ6LrdjWZPWnIfme8uLdU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX5e47Weqh1qPM
 Y8D+dXcOkUlEN+2+QQALLp2NOw/FTNR2xc2oyjVv83pA88E+rWbJaPwdV6DauBph0ES3idGATOU
 SxMLtTWSLLOunQiBo4lq0ykUkPIIY8KaEURmcrhNj/eEpwotUnr9KyjogS2cg6Zc62hyqwXkAqy
 H++ZZ+72hSWsHOgX/OmOkBkFZXMNyk8HtL2YJEchc3jnSJ68A1nlOej4lbfci1ToR/HVPCqf2p5
 kRP1VAtC+B5ATeVj/1Ud7WQW1ZfjsF02eqbBAnpPNcfSY9kX6s1UOz8vYo6iEnU3JKw3M6jLPG9
 izhyKV0Zxdasz+vt17btJqlE0ouYET/rQcIPSHdNg3E1T4UMYaN102yINcRq/kttQ0T97qd9q+o
 QAbEfxEaYaA3cs/UX0Jms29Ex8q/SKhmeHwDpOh/y7wfMejdQsPG5sTSxhjNJibxaX4MXDao4tE
 jXYtxzhSbFvzS6OwL+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX7CYQd3VhLh+M
 80/k3nxvlYSxeqnewUSKJwLpad2uJxPtAnm8REbLYO2NjUJZgn7XylU9l/7cG8e8BFA4ZbD7cRH
 p8Ai+B72Xd3YAOzf74CWWKDRmulLDns=
X-Authority-Analysis: v=2.4 cv=Q9VHcI2a c=1 sm=1 tr=0 ts=6b0da55f cx=c_pps
 a=WPLAOKU3JHlOa4eSsQmUFQ==:117 a=WPLAOKU3JHlOa4eSsQmUFQ==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=VcQvXEo1OZcA_IiPcy3B:22 a=X7Ea-ya5AAAA:8 a=QyXUC8HyAAAA:8 a=7CQSdrXTAAAA:8
 a=0FD05c-RAAAA:8 a=ByBwikQxUwpQDpVA218A:9 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=l1rpMCqCXRGZwUSuRcM3:22
X-Proofpoint-ORIG-GUID: ER6hg5TI49lAQ6LrdjWZPWnIfme8uLdU
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11982
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 clxscore=1011
 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611200000 definitions=main-2611300065
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

