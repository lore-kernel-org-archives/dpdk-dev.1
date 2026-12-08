Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DC4606A695
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 00:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0PC03kAv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8ABBA40ED2;
	Tue,  8 Dec 2026 01:34:25 +0100 (CET)
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com
 [113.46.200.225])
 by mails.dpdk.org (Postfix) with ESMTPS id 29B98402A3
 for <dev@dpdk.org>; Tue,  8 Dec 2026 01:34:24 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=YK9N+L6Zqzg0MttmaFo7AGX9Klen7r8hGOVAM9aIhso=;
 b=0PC03kAv3d3zCFPUqXzkTd3WgK34yfI6lhKmrb2zmfcjPMpBU55plnP4R6wHNjJmm0ARMepx0
 SA2DMFWgq0uunvOkaeK7uWrGQGiGLnwnxRGqzk8fikXmZrYZ0e0NyPrgY1aCAMUvywqwD0jFrHT
 UlAf/978mcQDdwXfvVvN6NQ=
Received: from mail.maildlp.com (unknown [172.19.162.92])
 by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jk0LG1s53z1K9BL;
 Tue,  8 Dec 2026 08:32:54 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 5E62B40565;
 Tue,  8 Dec 2026 08:34:21 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 08:34:20 +0800
Message-ID: <0f1257ec-11bd-4561-a425-12b599c7820d@huawei.com>
Date: Tue, 8 Dec 2026 08:34:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 64/68] net/hns3: use kvargs hex helper for capability
 mask
To: Stephen Hemminger <stephen@networkplumber.org>, <dev@dpdk.org>
CC: Xingui Yang <yangxingui@huawei.com>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-65-stephen@networkplumber.org>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261205205221.1131118-65-stephen@networkplumber.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo500009.china.huawei.com (7.202.194.199)
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/6/2026 4:50 AM, Stephen Hemminger wrote:
> hns3_parse_dev_caps_mask() does no validation whatsoever: strtoull() is
> called with neither errno cleared nor the end pointer checked, so
> "dev_caps_mask=junk" is silently taken as zero and "dev_caps_mask=-1"
> wraps around to enable every capability.
> 
> The value is documented as a hexadecimal mask, so use
> rte_kvargs_handle_hex64(), which reads it as hexadecimal with or without
> a 0x prefix. The documented form "dev_caps_mask=0xF" is unchanged, and
> so is a bare "F".
> 
> Note that hns3_parse_devargs() discards the rte_kvargs_process() return
> value for every argument it parses, so a malformed mask is now reported
> but still leaves the default of zero in place rather than failing probe.
> Propagating those errors is a behaviour change per argument and is left
> for a separate patch.
> 
> HNS3_CONVERT_TO_HEXADECIMAL loses its last user here, and
> HNS3_CONVERT_TO_DECIMAL lost its own earlier in this series, so remove
> both.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>

