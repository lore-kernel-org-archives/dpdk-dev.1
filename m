Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDDD606A6A2
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:47:25 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2516E401CC;
	Tue, 22 Dec 2026 12:47:24 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id ADD49401C2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 12:47:22 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 70AAC207C6;
 Tue, 22 Dec 2026 12:47:20 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: RE: [RFC] virtio: VirtualBox GSO workaround
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Tue, 22 Dec 2026 12:47:19 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65BB9@smartserver.smartshare.dk>
In-Reply-To: <20261202173012.55d5cac0@phoenix.local>
X-MS-Has-Attach: 
X-MimeOLE: Produced By Microsoft Exchange V6.5
X-MS-TNEF-Correlator: 
Thread-Topic: [RFC] virtio: VirtualBox GSO workaround
Thread-Index: Ad2Cxdpf+oQSfxMySNyiLU/7hUSLqQPQ+8/A
References: <98CBD80474FA8B44BF855DF32C47DC35F65B61@smartserver.smartshare.dk>
 <20261202173012.55d5cac0@phoenix.local>
From: =?UTF-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: <dev@dpdk.org>
Cc: "Maxime Coquelin" <maxime.coquelin@redhat.com>,
 "Chenbo Xia" <chenbox@nvidia.com>, "Robin Jarry" <rjarry@redhat.com>,
 "David Marchand" <david.marchand@redhat.com>,
 "Stephen Hemminger" <stephen@networkplumber.org>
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

Rm9yIHRoZSByZWNvcmQsIEknbSBhYmFuZG9uaW5nIHRoaXMgcGF0Y2guDQpJdCBzaG91bGQgYmUg
Zml4ZWQgaW4gVmlydHVhbEJveC4NCg0KVW50aWwgdGhlbiwgYXBwbGljYXRpb25zIG5lZWQgdG8g
aW1wbGVtZW50IHRoZWlyIG93biB3b3JrYXJvdW5kcyBvciBzdXBwb3J0IFJYIG9mZmxvYWQuDQoN
ClRoYW5rIHlvdSBhbGwgZm9yIHRoZSBmZWVkYmFjay4NCg0K
