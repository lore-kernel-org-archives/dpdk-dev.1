Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DC3606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 20:31:49 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5841F402D5;
	Wed,  2 Dec 2026 21:31:47 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id A4EE6402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 21:31:46 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 478B920BE1;
 Wed,  2 Dec 2026 21:31:46 +0100 (CET)
Content-class: urn:content-classes:message
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Subject: RE: [RFC] virtio: VirtualBox GSO workaround
X-MimeOLE: Produced By Microsoft Exchange V6.5
Date: Wed, 2 Dec 2026 21:31:45 +0100
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65B62@smartserver.smartshare.dk>
In-Reply-To: <20261202122213.645b3d3b@phoenix.local>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [RFC] virtio: VirtualBox GSO workaround
Thread-Index: Ad2CmtYHfMGKyk+MT7mXX7pbVV5GHwAAFU4A
References: <98CBD80474FA8B44BF855DF32C47DC35F65B61@smartserver.smartshare.dk>
 <20261202122213.645b3d3b@phoenix.local>
From: =?utf-8?B?TW9ydGVuIEJyw7hydXA=?= <mb@smartsharesystems.com>
To: "Stephen Hemminger" <stephen@networkplumber.org>
Cc: "Maxime Coquelin" <maxime.coquelin@redhat.com>,
 "Chenbo Xia" <chenbox@nvidia.com>, <dev@dpdk.org>,
 "Robin Jarry" <rjarry@redhat.com>,
 "David Marchand" <david.marchand@redhat.com>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBGcm9tOiBTdGVwaGVuIEhlbW1pbmdlciBbbWFpbHRvOnN0ZXBoZW5AbmV0d29ya3BsdW1iZXIu
b3JnXQ0KPiBTZW50OiBXZWRuZXNkYXksIDIgRGVjZW1iZXIgMjAyNiAyMS4yMg0KPiANCj4gT24g
V2VkLCAyIERlYyAyMDI2IDIxOjEwOjQyICswMTAwDQo+IE1vcnRlbiBCcsO4cnVwIDxtYkBzbWFy
dHNoYXJlc3lzdGVtcy5jb20+IHdyb3RlOg0KPiANCj4gPiBWaXJ0SU8gUE1EIG1haW50YWluZXJz
LA0KPiA+DQo+ID4gVmlydHVhbEJveCBoYXMgYSB3ZWxsIGtub3duIGlzc3VlOg0KPiA+IFdoZW4g
YSBwYWNrZXQgaXMgcmVjZWl2ZWQgaW4gYSBWaXJ0dWFsQm94IGhvc3QgYnkgYSBwaHlzaWNhbA0K
PiBpbnRlcmZhY2UgdXNpbmcgR1NPLCBWaXJ0dWFsQm94IGJyaWRnZXMgdGhhdCBwYWNrZXQgYXMt
aXMgKGkuZS4gd2l0aA0KPiBWSVJUSU9fTkVUX0hEUl9GX05FRURTX0NTVU0gYW5kIGludmFsaWQg
VENQIGNoZWNrc3VtIGZpZWxkIHZhbHVlKSBpbnRvDQo+IHRoZSBndWVzdCwgZXZlbiB3aGVuIHRo
ZSBndWVzdCdzIHZpcnRpbyBwb3J0IGlzIGNvbmZpZ3VyZWQgd2l0aG91dCBhbnkNCj4gUlggb2Zm
bG9hZC4NCj4gPiBXaGVuIHRoZSBhcHBsaWNhdGlvbiBoYXMgY29uZmlndXJlZCB0aGUgcG9ydCB3
aXRob3V0IFJYIG9mZmxvYWQsIHRoZQ0KPiBhcHBsaWNhdGlvbiBkb2Vzbid0IGNvbnNpZGVyIFJU
RV9NQlVGX0ZfUlhfTDRfQ0tTVU1fTk9ORSAoYmVjYXVzZSBpdA0KPiBleHBlY3RzIHRoZSBoYXJk
d2FyZS9kcml2ZXIgaGFzIG5vdCBjaGVja2VkIHRoZSBUQ1AgY2hlY2tzdW0pLCBhbmQgd2hlbg0K
PiBpdCBjaGVja3MgdGhlIFRDUCBjaGVja3N1bSwgaXQgZGlzY2FyZHMgdGhlIHBhY2tldCBhcyBi
ZWluZyBpbnZhbGlkLg0KPiAoT3IgaWYgdGhlIGFwcGxpY2F0aW9uIGZvcndhcmRzIHRoZSBwYWNr
ZXQgd2l0aCBhbiBpbmNyZW1lbnRhbCBUQ1ANCj4gY2hlY2tzdW0gdXBkYXRlLCB0aGUgcGFja2V0
IHdpbGwgcmVtYWluIGludmFsaWQsIGFuZCB3aWxsIGJlIGRpc2NhcmRlZA0KPiBieSBhbiBvbi1w
YXRoIHJvdXRlciB3aXRoIFRDUCBjaGVja3N1bSB2YWxpZGF0aW9uIG9yIHdoZW4gcmVhY2hpbmcg
aXRzDQo+IHVsdGltYXRlIGRlc3RpbmF0aW9uLikNCj4gPiBUaGUgdmlydGlvIGRyaXZlciBkb2Vz
bid0IGRvIGFueSBSWCBvZmZsb2FkIGlmIFJYIG9mZmxvYWQgaXMNCj4gZGlzYWJsZWQuDQo+ID4N
Cj4gPiBBcyBhIHdvcmthcm91bmQsIEkgcHJvcG9zZSB0aGF0IHRoZSB2aXJ0aW8gZHJpdmVyIGNh
bGN1bGF0ZXMgdGhlIFRDUA0KPiBjaGVja3N1bSBhbmQgc2V0cyB0aGUgVENQIGNoZWNrc3VtIGZp
ZWxkIGZvciBHU08gcGFja2V0cyB3aGVuIFJYDQo+IG9mZmxvYWQgaXMgZGlzYWJsZWQuIFRoZSBo
b3N0IHNob3VsZCBoYXZlIGRvbmUgdGhhdCwgYnV0IFZpcnR1YWxCb3gNCj4gZG9lc24ndC4NCj4g
PiBXaGF0IGRvIHlvdSB0aGluayBhYm91dCBzdWNoIGEgd29ya2Fyb3VuZD8NCj4gPg0KPiA+IE5v
dGU6IFRoZSB3b3JrYXJvdW5kIGhhcyBvbmx5IGJlZW4gYXBwbGllZCB0bw0KPiB2aXJ0aW9fcmVj
dl9tZXJnZWFibGVfcGt0cygpLCB3aGljaCBpcyB1c2VkIGZvciBWaXJ0dWFsQm94IHZpcnRpby4N
Cj4gPg0KPiA+IERpZmYgZm9yIERQREsgMjUuMTEuMiBiZWxvdy4gV29yayBpbiBwcm9ncmVzcywg
Y29kZSBub3QgeWV0IHRlc3RlZC4NCj4gDQo+IA0KPiBTZWVtcyB0byBtZSB0aGF0IHZpcnRpbyBh
bHJlYWR5IHN1cHBvcnRzIG5lZ290aWF0aW9uIHdpdGggaG9zdCBhYm91dA0KPiBvZmZsb2Fkcy4N
Cj4gTWF5YmUgYWRkIGEgY2hlY2sgaW4gdGhlIG5lZ290aWF0aW9uIGFuZCBtYXNrIG9mZiB0aG9z
ZSBiaXRzIGlmDQo+IHZpcnR1YWxib3ggaXMgZGV0ZWN0ZWQuDQo+IEl0IGlzIGEgY2FzZSBvZiBo
b3N0IGx5aW5nIGFib3V0IHN1cHBvcnQgdGhlbi4NCg0KVGhpcyB3b3JrYXJvdW5kIGlzIGZvciBn
dWVzdCBhcHBsaWNhdGlvbnMgTk9UIHJlcXVlc3RpbmcgYW55IFJYIG9mZmxvYWRzIGZyb20gdGhl
IHZpcnRpbyBwb3J0cy4NCg0KVGhlIFZpcnR1YWxCb3ggaG9zdCBwYXNzZXMgImluY29tcGxldGUi
IHBhY2tldHMgdG8gdGhlIGd1ZXN0LCBleHBlY3RpbmcgdGhlIGd1ZXN0J3MgdmlydGlvIGRyaXZl
ciB0byBkbyB0aGUgUlggb2ZmbG9hZHMsIHdoaWNoIHRoZSB2aXJ0aW8gZHJpdmVyIGRvZXNuJ3Qg
d2hlbiBSWCBvZmZsb2FkIGlzIGRpc2FibGVkLg0KDQo=
