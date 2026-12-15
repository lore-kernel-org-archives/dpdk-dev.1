Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8F606A32D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:42:58 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E41C340169;
	Tue, 15 Dec 2026 08:42:56 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 0AECC400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:42:56 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 9F24D20CAB;
 Tue, 15 Dec 2026 08:42:55 +0100 (CET)
Subject: RE: [PATCH 1/4] eal: add per-level cache line size macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Tue, 15 Dec 2026 08:42:55 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B9D@smartserver.smartshare.dk>
In-Reply-To: <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH 1/4] eal: add per-level cache line size macros
Thread-Index: Ad2MZQ1JCUGdSdJoQAyLnJEDfYuwuAAAijew
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
 <20261215015339.3359462-2-sugarbliss1206@gmail.com>
 <aee074d5-edd6-40db-868a-423e6a2f287e@huawei.com>
X-MimeOLE: Produced By Microsoft Exchange V6.5
From: =?UTF-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: "fengchengwen" <fengchengwen@huawei.com>,
 "Mingyang Wang" <sugarbliss1206@gmail.com>, <wathsala.vithanage@arm.com>,
 <bruce.richardson@intel.com>, <thomas@monjalon.net>
Cc: <dev@dpdk.org>, <david.marchand@redhat.com>, <yangxingui@huawei.com>,
 <olivier.matz@6wind.com>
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

PiA+ICsvKiBMaW5lIHNpemVzIGZvciBMMywgTDIgYW5kIEwxIGRhdGEgcHJlZmV0Y2hlcywgcmVz
cGVjdGl2ZWx5LiAqLw0KPiA+ICsjaWZuZGVmIFJURV9DQUNIRTJfTElORV9TSVpFDQo+ID4gKyNk
ZWZpbmUgUlRFX0NBQ0hFMl9MSU5FX1NJWkUgUlRFX0NBQ0hFX0xJTkVfU0laRQ0KPiA+ICsjZW5k
aWYNCj4gPiArI2lmbmRlZiBSVEVfQ0FDSEUxX0xJTkVfU0laRQ0KPiA+ICsjZGVmaW5lIFJURV9D
QUNIRTFfTElORV9TSVpFIFJURV9DQUNIRTJfTElORV9TSVpFDQo+ID4gKyNlbmRpZg0KPiA+ICsj
aWZuZGVmIFJURV9DQUNIRTBfTElORV9TSVpFDQo+ID4gKyNkZWZpbmUgUlRFX0NBQ0hFMF9MSU5F
X1NJWkUgUlRFX0NBQ0hFMV9MSU5FX1NJWkUNCj4gPiArI2VuZGlmDQo+IA0KPiBJIHN1Z2dlc3Qg
bmFtaW5nIHRoZW0gc3RhcnRpbmcgZnJvbSBMMSBmb3IgY29uc2lzdGVuY3kgd2l0aCBMaW51eA0K
PiBrZXJuZWwgYW5kIGV4aXN0aW5nIERQREsgY29udmVudGlvbiAoZS5nLiBMMV9DQUNIRV9CWVRF
UyBpbg0KPiBjeGdiZV9jb21wYXQuaCkuDQo+IA0KPiAtIFJURV9DQUNIRV9MMV9MSU5FX1NJWkUg
Zm9yIHJ0ZV9wcmVmZXRjaDAoKQ0KPiAtIFJURV9DQUNIRV9MMl9MSU5FX1NJWkUgZm9yIHJ0ZV9w
cmVmZXRjaDEoKQ0KPiAtIFJURV9DQUNIRV9MM19MSU5FX1NJWkUgZm9yIHJ0ZV9wcmVmZXRjaDIo
KQ0KDQpJIHByZWZlciAwLCAxLCAyLCB0byBhbGlnbiB3aXRoIGV4aXN0aW5nIERQREsgcHVibGlj
IEFQSXMgcnRlX3ByZWZldGNoMCgpLCBydGVfcHJlZmV0Y2gxKCksIHJ0ZV9wcmVmZXRjaDIoKS4N
Cg0KU2ltaWxhcmx5LCBJIHByb3Bvc2VkIFJURV9DQUNIRVtOXV9MSU5FX1NJWkUsIGxpa2UgdGhl
IHJ0ZV9wcmVmZXRjaFtOXSgpIG5hbWVzLg0KDQpVc2luZyAwLWJhc2VkIG9mZnNldHMgaW4gc29t
ZSBwdWJsaWMgQVBJcyBhbmQgMS1iYXNlZCBvZmZzZXRzIGluIG90aGVyIHdvdWxkIGJlIHZlcnkg
Y29uZnVzaW5nLg0KV2h5IHNvbWVvbmUgY2hvc2UgMC1iYXNlZCBvZmZzZXRzIHRvIGJlZ2luIHdp
dGgsIEkgZG9uJ3Qga25vdy4gQnV0IG5vdyB3ZSBhcmUgc3R1Y2sgd2l0aCBpdC4NCg0KLU1vcnRl
bg0KDQo=
