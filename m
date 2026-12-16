Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C081D606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 17:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=s85NNPql
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C3E354028E;
	Wed, 16 Dec 2026 18:26:06 +0100 (CET)
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com
 [IPv6:2607:f8b0:4864:20::532])
 by mails.dpdk.org (Postfix) with ESMTPS id 361CC40245
 for <dev@dpdk.org>; Wed, 16 Dec 2026 18:26:05 +0100 (CET)
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce1b6a65227so993476a12.1
 for <dev@dpdk.org>; Wed, 16 Dec 2026 09:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797441963;
 x=1798046763; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fNgafP/qWwAePbXuy2IpTdUj72snqanFHsqWgZhZWEE=;
 b=s85NNPqlRHdENH92fYmknJ70afeeQezNPupamdu1h5yN3STW8QaQc2kzu0fHfpezEh
 DYZifjXJDk9aYTJO+2IzM97HIFlfHSQ/zXg78Bff82iZzbxKwawfeFRjqLGjtwiYB0Na
 C3WOfttHWyEwVCWAH9/uafpNmpNhHbkOrViiRyIjucxJr/wUqYO4/ffsO/pE0WGQ3ZnA
 EXzoH7OzWWHDasOvDg8fHdP7COWw5Pii8sfxNOTsmqMsqVLW83jVrvRt/xxog1DrGKfx
 NkO+v77CPBbs5C5Yz+WAPUlgXtgxJWnjrMpA4PnEV0Xt3dXY1mLtYmfZQj7auq9963Nb
 Miyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797441963; x=1798046763;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fNgafP/qWwAePbXuy2IpTdUj72snqanFHsqWgZhZWEE=;
 b=J+mkosBya+oB8Ph5dRwJbSIiAAiTzUe3Db6N698t/WdiNyuXTYsB9hPgOWQxWQGh3Q
 Up7LPI7GsbPC0vcsNFRygaWizirvWmmBtKkPW4JqKuuK90d1CDtJ7goYYkvphUSu4xbA
 is8FtaJaI7QqlalkBzeiz+SopmIWBI/KpbQ8NSOCpeGKyTBEVBvLm9LdD28NAenbPSO2
 vzbjPzdpt15a7oRPtq9DaeuWvHBJ+O5MNZMhnTD7n+zkRsohxCoMpFXgMzDl9hOYOD/a
 OCsEux/7mRFdw0gztOfhnYzq+6mMTqc6SfLvFvHAIm9Cv2QydsS68i19Hn60YO8tvk4S
 UEXg==
X-Gm-Message-State: AB4q+uFUfBpUbdNCSlYjBnfJwGcbLcy3/h0oXjIAb41uc+n9tmtpn0/V
 hOWI71r4qfkO9h/VFA0gIGzQAhJ7EdaAX4dLj9OQTiZbHgXHjb49QbmgRrpCapXAfSg=
X-Gm-Gg: AZFdTZdToDuev+Z+Ulw4U8yNzMjtDRw/Sv4kueflsuY1P3fkBK9kWjTs1pA3H+ON5t1
 l8JIDTHakZM9pOSQOxnVyyvZOOP5Av3lSfjIJgOnOWPaHxhkFXZB2Uxry90MtXDKz5v6XwoYhdP
 QBU/aH3IEFElx/Oj/QDbOcfvw3rVMI2vwO4cZLPWTLaOpirCiU94i8zkKjJDDrHgrefX1viMEBR
 WD9r2CuLzSXQtYOdU02WFAjwXgaT6Re9gpcT+5zPux3vCGk2yrS0Vki/qtAWT/Ib/6htBM/mVRs
 CQdCiRtP7mZi5FZ5HMYOCvVIadw5DWqKx3xHC7Vx+OyqQeZtbh42PjUSIbs6gaBFyBpgBOcNgyi
 x2lz2XbfThWK95ptR9lPKi1bbHLcvguo/HfoyZcT4kubPSYeq8i9jnj3SrwZbO+TfQF7afJRHX7
 FoFQaaP2EbS7MfVhtmXJ6TzCP2fvpiVDITmSOJRtloa5z5JjLafIhJ6tmPglRKPl1u5n9dthOMM
 vcRM7qEvpaiq7Mcsb3jyb2Ao5nBKRJBrjWZZVEIqxMp74mvoweatO16sGH9SDDeB6dF1D8pJKvO
 iozHtaUSQfD8ip+N97IoqM+dowLTTOnYodrEsl6abRziadXJIHVKHRlN/0yMeo+Gp/+ZwQyMWS8
 xjS9UJjaKwjigF7PP8PD1XNrOAgBtoWoWdt1Isw==
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id
 98e67ed59e1d1-3b94c9e5f54mr2765010a91.59.1797441963413; 
 Wed, 16 Dec 2026 09:26:03 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79be2b51sm5917737b3a.28.2026.12.16.09.26.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:26:03 -0800 (PST)
Date: Wed, 16 Dec 2026 09:26:01 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Cc: dev@dpdk.org, longli@microsoft.com, weh@microsoft.com, stable@dpdk.org
Subject: Re: [PATCH v2] net/mana: fix port teardown in PCI remove
Message-ID: <20261216092601.411498e4@phoenix.local>
In-Reply-To: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
References: <20261214062156.33452-1-amiyaranjan.mohakud@gmail.com>
 <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 17:11:09 +0530
Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com> wrote:

> mana_pci_probe_mac() registers each port as "<pci_name>_port<N>",
> but mana_pci_remove() calls rte_eth_dev_pci_generic_remove() which
> looks up rte_eth_dev_allocated(pci_dev->device.name). That bare PCI
> name never matches a mana port name, so generic_remove returns 0
> without calling mana_dev_uninit() or releasing any port.
> 
> As a result mana_pci_remove() frees the shared memzone and sets
> mana_shared_data to NULL while every mana port is still alive with
> its queues, MRs, interrupt handler and ib_ctx in place. When
> hn_remove_delayed() fires later via EAL alarm and calls
> rte_eth_dev_stop() -> mana_dev_stop() -> mana_mp_req_on_rxtx(),
> the NULL mana_shared_data pointer is dereferenced, causing a crash.
> 
> Fix by iterating all ports of the PCI device with
> RTE_ETH_FOREACH_DEV_OF() and explicitly stopping, uninitializing,
> and releasing each one before the shared data teardown, following
> the pattern used by other multi-port drivers such as bnxt. Remove
> the rte_eth_dev_pci_generic_remove() call since the ports are now
> properly cleaned up.
> 
> Fixes: 517ed6e2d590 ("net/mana: add basic driver with build environment")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
> ---

Still see error/warning from AI feedback

Subject: Re: [PATCH v2] net/mana: fix port teardown in PCI remove

This is the right direction. One problem: the new loop runs the same
way in primary and secondary processes.

Error

Secondary process now tears down the primary's port.

rte_eal_cleanup() in a secondary calls rte_bus_generic_cleanup(),
which unplugs every probed device. So mana_pci_remove() runs in every
secondary on exit. Before this patch generic_remove matched nothing
and did nothing. With the loop, a secondary does:

  rte_eth_dev_stop()  - mana_dev_secondary_ops has no dev_stop, so
                        it returns -ENOTSUP and logs an error on every
                        secondary exit while the port is started.
  mana_dev_uninit()   - dev_private is the primary's priv in shared
                        memory. mana_join_reset_thread() joins a thread
                        of another process. mana_dev_close() frees the
                        primary's MRs, uninstalls its interrupt handler
                        and calls ibv_dealloc_pd()/ibv_close_device()
                        on pointers that are only valid in the primary.
                        mana_dev_free_resources() destroys the
                        primary's mutexes and condvar.

A secondary exiting while the primary keeps running will crash, or
corrupt the primary's port.

In the secondary, only release what the secondary owns: the doorbell
mapping and process_private. rte_eth_dev_release_port() sets
process_private to NULL without freeing it.

	RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
		struct rte_eth_dev *eth_dev = &rte_eth_devices[port_id];

		if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
			ret = rte_eth_dev_stop(port_id);
			if (ret)
				DRV_LOG(ERR, "port %u stop failed: %d",
					port_id, ret);
			ret = mana_dev_uninit(eth_dev);
			if (ret)
				DRV_LOG(ERR, "port %u uninit failed: %d",
					port_id, ret);
		} else {
			mana_dev_secondary_uninit(eth_dev);
		}
		rte_eth_dev_release_port(eth_dev);
	}

static void
mana_dev_secondary_uninit(struct rte_eth_dev *dev)
{
	struct mana_process_priv *priv = dev->process_private;

	if (priv == NULL)
		return;

	if (priv->db_page != NULL)
		munmap(priv->db_page, rte_mem_page_size());
	rte_free(priv);
	dev->process_private = NULL;
}

Info

The dev_started check is not needed. rte_eth_dev_stop() returns 0
when the port is already stopped.
