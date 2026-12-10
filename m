Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA11606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:21:20 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8F2A14027D;
	Thu, 10 Dec 2026 08:21:18 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id B5AA64025F;
 Thu, 10 Dec 2026 08:21:16 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 2F9E8201E8;
 Thu, 10 Dec 2026 08:21:15 +0100 (CET)
Subject: RE: [PATCH] hash: fix C23 build with Clang 16 and 17
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Thu, 10 Dec 2026 08:21:12 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B79@smartserver.smartshare.dk>
In-Reply-To: <axnT10nicsY5zLPy@l30177.home>
X-MimeOLE: Produced By Microsoft Exchange V6.5
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH] hash: fix C23 build with Clang 16 and 17
Thread-Index: Ad2IK1YOSPOaLhfVR7i5bxHpHxo0OgASvvuQ
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
 <20261209113432.459e1e44@phoenix.local> <axnT10nicsY5zLPy@l30177.home>
From: =?UTF-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: "Vincent Jardin" <vjardin@free.fr>,
 "Stephen Hemminger" <stephen@networkplumber.org>
Cc: "Yipeng Wang" <yipeng1.wang@intel.com>,
 "Sameh Gobriel" <sameh.gobriel@intel.com>,
 "Bruce Richardson" <bruce.richardson@intel.com>,
 "Vladimir Medvedkin" <vladimir.medvedkin@intel.com>,
 "Pablo de Lara" <pablo.de.lara.guarch@intel.com>, <dev@dpdk.org>,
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

PiBGcm9tOiBWaW5jZW50IEphcmRpbiBbbWFpbHRvOnZqYXJkaW5AZnJlZS5mcl0NCj4gU2VudDog
V2VkbmVzZGF5LCA5IERlY2VtYmVyIDIwMjYgMjMuMTkNCj4gDQo+IEhpLA0KPiANCj4gPiBUaGlz
IG9ubHkgaGFwcGVucyB3aXRoIG9sZGVyIHZlcnNpb25zIG9mIGNsYW5nLCBub3QgcmVwcm9kdWNp
YmxlIHdpdGgNCj4gPiBjdXJyZW50IHZlcnNpb25zLiBXaGF0IHZlcnNpb24gYXJlIHlvdSB1c2lu
Zy4NCj4gPg0KPiA+IE15IGNvbmNlcm4gaXMgdGhhdCBpdCBpcyBub3Qgd29ydGggYWRkaW5nIG5v
aXNlIGp1c3QgdG8gd29yayBhcm91bmQNCj4gPiBhIGNvbXBpbGVyIGJ1ZyBvbiBhbiBvbGQgY29t
cGlsZXIuDQo+IA0KPiBjbGFuZyAxNi4wLjYsIHRoZSBjbGFuZy0xNiBwYWNrYWdlIG9mIFVidW50
dSAyNC4wNC4NCj4gSXQgaXMgdXNlZCBieSBncm91dCdzIENJLg0KPiANCj4gQWdyZWVkIHRoYXQg
aXQgaXMgYSBjb21waWxlciBidWcgYnV0IHRoaXMgY2FzdCBkb2VzIG5vdCBjaGFuZ2UgdGhlDQo+
IG9iamVjdA0KPiBjb2RlIHNvIEknZCBwcmVmZXIgdG8gImhpZGUiIHRoaXMgY29tcGlsZXIgYnVn
IGluc3RlYWQgb2YgZmlnaHRpbmcNCj4gd2l0aCB0aGUgZGlzdHJvJ3MgcGFja2FnZXMuDQoNCk9L
Lg0KRm9yIGNsYXJpdHksIHBsZWFzZSBrZWVwIHRoZSBvcmlnaW5hbCBjb2RlLCBhbmQgYWRkIHRo
ZSB3b3JrYXJvdW5kIHdyYXBwZWQgaW4gYSAiI2lmIENMQU5HIFZFUlNJT04gPCBYWVoiIHdpdGgg
YSBjb21tZW50IGRlc2NyaWJpbmcgdGhhdCBpdCBpcyBhIHdvcmthcm91bmQgZm9yIGEgY29tcGls
ZXIgYnVnLg0KDQotTW9ydGVuDQoNCg==
