Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E203606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 08:01:49 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 15C29402D9;
	Wed,  2 Dec 2026 09:01:48 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 7CFA4402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 09:01:46 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 2131221EB3;
 Wed,  2 Dec 2026 09:01:46 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Subject: RE: [PATCH v7 0/4] net/af_packet: correctness, performance, cksum
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Wed, 2 Dec 2026 09:01:45 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B4D@smartserver.smartshare.dk>
In-Reply-To: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH v7 0/4] net/af_packet: correctness, performance, cksum
Thread-Index: Ad2B4uAcxffwcX0JQ4KtiPx5JiIWYwAUGWSg
References: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
 <20261201222405.88922-1-scott.k.mitch1@gmail.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Scott Mitchell" <scott.k.mitch1@gmail.com>,
	<dev@dpdk.org>
Cc: "Stephen Hemminger" <stephen@networkplumber.org>,
 "Thomas Monjalon" <thomas@monjalon.net>,
 "David Marchand" <david.marchand@redhat.com>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Depends-on: patch-<fix id> ("test/cksum: fix EtherType of IPv6 TCP
> packet")

patch-173506

Ref:
https://patchwork.dpdk.org/project/dpdk/patch/20261201215921.67854-1-scot=
t.k.mitch1@gmail.com/

