Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574B6606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gtR/7YO3
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 46AC6401C0;
	Tue, 22 Dec 2026 04:47:04 +0100 (CET)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by mails.dpdk.org (Postfix) with ESMTPS id B1DE0401BD
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:47:02 +0100 (CET)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b9619b0d0bso148286a91.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797911221;
 x=1798516021; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VmfwWbDkcNbLySAiZHPZDZuLzGsUtHFe8fAQqRk+1TQ=;
 b=gtR/7YO3wZbJOsDwbGHQD09iorqYmsOK9Vb7P7AA0IdUdO+0ik+p/j9SqR0Xd0MYav
 /eOxzVkrE1ywUgM5VpmlcIkuqC/pLP5CWlbP/TIuEuAlGajOODi0RdBkHwDaNrN9J+mC
 Sh/ieqrONQOTl3dePRcpdg9nWbsMQd6OM5HBZISK4whxCBhMYCTTDNZC9d5CXaQh4k6J
 tszN+pyS91xSHXceFvnQroMg2/wgMlf0s+Ui4MhQw6K1x8AAmdIcAMmn3N3KUvZ0sqdu
 gQFoSQjhujX0bXbUSbaN44STVUWaX7O5T/9WEv8cpbegNmKnroAogpbSYcIOZdJS1GbO
 1nlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911221; x=1798516021;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VmfwWbDkcNbLySAiZHPZDZuLzGsUtHFe8fAQqRk+1TQ=;
 b=0LkLK53WFkyryiF7obgrS1FAdDv15kSi4gMNcAsDIQ5aLUVcN88iowUTRvixpcUe/C
 fSnIX3Xwj8iZumeeDZ2WP9NguoQjHZj7jn/ZG/Xb6yw3vPJ6lri3cJjJUEM2t/SuvegZ
 Hfux19TRpyA23QYx1lhaDH/uW+cJQLYDlDrJj9DQTKeXtRZQBamMUPgAxd/FBykO5h4O
 j8lC1phhfG1NuLc5ZJ6bPLOP7hwV8EdSdC6noi23NWHlSjwfvrxZRXIScGbju1xLaDhE
 Tl8qt82ltgsKbZFZW+inGNZDKTFkIHxCWVv2mD2pGvLu+FNkc7qyW2eZ8ediDQ1JlbaD
 GYVw==
X-Gm-Message-State: AB4q+uEoKnTJKy7J4qRTealYy2lbyi8OTaSj7ERA/Z134Q7souYCQdS1
 cwNwhyBSXY3ofR/C+DByp0hzcCplM4R8YzIRq0iAD5eeWlHp9m8/9SDbg/KW8bnFyDE=
X-Gm-Gg: AZFdTZdN2p1bAWBsfU8MUEqbveA8VDeTT6BSh73MY3BwIJfMhfusmmvSderSBhDLY3m
 SuMBQyZGCv1QMPydeB4EkUMBw0TlRBkPe1Z4ebbzEPHq2LXRe/RHfOqIW9CuMmZHp7jdv4Tn19d
 hyirWDL782IBrhEejm2UP33BevxCsd9XpT9jlDo8H8kTaWnfzjpAC8PmvgPelKoN0aQfTrc5WrR
 YGy4mIe44ahtmE+TO07168xj2NCd0ih2JYnA9zDePnobFihq2ZH26XDOnD5EZ68It5SO7IridnM
 LU+qrm3G+xHrUQbUUxj8L+LeCx+wAgMneYKK2v9A0dfT5zjJptVb1txbW28k+D9Jj4y7ghOgJjT
 0mFrqd+7E9b3zTdfosg1OvNB5dinzWmjIjlPzeUoF7DGxGqvzln0Plux8dD+FnpAAnsiKTTAXaf
 b8edavH+taprN3xwP6oZTUnoLLpn78170DkRCijsS5QtyeVLmT2l7hWybtHJJLXSOAXADCXdiz3
 F4XXFDglrL3L8HTpLbyDrTT7unVhVXSSwR2lRTsgX6EcEgTqJYVks4PJ/KYvieLJtr+5TqlWI4H
 s/NkOeK6lcjmLnXHVCXrHoaPRDPg9UeYp/J6rSbazC2vlKAe9df4ugDABwUug3hp/mVY1YYV8yE
 /68wulrCHlwZjRNaO
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id
 98e67ed59e1d1-3bbbb4a1550mr652282a91.13.1797911221072; 
 Mon, 21 Dec 2026 19:47:01 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bae938e379sm6380735a91.4.2026.12.21.19.47.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:47:00 -0800 (PST)
Date: Mon, 21 Dec 2026 19:46:58 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Soumyadeep Hore <soumyadeep.hore@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, rajesh3.kumar@intel.com,
 aman.deep.singh@intel.com, manoj.kumar.subbarao@intel.com
Subject: Re: [PATCH v2 2/2] app/testpmd: support vector Rx in ieee1588 mode
Message-ID: <20261221194658.7b5b01fc@phoenix.local>
In-Reply-To: <8e36ef15650943d68b65e282cbdfe2bb2b1aacbb.1797358328.git.soumyadeep.hore@intel.com>
References: <cover.1797358328.git.soumyadeep.hore@intel.com>
 <8e36ef15650943d68b65e282cbdfe2bb2b1aacbb.1797358328.git.soumyadeep.hore@intel.com>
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

On Fri, 18 Dec 2026 15:38:15 +0530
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
> of the same burst. When the Rx timestamp offload is enabled, also
> print the raw per-packet mbuf timestamp. Its unit is device specific,
> so it is printed as is next to the register value.
> 
> Signed-off-by: Soumyadeep Hore <soumyadeep.hore@intel.com>
> ---

Also has issues in AI review:

On Fri, 18 Dec 2026 15:38:15 +0530
Soumyadeep Hore <soumyadeep.hore@intel.com> wrote:

> The ieee1588 forwarding mode received one packet per call. Vector Rx
> paths process descriptors in groups and return no packet for such
> small bursts, so on a port using a vector Rx path with timestamp
> offload (e.g. ice AVX2/AVX512) no PTP packet was received.

Warning: this does not make ieee1588 mode work on ice vector Rx

The ice AVX2 and AVX512 paths fill in the timestamp dynfield, but never
set RTE_MBUF_F_RX_IEEE1588_PTP, RTE_MBUF_F_RX_IEEE1588_TMST or
mb->timesync. With this patch the packets arrive, and then
ieee1588_fwd_one() frees every one at the first check:

	if (!(mb->ol_flags & RTE_MBUF_F_RX_IEEE1588_PTP)) {
		if (eth_type == RTE_ETHER_TYPE_1588) {
			printf("Port %u Received PTP packet not filtered"
			       " by hardware\n",

ice_set_rx_function() avoids vector Rx when ptp_ena is set, but testpmd
calls rte_eth_timesync_enable() after the port is started, so the path
is already chosen.

ice needs a driver patch first: either set the flags and timesync in
the vector paths, as i40e does, or do not select them when built with
RTE_LIBRTE_IEEE1588. Otherwise do not claim ice in the commit message.

Warning: this is a bug fix for i40e, please tag it

i40e is the driver that this patch does fix. Since 26.11 it can use
AVX Rx in RTE_LIBRTE_IEEE1588 builds and sets the PTP flags there, but
it rounds the burst size down to a multiple of 8, so a burst of 1
always returns 0. Use i40e as the example, and add:

	Fixes: 17bfa0a8a3ef ("net/i40e: support IEEE1588 in AVX vector Rx")
	Cc: stable@dpdk.org

Warning: back to back PTP packets get worse on other drivers

> +	nb_rx = common_fwd_stream_receive(fs, pkts_burst, nb_pkt_per_burst);

The commit message covers ice, where earlier packets in a burst print
the timestamp of a later one. cnxk is different. It keeps one value and
clears it when read:

	if (!tstamp->rx_ready)
		return -EINVAL;
	...
	tstamp->rx_ready = 0;

so the first packet prints the timestamp of the last, and the rest
print "RX timestamp registers not valid". That looks like a hardware
failure.

"set burst 1" gives the old behaviour on scalar paths. Please say so in
the commit message and next to ieee1588 in testpmd_funcs.rst, along
with the need for a burst of at least 8 on Intel AVX paths.

Review-Result: WARNING
