Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0845F606A326
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 14:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=XTjCpJzJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A906A40299;
	Sun,  6 Dec 2026 15:34:56 +0100 (CET)
Received: from forward504d.mail.yandex.net (forward504d.mail.yandex.net
 [31.44.14.20]) by mails.dpdk.org (Postfix) with ESMTPS id 019C440296
 for <dev@dpdk.org>; Sun,  6 Dec 2026 15:34:54 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-65
 (mail-nwsmtp-smtp-production-main-65.yp-c.yandex.net)
 by forward504d.mail.yandex.net (postfix) with ESMTPS id 797B71003DF;
 Sun, 06 Dec 2026 17:34:50 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-65 with ESMTPSA id
 jYQUqIJfDqM0-UKRSIepA; Sun, 06 Dec 2026 17:34:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796567690; bh=PAYVb6Cr3aCc/cHQInM+JnOA7UxpOm1aL5dqkg+Z4CI=;
 h=In-Reply-To:From:Date:References:To:Subject:Message-ID;
 b=XTjCpJzJdUmj7X1+da6yM/4Er0s0QTh+458H61hCo8iA0VdaTmvScRdbvHVmGW5vi
 Z1KLOn4SLUpOZ4nQosQdkUXpIB+yedVzHcxoeMkfJb3tzdNrDpEesy6Z+4SDwJJ3e7
 F4nbI9efpTsknTuLE+Agf7esDf3WqHmuuI1XTXdQ=
Authentication-Results: mail-nwsmtp-smtp-production-main-65;
 dkim=pass header.i=@yandex.ru
Message-ID: <c86210c2-139c-4116-873a-55b879f2ab4d@yandex.ru>
Date: Sun, 6 Dec 2026 14:34:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 39/39] eal: provide hooks for init with externally
 supplied config
To: Bruce Richardson <bruce.richardson@intel.com>, dev@dpdk.org
References: <20260721094555.2188496-1-bruce.richardson@intel.com>
 <20261126181414.124094-1-bruce.richardson@intel.com>
 <20261126181414.124094-40-bruce.richardson@intel.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261126181414.124094-40-bruce.richardson@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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



> Now that we have a split EAL init, where most work is done on a
> configured eal_user_cfg structure, add in hooks to allow other libraries
> to init EAL by passing in that structure pre-configured.
>
> We export an internal function that wraps the second stage init, while
> taking care of the run_once flag, before calling the main initialization
> function with a prepopulated config.
>
> Also, export internally the platform info function so that any callers
> of this new function can do any necessary validation of parameters as
> part of their setup.
>
> Signed-off-by: Bruce Richardson <bruce.richardson@intel.com>
> ---
>   lib/eal/common/eal_common_config.c  |  5 ++-
>   lib/eal/common/eal_common_lcore.c   |  6 +--
>   lib/eal/common/eal_common_thread.c  |  2 +-
>   lib/eal/common/eal_internal_cfg.h   |  8 +++-
>   lib/eal/freebsd/eal.c               | 57 ++++++++++++++++++++++++---
>   lib/eal/freebsd/eal_hugepage_info.c |  2 +-
>   lib/eal/freebsd/eal_memory.c        |  6 +--
>   lib/eal/linux/eal.c                 | 55 ++++++++++++++++++++++++--
>   lib/eal/linux/eal_hugepage_info.c   |  2 +-
>   lib/eal/windows/eal.c               | 60 ++++++++++++++++++++++++++++-
>   lib/eal/windows/eal_hugepages.c     |  2 +-
>   lib/eal/windows/eal_memalloc.c      |  2 +-
>   12 files changed, 183 insertions(+), 24 deletions(-)
>
> diff --git a/lib/eal/common/eal_common_config.c b/lib/eal/common/eal_common_config.c
> index 110921ae93..73074f2520 100644
> --- a/lib/eal/common/eal_common_config.c
> +++ b/lib/eal/common/eal_common_config.c
> @@ -68,8 +68,9 @@ eal_get_user_configuration(void)
>   }
>   
>   /* Return a pointer to the platform state structure */
> +RTE_EXPORT_INTERNAL_SYMBOL(rte_eal_get_platform_info)
>   const struct eal_platform_info *
> -eal_get_platform_info(void)
> +rte_eal_get_platform_info(void)
>   {
>   	/* platform-discovered and runtime EAL state */
>   	static struct eal_platform_info eal_platform_info;
> @@ -305,7 +306,7 @@ int
>   eal_apply_hugepage_mem_sz_limits(void)
>   {
>   	const struct eal_user_cfg *user_cfg = eal_get_user_configuration();
> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>   	struct eal_runtime_state *runtime_state = eal_get_runtime_state();
>   	unsigned int i;
>   
> diff --git a/lib/eal/common/eal_common_lcore.c b/lib/eal/common/eal_common_lcore.c
> index 842230e729..47a754a990 100644
> --- a/lib/eal/common/eal_common_lcore.c
> +++ b/lib/eal/common/eal_common_lcore.c
> @@ -55,7 +55,7 @@ RTE_EXPORT_SYMBOL(rte_lcore_to_cpu_id)
>   int rte_lcore_to_cpu_id(int lcore_id)
>   {
>   	const struct eal_runtime_state *runtime_state = eal_get_runtime_state();
> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>   	unsigned int cpu;
>   
>   	if (unlikely(lcore_id >= RTE_MAX_LCORE))
> @@ -278,7 +278,7 @@ RTE_EXPORT_SYMBOL(rte_socket_count)
>   unsigned int
>   rte_socket_count(void)
>   {
> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>   	return platform_info->numa_node_count;
>   }
>   
> @@ -286,7 +286,7 @@ RTE_EXPORT_SYMBOL(rte_socket_id_by_idx)
>   int
>   rte_socket_id_by_idx(unsigned int idx)
>   {
> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>   	if (idx >= platform_info->numa_node_count) {
>   		rte_errno = EINVAL;
>   		return -1;
> diff --git a/lib/eal/common/eal_common_thread.c b/lib/eal/common/eal_common_thread.c
> index a2e08242bd..b56dd4f2b6 100644
> --- a/lib/eal/common/eal_common_thread.c
> +++ b/lib/eal/common/eal_common_thread.c
> @@ -40,7 +40,7 @@ unsigned rte_socket_id(void)
>   int
>   eal_cpuset_socket_id(const rte_cpuset_t *cpusetp)
>   {
> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>   	int socket_id = SOCKET_ID_ANY;
>   
>   	if (cpusetp == NULL)
> diff --git a/lib/eal/common/eal_internal_cfg.h b/lib/eal/common/eal_internal_cfg.h
> index 935d322345..ecc17e94e1 100644
> --- a/lib/eal/common/eal_internal_cfg.h
> +++ b/lib/eal/common/eal_internal_cfg.h
> @@ -25,6 +25,7 @@
>   #include <rte_bitset.h>
>   #include <rte_stdatomic.h>
>   #include "eal_thread.h"
> +#include "rte_compat.h"
>   
>   /* Forward declaration — full definition is in eal_memcfg.h */
>   struct rte_mem_config;
> @@ -390,8 +391,13 @@ struct eal_runtime_state {
>   	struct eal_solib_list loaded_plugins; /**< all plugins loaded by eal_plugins_init() */
>   };
>   
> -const struct eal_platform_info *eal_get_platform_info(void);
> +__rte_internal
> +const struct eal_platform_info *rte_eal_get_platform_info(void);
>   struct eal_user_cfg *eal_get_user_configuration(void);
>   struct eal_runtime_state *eal_get_runtime_state(void);
>   
> +__rte_internal
> +int
> +rte_eal_runtime_init(const char *progname, const struct eal_user_cfg *user_provided_cfg);
> +

So rte_eal_runtime_init() and  'struct eal_user_cfg' are still internal, 
correct?

I presume making them public would be next step, next patch series?


>   #endif /* EAL_INTERNAL_CFG_H */
> diff --git a/lib/eal/freebsd/eal.c b/lib/eal/freebsd/eal.c
> index 365d22f209..92588aaf91 100644
> --- a/lib/eal/freebsd/eal.c
> +++ b/lib/eal/freebsd/eal.c
> @@ -58,6 +58,9 @@
>   
>   #define MEMSIZE_IF_NO_HUGE_PAGE (64ULL * 1024ULL * 1024ULL)
>   
> +/* flag to prevent double-init of EAL */
> +static RTE_ATOMIC(uint32_t) init_has_run;
> +
>   /* define fd variable here, because file needs to be kept open for the
>    * duration of the program, as we hold a write lock on it in the primary proc */
>   static int mem_cfg_fd = -1;
> @@ -321,7 +324,7 @@ eal_get_hugepage_mem_size(void)
>   {
>   	uint64_t size = 0;
>   	unsigned i, j;
> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>   	struct eal_runtime_state *runtime_state = eal_get_runtime_state();
>   
>   	for (i = 0; i < platform_info->num_hugepage_sizes; i++) {
> @@ -395,7 +398,6 @@ RTE_EXPORT_SYMBOL(rte_eal_init)
>   int
>   rte_eal_init(int argc, char **argv)
>   {
> -	static uint32_t run_once;
>   	struct eal_user_cfg user_cfg_from_args = EAL_USER_CFG_INITIALIZER(user_cfg_from_args);
>   	uint32_t has_run = 0;
>   
> @@ -405,14 +407,14 @@ rte_eal_init(int argc, char **argv)
>   	 * everything below depends on a valid platform_info, so confirm it
>   	 * is available before doing anything else.
>   	 */
> -	if (eal_get_platform_info() == NULL) {
> +	if (rte_eal_get_platform_info() == NULL) {
>   		rte_eal_init_alert("Cannot get platform information.");
>   		rte_errno = ENOTSUP;
>   		return -1;
>   	}
>   
>   	/* first check if we have been run before */
> -	if (!rte_atomic_compare_exchange_strong_explicit(&run_once, &has_run, 1,
> +	if (!rte_atomic_compare_exchange_strong_explicit(&init_has_run, &has_run, 1,
>   					rte_memory_order_relaxed, rte_memory_order_relaxed)) {
>   		rte_eal_init_alert("already called initialization.");
>   		rte_errno = EALREADY;
> @@ -451,7 +453,7 @@ rte_eal_init(int argc, char **argv)
>   	return fctret;
>   
>   err_out:
> -	rte_atomic_store_explicit(&run_once, 0, rte_memory_order_relaxed);
> +	rte_atomic_store_explicit(&init_has_run, 0, rte_memory_order_relaxed);
>   	eal_clean_saved_args();
>   	eal_user_cfg_cleanup(&user_cfg_from_args);
>   	return -1;
> @@ -795,6 +797,51 @@ eal_runtime_init(const struct eal_user_cfg *user_provided_cfg)
>   	return -1;
>   }
>   
> +/**
> + * Initialize the DPDK runtime with a user-provided configuration.
> + * This is an alternative to rte_eal_init() that allows the caller to provide
> + * a configuration struct directly, instead of parsing command line arguments.
> + * Both parameters to the function must be non-NULL,
> + * and the user_provided_cfg must be fully initialized by the caller.
> + */
> +RTE_EXPORT_INTERNAL_SYMBOL(rte_eal_runtime_init)
> +int
> +rte_eal_runtime_init(const char *progname, const struct eal_user_cfg *user_provided_cfg)
> +{
> +	uint32_t has_run = 0;
> +
> +	rte_errno = 0;
> +	if (progname == NULL || user_provided_cfg == NULL) {
> +		rte_eal_init_alert("Invalid arguments to rte_eal_runtime_init.");
> +		rte_errno = EINVAL;
> +		return -1;
> +	}
> +
> +	if (rte_eal_get_platform_info() == NULL) {
> +		rte_eal_init_alert("Platform information is not available.");
> +		/* Set an error if previous caller has not set one.*/
> +		if (rte_errno == 0)
> +			rte_errno = ENOTSUP;
> +		return -1;
> +	}
> +
> +	/* first check if we have been run before */
> +	if (!rte_atomic_compare_exchange_strong_explicit(&init_has_run, &has_run, 1,
> +					rte_memory_order_relaxed, rte_memory_order_relaxed)) {
> +		rte_eal_init_alert("already called initialization.");
> +		rte_errno = EALREADY;
> +		return -1;
> +	}
> +
> +	eal_log_init(progname);
> +
> +	if (eal_runtime_init(user_provided_cfg) < 0) {
> +		rte_atomic_store_explicit(&init_has_run, 0, rte_memory_order_relaxed);
> +		return -1;
> +	}
> +	return 0;
> +}
> +
>   
