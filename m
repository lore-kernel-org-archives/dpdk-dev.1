Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA62606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:56:51 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D3FF7401C6;
	Tue, 15 Dec 2026 08:56:49 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 7B92340169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:56:48 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 111B620CAB;
 Tue, 15 Dec 2026 08:56:48 +0100 (CET)
Subject: RE: [PATCH 2/4] mbuf: use L1D cache line size for part2 prefetch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Tue, 15 Dec 2026 08:56:47 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B9F@smartserver.smartshare.dk>
In-Reply-To: <20261215015339.3359462-3-sugarbliss1206@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH 2/4] mbuf: use L1D cache line size for part2 prefetch
Thread-Index: Ad2MNzlK8pqQ9jHbRgaM+zeCVaqIpAAMVxVQ
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-3-sugarbliss1206@gmail.com>
X-MimeOLE: Produced By Microsoft Exchange V6.5
From: =?UTF-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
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

PiBGcm9tOiBNaW5neWFuZyBXYW5nIFttYWlsdG86c3VnYXJibGlzczEyMDZAZ21haWwuY29tXQ0K
PiBTZW50OiBUdWVzZGF5LCAxNSBEZWNlbWJlciAyMDI2IDAyLjU0DQo+IA0KPiBCb3RoIG1idWYg
cHJlZmV0Y2ggaGVscGVycyB1c2UgcnRlX3ByZWZldGNoMCgpLiBPbiBwbGF0Zm9ybXMgd2l0aA0K
PiA2NC1ieXRlIEwxRCBsaW5lcyBhbmQgMTI4LWJ5dGUgb3V0ZXIgY2FjaGUgbGluZXMsIGNoZWNr
aW5nIHRoZSBnbG9iYWwNCj4gbGluZSBzaXplIHNraXBzIHRoZSBwcmVmZXRjaCBmb3IgdGhlIHNl
Y29uZCBoYWxmIG9mIHRoZSBtYnVmLg0KPiANCj4gVXNlIHRoZSBjb25maWd1cmVkIEwxRCBsaW5l
IHNpemUgdG8gZGVjaWRlIHdoZXRoZXIgdG8gaXNzdWUgaXQuDQo+IA0KPiBTdWdnZXN0ZWQtYnk6
IE1vcnRlbiBCcsO4cnVwIDxtYkBzbWFydHNoYXJlc3lzdGVtcy5jb20+DQo+IFNpZ25lZC1vZmYt
Ynk6IE1pbmd5YW5nIFdhbmcgPHN1Z2FyYmxpc3MxMjA2QGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBs
aWIvbWJ1Zi9ydGVfbWJ1Zi5oIHwgMTEgKysrKystLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvbGliL21i
dWYvcnRlX21idWYuaCBiL2xpYi9tYnVmL3J0ZV9tYnVmLmgNCj4gaW5kZXggYWQ3MjMyOC4uNzI3
YzViMCAxMDA2NDQNCj4gLS0tIGEvbGliL21idWYvcnRlX21idWYuaA0KPiArKysgYi9saWIvbWJ1
Zi9ydGVfbWJ1Zi5oDQo+IEBAIC0xMDEsOCArMTAxLDggQEAgaW50IHJ0ZV9nZXRfdHhfb2xfZmxh
Z19saXN0KHVpbnQ2NF90IG1hc2ssIGNoYXINCj4gKmJ1Ziwgc2l6ZV90IGJ1Zmxlbik7DQo+ICAg
KiBQcmVmZXRjaCB0aGUgZmlyc3QgcGFydCBvZiB0aGUgbWJ1Zg0KPiAgICoNCj4gICAqIFRoZSBm
aXJzdCA2NCBieXRlcyBvZiB0aGUgbWJ1ZiBjb3JyZXNwb25kcyB0byBmaWVsZHMgdGhhdCBhcmUg
dXNlZA0KPiBlYXJseQ0KPiAtICogaW4gdGhlIHJlY2VpdmUgcGF0aC4gSWYgdGhlIGNhY2hlIGxp
bmUgb2YgdGhlIGFyY2hpdGVjdHVyZSBpcw0KPiBoaWdoZXIgdGhhbg0KPiAtICogNjRCLCB0aGUg
c2Vjb25kIHBhcnQgd2lsbCBhbHNvIGJlIHByZWZldGNoZWQuDQo+ICsgKiBpbiB0aGUgcmVjZWl2
ZSBwYXRoLiBXaXRoIGEgMTI4LWJ5dGUgTDFEIGNhY2hlIGxpbmUsIG9uZSBwcmVmZXRjaA0KPiAr
ICogdGFyZ2V0cyBib3RoIHBhcnRzLg0KDQpQcmVmZXIgY2hhbmdpbmcgdGhlIHNlY29uZCBzZW50
ZW5jZSB0byB0aGlzIGluc3RlYWQ6DQpJZiB0aGUgTDFEIGNhY2hlIGxpbmUgc2l6ZSBvZiB0aGUg
YXJjaGl0ZWN0dXJlIGlzIGxhcmdlciB0aGFuIDY0IGJ5dGVzLCB0aGUgc2Vjb25kIHBhcnQgd2ls
bCBhbHNvIGJlIHByZWZldGNoZWQuDQoNCj4gICAqDQo+ICAgKiBAcGFyYW0gbQ0KPiAgICogICBU
aGUgcG9pbnRlciB0byB0aGUgbWJ1Zi4NCj4gQEAgLTExNyw5ICsxMTcsOCBAQCBydGVfbWJ1Zl9w
cmVmZXRjaF9wYXJ0MShzdHJ1Y3QgcnRlX21idWYgKm0pDQo+ICAgKiBQcmVmZXRjaCB0aGUgc2Vj
b25kIHBhcnQgb2YgdGhlIG1idWYNCj4gICAqDQo+ICAgKiBUaGUgbmV4dCA2NCBieXRlcyBvZiB0
aGUgbWJ1ZiBjb3JyZXNwb25kcyB0byBmaWVsZHMgdGhhdCBhcmUgdXNlZA0KPiBpbiB0aGUNCj4g
LSAqIHRyYW5zbWl0IHBhdGguIElmIHRoZSBjYWNoZSBsaW5lIG9mIHRoZSBhcmNoaXRlY3R1cmUg
aXMgaGlnaGVyIHRoYW4NCj4gNjRCLA0KPiAtICogdGhpcyBmdW5jdGlvbiBkb2VzIG5vdGhpbmcg
YXMgaXQgaXMgZXhwZWN0ZWQgdGhhdCB0aGUgZnVsbCBtYnVmIGlzDQo+IC0gKiBhbHJlYWR5IGlu
IGNhY2hlLg0KPiArICogdHJhbnNtaXQgcGF0aC4gU2tpcCB0aGUgc2Vjb25kIHByZWZldGNoIGlm
IHRoZSBjb25maWd1cmVkIEwxRCBjYWNoZQ0KPiArICogbGluZSBjb3ZlcnMgYm90aCBwYXJ0cy4N
Cg0KUHJlZmVyIGNoYW5naW5nIHRoZSBzZWNvbmQgc2VudGVuY2UgdG8gdGhpcyBpbnN0ZWFkOg0K
SWYgdGhlIEwxRCBjYWNoZSBsaW5lIHNpemUgb2YgdGhlIGFyY2hpdGVjdHVyZSBpcyBsYXJnZXIg
dGhhbiA2NCBieXRlcywNCnRoaXMgZnVuY3Rpb24gZG9lcyBub3RoaW5nLCBhcyBpdCBpcyBleHBl
Y3RlZCB0aGF0IHRoZSBmdWxsIG1idWYgaXMgYWxyZWFkeSBpbiBMMUQgY2FjaGUuDQoNCj4gICAq
DQo+ICAgKiBAcGFyYW0gbQ0KPiAgICogICBUaGUgcG9pbnRlciB0byB0aGUgbWJ1Zi4NCj4gQEAg
LTEyNyw3ICsxMjYsNyBAQCBydGVfbWJ1Zl9wcmVmZXRjaF9wYXJ0MShzdHJ1Y3QgcnRlX21idWYg
Km0pDQo+ICBzdGF0aWMgaW5saW5lIHZvaWQNCj4gIHJ0ZV9tYnVmX3ByZWZldGNoX3BhcnQyKHN0
cnVjdCBydGVfbWJ1ZiAqbSkNCj4gIHsNCj4gLSNpZiBSVEVfQ0FDSEVfTElORV9TSVpFID09IDY0
DQo+ICsjaWYgUlRFX0NBQ0hFMF9MSU5FX1NJWkUgPT0gNjQNCj4gIAlydGVfcHJlZmV0Y2gwKFJU
RV9QVFJfQUREKG0sIFJURV9DQUNIRV9MSU5FX01JTl9TSVpFKSk7DQo+ICAjZWxzZQ0KPiAgCVJU
RV9TRVRfVVNFRChtKTsNCj4gLS0NCj4gMi4zMy4wDQoNCldpdGggZGVzY3JpcHRpb25zIHVwZGF0
ZWQgYXMgc3VnZ2VzdGVkLA0KUmV2aWV3ZWQtYnk6IE1vcnRlbiBCcsO4cnVwIDxtYkBzbWFydHNo
YXJlc3lzdGVtcy5jb20+DQoNCg==
