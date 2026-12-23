Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D326606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 23:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aU0tqDON
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9B2844024D;
	Thu, 24 Dec 2026 00:37:29 +0100 (CET)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by mails.dpdk.org (Postfix) with ESMTPS id 7FAEE40234
 for <dev@dpdk.org>; Thu, 24 Dec 2026 00:37:28 +0100 (CET)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f7a7d28898so4540535ad.0
 for <dev@dpdk.org>; Wed, 23 Dec 2026 15:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798069047;
 x=1798673847; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zW+yIcA2HBtwgGNw0y8wCYHVAk4psvHyFxxwVkMTPAk=;
 b=aU0tqDONKlC23O2pW4cHZV+1uQn3Op94c7lD2PTur480N5oaYvIy+Y2pQ/d54Fwz3c
 xuP3O0Vr3KZYzcRoqbXEEfJqpMckGOR3g0Y6poKQiP/XA5LD8OChicJ/BxN/rNcAoiOo
 mqqT1ga+lgF2wDP7Jo+SzJ211lNfZe/eieDCy3nNlL1DR9+93Kxu/0ks/hGZ7VHe5LA6
 c+CiAurRoH4jvGH0R9ooKGgpqeyBRn/C2lYrYaOml1GduKYVYvzCic0kR5Cg9FjdsCZC
 JTwp/NHYr0a+35HlEYjl4KgBTDdciaTk1CF2jU48r/LE9zA4ulq3dvCS+vrZtogRp24o
 EjXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798069047; x=1798673847;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zW+yIcA2HBtwgGNw0y8wCYHVAk4psvHyFxxwVkMTPAk=;
 b=sgPHpYRosyaX9tAQJdALKZDIkwp/kfdUOagpZERS9SNcKTWpNqMsq1+6NX4vwmuser
 u0Ifz5qaEfJ5UztGx7GOVyesGLk2qB5zQHHh8K4iaH4jdB9ChA7gYPJmjY6mF+WIg1sh
 2uwpj/E/WObxrjBnphuIEBNDUWTgbfxG+hSKrd0F20MKAsuTjpRss5DSoaUPScrdmPCG
 iy5xshjQ+rFKoLlfWoWhfF9WkZccQDYcJKtw0ZPKnPFi7stbV6JXsgLwcrVpJkStYqAh
 kkQQjUvNw/hCNMoZMay/Ki98L4Qy/j+zMafjQQBHyhWFXGWFqyZIwe8R3O8/d8xnCgoq
 F8EQ==
X-Gm-Message-State: AB4q+uEuwnD1k9O1AK4/CvkV1F9IQ/znXML22ggK1I+TAOlGQR6rGJ2P
 gnQrVnAwFjaCWtmzowb5Y7Lbi0iHbM7/I2EKyTfC+HmzX9BLkDZ9W3HvRw0FTlCrWljXKMQ0IcI
 AFylVA+o=
X-Gm-Gg: AZFdTZfDSQEXIAt2AblZGosk/G2n5mAVIrVGXTvnTmCI9F2o91w1u/EfbHHAkzNv0mQ
 UAesWrRkY9JptIML7WqJGO4R+HQi4f213dyXAD+nFXKyjmNk6CEhSiz05q6OMcUrh+vynKwS6Of
 6qafENy1Xb6g1f66uPyACRpuKqOukcpX+S++ZImO0eJPVOCR+95NrCZYNaaXpgL0lnS0BZ8Y0MN
 GG9bXzsOu0i5IfRgOxLHe9JcUovlALVvosrqfVUrxhzcO2vMtKbj+EqbvRsPhTzpt7SQdLmLJ1l
 LE9aZIvuRMfcJZbpZoLBOMFlJBI3oNpCpfHIl2L8ebl7Ffe3eIA1oANX2rr2B6x3oaxEFEJtgO9
 CHL3TGofBxfyYRXbZFEbW3EU94lMR4mdIT+86jQ5KeYT9k+Vakw/J2OYMi7uXy3WQKEEdCC5kv+
 VF6dRd1j2KmWJXHgLEXGZEdTTUI4+oKwYSO+QXtxjtIe619JF/2Nha9aGhDEgYtvQ6lyFDKn+O0
 e+sJo7zAnjnHWCO8dW3pvAJEsphRbhFsIQiOcNEsRpu3q0SKUGw9fLaGs40fdB0ia+tqynD8b7j
 ymtwiXECxT1cvAJsglvaMDLZpWD998YCptx9oHxGaOyzlXjrekofXTI35I2kO6Xjo526l+vv9ZN
 gO9Br4RfPMiYxyBHThQ==
X-Received: by 2002:a17:902:cec8:b0:2f7:5ca1:d774 with SMTP id
 d9443c01a7336-2f771d4a7e8mr66576095ad.5.1798069046508; 
 Wed, 23 Dec 2026 15:37:26 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f69fa6a9f6sm90849415ad.39.2026.12.23.15.37.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:37:26 -0800 (PST)
Date: Wed, 23 Dec 2026 15:37:24 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org
Subject: Re: [PATCH v7 00/12] net/nbl: add Draco support
Message-ID: <20261223153724.2a090be7@phoenix.local>
In-Reply-To: <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
References: <20261126073430.3168813-1-dimon.zhao@nebula-matrix.com>
 <20261223030356.1763796-1-dimon.zhao@nebula-matrix.com>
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

On Wed, 23 Dec 2026 11:03:43 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> This series adds support for Nebulamatrix Draco adapters to the NBL PMD.
> 
> Tested on physical Leonis and Draco adapters. Leonis testing covered
> both PFs in coexistence mode, PF1 in standalone mode, and VFs from
> both PFs in standalone mode. Draco testing for this revision covered
> both PFs in coexistence mode and VFs in standalone mode.
> 
> Tests covered probe, Tx and Rx with 1024 descriptors, four-queue RSS,
> stats and xstats, PF VLAN stripping and insertion, MTU up to 9000,
> PF promiscuous mode, and device information.
> 
> On Draco, the Tx priority packet xstat matched the 64-bit MAC counter
> across a hardware counter wrap while the DPDK port was running.
> 
> Changes in v7
> - Move the shared Tx and Rx doorbell changes into a preparation patch
>   ahead of Draco enablement. Use the same encoder for the initial Rx
>   doorbell and retain its little-endian write.
> - Record the Draco PF and VF Tx/Rx hardware testing in the burst patch.
> - Convert a positive RSS hash configuration ACK status to -EIO,
>   matching the Rx VLAN parse request.

> - Read hardware xstats outside the lock and fix cleanup on initialization
>   failure.

Several more to address still. AI review still sees
byte order in doorbell and stats issues.

Review: [PATCH v7 00/12] net/nbl: add Draco support

Applied to the current next-net nbl tree. Every commit builds with
-Dwerror=true.

v7 addresses most of the v6 review: the doorbell change is now its
own patch (01/12), there is a single doorbell encoder, Draco hardware
testing is stated, and cfg_rss_hash maps positive ack errors to -EIO.
The two 10/12 xstats items below are carried over from v6 unchanged.

[01/12] net/nbl: publish producer index in doorbells

Info: the initial Rx doorbell writes rte_cpu_to_le_32(notify_val),
but the Rx refill and Tx doorbells write notify_val raw. The values
are identical on little-endian hosts, but pick one. If the device
register is little-endian, use the conversion in all three places,
or do it inside the helper:

  static inline u32 nbl_res_txrx_notify_value(u16 qid, u16 next_to_use,
  					      u16 flags)
  {
  	return rte_cpu_to_le_32(qid | ((u32)next_to_use << 16) |
  		((u32)!!(flags & NBL_PACKED_DESC_F_AVAIL_BIT) << 31));
  }

[10/12] net/nbl: support draco stats and xstats

Warning: extending the narrow Draco counters depends on the alarm
plus the driver's private nbl_hw_stats_thread. That breaks in three
ways:

  - The alarm only runs while the port is started. Draco PFs are
    coexistence only, so the kernel still passes traffic while the
    DPDK port is stopped. A stop of more than ~29 s at 100G loses
    whole wraps of the 32-bit packet counters.
  - nbl_dev_hw_stats_start() returns 0 without arming the alarm if
    get_ustore_total_pkt_drop_stats() fails. After that, no sampling
    happens at all.
  - Drivers should not depend on their own threads for correctness.

The managing PF is the kernel driver answering
NBL_CHAN_MSG_GET_ETH_STATS. It already has to extend these counters
for ethtool. Have it return 64-bit totals. That removes the sampler,
the condition variable and the bits table, and leaves Draco on the
same baseline-subtract path as Leonis. If the kernel side cannot
change, say why in the commit message.

Warning: if you do keep PMD-side sampling, simplify the locking. The
sampling flag plus pthread_cond_wait() exists only so the hardware
read can happen outside the mutex. Holding hw_xstats_lock across
get_private_stat_data() is simpler and correct, since the call is a
synchronous ioctl or mailbox round trip on a control path. Also,
hw_xstats_lock and hw_xstats_cond are embedded in net_dev, which is
rte_zmalloc() memory, and are initialized without
PTHREAD_PROCESS_SHARED. Either move this state to the process heap,
as was done for the counter arrays, or set the shared attribute.
