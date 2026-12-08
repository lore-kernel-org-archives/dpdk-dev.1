Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244FE606A32F
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ruw/EbjV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M9EBhD5q
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EE9DA40B8F;
	Wed,  9 Dec 2026 12:05:59 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by mails.dpdk.org (Postfix) with ESMTPS id 81F7040EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:33:18 +0100 (CET)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88R0Yl2100394 for <dev@dpdk.org>; Tue, 8 Dec 2026 08:33:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=V0a8CaUHcab
 5iI5NgKjhs+N8+nKh0azDxNMIS9Zz82s=; b=Ruw/EbjVw3TGleeFXxnZILtQeCB
 oWEM1o+19qtJp3iLg/lA70/c7KUdCKTjJPL5OD+S730RAlMxBSq3ZjYNmqdwvFLA
 1io+sRQFpIRCiS5278YH0Xvr4uF6De1IJoH4zbarMmVOFLU+AKomf+vghH2UERme
 TI3VpHk7WsFV6sQK/lvH5t8+apPOfXRz+NDlrWW66SR8lhCMGKQm6C/U+nCbjERL
 BhB1SjMylA4hz69p0DPGJiIc5ZaUS8SRlO+AN+BB4OsZvGvatpwsIw1xcutr1ozv
 cBUeGYXeSbIgrRi7KnYZHEQTuV6AgAgx3PA7DoBnvhoDwU+R5KF2DBYnauw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4g0vh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:33:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3875029077eso12552702eec.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796718796; x=1797323596; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V0a8CaUHcab5iI5NgKjhs+N8+nKh0azDxNMIS9Zz82s=;
 b=M9EBhD5qZZna/wexa/ZpdZBsn/gxGNJ1B4/YENkn2hWgWJUEreHD8pagdlpmBfvLL5
 NlLVFKrXnD9I15Bm27wR7CcOKRWtxWini4pOmG2SHCPemoW6vAH6wmK5IlwioZeJgIIT
 9LR0md97qgFS/KVau67IkiDc7bZ97+l3Nmevmdst6FntBCx4CejPi3Y5krBXNhm9Ns4t
 k8nf/JVXh40p3YVdqt7lUXbgJr51LSE8Ze1Y3zP4IAlOLanNs5NqqxMj8qrIEcMBhQXj
 mYXAEBaqCDgqVy/N+pjIdVJQypAv2tJHhy6WuqDg7a+wxT3kVPoIeXelwNrqIuzjNXJz
 iYMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718796; x=1797323596;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V0a8CaUHcab5iI5NgKjhs+N8+nKh0azDxNMIS9Zz82s=;
 b=IPs7FAjIBiO8hfpt4oVX6hHCtiVgLETLdpac2Af9YVaR1aLxy8mw0+MfR9CVQ5aeVq
 AmEepLi87Sklg+pdzvT3nvCvOKfiJ9L2ZcBYwd0N/35WmiQee7p7WydMuGBuRZnd15+u
 DjJ+TiVNgInZ3uteV9GTR1Bs/CiD2h2KXsKMJvt/yTaSDpFW4rPNsvH06rMaqyWAHfdV
 JWa2N4GRZF5LXf3NDFSFjSdzoyyGDGlY3ZOHFhCCmr8GmF+8RxD54s4hzfNDBPi5UZM9
 R67FcxmfFq4gYf/5lXBQjtOLJofRXTy7qUHul3V34Tl+N3FvtDGhg+2IjCfV9/eePyd4
 U53A==
X-Gm-Message-State: AB4q+uHcH9Bzne3dyGF6Klbg6g9pEDelHvrewKYt0c4CE8XPLqPQ+DTg
 XsktxlfacATdUMcBBDqPMrY98DAX7pSw9Bjceu1doWsdD+ARETELq1Aa0wgiWazDUe3fhEdkzgI
 8uRVUw8s+Zu+ZgiP92zBJjvLfpBXoVKZU9PlzK/mWJIAfLRCt66juwQ==
X-Gm-Gg: AZFdTZcPQpeopdFmClelVa7zEEYMADjkMu8Q5EO4put/9pRXL5QfdCzCqOb3fTyVkRr
 /2XCSnQuibY4GdLEIhNYCHBKMnQjlwOOy7FdKZxCfkPkuxUyuptJbPXO7HoSiIypbA8r+iMINH7
 gLZ5qWznuDBfrwd3rjtrNsfMfWrvjFwb9iYbempqO2WI2qUjHuu4Qx/z/6IhFg7u/jxN7Tot/2O
 t7J26qc5nJhStgHbu65yroXuGtN+ZlKmPxhpl6P0hjLRaBDz1ArvaiPeuLVWryPhSvVhSDwQAl5
 2dw+4c+AxqpTkR/kMwbgp2u13r8tnWUZtpF4FwscKDTFCKRefdAqDoZkKsKRoLgqTmjVRz671r7
 JLjXHVeVf5Z72Id3zv1jUSg9bfN/bzqzpyjFtfuCFdNS/kKUtZ1HNCbcEDhKl5VH2MAr/Uqc=
X-Received: by 2002:a05:7301:9c07:b0:387:3d9a:d2d4 with SMTP id
 5a478bee46e88-3875212ff89mr12424901eec.19.1796718795988; 
 Tue, 08 Dec 2026 00:33:15 -0800 (PST)
X-Received: by 2002:a05:7301:9c07:b0:387:3d9a:d2d4 with SMTP id
 5a478bee46e88-3875212ff89mr12424879eec.19.1796718795315; 
 Tue, 08 Dec 2026 00:33:15 -0800 (PST)
Received: from hu-pkiran-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm48045702eec.9.2026.12.08.00.33.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:33:15 -0800 (PST)
From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
X-Google-Original-From: Kiran Patchala <pkiran@qti.qualcomm.com>
To: dev@dpdk.org
Cc: Kiran Patchala <kiran.patchala@oss.qualcomm.com>,
 Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: [PATCH v2 4/5] net/qcom_ethqos: add basic statistics
Date: Tue,  8 Dec 2026 14:02:37 +0530
Message-Id: <20261208083238.1127320-5-pkiran@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX+EFXnQVQbkGq
 8yP3FiKcmFvILZdhiTKy89A7ltrN/46FsyAHzKJqLsxYCw4B5sNSIaV2Y5SPMMVLA5JGS9abrPX
 SdV+idloAEe3fIen4u4wC5txFR33eNs=
X-Proofpoint-ORIG-GUID: gMml27KIA3KU6GkiTCN-8fk-Vk-E6M_n
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17c0cc cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=qeUIzUjHe0RVITTpLVUA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: gMml27KIA3KU6GkiTCN-8fk-Vk-E6M_n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXzIlHAFvxO4yi
 FFR2asTGdeMQmn4xr2sjkCtizUDonK31uQYZb7KJwVUXEA0qeMcAf5IgjS2Nm6MdCf9JiWk/sgr
 gOpWfvyOV/3tdRCUTp9oizgFTz/88biN4HvgTB7dwnjlx+Je+n1j47r8UWzi7iA9wrgeshnK99b
 PFVtPJ4i0ClPKqR97DtQ0R+40QO4m2UxupO+fGWFi3WEbUw7YhfsG+jqRTtdnLlAVP8wg107hyE
 816zGXKJ/NQF8I615FEuh7AXQbdkOR1nSOUC/wYiUVQ8TFqgMtk20Oz2kQ1ESRlO9KnesIiZN2z
 AsK8UK6ZL8RdQpLljN0B9PbmYWBHN4pNfLtLpcNs+ojm2CU28NZ2cjF+6kA2SxubhPB7ltQehtn
 x3p8Wv+Xh026oMX9BqaD0Je8oxT4fJ1DsqpZkh3APMdRNT5wQySkjY9cHdcKMv6fQVBI667zm0d
 kzUxD4zi8SPYBzON6Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:05:56 +0100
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

From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>

Add stats_get and stats_reset, reporting the packet, byte and error
counters kept by the burst functions.

Co-developed-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Signed-off-by: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
---
 drivers/net/qcom_ethqos/ethqos_ethdev.c | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/net/qcom_ethqos/ethqos_ethdev.c b/drivers/net/qcom_ethqos/ethqos_ethdev.c
index 4f2b495bc4..8c1d8d240c 100644
--- a/drivers/net/qcom_ethqos/ethqos_ethdev.c
+++ b/drivers/net/qcom_ethqos/ethqos_ethdev.c
@@ -725,6 +725,48 @@ ethqos_mac_addr_set(struct rte_eth_dev *dev, struct rte_ether_addr *addr)
 	return 0;
 }
 
+static int
+ethqos_stats_get(struct rte_eth_dev *dev, struct rte_eth_stats *stats,
+		 struct eth_queue_stats *qstats)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+
+	RTE_SET_USED(qstats);
+
+	/* the queue counters are updated by the burst functions */
+	if (priv->rxq[0] != NULL) {
+		stats->ipackets = priv->rxq[0]->rx_packets;
+		stats->ibytes = priv->rxq[0]->rx_bytes;
+		stats->ierrors = priv->rxq[0]->rx_errors;
+	}
+	if (priv->txq[0] != NULL) {
+		stats->opackets = priv->txq[0]->tx_packets;
+		stats->obytes = priv->txq[0]->tx_bytes;
+		stats->oerrors = priv->txq[0]->tx_errors;
+	}
+
+	return 0;
+}
+
+static int
+ethqos_stats_reset(struct rte_eth_dev *dev)
+{
+	struct ethqos_priv *priv = dev->data->dev_private;
+
+	if (priv->rxq[0] != NULL) {
+		priv->rxq[0]->rx_packets = 0;
+		priv->rxq[0]->rx_bytes = 0;
+		priv->rxq[0]->rx_errors = 0;
+	}
+	if (priv->txq[0] != NULL) {
+		priv->txq[0]->tx_packets = 0;
+		priv->txq[0]->tx_bytes = 0;
+		priv->txq[0]->tx_errors = 0;
+	}
+
+	return 0;
+}
+
 static int
 ethqos_dev_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 {
@@ -918,6 +960,8 @@ static const struct eth_dev_ops ethqos_eth_ops = {
 	.promiscuous_enable	= ethqos_promiscuous_enable,
 	.promiscuous_disable	= ethqos_promiscuous_disable,
 	.mac_addr_set		= ethqos_mac_addr_set,
+	.stats_get		= ethqos_stats_get,
+	.stats_reset		= ethqos_stats_reset,
 	.dev_infos_get		= ethqos_dev_infos_get,
 	.rx_queue_setup		= ethqos_rx_queue_setup,
 	.rx_queue_release	= ethqos_rx_queue_release,
-- 
2.43.0

