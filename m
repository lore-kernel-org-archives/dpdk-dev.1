Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C15606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=cKmKnloz
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 671EF4029E;
	Thu, 10 Dec 2026 14:27:56 +0100 (CET)
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net
 [31.44.14.17]) by mails.dpdk.org (Postfix) with ESMTPS id C73A940041;
 Thu, 10 Dec 2026 14:27:54 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-83
 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
 by forward501d.mail.yandex.net (postfix) with ESMTPS id 8E59F809B0;
 Thu, 10 Dec 2026 16:27:53 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id
 pRTHfDBY28c0-9ZJjCaMv; Thu, 10 Dec 2026 16:27:52 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796909273; bh=XqgCDNjNsTluzT442q1EhtXQv50nBv7zDzOdQHZcMnk=;
 h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
 b=cKmKnlozlcttfLUVVVk/mUUSI7n26yVnoaC6efGr54mmTg9vqqGAmJ3z0YIlicD7Z
 nNXR8Doh8T2539BmAWDVVswZrD6YfDbZwTYHdiCzgzQKcqKDJMMVKX58KPIOG36MDT
 bLInN3/0DAvXOigyVRkkMvjmHXYoYWIEvOMeSjvg=
Authentication-Results: mail-nwsmtp-smtp-production-main-83;
 dkim=pass header.i=@yandex.ru
Message-ID: <066f7716-d795-4826-8b15-65fce4fee0d7@yandex.ru>
Date: Thu, 10 Dec 2026 13:27:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ethdev: fix race in rte_eth_dev_get_name_by_port()
To: Marcel Telka <marcel@telka.sk>, thomas@monjalon.net,
 andrew.rybchenko@oktetlabs.ru
Cc: dev@dpdk.org, stable@dpdk.org
References: <20261209084352.67d1273d@phoenix.local>
 <20261210102004.142164-2-marcel@telka.sk>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261210102004.142164-2-marcel@telka.sk>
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



> RTE_ETH_VALID_PORTID_OR_ERR_RET() checks port_id before
> rte_mcfg_ethdev_get_lock() is acquired, so it races with a concurrent
> rte_eth_dev_close() -> rte_eth_dev_release_port(), which performs the
> following under that same lock: sets state to RTE_ETH_DEV_UNUSED,
> zeroes the port's rte_eth_dev_data, and, if it was the last allocated
> port, frees the whole shared memzone and sets eth_dev_shared_data
> itself to NULL.
>
> If the unsynchronized check passes an instant before such a close
> completes, the subsequent read under the lock observes data that has
> already changed: either this port's own name has been zeroed (the
> function wrongly returns success with an empty name instead of
> -ENODEV), or, when it was the last port, eth_dev_shared_data is NULL
> and the read crashes.
>
> Re-check port validity inside the lock, right before the read, since
> the state write and the later data invalidation both happen within
> rte_eth_dev_release_port()'s single locked section: a lock holder that
> observes one is guaranteed to also observe the other.
>
> Bugzilla ID: 2176
> Fixes: 5fa337858df6 ("ethdev: protect shared memory accesses under one lock")
> Cc: stable@dpdk.org
>
> Signed-off-by: Marcel Telka <marcel@telka.sk>
> ---
>   lib/ethdev/rte_ethdev.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
> index 13c82a2783..faa75851c8 100644
> --- a/lib/ethdev/rte_ethdev.c
> +++ b/lib/ethdev/rte_ethdev.c
> @@ -717,8 +717,6 @@ RTE_EXPORT_SYMBOL(rte_eth_dev_get_name_by_port)
>   int
>   rte_eth_dev_get_name_by_port(uint16_t port_id, char *name, size_t size)
>   {
> -	RTE_ETH_VALID_PORTID_OR_ERR_RET(port_id, -ENODEV);
> -
>   	if (name == NULL) {
>   		RTE_ETHDEV_LOG_LINE(ERR, "Cannot get ethdev port %u name to NULL", port_id);
>   		return -EINVAL;
> @@ -731,6 +729,13 @@ rte_eth_dev_get_name_by_port(uint16_t port_id, char *name, size_t size)
>   	}
>   
>   	rte_spinlock_lock(rte_mcfg_ethdev_get_lock());
> +
> +	if (!rte_eth_dev_is_valid_port(port_id)) {
> +		rte_spinlock_unlock(rte_mcfg_ethdev_get_lock());
> +		RTE_ETHDEV_LOG_LINE(ERR, "Invalid port_id=%u", port_id);
> +		return -ENODEV;
> +	}
> +
>   	/*
>   	 * Use the shared data name rather than rte_eth_devices[].data->name
>   	 * because vdev drivers may overwrite the per-process data pointer.


Acked-by: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>

