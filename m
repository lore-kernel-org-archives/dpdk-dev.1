Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3B5606A33C
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 00:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=akRcyCFy
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E0740402B0;
	Fri, 18 Dec 2026 01:50:51 +0100 (CET)
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com
 [113.46.200.217])
 by mails.dpdk.org (Postfix) with ESMTPS id A7EA840283
 for <dev@dpdk.org>; Fri, 18 Dec 2026 01:50:49 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=j+FUPsS3CpVNlgv3FUCKP5eFcSIqMRv7lH4NNynPYGg=;
 b=akRcyCFylQBHfQ5YuyPpsy8sg3wTLMIPTjmYNB0IKcXQP3MC642bvq5UQC8KEckuOAmylUdyN
 ACBVnp21+1I58ojjIOLDryfZX+KAtO6ZZmqHafd6KGvmSLW3UCnLtDG5udP3O9oD+u2+dPyctDP
 syKroHZ47w9ZHEyXi0/Ppp4=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jr8DB0DkKzcb13;
 Fri, 18 Dec 2026 08:48:58 +0800 (CST)
Received: from kwepemo500009.china.huawei.com (unknown [7.202.194.199])
 by mail.maildlp.com (Postfix) with ESMTPS id 4F48040588;
 Fri, 18 Dec 2026 08:50:45 +0800 (CST)
Received: from [10.67.121.161] (10.67.121.161) by
 kwepemo500009.china.huawei.com (7.202.194.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 08:50:44 +0800
Message-ID: <e3002281-42d4-4b5a-864b-cf96a237f692@huawei.com>
Date: Fri, 18 Dec 2026 08:50:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/9] support uncore power management on Hisilicon
 platforms
To: Shuaisong Yang <yangshuaisong@h-partners.com>
CC: <dev@dpdk.org>, <stephen@networkplumber.org>, <tangchengchang@huawei.com>, 
 <liuyonglong@huawei.com>
References: <20261216123623.3280901-1-yangshuaisong@h-partners.com>
 <20261217125950.1196893-1-yangshuaisong@h-partners.com>
Content-Language: en-US
From: fengchengwen <fengchengwen@huawei.com>
In-Reply-To: <20261217125950.1196893-1-yangshuaisong@h-partners.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM
Series-acked-by: Chengwen Feng <fengchengwen@huawei.com>

On 12/17/2026 8:59 PM, Shuaisong Yang wrote:
> This series reworks the uncore frequency handling of the l3fwd-power
> sample and extends the power library with a Hisilicon uncore driver
> and uncore frequency telemetry.
> 
> The first six patches restructure the power management code of
> l3fwd-power: the uncore and cpufreq/QoS setup and cleanup paths are
> extracted into dedicated helpers, the failure paths now roll back
> the steps already taken, and the sample can set the frequency of a
> specific package/die instead of applying the change to all of them.
> 
> The last three patches extend the power library:
> 
> - a detect callback is added to the uncore driver ops, letting a
>   driver report by itself whether it can manage the platform;
> - a new Hisilicon uncore driver is added on top of the devfreq
>   sysfs interface of those platforms;
> - the uncore frequency information is exposed through telemetry.
> 
> Changes in v2:
> - Fix the driver list in drivers/power/meson.build: place the new
>   entry alphabetically and add the missing trailing comma, so the
>   series passes devtools/check-meson.py.
> 
> Changes in v3:
> - Move the release notes updates from release_26_11.rst to
>   release_27_03.rst, since 26.11 has been released, and rebase
>   the series on top of current main (27.03-rc0).
> 
> Changes in v4:
> - Add a new /power/uncore/topology telemetry command that returns
>   the number of packages and the number of dies on each package,
>   as suggested in the review, so the valid pkg,die pairs for the
>   other two commands can be discovered via telemetry directly.
> 
> Changes in v5:
> - Use self-describing keys in the telemetry output: the per-package
>   die count is reported as "pkg_%u_dies" and each available
>   frequency as "freq_%u", instead of bare numeric keys. The key
>   buffers are enlarged accordingly and the programmer's guide
>   examples are updated.
> - Rework the telemetry handlers so that every variable has a clear
>   type rule: indices and IDs use "unsigned int", frequency values
>   use "uint32_t", and return codes use "int" checked with "< 0",
>   like the existing uncore test code does.
> 
> Changes in v6:
> - Enlarge the telemetry key buffer used for the per-package die
>   count from 16 to 20 bytes, so the longest possible key,
>   "pkg_%u_dies" with a 10-digit package number plus the NUL
>   terminator, always fits. This fixes the -Werror=format-truncation
>   build failure reported by the compilation CI on v5.
> 
> Signed-off-by: Shuaisong Yang <yangshuaisong@h-partners.com>
> 
> Huisong Li (9):
>   examples/l3fwd-power: extract function to deinit uncore
>   examples/l3fwd-power: extract functions for cpufreq library
>   examples/l3fwd-power: extract functions for power QoS
>   examples/l3fwd-power: add rollback in uncore init
>   examples/l3fwd-power: add rollback and best-effort deinit
>   examples/l3fwd-power: set freq for specific uncore
>   power: add detect callback for uncore driver
>   power/hisi_uncore: support Hisilicon uncore driver
>   power: add uncore frequency telemetry
> 
>  MAINTAINERS                                   |   4 +
>  doc/guides/prog_guide/power_man.rst           |  44 ++
>  doc/guides/rel_notes/release_27_03.rst        |  11 +
>  .../sample_app_ug/l3_forward_power_man.rst    |  13 +
>  drivers/power/hisi_uncore/hisi_uncore.c       | 693 ++++++++++++++++++
>  drivers/power/hisi_uncore/hisi_uncore.h       |  39 +
>  drivers/power/hisi_uncore/meson.build         |  17 +
>  drivers/power/meson.build                     |   1 +
>  examples/l3fwd-power/main.c                   | 567 ++++++++++----
>  lib/power/meson.build                         |   3 +-
>  lib/power/power_uncore_ops.h                  |  17 +
>  lib/power/rte_power_telemetry.c               | 160 +++++++
>  lib/power/rte_power_uncore.c                  |  14 +-
>  lib/power/rte_power_uncore.h                  |   3 +-
>  14 files changed, 1438 insertions(+), 148 deletions(-)
>  create mode 100644 drivers/power/hisi_uncore/hisi_uncore.c
>  create mode 100644 drivers/power/hisi_uncore/hisi_uncore.h
>  create mode 100644 drivers/power/hisi_uncore/meson.build
>  create mode 100644 lib/power/rte_power_telemetry.c
> 
> --
> 2.33.0

