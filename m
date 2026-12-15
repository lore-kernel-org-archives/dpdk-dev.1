Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5D4606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:01:39 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 31765401BC;
	Tue, 15 Dec 2026 15:01:38 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id C563B40169;
 Tue, 15 Dec 2026 15:01:36 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 6C60920CAB;
 Tue, 15 Dec 2026 15:01:36 +0100 (CET)
Subject: RE: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 15:01:35 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65BA4@smartserver.smartshare.dk>
In-Reply-To: <20261215131720.1103026-1-rjarry@redhat.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Thread-Index: Ad2MlqyrxrCyJIzxSqyp+PWnPmTOcwAAYwIw
X-MimeOLE: Produced By Microsoft Exchange V6.5
References: <20261215131720.1103026-1-rjarry@redhat.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Robin Jarry" <rjarry@redhat.com>, <dev@dpdk.org>,
 "Bruce Richardson" <bruce.richardson@intel.com>,
 "Konstantin Ananyev" <konstantin.ananyev@huawei.com>,
 "Jerin Jacob" <jerinj@marvell.com>
Cc: "David Marchand" <david.marchand@redhat.com>,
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

So, the application/library is compiled to use some advanced CPU =
instructions (-march=3Dx86-64-v3), but some of those instructions are =
not fully supported by the execution environment running the =
application, which then fails with SIGILL.

Doesn't this patch only partially solve the problem?
I mean:
1. How can we be sure that the compiler doesn't emit unsupported CPU =
instructions elsewhere than in the rte_io functions?
2a. How can we be sure that the developer only uses the rte_io functions =
for I/O memory access?
2b. And that the compiler doesn't somehow optimize the rte_io function =
call away, and emits an unsupported instruction instead?

PS: Agree that fixing KVM doesn't solve the problem. I have seen servers =
deployed at sea running ancient hypervisors, because upgrading the =
hypervisor software was practically too expensive and/or risky.

-Morten

