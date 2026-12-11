Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F075A606A695
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 08:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=dWZRpX8E
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A7FC5402A4;
	Fri, 11 Dec 2026 09:46:35 +0100 (CET)
Received: from forward504e.mail.yandex.net (forward504e.mail.yandex.net
 [93.77.172.89]) by mails.dpdk.org (Postfix) with ESMTPS id 8527B40285
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:46:34 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-83
 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
 by forward504e.mail.yandex.net (postfix) with ESMTPS id 4C268C018D;
 Fri, 11 Dec 2026 11:46:33 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id
 VkPuUCKY2Gk0-ujjU65IP; Fri, 11 Dec 2026 11:46:32 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796978792; bh=K6fJNZnrvq0dMo/qjgYA8TnpgGX2HKJpN1Axp6ycRK0=;
 h=In-Reply-To:From:Date:References:To:Subject:Message-ID;
 b=dWZRpX8EDyUwWuqWprGM4PhVgzaGzfXPP21P/FVwsxFFCSr9RMEjClte9CvdzObAU
 i24m1wj/0SluUmyBRQ0jVwwm6Tq+FnBCQM2nW/8s7pT40ovhs5lU6HSkeEJuWvlfQJ
 JMOnLamQ/DHOE3iVh/KVI0Qlt6J8mp22nH3PIFrA=
Authentication-Results: mail-nwsmtp-smtp-production-main-83;
 dkim=pass header.i=@yandex.ru
Message-ID: <714d450b-3591-4e1d-aef2-ecd1a8818564@yandex.ru>
Date: Fri, 11 Dec 2026 08:46:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/39] Rework EAL configuration
To: Bruce Richardson <bruce.richardson@intel.com>, dev@dpdk.org
References: <20260721094555.2188496-1-bruce.richardson@intel.com>
 <20261126181414.124094-1-bruce.richardson@intel.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261126181414.124094-1-bruce.richardson@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> This patchset reworks how configuration is stored and managed in EAL.
> The existing "internal_config", "rte_config", "lcore_config" structures,
> which sometimes have arbitrary separation between them (especially the
> first two) are replaced by three new structures with clearly defined
> roles:
>
> - eal_platform_info - contains the raw HW info for the system, details
>    of CPUs and hugepage mounts. This is initialized on first use - even
>    before EAL init is called - and is then immutable, since our HW should
>    not change much underneath us. Its early availability means that it
>    can be used to sanity check the contents of the other structs as they
>    are being built up.
>
> - eal_user_cfg - contains the config settings passed in by the user. For
>    existing rte_eal_init, this is built up in the arg parse stage, and
>    it's contents verified against the platform info, e.g. to check core
>    masks are valid etc. Once argument parsing is completed, is also
>    immutable.
>
> - runtime_cfg - basically all the runtime settings that need to be there
>    for DPDK to run, or which change over time. Largely combined content
>    of the old rte_config, internal_config and lcore_config structs. This
>    is initialized from the other two structs by eal initialization and
>    can be modified by EAL at any time.
>
> Once that is done, we have a clean separation between user provided
> configuration and the rest of EAL, we can split EAL init into two parts,
> the first of which parses cmdline arguments and then calls the second
> which takes the eal_user_cfg struct result of that parse and does the
> actual initialization. The longer-term objective is to have other
> first-stage functions that prepare the user_cfg struct for
> initialization, so that we can move away from argc/argv as the only
> method of configuring DPDK initialization.
>
> v3: rebase for 27.03
> v2: minor rework following AI review.
>
> Bruce Richardson (39):
>    telemetry: make cpuset init parameter const
>    argparse: check for range overflow in CPU lists
>    eal: define new functionally distinct config structs
>    eal: move memory request fields to user config
>    eal: move NUMA request fields to user config
>    eal: move hugepage policy fields to user config
>    eal: move process policy fields to user config
>    eal: move hugepage limit fields to new config structs
>    eal: move advanced user config options to user cfg struct
>    eal: move hugepage size info to platform info struct
>    eal: move runtime state to appropriate structure
>    eal: record details of all cpus in platform info
>    eal: use platform info for lcore lookups
>    eal: add macro for lowest set CPU bit in a set
>    eal: store lcore configuration in runtime data
>    eal: move core indices bitset to runtime state
>    eal: cleanup CPU init function
>    eal: move NUMA node information to platform info struct
>    eal: move lcore role and count to runtime state
>    eal: make lcore role a field in lcore config struct
>    eal: move main lcore setting to runtime config struct
>    eal: move IOVA mode and process type to runtime cfg
>    eal: move memory config pointer to runtime state struct
>    eal: remove rte_config structure
>    eal: separate runtime state update from arg parsing
>    eal: move device options staging list into user cfg
>    eal: separate plugin paths from loaded plugin objects
>    eal: simplify internal driver path iteration APIs
>    eal: move trace config into user config struct
>    eal: record service cores in user config struct
>    eal: store user-provided lcore info in user config struct
>    eal: clarify docs on params taking lcore IDs
>    eal: remove internal config reset function
>    eal: move functions setting runtime state
>    eal: initialize platform info on first use
>    eal: remove duplicated scan of sysfs for hugepage details
>    eal: add utilities for working with user config struct
>    eal: split EAL init into two stages
>    eal: provide hooks for init with externally supplied config
>
>   app/test/process.c                        |   4 +-
>   app/test/test_argparse.c                  |  10 +
>   doc/guides/linux_gsg/eal_args.include.rst |  38 +-
>   lib/argparse/rte_argparse.c               |   5 +
>   lib/eal/common/eal_common_bus.c           |   4 +-
>   lib/eal/common/eal_common_config.c        | 267 ++++++-
>   lib/eal/common/eal_common_dynmem.c        |  70 +-
>   lib/eal/common/eal_common_fbarray.c       |  10 +-
>   lib/eal/common/eal_common_launch.c        |  25 +-
>   lib/eal/common/eal_common_lcore.c         | 267 ++++---
>   lib/eal/common/eal_common_mcfg.c          |  46 +-
>   lib/eal/common/eal_common_memalloc.c      |   5 +-
>   lib/eal/common/eal_common_memory.c        | 104 ++-
>   lib/eal/common/eal_common_memzone.c       |  24 +-
>   lib/eal/common/eal_common_options.c       | 899 ++++++++--------------
>   lib/eal/common/eal_common_proc.c          |  10 +-
>   lib/eal/common/eal_common_tailqs.c        |   6 +-
>   lib/eal/common/eal_common_thread.c        |  67 +-
>   lib/eal/common/eal_common_timer.c         |   2 +-
>   lib/eal/common/eal_common_trace.c         |  30 +-
>   lib/eal/common/eal_common_trace_utils.c   | 104 ---
>   lib/eal/common/eal_hugepages.h            |   8 +
>   lib/eal/common/eal_internal_cfg.h         | 385 +++++++--
>   lib/eal/common/eal_memcfg.h               |   3 +
>   lib/eal/common/eal_option_list.h          |   6 +-
>   lib/eal/common/eal_options.h              |   8 +-
>   lib/eal/common/eal_private.h              | 121 ++-
>   lib/eal/common/eal_trace.h                |  11 -
>   lib/eal/common/malloc_elem.c              |  15 +-
>   lib/eal/common/malloc_heap.c              |  41 +-
>   lib/eal/common/malloc_mp.c                |   2 +-
>   lib/eal/common/rte_malloc.c               |  14 +-
>   lib/eal/common/rte_service.c              |  17 +-
>   lib/eal/freebsd/eal.c                     | 291 ++++---
>   lib/eal/freebsd/eal_hugepage_info.c       |  78 +-
>   lib/eal/freebsd/eal_lcore.c               |  16 +-
>   lib/eal/freebsd/eal_memory.c              |  46 +-
>   lib/eal/freebsd/include/rte_os.h          |   2 +
>   lib/eal/include/rte_eal.h                 |  35 +-
>   lib/eal/include/rte_memzone.h             |  10 +-
>   lib/eal/include/rte_tailq.h               |   2 +-
>   lib/eal/linux/eal.c                       | 297 ++++---
>   lib/eal/linux/eal_hugepage_info.c         | 231 +++---
>   lib/eal/linux/eal_lcore.c                 |  43 ++
>   lib/eal/linux/eal_memalloc.c              | 168 ++--
>   lib/eal/linux/eal_memory.c                | 167 ++--
>   lib/eal/linux/eal_timer_hpet.c            |  21 +-
>   lib/eal/linux/include/rte_os.h            |  10 +
>   lib/eal/unix/eal_unix_thread.c            |  11 +-
>   lib/eal/windows/eal.c                     | 197 +++--
>   lib/eal/windows/eal_hugepages.c           |  60 +-
>   lib/eal/windows/eal_lcore.c               |   6 +
>   lib/eal/windows/eal_memalloc.c            |  37 +-
>   lib/eal/windows/eal_memory.c              |  14 +-
>   lib/eal/windows/eal_thread.c              |  11 +-
>   lib/eal/windows/eal_windows.h             |   8 -
>   lib/eal/windows/include/rte_os.h          |   1 +
>   lib/eal/windows/include/sched.h           |  10 +
>   lib/telemetry/telemetry.c                 |   4 +-
>   lib/telemetry/telemetry_internal.h        |   2 +-
>   60 files changed, 2492 insertions(+), 1914 deletions(-)
>
> --

LGTM

Series-acked-by: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>


> 2.55.0
