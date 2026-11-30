Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DCF606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:04:49 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 054AB402B2;
	Mon, 30 Nov 2026 15:04:44 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 767BA402B2;
 Mon, 30 Nov 2026 15:04:42 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 1AFE620CB6;
 Mon, 30 Nov 2026 15:04:42 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Subject: RE: [PATCH dpdk] ring: split 128-bit pair copies for unoptimized GCC
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Mon, 30 Nov 2026 15:04:40 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B3C@smartserver.smartshare.dk>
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

PiBGcm9tOiBSb2JpbiBKYXJyeSBbbWFpbHRvOnJqYXJyeUByZWRoYXQuY29tXQ0KPiBTZW50OiBN
b25kYXksIDMwIE5vdmVtYmVyIDIwMjYgMTMuMzANCj4gDQo+IEdDQyAxNCBhbmQgMTYgYXQgLU8w
IHJlcG9ydCAtV3N0cmluZ29wLW92ZXJyZWFkIHdoZW4gYW4gaW5saW5lZA0KPiByaW5nIGVucXVl
dWUgcmVjZWl2ZXMgYSAyNC1ieXRlIGl0ZW0uIFdpdGhvdXQgb3B0aW1pemF0aW9uLCBHQ0MNCj4g
ZGlhZ25vc2VzIHRoZSAzMi1ieXRlIG1lbWNweSBpbiB0aGUgdW5yZWFjaGFibGUgMTI4LWJpdCBj
b3B5IHBhdGguDQo+IFRoZSB1bm9wdGltaXplZC1idWlsZCB3YXJuaW5nIGZsYWcgZG9lcyBub3Qg
YXBwbHkgdG8gYXBwbGljYXRpb25zDQo+IGNvbXBpbGluZyBEUERLIGhlYWRlcnMsIGFuZCB0aGUg
aGVhZGVyLWxvY2FsIHN1cHByZXNzaW9uIGlzIGdvbmUuDQo+IA0KPiBDb3B5IHRoZSBwYWlyIGFz
IHR3byAxNi1ieXRlIGVsZW1lbnRzIGluc3RlYWQuIFRoaXMgYXZvaWRzIHRoZQ0KPiBmYWxzZSB3
YXJuaW5nIHdpdGhvdXQgc3VwcHJlc3NpbmcgZGlhZ25vc3RpY3MgZm9yIGFwcGxpY2F0aW9ucy4N
Cj4gT3B0aW1pemVkIHg4Ni02NCBjb2RlIHN0aWxsIHVzZXMgdHdvIDE2LWJ5dGUgbG9hZHMgYW5k
IHN0b3Jlcy4NCg0KInN0aWxsIHVzZXMiDQoNCkRpZG4ndCBBVlggb3B0aW1pemVkIHVzZSANCg0K
DQoNCj4gDQo+IEZpeGVzOiA4MTJhMThjMTY3ZjQgKCJidWlsZDogZGlzYWJsZSBHQ0Mgc3RyaW5n
IG9wIHdhcm5pbmdzIHdoZW4NCj4gdW5vcHRpbWl6ZWQiKQ0KPiBDYzogc3RhYmxlQGRwZGsub3Jn
DQo+IFNpZ25lZC1vZmYtYnk6IFJvYmluIEphcnJ5IDxyamFycnlAcmVkaGF0LmNvbT4NCj4gLS0t
DQo+ICBsaWIvcmluZy9ydGVfcmluZ19lbGVtX3B2dC5oIHwgNyArKysrKy0tDQo+ICAxIGZpbGUg
Y2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdp
dCBhL2xpYi9yaW5nL3J0ZV9yaW5nX2VsZW1fcHZ0LmgNCj4gYi9saWIvcmluZy9ydGVfcmluZ19l
bGVtX3B2dC5oDQo+IGluZGV4IDQwNGJmMWQ4ZDI0ZS4uMzdlOTAwYjcwZDViIDEwMDY0NA0KPiAt
LS0gYS9saWIvcmluZy9ydGVfcmluZ19lbGVtX3B2dC5oDQo+ICsrKyBiL2xpYi9yaW5nL3J0ZV9y
aW5nX2VsZW1fcHZ0LmgNCj4gQEAgLTk4LDkgKzk4LDEyIEBAIF9fcnRlX3JpbmdfZW5xdWV1ZV9l
bGVtc18xMjgodm9pZCAqcmluZ190YWJsZSwgY29uc3QNCj4gdm9pZCAqb2JqX3RhYmxlLA0KPiAg
CWNvbnN0IHJ0ZV9pbnQxMjhfdCAqb2JqID0gKGNvbnN0IHJ0ZV9pbnQxMjhfdCAqKW9ial90YWJs
ZTsNCj4gDQo+ICAJaWYgKGxpa2VseShpZHggKyBuIDw9IHNpemUpKSB7DQo+IC0JCWZvciAoaSA9
IDA7IGkgPCAobiAmIH4weDEpOyBpICs9IDIsIGlkeCArPSAyKQ0KPiArCQlmb3IgKGkgPSAwOyBp
IDwgKG4gJiB+MHgxKTsgaSArPSAyLCBpZHggKz0gMikgew0KPiAgCQkJbWVtY3B5KCh2b2lkICop
KHJpbmcgKyBpZHgpLA0KPiAtCQkJCShjb25zdCB2b2lkICopKG9iaiArIGkpLCAzMik7DQo+ICsJ
CQkJKGNvbnN0IHZvaWQgKikob2JqICsgaSksIDE2KTsNCj4gKwkJCW1lbWNweSgodm9pZCAqKShy
aW5nICsgaWR4ICsgMSksDQo+ICsJCQkJKGNvbnN0IHZvaWQgKikob2JqICsgaSArIDEpLCAxNik7
DQo+ICsJCX0NCj4gIAkJc3dpdGNoIChuICYgMHgxKSB7DQo+ICAJCWNhc2UgMToNCj4gIAkJCW1l
bWNweSgodm9pZCAqKShyaW5nICsgaWR4KSwNCj4gLS0NCj4gMi41Ni4xDQoNCg==
