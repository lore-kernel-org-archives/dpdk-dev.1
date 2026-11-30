Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5B6606A33B
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:00:34 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CA1CA4026E;
	Mon, 30 Nov 2026 15:00:32 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 1155040260;
 Mon, 30 Nov 2026 15:00:31 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 9C17220CB6;
 Mon, 30 Nov 2026 15:00:29 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Subject: RE: [PATCH dpdk] ring: bound wraparound enqueue by input length
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Mon, 30 Nov 2026 15:00:28 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B3B@smartserver.smartshare.dk>
In-Reply-To: <20261130123100.247604-2-rjarry@redhat.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH dpdk] ring: bound wraparound enqueue by input length
Thread-Index: Ad2AxrA83kG2Pg5ZQv+729oh1QGwUAADAGhQ
References: <20261130123100.247604-2-rjarry@redhat.com>
From: =?utf-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: "Robin Jarry" <rjarry@redhat.com>, <dev@dpdk.org>,
 "Konstantin Ananyev" <konstantin.ananyev@huawei.com>,
 "Wathsala Vithanage" <wathsala.vithanage@arm.com>,
 "Stephen Hemminger" <stephen@networkplumber.org>
Cc: <stable@dpdk.org>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBkaWZmIC0tZ2l0IGEvbGliL3JpbmcvcnRlX3JpbmdfZWxlbV9wdnQuaA0KPiBiL2xpYi9yaW5n
L3J0ZV9yaW5nX2VsZW1fcHZ0LmgNCj4gaW5kZXggM2Q2ODA3NDlhZDk2Li40MDRiZjFkOGQyNGUg
MTAwNjQ0DQo+IC0tLSBhL2xpYi9yaW5nL3J0ZV9yaW5nX2VsZW1fcHZ0LmgNCj4gKysrIGIvbGli
L3JpbmcvcnRlX3JpbmdfZWxlbV9wdnQuaA0KPiBAQCAtNDcsNyArNDcsNyBAQCBfX3J0ZV9yaW5n
X2VucXVldWVfZWxlbXNfMzIodm9pZCAqcmluZ190YWJsZSwgY29uc3QNCj4gdm9pZCAqb2JqX3Rh
YmxlLA0KPiAgCQkJcmluZ1tpZHgrK10gPSBvYmpbaSsrXTsgLyogZmFsbHRocm91Z2ggKi8NCj4g
IAkJfQ0KPiAgCX0gZWxzZSB7DQo+IC0JCWZvciAoaSA9IDA7IGlkeCA8IHNpemU7IGkrKywgaWR4
KyspDQo+ICsJCWZvciAoaSA9IDA7IGlkeCA8IHNpemUgJiYgaSA8IG47IGkrKywgaWR4KyspDQo+
ICAJCQlyaW5nW2lkeF0gPSBvYmpbaV07DQoNCkl0IGxvb2tzIGNvbmZ1c2luZyBjb21wYXJpbmcg
dG8gbiBoZXJlLiBIb3cgYWJvdXQ6DQoNCglmb3IgKGkgPSAwOyBpZHggPCBzaXplOyBpKyssIGlk
eCsrKSB7DQoJCV9fcnRlX2Fzc3VtZShpIDwgbik7DQoJCXJpbmdbaWR4XSA9IG9ialtpXTsNCgl9
DQoNCj4gIAkJLyogU3RhcnQgYXQgdGhlIGJlZ2lubmluZyAqLw0KPiAgCQlmb3IgKGlkeCA9IDA7
IGkgPCBuOyBpKyssIGlkeCsrKQ0KPiAtLQ0KPiAyLjU2LjENCg0K
