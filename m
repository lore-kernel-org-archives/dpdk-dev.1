Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2452606A32F
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:00:29 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D833B400D7;
	Fri, 18 Dec 2026 09:00:27 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id 6DC1F4003C
 for <dev@dpdk.org>; Fri, 18 Dec 2026 09:00:26 +0100 (CET)
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jrKmn1vQMz29Kl3;
 Fri, 18 Dec 2026 15:59:21 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jrKml0ZQYz1fvSj;
 Fri, 18 Dec 2026 15:59:19 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
 by maildlp1.hygon.cn (Postfix) with ESMTPS id 80DEE102C;
 Fri, 18 Dec 2026 15:59:10 +0800 (CST)
Received: from cncheex04.Hygon.cn (172.23.18.114) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Fri, 18 Dec
 2026 15:58:51 +0800
Received: from cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d]) by
 cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d%10]) with mapi id
 15.02.1544.036; Fri, 18 Dec 2026 15:58:51 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: "aman.deep.singh@intel.com" <aman.deep.singh@intel.com>, "dev@dpdk.org"
 <dev@dpdk.org>
Subject: RE: [PATCH] app/testpmd: support peer MAC configuration in flowgen
Thread-Topic: [PATCH] app/testpmd: support peer MAC configuration in flowgen
Thread-Index: AQHdjgf9G8UNi28kZU6V8L37uFXbALdhBZeAgAFo5bA=
Date: Fri, 18 Dec 2026 07:58:51 +0000
Message-ID: <7044e92afdc746be9801d6df6d2c9b68@hygon.cn>
References: <20261217092133.3261928-1-wangliangxing@hygon.cn>
 <20261217102441.302740d5@phoenix.local>
In-Reply-To: <20261217102441.302740d5@phoenix.local>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review. I will use the Tx port MAC address as the source MAC=
 address in v2, as in txonly mode.

On Fri, Dec 18, 2026 at 02:25AM +0800, Stephen Hemminger wrote:
> On Thu, 17 Dec 2026 17:21:33 +0800
> Liangxing Wang <wangliangxing@hygon.cn> wrote:
>=20
> > The flowgen forwarding engine uses a hard-coded destination MAC
> > address, ignoring the peer MAC address configured via --eth-peer.
> >
> > Use the configured peer MAC address as the destination MAC address, as
> > in txonly mode.
> >
> > When no peer MAC address is configured, the default destination MAC
> > address changes from 00:01:02:03:04:01 to 02:00:00:00:00:XX, where XX
> > is the low byte of the Tx port ID.
> >
> > Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> > ---
>=20
> Looks good but source address needs to follow same kind of change.
>=20
> Subject: Re: [PATCH] app/testpmd: support peer MAC configuration in flowg=
en
>=20
> Applies cleanly to main and builds. The change is correct:
> fs->peer_addr is set to fs->tx_port in every fwd config path
> (config.c), and set_def_peer_eth_addrs() gives 02:00:00:00:00:XX as the
> commit message says.
>=20
> Warning: source MAC is still hard-coded
>=20
> After this patch the destination follows --eth-peer but the source stays
> 00:01:02:03:04:00. The commit message says "as in txonly mode", but txonl=
y
> uses the Tx port MAC for the source:
>=20
> 	rte_ether_addr_copy(&ports[fs->tx_port].eth_addr,
> 			    &eth_hdr.src_addr);
>=20
> When pointed at a real peer, flowgen still sends frames from a fake OUI
> address that switches and the peer will learn on that port. Since the def=
ault dst
> is already changing in this patch, fix the src as well and drop cfg_ether=
_src:
>=20
> 	rte_ether_addr_copy(&peer_eth_addrs[fs->peer_addr],
> 			    &eth_hdr->dst_addr);
> 	rte_ether_addr_copy(&ports[fs->tx_port].eth_addr,
> 			    &eth_hdr->src_addr);
>=20
> and say so in the commit message.
>=20
> Warning: documentation not updated
>=20
> The flowgen entry in doc/guides/testpmd_app_ug/testpmd_funcs.rst
> says nothing about MAC addresses. Add a sentence like the one for mac mod=
e,
> e.g.:
>=20
>   * ``flowgen``: Multi-flow generation mode.
>     Originates a number of flows (with varying destination IP
>     addresses), and terminate receive traffic.
>     The destination Ethernet address is the peer address set by
>     ``--eth-peer``, ``--eth-peers-configfile`` or
>     ``set eth-peer``; the source is the Tx port address.
>=20
> Info: release note
>=20
> The default flowgen destination MAC changes, which anyone with a static F=
DB
> entry or capture filter on 00:01:02:03:04:01 will notice. A one-line entr=
y under
> testpmd in the current release notes would help.


