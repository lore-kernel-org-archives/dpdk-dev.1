Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C51606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 13:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=h-partners.com header.i=@h-partners.com header.a=rsa-sha256 header.s=dkim header.b=ZC2k5OGH
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 996E84041D;
	Thu, 17 Dec 2026 14:00:12 +0100 (CET)
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com
 [113.46.200.221])
 by mails.dpdk.org (Postfix) with ESMTPS id ECEA4402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 14:00:10 +0100 (CET)
dkim-signature: v=1; a=rsa-sha256; d=h-partners.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=TIXzM+jAtJGpguvvO4fsEHq3if2MSDBhOjOc6xfON3Q=;
 b=ZC2k5OGH9lS9f1/YcSN7JN8Wzhu7I5Q2E/FDk/5EXR6e6sXkSk6zJbYWv9xiNY/TpLH52mH08
 Cbq35dw3B9wlIwSIrQVTnLjHK2U+8TcMEvvFNvqBZGPVvP73GuMhOvtMM/OUg7eRZVJPrU0xunr
 y86iXpq7xLENv8EARpvc/Nk=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jqrST6xsJzRhR3;
 Thu, 17 Dec 2026 20:58:33 +0800 (CST)
Received: from dggpemr100003.china.huawei.com (unknown [7.185.36.150])
 by mail.maildlp.com (Postfix) with ESMTPS id BA6D840577;
 Thu, 17 Dec 2026 21:00:07 +0800 (CST)
Received: from localhost.localdomain (10.50.163.32) by
 dggpemr100003.china.huawei.com (7.185.36.150) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 21:00:07 +0800
From: Shuaisong Yang <yangshuaisong@h-partners.com>
To: 
CC: <dev@dpdk.org>, <stephen@networkplumber.org>,
 <yangshuaisong@h-partners.com>, <tangchengchang@huawei.com>,
 <liuyonglong@huawei.com>, <fengchengwen@huawei.com>
Subject: [PATCH v6 0/9] support uncore power management on Hisilicon platforms
Date: Thu, 17 Dec 2026 20:59:41 +0800
Message-ID: <20261217125950.1196893-1-yangshuaisong@h-partners.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261216123623.3280901-1-yangshuaisong@h-partners.com>
References: <20261216123623.3280901-1-yangshuaisong@h-partners.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 dggpemr100003.china.huawei.com (7.185.36.150)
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

This series reworks the uncore frequency handling of the l3fwd-power
sample and extends the power library with a Hisilicon uncore driver
and uncore frequency telemetry.

The first six patches restructure the power management code of
l3fwd-power: the uncore and cpufreq/QoS setup and cleanup paths are
extracted into dedicated helpers, the failure paths now roll back
the steps already taken, and the sample can set the frequency of a
specific package/die instead of applying the change to all of them.

The last three patches extend the power library:

- a detect callback is added to the uncore driver ops, letting a
  driver report by itself whether it can manage the platform;
- a new Hisilicon uncore driver is added on top of the devfreq
  sysfs interface of those platforms;
- the uncore frequency information is exposed through telemetry.

Changes in v2:
- Fix the driver list in drivers/power/meson.build: place the new
  entry alphabetically and add the missing trailing comma, so the
  series passes devtools/check-meson.py.

Changes in v3:
- Move the release notes updates from release_26_11.rst to
  release_27_03.rst, since 26.11 has been released, and rebase
  the series on top of current main (27.03-rc0).

Changes in v4:
- Add a new /power/uncore/topology telemetry command that returns
  the number of packages and the number of dies on each package,
  as suggested in the review, so the valid pkg,die pairs for the
  other two commands can be discovered via telemetry directly.

Changes in v5:
- Use self-describing keys in the telemetry output: the per-package
  die count is reported as "pkg_%u_dies" and each available
  frequency as "freq_%u", instead of bare numeric keys. The key
  buffers are enlarged accordingly and the programmer's guide
  examples are updated.
- Rework the telemetry handlers so that every variable has a clear
  type rule: indices and IDs use "unsigned int", frequency values
  use "uint32_t", and return codes use "int" checked with "< 0",
  like the existing uncore test code does.

Changes in v6:
- Enlarge the telemetry key buffer used for the per-package die
  count from 16 to 20 bytes, so the longest possible key,
  "pkg_%u_dies" with a 10-digit package number plus the NUL
  terminator, always fits. This fixes the -Werror=format-truncation
  build failure reported by the compilation CI on v5.

Signed-off-by: Shuaisong Yang <yangshuaisong@h-partners.com>

Huisong Li (9):
  examples/l3fwd-power: extract function to deinit uncore
  examples/l3fwd-power: extract functions for cpufreq library
  examples/l3fwd-power: extract functions for power QoS
  examples/l3fwd-power: add rollback in uncore init
  examples/l3fwd-power: add rollback and best-effort deinit
  examples/l3fwd-power: set freq for specific uncore
  power: add detect callback for uncore driver
  power/hisi_uncore: support Hisilicon uncore driver
  power: add uncore frequency telemetry

 MAINTAINERS                                   |   4 +
 doc/guides/prog_guide/power_man.rst           |  44 ++
 doc/guides/rel_notes/release_27_03.rst        |  11 +
 .../sample_app_ug/l3_forward_power_man.rst    |  13 +
 drivers/power/hisi_uncore/hisi_uncore.c       | 693 ++++++++++++++++++
 drivers/power/hisi_uncore/hisi_uncore.h       |  39 +
 drivers/power/hisi_uncore/meson.build         |  17 +
 drivers/power/meson.build                     |   1 +
 examples/l3fwd-power/main.c                   | 567 ++++++++++----
 lib/power/meson.build                         |   3 +-
 lib/power/power_uncore_ops.h                  |  17 +
 lib/power/rte_power_telemetry.c               | 160 +++++++
 lib/power/rte_power_uncore.c                  |  14 +-
 lib/power/rte_power_uncore.h                  |   3 +-
 14 files changed, 1438 insertions(+), 148 deletions(-)
 create mode 100644 drivers/power/hisi_uncore/hisi_uncore.c
 create mode 100644 drivers/power/hisi_uncore/hisi_uncore.h
 create mode 100644 drivers/power/hisi_uncore/meson.build
 create mode 100644 lib/power/rte_power_telemetry.c

--
2.33.0
