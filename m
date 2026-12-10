Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87FA606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Fw7zPCyc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5BD1E4029E;
	Thu, 10 Dec 2026 20:47:33 +0100 (CET)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by mails.dpdk.org (Postfix) with ESMTPS id D8D4E40041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 20:47:31 +0100 (CET)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f0213202fdso447905ad.3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 11:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796932050;
 x=1797536850; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PJgJ6rmcFcm9lGOAzV3HIW8+rSN0GgWeKeZNDvepvuw=;
 b=Fw7zPCycTLYqKbTXX4bSKqgeLAMifVJu8Ip3XiLFr1YQQppXqOvsLGlVsAhZFFEBKK
 x+05uaT1nw4PHlW3EZOKL5FVXMHyfC0hC6xZiNABO0b0K797qWQE7IUsxR6cIBwS+eYN
 EmhGXITHj0T/DpjC+ARR3KBCo9x5Xd7OEBckJDwgsu/7DoxszXQLcp+rnBucKKRD2kOS
 ywh8hOzo9suvfNNCIXvavi1gEfIERTZSkJfvlQW8O0mykmKkjoCT003/sUCfcvVVhsTl
 ryMQABah+0aIovN8XFDOWxaO6MeaSXonkVDb668RT7FpYFtKKM4vrJphl4bTJW3Xi7Y7
 AdNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796932050; x=1797536850;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PJgJ6rmcFcm9lGOAzV3HIW8+rSN0GgWeKeZNDvepvuw=;
 b=BKni3HCu3xanCd4YbfXe81FyzSBT7KnT+GL6xRVb7KWMKUGtFYMYJam5X0n+VALym7
 4TVgE2SDlwJ4uDrUVvugK/6otVLkNhLMaa0IX0wGLZds563mEFrx61vNwlq1IggEzhsU
 nXyUVl2Gi4EDcj3kLPgLmhUsqFYQBhWUHwzw8By5YVIgClNb/FV52CEb+HERULwWWHd5
 gCAt31w2YoKOdE3BgkYYPpFTP3XcL5BH367OO4PMbZyh0u1dxsRGleRb/8o+CJJaSBUv
 Pa7v0EOrz8V+LBzLddHg9BzTop7Hu5RZmM9t0H3z1LczGVPHlpOCz5O7+L17YK8lQy6e
 9mZw==
X-Gm-Message-State: AB4q+uHOpAXCySquZ805gWENNEs+Hhnnzb5XFrD4eEBdUKbDbnMgl+xU
 rg75x99fMXf+i3mVGgN3bPTq/vdH1rs5suNg4PPa5ah0rQR03ax/gUSUH2dBix8M+WI=
X-Gm-Gg: AZFdTZdbyqu6bJCLk1wQFicxh8s8j6X3r7zekAHStA5ORBxsLjbNOoaFFSKFzrXlS2S
 mMCXzHpiIily++caa8zsCJIQNyVoMFX5hwRj93XQOtzPJzv9U49XYhFn/g0qom53anTI8Vig/7y
 WakaT/KdMA0B/+O6IiQqZ58kfVsjkIBi3c65ldoDLEMdMTaZT7VAeOZlOyjmGFDfnc9Kvqbj/7/
 asQb6qmUN3z6A8RKK6DWDwIVZOXWxHNIycifobtVxD7lfyUvROCie+vzb36CmzKzMNd+cplQMk4
 EO6hM3XM79yYxoStDx1i47I8HqIN+vT8TF1bxDFOuEzROT5RlAhz9eC9dhLdAhre/9snpvvANtv
 W1jiQ7LwzXLweB70bQzOV3B8sv1qQc3syAK1waS/N8np0lAtijY8y30BIZofyM4oDlEtrXGeiNe
 D8if6kQRKmNxbfr1zWvConn+h2mn4pPVN0OGwPOjuyytdTtofLZpFbdLFqgfs8eAJy3DaWE1W/M
 is95ZXR9SRBB8PQXzsReJDmr2S6Fy0vSxtXOZ2kIHZOXrrVmezzwR2GW9ywEORPvqHYcnyJt9gF
 C+6i3jxHQzNlqwGqJyCgzIEnF19HbXSpdSCucku5leI2S3WDzHHSIfXQ57RbR9uyCFXVyOY=
X-Received: by 2002:a17:902:e54e:b0:2f4:281f:7482 with SMTP id
 d9443c01a7336-2f47bc65046mr4283145ad.46.1796932050124; 
 Thu, 10 Dec 2026 11:47:30 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d04b3sm428995ad.6.2026.12.10.11.47.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 11:47:29 -0800 (PST)
Date: Thu, 10 Dec 2026 11:47:28 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
Cc: <dev@dpdk.org>, Jakub Grajciar <jgrajcia@cisco.com>, David Marchand
 <david.marchand@redhat.com>, Thomas Monjalon <thomas@monjalon.net>,
 <stable@dpdk.org>
Subject: Re: [PATCH v5] net/memif: fix control channel teardown races
Message-ID: <20261210114728.13b526f1@phoenix.local>
In-Reply-To: <20261210092029.1333275-1-sriram.yagnaraman@ericsson.com>
References: <20261209120143.215741-1-sriram.yagnaraman@ericsson.com>
 <20261210092029.1333275-1-sriram.yagnaraman@ericsson.com>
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

On Thu, 10 Dec 2026 10:20:29 +0100
Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> wrote:

> The control channel is torn down from two threads: the EAL interrupt
> thread (memif_intr_handler() on peer hang-up, peer disconnect or
> protocol error, and the bad descriptor alarm) and an application thread
> (dev_stop/dev_close -> memif_disconnect()). Both race to unregister the
> callback and free the channel and the device resources, which
> memif_pmd_autotest hit as a SIGSEGV during teardown.
> 
> Give the channel a single owner and serialize the device teardown:
> 
>   - Whoever clears pmd->cc under cc_lock owns the channel and is the
>     only one that frees it.
>   - The device teardown (link, flags, queue eventfds, regions) is done
>     under cc_lock by both the handler and memif_disconnect(), so the
>     two can not overlap. After unlocking the handler touches only the
>     channel, as the device may be closed and freed.
>   - memif_cc_release() queues the optional disconnect reason, flushes
>     the disconnect message and frees the channel, once no other thread
>     can touch it. On the interrupt thread it tries a plain unregister
>     first and defers the free only from the channel's own handler; on
>     an application thread it waits the handler out.
>   - memif_disconnect() takes the reason, so dev_close and the bad
>     descriptor alarm no longer queue a message on pmd->cc themselves.
>   - A peer disconnect goes through the handler's own release path
>     instead of a nested memif_disconnect().
>   - A handler that does not own the channel drops its callback so the
>     EOF fd (level-triggered) can not re-fire and starve the owner.
>   - Handlers use the channel they run on instead of re-reading pmd->cc,
>     which the application thread may have cleared.
>   - pmd->flags is written under cc_lock wherever the interrupt thread
>     can run, so the server's DISABLED re-check when it publishes
>     pmd->cc for a new peer can not be defeated by a lost update.
>   - dev_start and dev_stop are refused in a secondary process: the
>     control channel lives in shared memory but its callback is
>     registered in the primary only, so a secondary must not create or
>     free it, nor flip the shared started state behind the primary.
>     dev_close also cancels the bad descriptor alarm itself.
> 
> Fixes: 09c7e63a71f9 ("net/memif: introduce memory interface PMD")
> Cc: stable@dpdk.org
> 
> Reported-by: Stephen Hemminger <stephen@networkplumber.org>
> Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
> Signed-off-by: Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>
> ---

I applied this to next-net but reworded the commit message
to be more concise using claude. I have a prompt and also use
the kernel review prompts slop indicator skill to try and control
AI word salad.


