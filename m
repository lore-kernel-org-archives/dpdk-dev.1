Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A15C606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 09:05:13 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 89090401E6;
	Tue, 29 Dec 2026 10:05:11 +0100 (CET)
Received: from spam01.hygon.cn (unknown [101.204.27.37])
 by mails.dpdk.org (Postfix) with ESMTP id 3035D401D8;
 Tue, 29 Dec 2026 10:05:09 +0100 (CET)
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jz6jb2M2Zzg1cl;
 Tue, 29 Dec 2026 17:05:07 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
 by spam01.hygon.cn (Postfix) with ESMTP id 4jz6jX5gb7zg1cl;
 Tue, 29 Dec 2026 17:05:04 +0800 (CST)
Received: from cncheex05.Hygon.cn (unknown [172.23.18.115])
 by maildlp1.hygon.cn (Postfix) with ESMTPS id 8BD2DF588;
 Tue, 29 Dec 2026 17:05:00 +0800 (CST)
Received: from cncheex04.Hygon.cn (172.23.18.114) by cncheex05.Hygon.cn
 (172.23.18.115) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 29 Dec
 2026 17:05:05 +0800
Received: from cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d]) by
 cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d%10]) with mapi id
 15.02.1544.036; Tue, 29 Dec 2026 17:05:05 +0800
From: Liangxing Wang <wangliangxing@hygon.cn>
To: Stephen Hemminger <stephen@networkplumber.org>
CC: "aman.deep.singh@intel.com" <aman.deep.singh@intel.com>, "dev@dpdk.org"
 <dev@dpdk.org>, "stable@dpdk.org" <stable@dpdk.org>
Subject: RE: [PATCH] app/testpmd: fix reading peer MAC addresses from a file
Thread-Topic: [PATCH] app/testpmd: fix reading peer MAC addresses from a file
Thread-Index: AQHdlD1vVGSM2PjFQ0qrouDqR1mOr7dvfdAAgALRGuD//81oAIABoiKg
Date: Tue, 29 Dec 2026 09:05:05 +0000
Message-ID: <90dfde87801b45ccbce6d8c899059229@hygon.cn>
References: <20261225065926.3841202-1-wangliangxing@hygon.cn>
 <20261226160704.465a07bd@phoenix.local>
 <0548f930bc8e41649115b3ea0c4670b0@hygon.cn>
 <20261228080654.60254ef2@phoenix.local>
In-Reply-To: <20261228080654.60254ef2@phoenix.local>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 08:06:54AM -0800, Stephen Hemminger wrote:
>=20
> On Mon, 28 Dec 2026 11:10:43 +0000
> Liangxing Wang <wangliangxing@hygon.cn> wrote:
>=20
> > On Sat, Dec 26, 2026 at 04:07:04PM -0800, Stephen Hemminger wrote:
> > >
> > > On Fri, 25 Dec 2026 14:59:26 +0800
> > > Liangxing Wang <wangliangxing@hygon.cn> wrote:
> > >
> > > > When using --eth-peers-configfile, fgets() retains the trailing
> > > > newline, causing rte_ether_unformat_addr() to reject an otherwise
> > > > valid MAC address with the following error:
> > > >
> > > >     Bad MAC address format on line 1
> > > >
> > > > This affects all multi-line configuration files as well as
> > > > single-line files ending with a newline.
> > > >
> > > > Strip trailing CR and LF characters before parsing each MAC address=
.
> > > >
> > > > Fixes: d036e6a149b7 ("net: be more restrictive with ethernet
> > > > address
> > > > format")
> > > > Cc: stable@dpdk.org
> > > >
> > > > Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> > > > ---
> > >
> > > Yes, this code is broken. Probably no one ever used it.
> > > But CR shouldn't be in Linux files.
> >
> > Thanks for the review. I was considering the case where a MAC configura=
tion
> file created on Windows with CRLF line endings is used on Linux. Admitted=
ly,
> this is a fairly narrow use case, but stripping only LF would leave a tra=
iling CR,
> which the MAC address parser rejects.
> >
> > Do you think it is worth supporting CRLF in this case?
>=20
> I would just treat it as whitespace then. Would be good to allow whitespa=
ce
> after the address for comments etc.
> Like:
>=20
> 	/* address ends at whitespace or comment */
> 	buf[strcspn(buf, "# \t\r\n")] =3D '\0';
>=20
Thanks for the suggestion. That makes sense. I will use strcspn() in v2.

