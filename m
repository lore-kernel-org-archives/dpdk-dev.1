Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CB9606A687
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:15:16 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C6CE34027D;
	Thu, 10 Dec 2026 11:15:14 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id D83F240150;
 Thu, 10 Dec 2026 11:15:13 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 80DD9201E8;
 Thu, 10 Dec 2026 11:15:13 +0100 (CET)
Content-class: urn:content-classes:message
Subject: RE: [PATCH v2] hash: fix C23 build with Clang 15 to 17
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64
Date: Thu, 10 Dec 2026 11:15:10 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B7E@smartserver.smartshare.dk>
In-Reply-To: <20261210-vj_jhash_clang_c23-v2-1-e8bc404aceb5@free.fr>
X-MimeOLE: Produced By Microsoft Exchange V6.5
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH v2] hash: fix C23 build with Clang 15 to 17
Thread-Index: Ad2Ijgl7141rlTPSTr6DF0tEzLjW6wAARH+g
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
 <20261210-vj_jhash_clang_c23-v2-1-e8bc404aceb5@free.fr>
From: =?UTF-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: "Vincent Jardin" <vjardin@free.fr>, "Yipeng Wang" <yipeng1.wang@intel.com>,
 "Sameh Gobriel" <sameh.gobriel@intel.com>,
 "Bruce Richardson" <bruce.richardson@intel.com>,
 "Vladimir Medvedkin" <vladimir.medvedkin@intel.com>,
 "Pablo de Lara" <pablo.de.lara.guarch@intel.com>
Cc: <dev@dpdk.org>, "Stephen Hemminger" <stephen@networkplumber.org>,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBGcm9tOiBWaW5jZW50IEphcmRpbiBbbWFpbHRvOnZqYXJkaW5AZnJlZS5mcl0NCj4gU2VudDog
VGh1cnNkYXksIDEwIERlY2VtYmVyIDIwMjYgMTEuMDYNCj4gDQo+IHMgaXMgdGhlIG1pc2FsaWdu
bWVudCBvZiB0aGUga2V5LCB3aGljaCB0aGUgaGVhZGVyIGRlZmluZXMgYXMgMCBvbiB4ODYsDQo+
IHdoZXJlIGl0IGRvZXMgbm90IG1hdHRlcjogInMgPT0gMCIgaXMgdGhlbiBhIGNvbnN0YW50LCBv
ZiB0eXBlIGludCBhcw0KPiBhbnkgY29tcGFyaXNvbiBpbiBDLg0KPiANCj4gQXMgdGhlIHJpZ2h0
IG9wZXJhbmQgb2YgfHwsIENsYW5nIDE1IHRvIDE3IHJlcG9ydCBhIGNvbnN0YW50IHRoYXQgaXMN
Cj4gbm90IGEgYm9vbCwgYSBydWxlIG9mIEMrKyB0aGF0IHRoZXkgYWxzbyBhcHBseSB0byBDMjM6
IGJ1dCBhbg0KPiBhcHBsaWNhdGlvbg0KPiBidWlsdCB3aXRoIC1XZXJyb3IgY2Fubm90IGluY2x1
ZGUgcnRlX2poYXNoLmguDQo+IA0KPiBGaXhlczogNDkzNjFjM2YzY2ZhICgiaGFzaDogcmVtb3Zl
IGR1cGxpY2F0ZWQgY29kZSIpDQo+IENjOiBzdGFibGVAZHBkay5vcmcNCj4gDQo+IFNpZ25lZC1v
ZmYtYnk6IFZpbmNlbnQgSmFyZGluIDx2amFyZGluQGZyZWUuZnI+DQo+IC0tLQ0KPiBDaGFuZ2Vz
IGluIHYyOg0KPiAtIEtlZXAgdGhlIGNhc3QgYnV0IGNvbW1lbnQgKEJydWNlLCBNb3J0ZW4pLg0K
PiAtIENsYW5nIDE1IGlzIGFmZmVjdGVkIHRvbyENCj4gLSBMaW5rIHRvIHYxOiBodHRwczovL2xv
cmUua2VybmVsLm9yZy9yLzIwMjYxMjA5LXZqX2poYXNoX2NsYW5nX2MyMy12MS0NCj4gMS03ZWJl
NDM5YmVlOWFAZnJlZS5mcg0KPiAtLS0NCj4gIGxpYi9oYXNoL3J0ZV9qaGFzaC5oIHwgNyArKysr
KystDQo+ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+
IA0KPiBkaWZmIC0tZ2l0IGEvbGliL2hhc2gvcnRlX2poYXNoLmggYi9saWIvaGFzaC9ydGVfamhh
c2guaA0KPiBpbmRleCBiNzA3OTlkMjA5Li5hYjhiYWY5MTkzIDEwMDY0NA0KPiAtLS0gYS9saWIv
aGFzaC9ydGVfamhhc2guaA0KPiArKysgYi9saWIvaGFzaC9ydGVfamhhc2guaA0KPiBAQCAtMTEs
NiArMTEsNyBAQA0KPiAgICogamhhc2ggZnVuY3Rpb25zLg0KPiAgICovDQo+IA0KPiArI2luY2x1
ZGUgPHN0ZGJvb2wuaD4NCj4gICNpbmNsdWRlIDxzdGRpbnQuaD4NCj4gICNpbmNsdWRlIDxzdHJp
bmcuaD4NCj4gICNpbmNsdWRlIDxsaW1pdHMuaD4NCj4gQEAgLTk4LDcgKzk5LDExIEBAIF9fcnRl
X2poYXNoXzJoYXNoZXMoY29uc3Qgdm9pZCAqa2V5LCB1aW50MzJfdA0KPiBsZW5ndGgsIHVpbnQz
Ml90ICpwYywNCj4gIAljb25zdCB1aW50MzJfdCAqayA9ICh1aW50MzJfdCAqKSgodWludHB0cl90
KWtleSAmICh1aW50cHRyX3QpfjMpOw0KPiAgCWNvbnN0IHVpbnQzMl90IHMgPSAoKHVpbnRwdHJf
dClrZXkgJiAzKSAqIENIQVJfQklUOw0KPiAgI2VuZGlmDQo+IC0JaWYgKCFjaGVja19hbGlnbiB8
fCBzID09IDApIHsNCj4gKwkvKg0KPiArCSAqIGJvb2wgY2FzdCBpcyBzdXBlcmZsdW91cywgd29y
a2Fyb3VuZCBvZiBDbGFuZyB2ZXJzaW9ucyAxNSB0bw0KPiAxNyBpbiBDMjMgbW9kZToNCj4gKwkg
KiBvbiB4ODYsIGl0IHJlcG9ydCBhIGNvbnN0YW50IG9mICJzID09IDAiIHdpdGggLVdjb25zdGFu
dC0NCj4gbG9naWNhbC1vcGVyYW5kDQo+ICsJICovDQo+ICsJaWYgKCFjaGVja19hbGlnbiB8fCAo
Ym9vbCkocyA9PSAwKSkgew0KPiAgCQl3aGlsZSAobGVuZ3RoID4gMTIpIHsNCj4gIAkJCWEgKz0g
a1swXTsNCj4gIAkJCWIgKz0ga1sxXTsNCj4gDQo+IC0tLQ0KDQpSZXZpZXdlZC1ieTogTW9ydGVu
IEJyw7hydXAgPG1iQHNtYXJ0c2hhcmVzeXN0ZW1zLmNvbT4NCg0K
