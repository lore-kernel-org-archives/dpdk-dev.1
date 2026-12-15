Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9B7606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:08:22 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D60D6401E2;
	Tue, 15 Dec 2026 09:08:20 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 9B047401E0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 09:08:19 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 6026020CAB;
 Tue, 15 Dec 2026 09:08:19 +0100 (CET)
Subject: RE: [PATCH 4/4] config/arm: set L2 cache line size for Kunpeng 930
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 09:08:19 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65BA1@smartserver.smartshare.dk>
In-Reply-To: <20261215015339.3359462-5-sugarbliss1206@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH 4/4] config/arm: set L2 cache line size for Kunpeng 930
Thread-Index: Ad2MNzyqtKRVSOmBT2KwMqH9+SJvMwANDBfg
X-MimeOLE: Produced By Microsoft Exchange V6.5
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-5-sugarbliss1206@gmail.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Mingyang Wang" <sugarbliss1206@gmail.com>, <wathsala.vithanage@arm.com>,
 <bruce.richardson@intel.com>, <thomas@monjalon.net>
Cc: <dev@dpdk.org>, <david.marchand@redhat.com>, <yangxingui@huawei.com>,
 <fengchengwen@huawei.com>, <olivier.matz@6wind.com>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Mingyang Wang [mailto:sugarbliss1206@gmail.com]
> Sent: Tuesday, 15 December 2026 02.54
>=20
> On a HiSilicon system with part number 0xd02, Linux reports 64-byte
> L1D and L2 lines and 128-byte L3 lines. DPDK identifies this part as
> Kunpeng 930. Set the L2 line size to 64 bytes so L1D inherits it.
>=20
> Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
> ---
>  config/arm/meson.build | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/config/arm/meson.build b/config/arm/meson.build
> index 26d107e..07a3d5e 100644
> --- a/config/arm/meson.build
> +++ b/config/arm/meson.build
> @@ -242,6 +242,7 @@ implementer_hisilicon =3D {
>              'mcpu': 'mcpu_kunpeng930',
>              'flags': [
>                  ['RTE_MACHINE', '"Kunpeng 930"'],
> +                ['RTE_CACHE1_LINE_SIZE', 64],
>                  ['RTE_ARM_FEATURE_ATOMICS', true],
>                  ['RTE_MAX_LCORE', 1280],
>                  ['RTE_MAX_NUMA_NODES', 16]
> --
> 2.33.0

Assuming the data cache sizes mentioned in the patch description are =
correct,
Acked-by: Morten Br=F8rup <mb@smartsharesystems.com>

