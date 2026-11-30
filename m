Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D2C606A329
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:33:15 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9DF8D4027B;
	Mon, 30 Nov 2026 15:33:14 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id CD6764026E;
 Mon, 30 Nov 2026 15:33:13 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 3C11320CB6;
 Mon, 30 Nov 2026 15:33:13 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Subject: RE: [PATCH dpdk] ring: split 128-bit pair copies for unoptimized GCC
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Mon, 30 Nov 2026 15:33:12 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B3E@smartserver.smartshare.dk>
In-Reply-To: <20261130122929.246502-2-rjarry@redhat.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH dpdk] ring: split 128-bit pair copies for unoptimized GCC
Thread-Index: Ad2AxoCPuzsJdMRTTnWAsw7mm3Qi2wADK3Rw
References: <20261130122929.246502-2-rjarry@redhat.com>
From: =?utf-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: "Robin Jarry" <rjarry@redhat.com>, <dev@dpdk.org>,
 "Konstantin Ananyev" <konstantin.ananyev@huawei.com>,
 "Wathsala Vithanage" <wathsala.vithanage@arm.com>,
 "Stephen Hemminger" <stephen@networkplumber.org>,
 "Bruce Richardson" <bruce.richardson@intel.com>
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

PiBGcm9tOiBSb2JpbiBKYXJyeSBbbWFpbHRvOnJqYXJyeUByZWRoYXQuY29tXQ0KPiBTZW50OiBN
b25kYXksIDMwIE5vdmVtYmVyIDIwMjYgMTMuMzANCj4gDQo+IEdDQyAxNCBhbmQgMTYgYXQgLU8w
IHJlcG9ydCAtV3N0cmluZ29wLW92ZXJyZWFkIHdoZW4gYW4gaW5saW5lZA0KPiByaW5nIGVucXVl
dWUgcmVjZWl2ZXMgYSAyNC1ieXRlIGl0ZW0uIFdpdGhvdXQgb3B0aW1pemF0aW9uLCBHQ0MNCj4g
ZGlhZ25vc2VzIHRoZSAzMi1ieXRlIG1lbWNweSBpbiB0aGUgdW5yZWFjaGFibGUgMTI4LWJpdCBj
b3B5IHBhdGguDQo+IFRoZSB1bm9wdGltaXplZC1idWlsZCB3YXJuaW5nIGZsYWcgZG9lcyBub3Qg
YXBwbHkgdG8gYXBwbGljYXRpb25zDQo+IGNvbXBpbGluZyBEUERLIGhlYWRlcnMsIGFuZCB0aGUg
aGVhZGVyLWxvY2FsIHN1cHByZXNzaW9uIGlzIGdvbmUuDQoNCkkgc3VwcG9zZSB0aGlzIGlzIHdo
YXQgeW91IGFyZSByZWZlcnJpbmcgdG86DQpodHRwczovL3BhdGNod29yay5kcGRrLm9yZy9wcm9q
ZWN0L2RwZGsvcGF0Y2gvMjAyNjEwMjAxNDU1NDEuMzg4MzcxLTEtc3RlcGhlbkBuZXR3b3JrcGx1
bWJlci5vcmcvDQoNCk1heWJlIHRoYXQgbmVlZHMgdG8gYmUgbW92ZWQgZnJvbSBhIG1lc29uIGZp
bGUgaW50byBhIGNvbW1vbiBoZWFkZXIgZmlsZSBpbnN0ZWFkLCBzbyBpdCBhbHNvIGFwcGxpZXMg
dG8gYXBwbGljYXRpb25zIGNvbXBpbGluZyBEUERLIGhlYWRlciBmaWxlcy4NCkBCcnVjZSwgd291
bGQgL2xpYi9lYWwvaW5jbHVkZS9ydGVfY29tcGF0Lmggb3IgcnRlX2NvbW1vbi5oIGJlIGEgZ29v
ZCBwbGFjZSBmb3IgdGhpcz8gT3Igc29tZXBsYWNlIGVsc2U/DQoNCkJlZm9yZSB3ZSBtb3ZlIGl0
LCB3ZSBzaG91bGQgYXNrIG91cnNlbHZlcyBpZiBpdCBpcyBhY2NlcHRhYmxlIHRvIGFwcGx5IHN1
Y2ggYSBwb2xpY3kgYXQgYXBwbGljYXRpb24gbGV2ZWw7IGl0IHdvdWxkIGFmZmVjdCB0aGUgYXBw
bGljYXRpb24gYXMgYSB3aG9sZSwgbm90IGp1c3QgdGhlIERQREsgcGFydHMgb2YgdGhlIGFwcGxp
Y2F0aW9uLg0KTWF5YmUgd2Ugc2hvdWxkIHJlLWludHJvZHVjZSB0aGUgaGVhZGVyLWxvY2FsIHN1
cHByZXNzaW9ucz8gKFdpdGggY29tbWVudHMgZGVzY3JpYmluZyB0aGF0IGl0IGlzIGZvciBjb21w
aWxpbmcgYXBwbGljYXRpb25zLCBub3QgZm9yIGNvbXBpbGluZyBEUERLLikNCg0KPiANCj4gQ29w
eSB0aGUgcGFpciBhcyB0d28gMTYtYnl0ZSBlbGVtZW50cyBpbnN0ZWFkLiBUaGlzIGF2b2lkcyB0
aGUNCj4gZmFsc2Ugd2FybmluZyB3aXRob3V0IHN1cHByZXNzaW5nIGRpYWdub3N0aWNzIGZvciBh
cHBsaWNhdGlvbnMuDQo+IE9wdGltaXplZCB4ODYtNjQgY29kZSBzdGlsbCB1c2VzIHR3byAxNi1i
eXRlIGxvYWRzIGFuZCBzdG9yZXMuDQoNCiJzdGlsbCB1c2VzIg0KDQpBVlggb3B0aW1pemVkIHVz
ZXMgb25lIDMyLWJ5dGUgbG9hZCBhbmQgc3RvcmU6DQpodHRwczovL2dvZGJvbHQub3JnL3ovM1Q3
NmpzYzlFDQoNClBsZWFzZSBmaW5kIGFub3RoZXIgd29ya2Fyb3VuZC4NCg0KPiANCj4gRml4ZXM6
IDgxMmExOGMxNjdmNCAoImJ1aWxkOiBkaXNhYmxlIEdDQyBzdHJpbmcgb3Agd2FybmluZ3Mgd2hl
bg0KPiB1bm9wdGltaXplZCIpDQo+IENjOiBzdGFibGVAZHBkay5vcmcNCj4gU2lnbmVkLW9mZi1i
eTogUm9iaW4gSmFycnkgPHJqYXJyeUByZWRoYXQuY29tPg0KPiAtLS0NCj4gIGxpYi9yaW5nL3J0
ZV9yaW5nX2VsZW1fcHZ0LmggfCA3ICsrKysrLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvbGliL3JpbmcvcnRl
X3JpbmdfZWxlbV9wdnQuaA0KPiBiL2xpYi9yaW5nL3J0ZV9yaW5nX2VsZW1fcHZ0LmgNCj4gaW5k
ZXggNDA0YmYxZDhkMjRlLi4zN2U5MDBiNzBkNWIgMTAwNjQ0DQo+IC0tLSBhL2xpYi9yaW5nL3J0
ZV9yaW5nX2VsZW1fcHZ0LmgNCj4gKysrIGIvbGliL3JpbmcvcnRlX3JpbmdfZWxlbV9wdnQuaA0K
PiBAQCAtOTgsOSArOTgsMTIgQEAgX19ydGVfcmluZ19lbnF1ZXVlX2VsZW1zXzEyOCh2b2lkICpy
aW5nX3RhYmxlLCBjb25zdA0KPiB2b2lkICpvYmpfdGFibGUsDQo+ICAJY29uc3QgcnRlX2ludDEy
OF90ICpvYmogPSAoY29uc3QgcnRlX2ludDEyOF90ICopb2JqX3RhYmxlOw0KPiANCj4gIAlpZiAo
bGlrZWx5KGlkeCArIG4gPD0gc2l6ZSkpIHsNCj4gLQkJZm9yIChpID0gMDsgaSA8IChuICYgfjB4
MSk7IGkgKz0gMiwgaWR4ICs9IDIpDQo+ICsJCWZvciAoaSA9IDA7IGkgPCAobiAmIH4weDEpOyBp
ICs9IDIsIGlkeCArPSAyKSB7DQo+ICAJCQltZW1jcHkoKHZvaWQgKikocmluZyArIGlkeCksDQo+
IC0JCQkJKGNvbnN0IHZvaWQgKikob2JqICsgaSksIDMyKTsNCj4gKwkJCQkoY29uc3Qgdm9pZCAq
KShvYmogKyBpKSwgMTYpOw0KPiArCQkJbWVtY3B5KCh2b2lkICopKHJpbmcgKyBpZHggKyAxKSwN
Cj4gKwkJCQkoY29uc3Qgdm9pZCAqKShvYmogKyBpICsgMSksIDE2KTsNCj4gKwkJfQ0KPiAgCQlz
d2l0Y2ggKG4gJiAweDEpIHsNCj4gIAkJY2FzZSAxOg0KPiAgCQkJbWVtY3B5KCh2b2lkICopKHJp
bmcgKyBpZHgpLA0KPiAtLQ0KPiAyLjU2LjENCg0K
