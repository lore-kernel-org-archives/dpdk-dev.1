Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA51606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:53:39 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 77119402D9;
	Wed,  2 Dec 2026 08:53:37 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 716BC402D5;
 Wed,  2 Dec 2026 08:53:35 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 16ECB21EB3;
 Wed,  2 Dec 2026 08:53:35 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Subject: RE: [PATCH] test/cksum: fix EtherType of IPv6 TCP packet
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Wed, 2 Dec 2026 08:53:34 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B4C@smartserver.smartshare.dk>
In-Reply-To: <20261201215921.67854-1-scott.k.mitch1@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH] test/cksum: fix EtherType of IPv6 TCP packet
Thread-Index: Ad2B33C3xPvctTeEQyO8ciR0yiHgVgAUgoRw
References: <20261201215921.67854-1-scott.k.mitch1@gmail.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Scott Mitchell" <scott.k.mitch1@gmail.com>,
	<dev@dpdk.org>
Cc: "Stephen Hemminger" <stephen@networkplumber.org>,
 "Olivier Matz" <olivier.matz@6wind.com>, <stable@dpdk.org>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Scott Mitchell [mailto:scott.k.mitch1@gmail.com]
> Sent: Tuesday, 1 December 2026 22.59
>=20
> The IPv6/TCP test packet has EtherType 0x0800 (IPv4), so its IPv6
> header is not recognized and test_l4_cksum() skips it. Use 0x86dd
> (IPv6).
>=20
> Fixes: 30a65c6cb769 ("test/cksum: add L3/L4 checksum API test")
> Cc: stable@dpdk.org
>=20
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---
>  app/test/test_cksum.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/app/test/test_cksum.c b/app/test/test_cksum.c
> index d94539820a..7eba82fe16 100644
> --- a/app/test/test_cksum.c
> +++ b/app/test/test_cksum.c
> @@ -42,7 +42,7 @@ static const char test_cksum_ipv4_tcp[] =3D {
>  /* generated in scapy with Ether()/IPv6()/TCP()) */
>  static const char test_cksum_ipv6_tcp[] =3D {
>  	0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x00, 0x00,
> -	0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x60, 0x00,
> +	0x00, 0x00, 0x00, 0x00, 0x86, 0xdd, 0x60, 0x00,
>  	0x00, 0x00, 0x00, 0x14, 0x06, 0x40, 0x00, 0x00,
>  	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
>  	0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00,
> --
> 2.54.0 (Apple Git-157)

Good catch.
While reviewing, searching for same bug elsewhere, I noticed the =
Ether()/IPv6()/UDP() below uses the correct EtherType.
And the IP header of the packet is actually IPv6.

Reviewed-by: Morten Br=F8rup <mb@smartsharesystems.com>

