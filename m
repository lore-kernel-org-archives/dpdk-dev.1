Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD3E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 09:01:02 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4AE424027D;
	Thu, 10 Dec 2026 10:01:01 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 0ECDB40150;
 Thu, 10 Dec 2026 10:01:00 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 6D9D7201E8;
 Thu, 10 Dec 2026 10:00:59 +0100 (CET)
Subject: RE: [PATCH] hash: fix C23 build with Clang 16 and 17
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 10 Dec 2026 10:00:56 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B7B@smartserver.smartshare.dk>
In-Reply-To: <axpn_LPacpVzfy4Q@bricha3-mobl1.ger.corp.intel.com>
X-MimeOLE: Produced By Microsoft Exchange V6.5
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH] hash: fix C23 build with Clang 16 and 17
Thread-Index: Ad2Ig66KahEk0dMLRgODbhBLeh+P6QAAGdfw
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
 <20261209113432.459e1e44@phoenix.local> <axnT10nicsY5zLPy@l30177.home>
 <98CBD80474FA8B44BF855DF32C47DC35F65B79@smartserver.smartshare.dk>
 <axpn_LPacpVzfy4Q@bricha3-mobl1.ger.corp.intel.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Bruce Richardson" <bruce.richardson@intel.com>,
 "Vincent Jardin" <vjardin@free.fr>
Cc: "Stephen Hemminger" <stephen@networkplumber.org>,
 "Yipeng Wang" <yipeng1.wang@intel.com>,
 "Sameh Gobriel" <sameh.gobriel@intel.com>,
 "Vladimir Medvedkin" <vladimir.medvedkin@intel.com>,
 "Pablo de Lara" <pablo.de.lara.guarch@intel.com>, <dev@dpdk.org>,
 <stable@dpdk.org>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Bruce Richardson [mailto:bruce.richardson@intel.com]
> Sent: Thursday, 10 December 2026 09.51
>=20
> On Thu, Dec 10, 2026 at 08:21:12AM +0100, Morten Br=F8rup wrote:
> > > From: Vincent Jardin [mailto:vjardin@free.fr]
> > > Sent: Wednesday, 9 December 2026 23.19
> > >
> > > Hi,
> > >
> > > > This only happens with older versions of clang, not reproducible
> with
> > > > current versions. What version are you using.
> > > >
> > > > My concern is that it is not worth adding noise just to work
> around
> > > > a compiler bug on an old compiler.
> > >
> > > clang 16.0.6, the clang-16 package of Ubuntu 24.04.
> > > It is used by grout's CI.
> > >
> > > Agreed that it is a compiler bug but this cast does not change the
> > > object
> > > code so I'd prefer to "hide" this compiler bug instead of fighting
> > > with the distro's packages.
> >
> > OK.
> > For clarity, please keep the original code, and add the workaround
> wrapped in a "#if CLANG VERSION < XYZ" with a comment describing that
> it is a workaround for a compiler bug.
> >
> I'd disagree and tend to support going with Vincent's original
> suggested patch.
> It's only adding an explicit "(bool)" cast - not exactly an ongoing
> maintenance burden, so let's just add the cast and not clutter the =
code
> with ifdef's etc.

We need to prevent the risk of someone cleaning it up and removing the =
superfluous cast.
At minimum, add a comment in the code, mentioning that the superfluous =
cast is there as a workaround for a bug in Clang versions less than XYZ.

-Morten

