Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36666606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:15:46 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 06F2E40169;
	Tue, 15 Dec 2026 12:15:45 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 79415400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 12:15:43 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id F29F620CAB;
 Tue, 15 Dec 2026 12:15:42 +0100 (CET)
Subject: RE: [PATCH 1/4] eal: add per-level cache line size macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 12:15:42 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65BA2@smartserver.smartshare.dk>
In-Reply-To: <ayEaPcqDXTCT4hxw@bricha3-mobl1.ger.corp.intel.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH 1/4] eal: add per-level cache line size macros
Thread-Index: Ad2MgWuD4zPqgdR3S22GWbfU9GCi5gAAHj5g
X-MimeOLE: Produced By Microsoft Exchange V6.5
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
 <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B9D@smartserver.smartshare.dk>
 <ayEaPcqDXTCT4hxw@bricha3-mobl1.ger.corp.intel.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Mingyang Wang" <sugarbliss1206@gmail.com>,
 "Bruce Richardson" <bruce.richardson@intel.com>,
 "fengchengwen" <fengchengwen@huawei.com>,
 "Tang Junfeng" <tang_junfeng803@163.com>
Cc: <wathsala.vithanage@arm.com>, <thomas@monjalon.net>, <dev@dpdk.org>,
 <david.marchand@redhat.com>, <olivier.matz@6wind.com>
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
> Sent: Tuesday, 15 December 2026 11.45
>=20
> On Tue, Dec 15, 2026 at 08:42:55AM +0100, Morten Br=F8rup wrote:
> > > > +/* Line sizes for L3, L2 and L1 data prefetches, respectively.
> */
> > > > +#ifndef RTE_CACHE2_LINE_SIZE
> > > > +#define RTE_CACHE2_LINE_SIZE RTE_CACHE_LINE_SIZE
> > > > +#endif
> > > > +#ifndef RTE_CACHE1_LINE_SIZE
> > > > +#define RTE_CACHE1_LINE_SIZE RTE_CACHE2_LINE_SIZE
> > > > +#endif
> > > > +#ifndef RTE_CACHE0_LINE_SIZE
> > > > +#define RTE_CACHE0_LINE_SIZE RTE_CACHE1_LINE_SIZE
> > > > +#endif
> > >
> > > I suggest naming them starting from L1 for consistency with Linux
> > > kernel and existing DPDK convention (e.g. L1_CACHE_BYTES in
> > > cxgbe_compat.h).
> > >
> > > - RTE_CACHE_L1_LINE_SIZE for rte_prefetch0()
> > > - RTE_CACHE_L2_LINE_SIZE for rte_prefetch1()
> > > - RTE_CACHE_L3_LINE_SIZE for rte_prefetch2()
> >
> > I prefer 0, 1, 2, to align with existing DPDK public APIs
> rte_prefetch0(), rte_prefetch1(), rte_prefetch2().
> >
> > Similarly, I proposed RTE_CACHE[N]_LINE_SIZE, like the
> rte_prefetch[N]() names.
> >
> > Using 0-based offsets in some public APIs and 1-based offsets in
> other would be very confusing.
> > Why someone chose 0-based offsets to begin with, I don't know. But
> now we are stuck with it.

It seems 0-based was used as a measure of temporal distance to the CPU =
core:
https://www.felixcloutier.com/x86/prefetchh

For total confusion, note that __builtin_prefetch() uses a yet another =
numbering scheme:
3 means L1, 2 means L2, 1 means L3.
Ref:
https://gcc.gnu.org/onlinedocs/gcc/Other-Builtins.html

> >
> I agree that mixing 0-based and 1-based is weird, but in this case I
> think
> it's still better to name these according to the actual cache names. =
On
> all
> CPUs I'm aware of, the first cache is the L1 cache, so let's use L1 in
> the
> name, and have the name match the cache-name.

After further consideration, I changed my mind.... Chengwen and Bruce =
are right:
In the CPU architecture definitions, we are describing the physical =
properties of the CPU, not the (abstract or logical) temporal distance =
to the CPU core.

Let's use Chengwen's suggested names:

- RTE_CACHE_L1_LINE_SIZE for rte_prefetch0()
- RTE_CACHE_L2_LINE_SIZE for rte_prefetch1()
- RTE_CACHE_L3_LINE_SIZE for rte_prefetch2()


PS:
We can add RTE_CACHE_L4_LINE_SIZE and rte_prefetch3[_write]() later, if =
it ever becomes relevant.

-Morten

