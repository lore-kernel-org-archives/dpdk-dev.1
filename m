Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FD3606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PK7+M/9w;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNUpFdb8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A2A7040281;
	Wed,  9 Dec 2026 12:05:56 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by mails.dpdk.org (Postfix) with ESMTPS id E1C6740EE4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:32:49 +0100 (CET)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88G0cu226103 for <dev@dpdk.org>; Tue, 8 Dec 2026 08:32:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=wnL6LrDGlsZfXCzBCkv5FVA1ORlQXUc7MBp
 1cPLJhC4=; b=PK7+M/9wNbQ4xGULb6qx3aM7JSXOcomTCIt3jeDZVLmhRl0qZzn
 sYqZVKe5Zs9nzbWbIv/msG5U+uI1CYoauFsiwuuTLZONl0fD1u9bBxu9jmKit05x
 Vs//asR+sEEe16OT/gq9UpJMe9YS6rP7aJHm1nJCC/dyCHc18SZDEBC62ON7nm/h
 /4SV+OoVNoc3eg7foVKbwhyuzmDQvurjLwtwLAzzBddQJaB6XRUowQjZsqAExRZG
 oQ2WoQK7vahvjcSMPcBHrssYiW87F7kunXgGZUMa4eVkCa7uMzzEyKhPeiM8Hf7X
 65L+LYaaxRvIyknxgoiq/Wa+voqNToozpxQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yg2a6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:32:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-383ec96a7deso913617eec.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796718767; x=1797323567; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wnL6LrDGlsZfXCzBCkv5FVA1ORlQXUc7MBp1cPLJhC4=;
 b=MNUpFdb8NSKkjzgg9ZsFyCl8aNcQdXFf+yCg65iPObnWrLSsrjDYjSRSLV9bcw+EbA
 ZvXZdUAhRyr2VT+3RcCa44dOy2bmJUBfOVTH33nNozdX1/MwM6fpAIIy0oSsbX0+NqfM
 NJSqi2SON3t1rXrlnYOUKbPLZ2prvWJ5LdJ65gW6ZfKi/17XO5F6gf8VUbV1QdFdqcNm
 TxggU8c7osSosPmFBA2OtVKod5//Lhkno9F/+Ecfvp5RpQCpg8SN0iQi89ymCsKeS5zM
 WEEFk4UQWzHu/dJUu6wwZ68Te0Rkecc6X7fGtxUBXumSd3FcFFo+Kx2TP4Vm4KOKktgg
 uEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718767; x=1797323567;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wnL6LrDGlsZfXCzBCkv5FVA1ORlQXUc7MBp1cPLJhC4=;
 b=qHMUzVUe1Jh1PCDshi8URjzroURAugFn3a6b1vp6oE/dakIUM+/dPKYjwx8w5G97U1
 tA5MhxNEmCGwoDbqlFKQyfAgaTQP3jySWpacMZyieBhiPkU0atzi21KMRP7+iMUxzDgl
 eNcsS0UKsBxNRbt5fQk1h3uRFvcgVhZnFc+TM6fb/Tv84Y8K/BRfvPrewHcrb++Ift3q
 RYgV7CbDfRi/QHSc9+FSgwKc6f2rV9aZyFRt9RHAWIK2WCpmqzhZRDHjiZT/xId/IqeU
 21jpTwkDT0kNgwilM1qoidbbSKe8S83kHdffmsng4nTkawo5d9yLustG4dD+dhKCL1ls
 sFaw==
X-Gm-Message-State: AB4q+uERXdCNP7y6PTsLcbTJpMQPa0HxnF5ym66I2shGvE6VnkcRc6Vl
 vExcCHZULnrdixz1STNWQ1xkaUmMkIbGxNT0jU+tTNxAvHE7VLWn7mi5uDazKd6EjvKK1Mf0mvU
 XHP/02fFuiykx+wD0OPIb2W7CRctqFXYWm2ilHkNLGKRM+Vfxc34YgQ==
X-Gm-Gg: AZFdTZeYYhTQOXajZh3Yl5j1plWo9Lim4sArlDkJrh30ubnbhM/mD9jY/htX2eCvyn7
 po9yA9z2nWSJwLtag7g6eOTIgB4bfguh0S/gxv+XlcZbX14skJJKoBJ4ASEgSht2YDmR/X4Upfr
 x3OkYmgJTFsiCxJPRp/XIz24mFm6qam4h+hc80K0Ubur/7T5dgXZLiJv9k4oekE6tmGyNqZYYXY
 RmLQ+x+Pxd4M3CO2gBfQ4+KOpXlfBSALnEgrWjDO2aMWnDbfzQOeKyfvwXe28UpshYDEyxMT3nI
 mrQxp938n4IgSUg1S71cKQgePSXJbDKqHq/kWi5zdqVZlFiocVpEYkWrCWd54p1f6nc9lj6Rnim
 FLlj4DmXHCqxH3foAYGSjQ0corkVUnut/DJxqktTINndg46NWcKArBapGXT5rKdKW/jB7JiU=
X-Received: by 2002:a05:693c:8642:20b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-389aca0f164mr2163602eec.27.1796718766825; 
 Tue, 08 Dec 2026 00:32:46 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-389aca0f164mr2163580eec.27.1796718766258; 
 Tue, 08 Dec 2026 00:32:46 -0800 (PST)
Received: from hu-pkiran-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd32sm48045702eec.9.2026.12.08.00.32.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:32:45 -0800 (PST)
From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
X-Google-Original-From: Kiran Patchala <pkiran@qti.qualcomm.com>
To: dev@dpdk.org
Cc: Hariprasad kelam <kelam@qti.qualcomm.com>
Subject: [PATCH v2 0/5] net/qcom_ethqos: add new PMD
Date: Tue,  8 Dec 2026 14:02:33 +0530
Message-Id: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX8AkQijTltlQ2
 c1vt9aH3nORDt8NHPT5p7TpiqVynpn0WyxGvQTEQW5a000HhBW9QgG/Rwtk11+0nzEFUih2OxFa
 1fn4vcjpL1sJwG2IbOiY6voLrtCNxwDz8wehsGdacL48YimOQhWKqdX/q7h9fEFWeQSQ8b8V+8D
 /9sNesadKLIcxxYjjk5arAEl2IGw2fh0OJyLy/YMIEIjdeuwacoTiCWuhz8OgqAs83TACO3xtm6
 sdKt4aYPoQnzkgZks+qTctX8eQLd77QXcaG4YH4IAFPd84yrb8uyZtdaZQBqK0hfgTz6WceG9qe
 zbyyOcPbOOQmwkmaGlHbOYqzD/bw+DIuwUWmk4Lip/ODHs7M1pQo7cQmXUqn6zZHnMbFTiZgJAg
 bqlBVs2/JhuVYJSygaM9IrrCytUKAP5w/+yYXKLtTNP/ceRI14vdrVBqXxSaxc+r4lTjNlNZ2F9
 hGvyl0bzJh06Yqm6ALg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXyP6NI1Z75vPL
 LLf6l7n08USWHG/2nKYEF1A1n3nVHNOpspy4VRJOoK44b6xjOvlNeamUXmR6FhYttBzyi5Y9wKy
 +Hus4tTT0/UYekAzEa1FoHiO3iljvSA=
X-Proofpoint-GUID: oGd5Cssj4wjt_2_eN8wlKF4OcEK4Ns-O
X-Proofpoint-ORIG-GUID: oGd5Cssj4wjt_2_eN8wlKF4OcEK4Ns-O
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17c0af cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=DcNA6cBDfKFFOFnMUUUA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hariprasad kelam <kelam@qti.qualcomm.com>

This series adds a poll mode driver for the Synopsys DesignWare Cores
Enhanced Quality-of-Service (EQoS / GMAC4) Ethernet MAC as integrated in
Qualcomm SoCs, e.g. on the Shikra EVK.

The device is enumerated by the platform bus and bound to vfio-platform.
The kernel driver is only used for clock and PHY reset before the PMD
takes over. The device DMA is not cache-coherent, so the driver is
built for 64-bit Arm Linux only.

Supported features:
 - single Rx and Tx queue (DMA channel 0), 64..1024 descriptors
 - IPv4, TCP and UDP checksum offload on Rx and Tx
 - link status through the DP83867 PHY over MDIO (1 Gb/s only)
 - promiscuous mode, MAC address set, firmware MAC address at probe
 - basic statistics
 - DMA address width check at probe

Series layout:
 1. skeleton: build files, register definitions, probe and remove
 2. link status, promiscuous mode and MAC address ops
 3. Rx and Tx queues, device start and stop, and data path
 4. basic statistics
 5. driver guide, feature matrix, MAINTAINERS and release notes

v2:
- Addressed AI review comments
  restrict only for arm64 compilation
  Descriptor cache maintenance races with DMA write-back
  TX ring can be filled completely, then the queue deadlocks.

- Resolved warnings reported on V1 series
- updated Maintainers file 



Kiran Patchala (5):
  net/qcom_ethqos: add skeleton for new PMD
  net/qcom_ethqos: add link, promiscuous and MAC address ops
  net/qcom_ethqos: add Rx and Tx queues and data path
  net/qcom_ethqos: add basic statistics
  doc: add qcom_ethqos driver guide

 MAINTAINERS                              |    6 +
 doc/guides/nics/features/qcom_ethqos.ini |   14 +
 doc/guides/nics/index.rst                |    1 +
 doc/guides/nics/qcom_ethqos.rst          |  285 ++++++
 doc/guides/rel_notes/release_27_03.rst   |    6 +
 drivers/net/meson.build                  |    1 +
 drivers/net/qcom_ethqos/ethqos.h         |   95 ++
 drivers/net/qcom_ethqos/ethqos_ethdev.c  | 1118 ++++++++++++++++++++++
 drivers/net/qcom_ethqos/ethqos_logs.h    |   25 +
 drivers/net/qcom_ethqos/ethqos_regs.h    |  294 ++++++
 drivers/net/qcom_ethqos/ethqos_rxtx.c    |  410 ++++++++
 drivers/net/qcom_ethqos/meson.build      |   15 +
 12 files changed, 2270 insertions(+)
 create mode 100644 doc/guides/nics/features/qcom_ethqos.ini
 create mode 100644 doc/guides/nics/qcom_ethqos.rst
 create mode 100644 drivers/net/qcom_ethqos/ethqos.h
 create mode 100644 drivers/net/qcom_ethqos/ethqos_ethdev.c
 create mode 100644 drivers/net/qcom_ethqos/ethqos_logs.h
 create mode 100644 drivers/net/qcom_ethqos/ethqos_regs.h
 create mode 100644 drivers/net/qcom_ethqos/ethqos_rxtx.c
 create mode 100644 drivers/net/qcom_ethqos/meson.build

-- 
2.43.0

