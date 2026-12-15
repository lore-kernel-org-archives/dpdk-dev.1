Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641EE606A336
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eRbIs6sk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BFFC2401BC;
	Tue, 15 Dec 2026 16:07:50 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 2CD7140169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 16:07:50 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso551309a91.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 07:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797347268;
 x=1797952068; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=glWAZIk6JouDMq+ms9qlIjo7upTOH0DthDWSbKlEsk8=;
 b=eRbIs6skDwjv2gN4Jjd6P51Gi0HOll6TmN6jMMKzyECLrqLlDjMdzhpUZe602YGtV+
 yp2wuilyhwBs6NCSsF7C4VlMtBamlZBjFgvAaQn/GAOJgGPY7M7xNPmJrsWWr4rqyXEl
 dIHaOd/ytCc+NZpagE36cniRjyah2UrkBw+bRRPun3ZgLzlaaZJkY4Npp3hJ2/o7Nzxe
 YnnnHSdFmKeAoPV1uKks6hGdeCuxt8M0/QVnsSf5BNqi/RIwuYItV0Jj2xS5rzj23SbC
 flWgdn1wnvt15cLufCGx/lGrwYmPJh9f1IKEpt1NQfVqHewMW7+EFKz8hCJj0S6ieY2o
 6mbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347268; x=1797952068;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=glWAZIk6JouDMq+ms9qlIjo7upTOH0DthDWSbKlEsk8=;
 b=Rptj6B9raBkjFRftd1vTu5oWUStyDm2aWzXpADSVDQ9hTnqPswnbI45zlXxnC9fWGc
 43OZmaghK4aGgmdW9E0xKrf+LYakSw04d5WeHY8x8eso0ihbOB8RDEmcdePdqQNp3K5P
 2bWsOK3M4tqBroDKisfcl4vemZvv6isl4+7H3vrLla/lqKSG9W13Sci4jb9nS+5DF25H
 4IfFtS/wgKaMwl7sBWmEr7Yub/Esl7Xzzi99xl0V54VgN+YaziPWSV7HkNtDK/+jln8D
 p8PdLQ4WEM30VkQGLqebzqTzWqctSHEhfbHxInR8Lueb0U0eT/Kd4lc+cKkonIi1ebWx
 q/zw==
X-Gm-Message-State: AB4q+uF9pW/VCw2FfLt8AtVFCNsFb7rBliF2buXJb7kdD116MlVTt72Z
 LmnldGTyytYMzIfoGEZ93i7Ca800YJZE0VfPWBBzvolFctGh7c+UFc0rRmeEOFl1lBI=
X-Gm-Gg: AZFdTZdKl1BEWhe+Zr5YMXlgq2BERJRFRMm0F0Z8nijDi9s7uL5g31eMw65a2v6JuZX
 LvacAr6B/aHYddwSjTciUO7lyx1xuk/WEiOAfEw3Sgear05HUbH9U4urn+lj08MkoHKTaaysyB9
 MoWa07tWoGcS99O4SS/O/nTYJ4iRrJS2v5+x3R30BwZQjclBc6UFsKUpzWYdaCnMswL17XehTa+
 D3eIppXsCBHYM/4/iF0bSUmpXw7o5hBiY5PN6jYKo9hfYBLzLIwe35a5GW+ltzw2DtxpF1lnIxe
 tIHJ5FnHt2zNNzN1RmLci5uIsq+cdotabfFFZf4THEPadCbgD7MfpDYeNlf6dTBQc+HMIGw7rVg
 sAbIOn30g+XewVDrzc9WSfD5Z0ewj5RuwrpYqSjYoDLu9gcn5RTfyGaxBHihVfUEHhakuMWq3d4
 jv1/POYgXR0eKycZdPt4zwmUpNvf2kVNXLrOYlv5LcEHc8k9YCtTaVMjJRk4cbQ2nmbWi26A8DK
 /1Ge0PDm8a7hTcbvneiWC5eDMryEPvXAfmuaLRamLsEl3vT1xs4sv7R/TmNxQ1vmNyMKPsPxYME
 A7fFfmbq6aPnkax++EtikFPuPnwXEKz7TicAWCEb/D2JZCYm5nlQ5F4lVqAXmKdvbNszRgU=
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id
 98e67ed59e1d1-3b931357faemr2504283a91.54.1797347268154; 
 Tue, 15 Dec 2026 07:07:48 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bc43a4b3sm14410525a91.4.2026.12.15.07.07.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:07:47 -0800 (PST)
Date: Tue, 15 Dec 2026 07:07:46 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Soumyadeep Hore <soumyadeep.hore@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com, manoj.kumar.subbarao@intel.com
Subject: Re: [PATCH v1] app/testpmd: support vector Rx in ieee1588 mode
Message-ID: <20261215070746.5cc3439c@phoenix.local>
In-Reply-To: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
References: <20261214065050.2451716-1-soumyadeep.hore@intel.com>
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

On Mon, 14 Dec 2026 12:20:48 +0530
Soumyadeep Hore <soumyadeep.hore@intel.com> wrote:

> The ieee1588 forwarding mode received one packet per call. Vector Rx
> paths process descriptors in groups and return no packet for such
> small bursts, so on a port using a vector Rx path with timestamp
> offload (e.g. ice AVX2/AVX512) no PTP packet was received.
> 
> Receive bursts of the configured size and forward the packets one by
> one, so that each Tx timestamp is still checked.
> 
> With bursts, the per-queue value returned by
> rte_eth_timesync_read_rx_timestamp() may belong to a later PTP packet
> of the same burst. When the Rx timestamp offload is enabled, report
> the per-packet mbuf timestamp instead.
> 
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---

Several items flagged in AI review

Subject: Re: [PATCH v1] app/testpmd: support vector Rx in ieee1588 mode

Receiving a burst instead of one packet is fine. But on its own this
patch does not make ieee1588 mode work on the ice vector Rx path, which
is the case the commit message describes.

Error
-----

The ice vector Rx paths never set the PTP mbuf flags or mb->timesync.

ice selects the Rx burst function at dev_start, and ad->ptp_ena is still
0 then (ice_ethdev.c ice_set_rx_function(), "ad->ptp_ena ||
!ad->rx_bulk_alloc_allowed"). testpmd calls rte_eth_timesync_enable() in
port_fwd_begin, after the port has started, so the vector path stays
selected. Only the scalar paths in ice_rxtx.c set
RTE_MBUF_F_RX_IEEE1588_PTP, RTE_MBUF_F_RX_IEEE1588_TMST and
mb->timesync; no vector file does:

  $ grep -rn "RX_IEEE1588\|->timesync" drivers/net/intel/ice/*vec*
  (no output)

So every packet now received through ice AVX2/AVX512 fails the first
check in ieee1588_fwd_one():

  if (!(mb->ol_flags & RTE_MBUF_F_RX_IEEE1588_PTP)) {
          ... "Received PTP packet not filtered by hardware"

What changes is the error message: before it was "no packet received",
now it is "not filtered by hardware". Either send the driver patch that
sets these flags in the vector paths (when ptp_ena is set and the ptype
is RTE_PTYPE_L2_ETHER_TIMESYNC) together with this one as a series, or
say which tree and driver change this was tested on.

Warning
-------

The mbuf timestamp is not in nanoseconds by definition.

rte_mbuf_dyn.h says that for RTE_MBUF_DYNFIELD_TIMESTAMP_NAME, "the
units and time references (initial phase) are not explicitly defined".
ice happens to store ns, but other PMDs that register this field (mlx5,
for example) can store raw device clock values. rte_ns_to_timespec() on
those prints nonsense. The value from rte_eth_timesync_read_rx_timestamp()
is a timespec on every PMD.

Also, if the register read fails, the function returns before it looks
at the mbuf field, even when the mbuf has a valid timestamp.

Do one of these: use the mbuf field only when the PMD is known to store
ns, or print it as a raw value next to the register value. For example:

  static void
  port_ieee1588_rx_timestamp_check(portid_t pi, const struct rte_mbuf *mb)
  {
          struct timespec timestamp = {0, 0};
          uint32_t index = mb->timesync & 0x3;

          if (rx_tstamp_offset >= 0 && (mb->ol_flags & rx_tstamp_flag))
                  printf("Port %u RX mbuf timestamp %"PRIu64"\n", pi,
                         *RTE_MBUF_DYNFIELD(mb, rx_tstamp_offset,
                                            const rte_mbuf_timestamp_t *));

          if (rte_eth_timesync_read_rx_timestamp(pi, &timestamp, index) < 0) {
                  printf("Port %u RX timestamp registers not valid\n", pi);
                  return;
          }
          printf("Port %u RX timestamp value %ju s %lu ns\n",
                 pi, (uintmax_t)timestamp.tv_sec, timestamp.tv_nsec);
  }

Then rte_time.h is no longer needed.

Info
----

The new comment "For i40e we need the timesync register index, ignored
by other PMDs" is wrong for ice. ice uses the value as the Rx queue
index (ice_timesync_read_rx_timestamp(): rxq = rx_queues[flags]) and
sets mb->timesync = rxq->queue_id. Because of the "& 0x3", ice reads the
wrong queue for any queue >= 4. The bug was already there before this
patch, but since the patch rewrites this line, at least make the
comment correct:

  /* Register index for i40e, Rx queue id for ice. */

Fixing the mask itself belongs in a separate patch.
