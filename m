Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37532606A32F
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 08:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=jYhhVES2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 66C54402A4;
	Fri, 11 Dec 2026 09:44:10 +0100 (CET)
Received: from forward502e.mail.yandex.net (forward502e.mail.yandex.net
 [93.77.172.87]) by mails.dpdk.org (Postfix) with ESMTPS id 33AAF40285
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:44:09 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-79 (unknown)
 by forward502e.mail.yandex.net (postfix) with ESMTPS id D92D5100248;
 Fri, 11 Dec 2026 11:44:06 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-79 with ESMTPSA id
 4iPo1uKc4iE0-Q4SUnYxt; Fri, 11 Dec 2026 11:44:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796978646; bh=luxMEO9pI615QpqzEZn5dPkboM3yTIn9S4ohp0X339Y=;
 h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
 b=jYhhVES26U8KuFpBOXBI+8WiiqSbwW9MhqS36nhgd5z24Y+RBhISt5bT5A7uJA7i3
 LFBQiIwPSUEM0c86KNfZiG6RIngODuOqkDsWSnTBMZ6qoayhHP62uV9fT5BleqnGMC
 9w2dk7Ca3+aftUriNAw/ECQ/l34GjOGAG48dRLRI=
Authentication-Results: mail-nwsmtp-smtp-production-main-79;
 dkim=pass header.i=@yandex.ru
Message-ID: <628d72e7-f6f2-4f7c-8aea-46c3635ddb48@yandex.ru>
Date: Fri, 11 Dec 2026 08:44:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 39/39] eal: provide hooks for init with externally
 supplied config
To: Bruce Richardson <bruce.richardson@intel.com>
Cc: dev@dpdk.org
References: <20260721094555.2188496-1-bruce.richardson@intel.com>
 <20261126181414.124094-1-bruce.richardson@intel.com>
 <20261126181414.124094-40-bruce.richardson@intel.com>
 <c86210c2-139c-4116-873a-55b879f2ab4d@yandex.ru>
 <axfKF_xIwEB7fcJP@bricha3-mobl1.ger.corp.intel.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <axfKF_xIwEB7fcJP@bricha3-mobl1.ger.corp.intel.com>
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


08.12.2026 09:12, Bruce Richardson пишет:
> On Sun, Dec 06, 2026 at 02:34:45PM +0000, Konstantin Ananyev wrote:
>>
>>> Now that we have a split EAL init, where most work is done on a
>>> configured eal_user_cfg structure, add in hooks to allow other libraries
>>> to init EAL by passing in that structure pre-configured.
>>>
>>> We export an internal function that wraps the second stage init, while
>>> taking care of the run_once flag, before calling the main initialization
>>> function with a prepopulated config.
>>>
>>> Also, export internally the platform info function so that any callers
>>> of this new function can do any necessary validation of parameters as
>>> part of their setup.
>>>
>>> Signed-off-by: Bruce Richardson <bruce.richardson@intel.com>
>>> ---
>>>    lib/eal/common/eal_common_config.c  |  5 ++-
>>>    lib/eal/common/eal_common_lcore.c   |  6 +--
>>>    lib/eal/common/eal_common_thread.c  |  2 +-
>>>    lib/eal/common/eal_internal_cfg.h   |  8 +++-
>>>    lib/eal/freebsd/eal.c               | 57 ++++++++++++++++++++++++---
>>>    lib/eal/freebsd/eal_hugepage_info.c |  2 +-
>>>    lib/eal/freebsd/eal_memory.c        |  6 +--
>>>    lib/eal/linux/eal.c                 | 55 ++++++++++++++++++++++++--
>>>    lib/eal/linux/eal_hugepage_info.c   |  2 +-
>>>    lib/eal/windows/eal.c               | 60 ++++++++++++++++++++++++++++-
>>>    lib/eal/windows/eal_hugepages.c     |  2 +-
>>>    lib/eal/windows/eal_memalloc.c      |  2 +-
>>>    12 files changed, 183 insertions(+), 24 deletions(-)
>>>
>>> diff --git a/lib/eal/common/eal_common_config.c b/lib/eal/common/eal_common_config.c
>>> index 110921ae93..73074f2520 100644
>>> --- a/lib/eal/common/eal_common_config.c
>>> +++ b/lib/eal/common/eal_common_config.c
>>> @@ -68,8 +68,9 @@ eal_get_user_configuration(void)
>>>    }
>>>    /* Return a pointer to the platform state structure */
>>> +RTE_EXPORT_INTERNAL_SYMBOL(rte_eal_get_platform_info)
>>>    const struct eal_platform_info *
>>> -eal_get_platform_info(void)
>>> +rte_eal_get_platform_info(void)
>>>    {
>>>    	/* platform-discovered and runtime EAL state */
>>>    	static struct eal_platform_info eal_platform_info;
>>> @@ -305,7 +306,7 @@ int
>>>    eal_apply_hugepage_mem_sz_limits(void)
>>>    {
>>>    	const struct eal_user_cfg *user_cfg = eal_get_user_configuration();
>>> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
>>> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>>>    	struct eal_runtime_state *runtime_state = eal_get_runtime_state();
>>>    	unsigned int i;
>>> diff --git a/lib/eal/common/eal_common_lcore.c b/lib/eal/common/eal_common_lcore.c
>>> index 842230e729..47a754a990 100644
>>> --- a/lib/eal/common/eal_common_lcore.c
>>> +++ b/lib/eal/common/eal_common_lcore.c
>>> @@ -55,7 +55,7 @@ RTE_EXPORT_SYMBOL(rte_lcore_to_cpu_id)
>>>    int rte_lcore_to_cpu_id(int lcore_id)
>>>    {
>>>    	const struct eal_runtime_state *runtime_state = eal_get_runtime_state();
>>> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
>>> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>>>    	unsigned int cpu;
>>>    	if (unlikely(lcore_id >= RTE_MAX_LCORE))
>>> @@ -278,7 +278,7 @@ RTE_EXPORT_SYMBOL(rte_socket_count)
>>>    unsigned int
>>>    rte_socket_count(void)
>>>    {
>>> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
>>> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>>>    	return platform_info->numa_node_count;
>>>    }
>>> @@ -286,7 +286,7 @@ RTE_EXPORT_SYMBOL(rte_socket_id_by_idx)
>>>    int
>>>    rte_socket_id_by_idx(unsigned int idx)
>>>    {
>>> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
>>> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>>>    	if (idx >= platform_info->numa_node_count) {
>>>    		rte_errno = EINVAL;
>>>    		return -1;
>>> diff --git a/lib/eal/common/eal_common_thread.c b/lib/eal/common/eal_common_thread.c
>>> index a2e08242bd..b56dd4f2b6 100644
>>> --- a/lib/eal/common/eal_common_thread.c
>>> +++ b/lib/eal/common/eal_common_thread.c
>>> @@ -40,7 +40,7 @@ unsigned rte_socket_id(void)
>>>    int
>>>    eal_cpuset_socket_id(const rte_cpuset_t *cpusetp)
>>>    {
>>> -	const struct eal_platform_info *platform_info = eal_get_platform_info();
>>> +	const struct eal_platform_info *platform_info = rte_eal_get_platform_info();
>>>    	int socket_id = SOCKET_ID_ANY;
>>>    	if (cpusetp == NULL)
>>> diff --git a/lib/eal/common/eal_internal_cfg.h b/lib/eal/common/eal_internal_cfg.h
>>> index 935d322345..ecc17e94e1 100644
>>> --- a/lib/eal/common/eal_internal_cfg.h
>>> +++ b/lib/eal/common/eal_internal_cfg.h
>>> @@ -25,6 +25,7 @@
>>>    #include <rte_bitset.h>
>>>    #include <rte_stdatomic.h>
>>>    #include "eal_thread.h"
>>> +#include "rte_compat.h"
>>>    /* Forward declaration — full definition is in eal_memcfg.h */
>>>    struct rte_mem_config;
>>> @@ -390,8 +391,13 @@ struct eal_runtime_state {
>>>    	struct eal_solib_list loaded_plugins; /**< all plugins loaded by eal_plugins_init() */
>>>    };
>>> -const struct eal_platform_info *eal_get_platform_info(void);
>>> +__rte_internal
>>> +const struct eal_platform_info *rte_eal_get_platform_info(void);
>>>    struct eal_user_cfg *eal_get_user_configuration(void);
>>>    struct eal_runtime_state *eal_get_runtime_state(void);
>>> +__rte_internal
>>> +int
>>> +rte_eal_runtime_init(const char *progname, const struct eal_user_cfg *user_provided_cfg);
>>> +
>> So rte_eal_runtime_init() and  'struct eal_user_cfg' are still internal,
>> correct?
>>
>> I presume making them public would be next step, next patch series?
>>
>>
> That *could* be the next step, but I would not be in favour of that because
> it gives us a massive ABI-compatibility headache and would prevent us
> adding args to the structure. Instead, we should look at providing new ways
> of generating the eal_user_cfg struct via APIs, and then calling
> runtime_init using that, keeping both hidden.
>
> For example, a current prototype I'm looking at has functions including:
>
> rte_eal_params_create(name)  // name used as file-prefix param
>
> rte_eal_params_add_lcore(params, lcore_id, cpuset, is_main)
>
> rte_eal_params_enable/disable_auto_probe(params)
>
> rte_eal_init_with_params(params)
>
> The advantage of this is that we keep all structures internal and hidden,
> and by providing parameter-specific APIs we can type-check parameters as
> they are added, giving meaningful error messages

I see... yep, probably it is more safe and easier to maintain in terms 
of ABI.

> . For example, we can check
> the cpuset matches available CPUs on the system as the lcore is added, not
> later at init time. I'm also thinking - and this is a subject for
> discussion - that we can use the new API surface to try and simplify and
> rationalize the list of args (so long as its well-documented). For example,
> have "in-memory" mode on by default, and instead of giving a specific API
> for it, we have functions to enable/disable multi-process. Have the
> functions try and follow the intent of what the user might want, rather
> than exposing the exact details of all the flags used to achieve the
> result.
>
> /Bruce
