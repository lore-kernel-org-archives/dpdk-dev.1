Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9850F606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TXYpUOMA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 269A4402E1;
	Wed,  2 Dec 2026 18:02:23 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 70292402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:02:22 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so5089510b3a.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796230941;
 x=1796835741; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ePszl9fwAm1PvhzpWofSlbjCCj3M7um9zzgLolvyp8g=;
 b=TXYpUOMAJjnJrtoSxx1IZ2QPPycsSMsNHmsqiVp47t9GdkNxPLsXU7ittV0TK3OZLy
 vsqdpA3YVlsK//4npuvIRIzdsvLBYfGdWgExXcNmmsSNDuP+JlKFx2hEGG9Lp8roM77Y
 QsuG8uaClJLJzwhQodL0oO/HA9sj8+2xuK87ehDrtlRHy1idG5GjLkBP1hHHsktRNXxE
 gMM2nxc90YOuL6UMBuJecQNlFPOWgHonKsssVHS8GxHVHSOJjHeGUlHubAjVvU+8iClr
 tiwoCT3R4ceqQd3iZEIzqoGcULw+fWcWmDYaTWDzhcpqsOImhfRVEB/qY57Yp57Gs29u
 cctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796230941; x=1796835741;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ePszl9fwAm1PvhzpWofSlbjCCj3M7um9zzgLolvyp8g=;
 b=EugB29/0M/bO+qwl97fYWTI+X+kWDZdfHP0VKt3ctJE8tOD2wbZ4fqRxcPuIUV4YiS
 t4PiXcikgRvwQFP+R5eooeyl9PQ4xRLng9vBn4rPB/51/i/4chXGw6eoP81kZa/TJSWC
 fS1dVcqz7OJGvdOpASYWhz05RwVkySq3rWfLX/Ha9NgO57EQaPW5lJQSo4W4P9d7Tf1B
 kHkxN7bz4CIRBMfdjnkJn6IagyzDsdDwosYxAwv3T6M5+cBoMQM5MFgjQLHdCsbmEHcx
 6h5Aj5KOQKHS6dd633qK2N9/ZZ3vJz26vVepiiySB/4ptGh6dIKZK7IenBR9U/uCzNtr
 OFjA==
X-Gm-Message-State: APuU4Z8vqpDsvdglduIpaoaF0VRrak7cLFjv2DlFzRCmCGow30RDHtkb
 +p494JhaPoLQhul6UExpC97kCjNHGWa6n3Mwwe45PswPFeDijSgBlawnJCYfahHjgK4=
X-Gm-Gg: AZFdTZcoLS6NtNClRgucugCCcre4q+CS31L/HVOsq/B5xBPY2ua41flmUl5E1JrQaKg
 6sroJHFFqa2iE22CKCo59kanKTToit70ehEUK79peNV0u0AGbHnZ/3bS/XPLvxG+p1zHyjtJgXD
 qvCfzSA9pdsgc7xEVs8lwjlvwLAmDhBbsAVqiIZ4Q55+Eh+0iD0MBYs2JZp7+KoIPUJcSZlxya0
 EqQvxkmP9svrD5q2ee3aIxx7EhNKGlHdxHgXSrvbTBcQjPrdgTe6dmyBPAro7rT+9FFl/CsGEAI
 JNmKQ70tjaDC0TZpwPFeVZQXKOGu+Ff25ExGS/F3ZjpOui4yGaO+lF18KjgEnsd0Gwuka73d8Ku
 Z6IgmpQBGl9mOssDtGmOE2tcBSndPsG5T5SeUlq/MnTop/tCpTw3frnwPSdg7whcK7wHwzSIcZW
 pd2LSszNxn97x8Fqh/I88OIDqxTzkuD8NU+532b9/3udb9z+hsdbor6g7nF9g8CmzsvzlIn5MrQ
 mBZo+z5GhMmrVDJPgtaW5uio92tHy5MrGo3mzphUQYgqhIOaDEcMlpJmAusg6vbLwj8+uwRQR7w
 0Hzf621jJ9yvqXEPjh6XjK2c31J4sUYvzPnch1WNrQwD1mYDAs9xykwB8mFe2bx1o+URyQ==
X-Received: by 2002:a05:6a00:1818:b0:89e:261c:448b with SMTP id
 d2e1a72fcca58-8c87cb46a15mr39199264b3a.34.1796230940640; 
 Wed, 02 Dec 2026 09:02:20 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87334890csm22420140b3a.33.2026.12.02.09.02.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:02:20 -0800 (PST)
Date: Wed, 2 Dec 2026 09:02:18 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: scott.k.mitch1@gmail.com
Cc: dev@dpdk.org
Subject: Re: [RFC v1] net/af_packet: add io_uring TX acceleration
Message-ID: <20261202090218.4072357a@phoenix.local>
In-Reply-To: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
References: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  4 Feb 2026 08:12:02 -0800
scott.k.mitch1@gmail.com wrote:

> +	if (rc < 0) {
> +		PMD_LOG(WARNING, "AF_PACKET PMD Failed io_uring_queue_init_params (error %d: %s), "
> +			"tx_queue=%u sq_size=%" PRIu32 " flags=0x%X sq_thread_cpu=%u "
> +			"sq_thread_idle=%u, falling back to synchronous sendto()",
> +			-rc, strerror(-rc), q, tx_io_uring_sq_size, uring_params.flags,
> +			uring_params.sq_thread_cpu, uring_params.sq_thread_idle);
> +		return;

The log messages here are getting too long. If you really need debug info better
done by tracing.

Also it looks like if any of this fails driver will be left in a bad state
without telling user.
