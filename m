Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54046606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 18:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c35dRnmx
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1DE3B40ED1;
	Thu, 10 Dec 2026 19:51:02 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 073944028F
 for <dev@dpdk.org>; Thu, 10 Dec 2026 19:51:01 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so1162190b3a.0
 for <dev@dpdk.org>; Thu, 10 Dec 2026 10:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796928659;
 x=1797533459; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V0OtNzyyEXJuuACbIHRFPxQrDqP0xlcc+sVtZxGsS/Y=;
 b=c35dRnmxjByYghWAsdCXLHFRSFq4QG9L+fkg85xnVVoTI3WOngejIeaJg1czEaDcos
 n493OHGl24crBwgjrCmY/vU2cDHeeI2lJ+VxLpfKwqF9MwU4czeXXSIV8dhpn9GACXEi
 rTbo7WJH9VKBi+xZlggpZvM6F6UDpBiueXQNdziqkQvc73N4g1S9VFqIz/DBSsRxNivt
 nGBCERTLsB4+WsvM1XB1NAq3329v3nOaDuQs6B5nSIQtLmWqS4Z/vG0Xk8shG8Usia2v
 obLBl3nFyYQwSrVj/wlO0Z8HZhUCjla2+RjdZwfJFw1R+8JuAkl5FQOF7/rxWIfmHc+2
 jioA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796928659; x=1797533459;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V0OtNzyyEXJuuACbIHRFPxQrDqP0xlcc+sVtZxGsS/Y=;
 b=kPln8AOzeXJZof7F2PQG/uOwVgWTAeSJInJejqDvoQSkmill6tesb2TnG7y6IK4hxp
 jcywG2J/67SjviMdaFGSLzN9iSEspMvg04hSSnp9jrXvEzaPmbSnwL7kqvpIEf9RJ17K
 byU2qal5gVmHyN7QE1hTB8KUiOYpU5YLwfrowSUDug+H+ZXkjgyYG9z7D8s0Gx7mPXOB
 bcVCVLi1Kwr9q491LbiUWJ+kR9MLjkPwZcmDrhGPaYGYRq3mSmr7wQ/vB7ihOtud8EX3
 MuvoSQDNTgc77b4tm6CQYGeh2KUaAFe9Nl6+g7BIWDQH6kdfgT5hNmqJIMH3zwbYsy0M
 jq6A==
X-Gm-Message-State: AB4q+uGv2NqnXBQelyRPkm8dZFBSUESA14CKz9/9FCz8R/uDD28pivwt
 Bf7kDtK6x3PhKnFz++Bwi0mo/7r0/qZrWx6hlbpJa9Bz/woeBzYPzzM8B06edt7oToQ=
X-Gm-Gg: AZFdTZdoA5JmSCS/myCf0U39aLHAKkpaLaQPPL0SeoSQFJQip9Y1MishVBxPr2VS3ea
 s3B13mmMzuJqvLLw4Vo+1B58H64mPd3MHs2HdbWwqVB4Kq2KAchpzIiqhKhPb/bRH6WGArqCPx1
 fBDk7kFhFQqzHQPiwiLSfBq+s1GMrNXrscBBemULtsyCumm5Njq7aDSCg0t3Fau+k1JzmCvJKzN
 2am10zSJk242iz7DZ89au1xnZBotREsuaxgrUbr1Z9pRUI6HEL2YBL8rsx4Z1tcgefb5JZOh7xV
 HEGDgK0LT/JwHi3PD8Mmq04byz4jum9wqzjPuyuEL2BfUphY5/BnkqiTmJWpjX33PvW2BTrMl5k
 M1o1A0/DbbHD+Mtbk0C0amUFHuLJ0kvi0+Pw8q9MUj30MsWLG0iDWH5VOOYv4+WmzN5GwPLrw8b
 rd4gj3/CQ4riveAp9tM1AYF/1t+lZntd7EDYx85uvsvXXBr3vmUD1Gs7KE2juF37D5ZF5pjQKdr
 OSsIr9Hf5/yB2noT1MUgRRUpDABNxeJ+cdR9qx5JwU/bAEQ4avOpmf+tE0dF2m5hkqWuMffd1NM
 c9WjZs5+gaDLNqbobQ1jKa9t9xqZr3VAsr/ghwIJYepvVAw1IvMgFUnBfLBMi0TtgLNE6Tg=
X-Received: by 2002:a05:6a00:4397:b0:8e1:cbec:c9d0 with SMTP id
 d2e1a72fcca58-8e7c8096948mr419165b3a.42.1796928659270; 
 Thu, 10 Dec 2026 10:50:59 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7ee53b40dsm20491b3a.4.2026.12.10.10.50.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:50:59 -0800 (PST)
Date: Thu, 10 Dec 2026 10:50:57 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Aditya Garg <gargaditya@linux.microsoft.com>
Cc: dev@dpdk.org, weh@microsoft.com, thomas@monjalon.net,
 anatoly.burakov@intel.com, stable@dpdk.org, gargaditya@microsoft.com,
 ssengar@linux.microsoft.com
Subject: Re: [PATCH 0/2] net/mana: fix recovery from long device resets
Message-ID: <20261210105057.79c4a492@phoenix.local>
In-Reply-To: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
References: <20261210105625.1190351-1-gargaditya@linux.microsoft.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 02:56:14 -0800
Aditya Garg <gargaditya@linux.microsoft.com> wrote:

> When the MANA device is serviced, the kernel reports a fatal event and
> the PMD tears down its verbs resources, waits 15 seconds, then probes
> the device again. If servicing takes longer than that, the single
> probe fails with ENODEV and the port never recovers, even after the
> hardware comes back.
> 
> Patch 1 keeps retrying the probe every 15 seconds while it returns
> ENODEV, aborting if the port is stopped, closed or removed meanwhile.
> It also stops announcing a new ethdev when re-probing an existing port,
> which otherwise prevented testpmd from resuming forwarding.
> 
> Patch 2 fixes recovery when more than one port is affected. Each
> recovery worker previously probed every configured port, so with N
> ports each was probed N times and one port could overwrite another's
> verbs resources. Workers are now restricted to their own port, and
> several teardown/restart races found while testing are fixed.
> 
> Tested on Azure VMs with MANA, single port and multiport, using
> testpmd. After device reset, forwarding resumed on all ports in the
> same testpmd process, with no errors.

Looking deeper, it seems you are trying with mana to mask the device
reset and not sure if that is a good idea. Short chat with AI and
asking "what does mlx drivers do to handle the same thing" resulted in
conclusion.

Some times when a problem is running into lots of issues, it means
the design choice is wrong and not worth going into that minefield.

Summary from AI design investigation:

The reset recovery in net/mana has become too complex to get
right. Each fix in this series closes one race and opens another,
because the driver tries to hide a device that goes away and comes
back behind a port that stays live. Supporting that takes a driver
thread, two mutexes, a condvar, a four-state machine, a per-burst
CAS in the datapath, and locking between ethdev control ops that
the API never promised would be safe to run concurrently.

Other verbs-based drivers do not do this. On IBV_EVENT_DEVICE_FATAL
(or EIO from ibv_get_async_event), mlx5 sends RTE_ETH_EVENT_INTR_RMV
once to each port on the IB context and does nothing else. See
mlx5_dev_interrupt_device_fatal(). mlx4 does the same in about ten
lines. Neither has a reset thread, a re-probe or recovery state.

On Azure, netvsc already handles recovery from INTR_RMV. It
switches to the synthetic path, detaches the VF, and re-attaches it
from netvsc_hotplug_retry() on an EAL alarm when the device comes
back. That path has been used with mlx5 VFs during host servicing
for years.

Please consider the same model for mana:

  - On DEVICE_FATAL, stop the datapath and send INTR_RMV for the
    affected port(s).
  - Let netvsc (or the application, using hotplug) detach and
    re-attach the device.
  - Remove the reset thread, reset_ops_lock, reset_cond_mutex,
    reset_cond, the RESET_* states, and the burst_state checks in
    rx/tx burst.

Applications that use mana without netvsc get the same contract as
mlx5 on bare metal: handle INTR_RMV and use hotplug to recover.

If there is a requirement that INTR_RMV plus hotplug cannot meet,
please describe it in the cover letter. Then we can design for that
case, rather than keep patching the current state machine.
