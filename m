Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C45B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:07:53 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BFA35401C5;
	Tue, 15 Dec 2026 09:07:51 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id E930F40169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 09:07:49 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id BFD6E20CAB;
 Tue, 15 Dec 2026 09:07:48 +0100 (CET)
Subject: RE: [PATCH 3/4] config/arm: set L2 cache line size for Kunpeng 920
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Tue, 15 Dec 2026 09:07:48 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65BA0@smartserver.smartshare.dk>
In-Reply-To: <20261215015339.3359462-4-sugarbliss1206@gmail.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH 3/4] config/arm: set L2 cache line size for Kunpeng 920
Thread-Index: Ad2MNzsN5tWTNuYoQWGJnAfewWbeOQAMsxzw
X-MimeOLE: Produced By Microsoft Exchange V6.5
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-4-sugarbliss1206@gmail.com>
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
PiBTZW50OiBUdWVzZGF5LCAxNSBEZWNlbWJlciAyMDI2IDAyLjU0DQo+IA0KPiBLdW5wZW5nIDky
MCAocGFydCAweGQwMSkgaGFzIDY0LWJ5dGUgTDFEIGFuZCBMMiBsaW5lcyBhbmQgMTI4LWJ5dGUN
Cj4gTDMgbGluZXMuIFNldCB0aGUgTDIgbGluZSBzaXplIGFuZCBsZXQgTDFEIGluaGVyaXQgaXQs
IGtlZXBpbmcgdGhlDQo+IGdsb2JhbCBjYWNoZSBsaW5lIHNpemUgdW5jaGFuZ2VkIGZvciBhbGln
bm1lbnQuDQo+IA0KPiBTdWdnZXN0ZWQtYnk6IE1vcnRlbiBCcsO4cnVwIDxtYkBzbWFydHNoYXJl
c3lzdGVtcy5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IE1pbmd5YW5nIFdhbmcgPHN1Z2FyYmxpc3Mx
MjA2QGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBjb25maWcvYXJtL21lc29uLmJ1aWxkIHwgMSArDQo+
ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykNCj4gDQo+IGRpZmYgLS1naXQgYS9jb25m
aWcvYXJtL21lc29uLmJ1aWxkIGIvY29uZmlnL2FybS9tZXNvbi5idWlsZA0KPiBpbmRleCA1ZTdm
OWQ5Li4yNmQxMDdlIDEwMDY0NA0KPiAtLS0gYS9jb25maWcvYXJtL21lc29uLmJ1aWxkDQo+ICsr
KyBiL2NvbmZpZy9hcm0vbWVzb24uYnVpbGQNCj4gQEAgLTIzMiw2ICsyMzIsNyBAQCBpbXBsZW1l
bnRlcl9oaXNpbGljb24gPSB7DQo+ICAgICAgICAgICAgICAnbWNwdSc6ICd0c3YxMTAnLA0KPiAg
ICAgICAgICAgICAgJ2ZsYWdzJzogWw0KPiAgICAgICAgICAgICAgICAgIFsnUlRFX01BQ0hJTkUn
LCAnIkt1bnBlbmcgOTIwIiddLA0KPiArICAgICAgICAgICAgICAgIFsnUlRFX0NBQ0hFMV9MSU5F
X1NJWkUnLCA2NF0sDQo+ICAgICAgICAgICAgICAgICAgWydSVEVfQVJNX0ZFQVRVUkVfQVRPTUlD
UycsIHRydWVdLA0KPiAgICAgICAgICAgICAgICAgIFsnUlRFX01BWF9MQ09SRScsIDI1Nl0sDQo+
ICAgICAgICAgICAgICAgICAgWydSVEVfTUFYX05VTUFfTk9ERVMnLCA4XQ0KPiAtLQ0KPiAyLjMz
LjANCg0KQXNzdW1pbmcgdGhlIGRhdGEgY2FjaGUgc2l6ZXMgbWVudGlvbmVkIGluIHRoZSBwYXRj
aCBkZXNjcmlwdGlvbiBhcmUgY29ycmVjdCwNCkFja2VkLWJ5OiBNb3J0ZW4gQnLDuHJ1cCA8bWJA
c21hcnRzaGFyZXN5c3RlbXMuY29tPg0KDQo=
