Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3968B606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ltjlVWen
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 8CE95400D7;
	Fri, 18 Dec 2026 09:41:59 +0100 (CET)
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
 by mails.dpdk.org (Postfix) with ESMTP id 8130F4003C;
 Fri, 18 Dec 2026 09:41:58 +0100 (CET)
Received: from [10.18.164.42] (unknown [167.220.238.10])
 by linux.microsoft.com (Postfix) with ESMTPSA id 1DE2A20B716D;
 Fri, 18 Dec 2026 00:41:54 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1DE2A20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797583317;
 bh=tqrR2J7xvEM15IQJCmET8bi0PBq6dzBIT3lJjToARFs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=ltjlVWen5CdAq0IaeXHqNUqFK1oU3H0Icjaf5wtAtKHvQa84MC48ceTUBR5pmosXQ
 t2IZD7ojqvOXe2v+BLuJw26u+IPcvI1KljtIrvwC5ezP3/LFs3lMFTCWn8EVpCFTxN
 i4LdihJv4c919I3PBxNQYBuPPWntZgL41/tfMQnk=
Message-ID: <617d62d5-a046-4f9f-9bc6-eae1d5fdc2ee@linux.microsoft.com>
Date: Fri, 18 Dec 2026 14:11:52 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] net/mana: fix recovery from long device resets
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, weh@microsoft.com, thomas@monjalon.net,
 anatoly.burakov@intel.com, stable@dpdk.org, gargaditya@microsoft.com,
 ssengar@linux.microsoft.com
References: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
 <20261210105057.79c4a492@phoenix.local>
Content-Language: en-US
From: Aditya Garg <gargaditya@linux.microsoft.com>
In-Reply-To: <20261210105057.79c4a492@phoenix.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>

On 11-12-2026 00:20, Stephen Hemminger wrote:
> On Thu, 10 Dec 2026 02:56:14 -0800
> Aditya Garg <gargaditya@linux.microsoft.com> wrote:
> 
>> When the MANA device is serviced, the kernel reports a fatal event and
>> the PMD tears down its verbs resources, waits 15 seconds, then probes
>> the device again. If servicing takes longer than that, the single
>> probe fails with ENODEV and the port never recovers, even after the
>> hardware comes back.
>>
>> Patch 1 keeps retrying the probe every 15 seconds while it returns
>> ENODEV, aborting if the port is stopped, closed or removed meanwhile.
>> It also stops announcing a new ethdev when re-probing an existing port,
>> which otherwise prevented testpmd from resuming forwarding.
>>
>> Patch 2 fixes recovery when more than one port is affected. Each
>> recovery worker previously probed every configured port, so with N
>> ports each was probed N times and one port could overwrite another's
>> verbs resources. Workers are now restricted to their own port, and
>> several teardown/restart races found while testing are fixed.
>>
>> Tested on Azure VMs with MANA, single port and multiport, using
>> testpmd. After device reset, forwarding resumed on all ports in the
>> same testpmd process, with no errors.
> 
> Looking deeper, it seems you are trying with mana to mask the device
> reset and not sure if that is a good idea. Short chat with AI and
> asking "what does mlx drivers do to handle the same thing" resulted in
> conclusion.
> 
> Some times when a problem is running into lots of issues, it means
> the design choice is wrong and not worth going into that minefield.
> 
> Summary from AI design investigation:
> 
> The reset recovery in net/mana has become too complex to get
> right. Each fix in this series closes one race and opens another,
> because the driver tries to hide a device that goes away and comes
> back behind a port that stays live. Supporting that takes a driver
> thread, two mutexes, a condvar, a four-state machine, a per-burst
> CAS in the datapath, and locking between ethdev control ops that
> the API never promised would be safe to run concurrently.
> 
> Other verbs-based drivers do not do this. On IBV_EVENT_DEVICE_FATAL
> (or EIO from ibv_get_async_event), mlx5 sends RTE_ETH_EVENT_INTR_RMV
> once to each port on the IB context and does nothing else. See
> mlx5_dev_interrupt_device_fatal(). mlx4 does the same in about ten
> lines. Neither has a reset thread, a re-probe or recovery state.
> 
> On Azure, netvsc already handles recovery from INTR_RMV. It
> switches to the synthetic path, detaches the VF, and re-attaches it
> from netvsc_hotplug_retry() on an EAL alarm when the device comes
> back. That path has been used with mlx5 VFs during host servicing
> for years.
> 
> Please consider the same model for mana:
> 
>    - On DEVICE_FATAL, stop the datapath and send INTR_RMV for the
>      affected port(s).
>    - Let netvsc (or the application, using hotplug) detach and
>      re-attach the device.
>    - Remove the reset thread, reset_ops_lock, reset_cond_mutex,
>      reset_cond, the RESET_* states, and the burst_state checks in
>      rx/tx burst.
> 
> Applications that use mana without netvsc get the same contract as
> mlx5 on bare metal: handle INTR_RMV and use hotplug to recover.
> 
> If there is a requirement that INTR_RMV plus hotplug cannot meet,
> please describe it in the cover letter. Then we can design for that
> case, rather than keep patching the current state machine.

Hi Stephen,

Thanks for the review, and sorry for the late reply.

I agree with your point, but MANA and MLX handle servicing differently.

On MLX, servicing is a PCI remove and add, so hotplug can handle it. On
MANA, the PCI device usually stays present. The firmware resets
underneath it, mana_ib reports IBV_EVENT_DEVICE_FATAL, and the IB device
is registered again later. Since there is no hotplug event, we can't
rely on that path.

*For MANA Direct (no netvsc), we also want to avoid making applications
handle the reset themselves.*

I agree that design can be simpler, so I've tried to come up with a new
approach:

- Remove the reset thread, condvar, PTHREAD_PROCESS_SHARED, lock
wrappers, reset state enum and per-burst atomics.
- On DEVICE_FATAL: swap in dummy bursts (as mlx5 and hns3 do), stop the
secondaries over the existing MP channel, send
RTE_ETH_EVENT_ERR_RECOVERING and arm an EAL alarm.
- On each alarm: try to rebuild the IB context, PDs and queues. If that
fails, retry in 15 s with no limit, like the kernel Ethernet driver. If
it succeeds, restore the bursts, restart the secondaries and send
RTE_ETH_EVENT_RECOVERY_SUCCESS.
- One mutex in the primary serializes recovery with the control ops.
During recovery, start, mtu_set and Rx interrupt control return -EBUSY,
stop and close still work, and the link is reported down.

If this looks fine, I'll drop this series and send a new one with all
the changes. Please let me know if you have any thoughts on this.

Thanks,
Aditya

