Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C8B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:46:23 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1E9FC401C5;
	Tue, 15 Dec 2026 08:46:22 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 1BD6C40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:46:20 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id B366920CAB;
 Tue, 15 Dec 2026 08:46:19 +0100 (CET)
Subject: RE: [PATCH 1/4] eal: add per-level cache line size macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Tue, 15 Dec 2026 08:46:19 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B9E@smartserver.smartshare.dk>
In-Reply-To: <20261215015339.3359462-2-sugarbliss1206@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH 1/4] eal: add per-level cache line size macros
Thread-Index: Ad2MNzeNHoJEko6hTRCqqnhl3rAjwgAMPyXg
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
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
PiBTZW50OiBUdWVzZGF5LCAxNSBEZWNlbWJlciAyMDI2IDAyLjU0DQo+IA0KPiBBbGxvdyBwbGF0
Zm9ybXMgdG8gc3BlY2lmeSBkaWZmZXJlbnQgY2FjaGUgbGluZSBzaXplcyBmb3IgdGhlIGxldmVs
cw0KPiB0YXJnZXRlZCBieSBydGVfcHJlZmV0Y2gwKCksIHJ0ZV9wcmVmZXRjaDEoKSBhbmQgcnRl
X3ByZWZldGNoMigpLg0KPiANCj4gRGVmYXVsdCB0aGUgTDMgbGluZSBzaXplIHRvIFJURV9DQUNI
RV9MSU5FX1NJWkUgYW5kIGxldCBlYWNoIGlubmVyDQo+IGxldmVsIGluaGVyaXQgZnJvbSB0aGUg
bmV4dCBvdXRlciBsZXZlbCB1bmxlc3MgZXhwbGljaXRseSBjb25maWd1cmVkLg0KPiANCj4gU3Vn
Z2VzdGVkLWJ5OiBNb3J0ZW4gQnLDuHJ1cCA8bWJAc21hcnRzaGFyZXN5c3RlbXMuY29tPg0KPiBT
aWduZWQtb2ZmLWJ5OiBNaW5neWFuZyBXYW5nIDxzdWdhcmJsaXNzMTIwNkBnbWFpbC5jb20+DQo+
IC0tLQ0KPiAgLm1haWxtYXAgICAgICAgICAgICB8ICAxICsNCj4gIGNvbmZpZy9ydGVfY29uZmln
LmggfCAxMSArKysrKysrKysrKw0KPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCsp
DQo+IA0KPiBkaWZmIC0tZ2l0IGEvLm1haWxtYXAgYi8ubWFpbG1hcA0KPiBpbmRleCBhMDA5NmZi
Li4wZDAyMDNiIDEwMDY0NA0KPiAtLS0gYS8ubWFpbG1hcA0KPiArKysgYi8ubWFpbG1hcA0KPiBA
QCAtMTE2OSw2ICsxMTY5LDcgQEAgTWluZ2h1YW4gTGlhbiA8bWluZ2h1YW4ubGlhbkBueHAuY29t
Pg0KPiAgTWluZ2ppbiBZZSA8bWluZ2ppbngueWVAaW50ZWwuY29tPg0KPiAgTWluZ3NoYW4gWmhh
bmcgPG1pbmdzaGFuLnpoYW5nQGludGVsLmNvbT4NCj4gIE1pbmd4aWEgTGl1IDxtaW5neGlhLmxp
dUBpbnRlbC5jb20+DQo+ICtNaW5neWFuZyBXYW5nIDxzdWdhcmJsaXNzMTIwNkBnbWFpbC5jb20+
DQo+ICBNaXJvc2xhdyBXYWx1a2lld2ljeiA8bWlyb3NsYXcud2FsdWtpZXdpY3pAaW50ZWwuY29t
Pg0KPiAgTWl0IE1hdGVsc2tlIDxtaXRAcHQubmV0Pg0KPiAgTWl0Y2ggV2lsbGlhbXMgPG1pdGNo
LmEud2lsbGlhbXNAaW50ZWwuY29tPg0KPiBkaWZmIC0tZ2l0IGEvY29uZmlnL3J0ZV9jb25maWcu
aCBiL2NvbmZpZy9ydGVfY29uZmlnLmgNCj4gaW5kZXggYzI1OTNkMS4uNjlhYzNkNiAxMDA2NDQN
Cj4gLS0tIGEvY29uZmlnL3J0ZV9jb25maWcuaA0KPiArKysgYi9jb25maWcvcnRlX2NvbmZpZy5o
DQo+IEBAIC0zOSw2ICszOSwxNyBAQA0KPiAgLyoqKioqKiBsaWJyYXJ5IGRlZmluZXMgKioqKioq
KiovDQo+IA0KPiAgLyogRUFMIGRlZmluZXMgKi8NCj4gKy8qIExpbmUgc2l6ZXMgZm9yIEwzLCBM
MiBhbmQgTDEgZGF0YSBwcmVmZXRjaGVzLCByZXNwZWN0aXZlbHkuICovDQo+ICsjaWZuZGVmIFJU
RV9DQUNIRTJfTElORV9TSVpFDQo+ICsjZGVmaW5lIFJURV9DQUNIRTJfTElORV9TSVpFIFJURV9D
QUNIRV9MSU5FX1NJWkUNCj4gKyNlbmRpZg0KPiArI2lmbmRlZiBSVEVfQ0FDSEUxX0xJTkVfU0la
RQ0KPiArI2RlZmluZSBSVEVfQ0FDSEUxX0xJTkVfU0laRSBSVEVfQ0FDSEUyX0xJTkVfU0laRQ0K
PiArI2VuZGlmDQo+ICsjaWZuZGVmIFJURV9DQUNIRTBfTElORV9TSVpFDQo+ICsjZGVmaW5lIFJU
RV9DQUNIRTBfTElORV9TSVpFIFJURV9DQUNIRTFfTElORV9TSVpFDQo+ICsjZW5kaWYNCj4gKw0K
PiAgI2RlZmluZSBSVEVfQ0FDSEVfR1VBUkRfTElORVMgMQ0KPiAgI2RlZmluZSBSVEVfTUFYX0hF
QVBTIDMyDQo+ICAjZGVmaW5lIFJURV9NQVhfTENPUkVfVkFSIDEzMTA3Mg0KPiAtLQ0KPiAyLjMz
LjANCg0KV2l0aCB0aGUgbmFtZXMgYXMgdGhleSBhcmUgaGVyZSwNClJldmlld2VkLWJ5OiBNb3J0
ZW4gQnLDuHJ1cCA8bWJAc21hcnRzaGFyZXN5c3RlbXMuY29tPg0KDQo=
