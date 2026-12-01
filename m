Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789FE606A320
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 09:09:55 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 55F09402B8;
	Tue,  1 Dec 2026 10:09:54 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 084CF40289;
 Tue,  1 Dec 2026 10:09:53 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id AB950201BD;
 Tue,  1 Dec 2026 10:09:52 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Subject: RE: [PATCH dpdk v2] ring: assert wraparound enqueue stays within input
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Tue, 1 Dec 2026 10:09:51 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B45@smartserver.smartshare.dk>
In-Reply-To: <20261201090034.387274-2-rjarry@redhat.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH dpdk v2] ring: assert wraparound enqueue stays within
 input
Thread-Index: Ad2BcnjJ6EgEUJtMRiKD9V8IAlob3QAATl+Q
References: <20261130123100.247604-2-rjarry@redhat.com>
 <20261201090034.387274-2-rjarry@redhat.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBGcm9tOiBSb2JpbiBKYXJyeSBbbWFpbHRvOnJqYXJyeUByZWRoYXQuY29tXQ0KPiBTZW50OiBU
dWVzZGF5LCAxIERlY2VtYmVyIDIwMjYgMTAuMDENCj4gDQo+IEdDQyAxMyBhdCAtTzIgcmVwb3J0
cyAtV21heWJlLXVuaW5pdGlhbGl6ZWQgZm9yIGEgZnVsbHkgaW5pdGlhbGl6ZWQNCj4gMjQtYnl0
ZSBpdGVtIHBhc3NlZCB0byBydGVfcmluZ19lbnF1ZXVlX2VsZW0oKS4gVGhlIGFjcXVpcmUgZmVu
Y2UNCj4gaW50cm9kdWNlZCBieSBjb21taXQgZjJmM2NmNmQwOThhICgicmluZzogcmVwbGFjZSBT
TVAgYmFycmllciB3aXRoDQo+IGFjcXVpcmUgZmVuY2UiKSBleHBvc2VzIEdDQydzIGluYWJpbGl0
eSB0byBpbmZlciB0aGF0IGEgdmFsaWQgd3JhcA0KPiBjb25zdW1lcyBmZXdlciB0aGFuIG4gaW5w
dXQgd29yZHMgYmVmb3JlIHJlc3RhcnRpbmcuDQo+IA0KPiBTdGF0ZSB0aGF0IGludmFyaWFudCB3
aXRoIF9fcnRlX2Fzc3VtZSgpIGluc2lkZSB0aGUgd3JhcCBsb29wIGluc3RlYWQNCj4gb2YNCj4g
YWRkaW5nIGEgY29uZGl0aW9uIHRvIHRoZSBsb29wLg0KPiANCj4gRml4ZXM6IGYyZjNjZjZkMDk4
YSAoInJpbmc6IHJlcGxhY2UgU01QIGJhcnJpZXIgd2l0aCBhY3F1aXJlIGZlbmNlIikNCj4gQ2M6
IHN0YWJsZUBkcGRrLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBSb2JpbiBKYXJyeSA8cmphcnJ5QHJl
ZGhhdC5jb20+DQo+IC0tLQ0KPiANCj4gTm90ZXM6DQo+ICAgICB2MjogcmVwbGFjZWQgbG9vcCBj
b25kaXRpb24gd2l0aCBfX3J0ZV9hc3N1bWUoKQ0KPiANCj4gIGxpYi9yaW5nL3J0ZV9yaW5nX2Vs
ZW1fcHZ0LmggfCA0ICsrKy0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9saWIvcmluZy9ydGVfcmluZ19lbGVtX3B2
dC5oDQo+IGIvbGliL3JpbmcvcnRlX3JpbmdfZWxlbV9wdnQuaA0KPiBpbmRleCAzZDY4MDc0OWFk
OTYuLjc3YTJlZmFmZTExOSAxMDA2NDQNCj4gLS0tIGEvbGliL3JpbmcvcnRlX3JpbmdfZWxlbV9w
dnQuaA0KPiArKysgYi9saWIvcmluZy9ydGVfcmluZ19lbGVtX3B2dC5oDQo+IEBAIC00Nyw4ICs0
NywxMCBAQCBfX3J0ZV9yaW5nX2VucXVldWVfZWxlbXNfMzIodm9pZCAqcmluZ190YWJsZSwgY29u
c3QNCj4gdm9pZCAqb2JqX3RhYmxlLA0KPiAgCQkJcmluZ1tpZHgrK10gPSBvYmpbaSsrXTsgLyog
ZmFsbHRocm91Z2ggKi8NCj4gIAkJfQ0KPiAgCX0gZWxzZSB7DQo+IC0JCWZvciAoaSA9IDA7IGlk
eCA8IHNpemU7IGkrKywgaWR4KyspDQo+ICsJCWZvciAoaSA9IDA7IGlkeCA8IHNpemU7IGkrKywg
aWR4KyspIHsNCj4gKwkJCV9fcnRlX2Fzc3VtZShpIDwgbik7DQo+ICAJCQlyaW5nW2lkeF0gPSBv
YmpbaV07DQo+ICsJCX0NCj4gIAkJLyogU3RhcnQgYXQgdGhlIGJlZ2lubmluZyAqLw0KPiAgCQlm
b3IgKGlkeCA9IDA7IGkgPCBuOyBpKyssIGlkeCsrKQ0KPiAgCQkJcmluZ1tpZHhdID0gb2JqW2ld
Ow0KPiAtLQ0KPiAyLjU2LjENCg0KUmV2aWV3ZWQtYnk6IE1vcnRlbiBCcsO4cnVwIDxtYkBzbWFy
dHNoYXJlc3lzdGVtcy5jb20+DQoNCg==
