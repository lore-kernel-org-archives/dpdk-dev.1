Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4936606A31F
	for <dpdk-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=MhbzQoSi
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6A29040238;
	Wed, 30 Dec 2026 10:12:44 +0100 (CET)
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
 by mails.dpdk.org (Postfix) with ESMTPS id 59A11401D3;
 Wed, 30 Dec 2026 10:12:41 +0100 (CET)
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jzkqq3kNqz8Xrrp;
 Wed, 30 Dec 2026 17:12:39 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxct.zte.com.cn (FangMail) with ESMTPS id 4jzkqg5T46z5B7RS;
 Wed, 30 Dec 2026 17:12:31 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
 s=z202610; t=1798621951;
 bh=bIWQ1lyYajC697pbrRWo8/QrrEGz7yyZd7HI2JKf3ko=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=MhbzQoSinwZalvJaHqBHOwc7bXDqgOMR8MMHKIVMCznFKNIfxH4AxurDWgrK7UKra
 /7gHUOec52Na0EnSPGF1683a2KiTKU8u6edPbB+IeoKvnj1wWzECAucLXvvplSCivj
 cQBKbtNQXj5vGG/f0mIsq1FIJF4IBV0fgWyhZVobwc3aBSUxb/Qw3f94KoxzeHf7my
 haLUfmbiHcQ7v6yQAjv7yj0sQLHBguvXvCKPnL8aZ639nfJO23ByIQ2B0M7seB0Z1A
 qu1TGiXnpRuxE2kAa4Abo2sE+aY7Ht5jxeUP8iBkv/jGjP0UiUoFQs9mfP0cGrz+G5
 FvyUOha8+Jeeg==
Received: from szxl2zmapp06.zte.com.cn ([10.1.32.108])
 by mse-fl2.zte.com.cn with SMTP id 6BU9CKnR096760;
 Wed, 30 Dec 2026 17:12:20 +0800 (+08)
 (envelope-from wang.junlong1@zte.com.cn)
Received: from localhost.localdomain (unknown [192.168.6.15])
 by smtp (Zmail) with SMTP; Wed, 30 Dec 2026 17:12:23 +0800
X-Zmail-TransId: 3e816b34caf603d-d544f
X-Zmail-LocalSMTP: 1
X-Zmail-RealSender: wang.junlong1@zte.com.cn
From: Junlong Wang <wang.junlong1@zte.com.cn>
To: stephen@networkplumber.org
Cc: dev@dpdk.org, Junlong Wang <wang.junlong1@zte.com.cn>, stable@dpdk.org
Subject: [PATCH v2 1/2] net/zxdh: zero mailbox reply buffer
Date: Wed, 30 Dec 2026 16:57:16 +0800
Message-ID: <20261230085717.578890-2-wang.junlong1@zte.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230085717.578890-1-wang.junlong1@zte.com.cn>
References: <20261228111635.547575-1-wang.junlong1@zte.com.cn>
 <20261230085717.578890-1-wang.junlong1@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: multipart/mixed;
	boundary="=====_001_next====="
X-MAIL: mse-fl2.zte.com.cn 6BU9CKnR096760
X-TLS: YES
X-ENVELOPE-SENDER: wang.junlong1@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Wed, 30 Dec 2026 17:12:39 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B34CB07.001/4jzkqq3kNqz8Xrrp
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



--=====_001_next=====
Content-Type: multipart/related;
	boundary="=====_002_next====="


--=====_002_next=====
Content-Type: multipart/alternative;
	boundary="=====_003_next====="


--=====_003_next=====
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: base64

enhkaF9iYXJfbXNnX3N5bmNfbXNnX3Byb2MoKSBhbGxvY2F0ZXMgdGhlIHJlcGx5IGJ1ZmZlciB3
aXRoIHJ0ZV9tYWxsb2MoKQ0KYW5kIHBhc3NlcyBpdCB0byB0aGUgcmVnaXN0ZXJlZCByZWNlaXZl
IGhhbmRsZXIsIHdoaWNoIGZpbGxzIGluIHRoZSByZXBseQ0KYW5kIHNldHMgaXRzIGxlbmd0aC4g
cnRlX21hbGxvYygpIGRvZXMgbm90IGd1YXJhbnRlZSB6ZXJvZWQgbWVtb3J5OiB3aGlsZQ0KYSBu
b3JtYWwgYnVpbGQgY2xlYXJzIGZyZWVkIGVsZW1lbnRzLCBtZW1vcnkgY2FuIGJlIGRpcnR5IHdo
ZW4gaHVnZXBhZ2VzDQphcmUgbWFwcGVkIHdpdGggLS1odWdlLXVubGluaz1uZXZlciBhbmQgaXMg
ZmlsbGVkIHdpdGggMHg2YiB3aGVuDQpSVEVfTUFMTE9DX0RFQlVHIGlzIGVuYWJsZWQuIFdoZW4g
YSBoYW5kbGVyIHNldHMgYSByZXBseSBsZW5ndGggdGhhdA0KY292ZXJzIGJ5dGVzIGl0IGRpZCBu
b3Qgd3JpdGUsIHRob3NlIGJ5dGVzIGFyZSByZXR1cm5lZCB0byB0aGUgcGVlciBhcw0KcGFydCBv
ZiB0aGUgcmVwbHkuDQoNCkFsbG9jYXRlIHRoZSByZXBseSBidWZmZXIgemVyb2VkIHNvIGFueSBw
YXJ0IG9mIHRoZSByZXBseSB0aGUgaGFuZGxlciBkb2VzDQpub3Qgd3JpdGUgaXMgemVybyBiZWZv
cmUgaXQgaXMgcmV0dXJuZWQgdG8gdGhlIHBlZXIuDQoNCkZpeGVzOiAzNjMwYWM4YmQ4MWYgKCJu
ZXQvenhkaDogY29uZmlndXJlIGludGVycnVwdCIpDQpDYzogc3RhYmxlQGRwZGsub3JnDQoNClNp
Z25lZC1vZmYtYnk6IEp1bmxvbmcgV2FuZyA8d2FuZy5qdW5sb25nMUB6dGUuY29tLmNuPg0KLS0t
DQogZHJpdmVycy9uZXQvenhkaC96eGRoX21zZy5jIHwgNiArKysrKy0NCiAxIGZpbGUgY2hhbmdl
ZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYgLS1naXQgYS9kcml2ZXJz
L25ldC96eGRoL3p4ZGhfbXNnLmMgYi9kcml2ZXJzL25ldC96eGRoL3p4ZGhfbXNnLmMNCmluZGV4
IDRkNzlkNTBhYjYuLjg1Y2I4NGM1NmEgMTAwNjQ0DQotLS0gYS9kcml2ZXJzL25ldC96eGRoL3p4
ZGhfbXNnLmMNCisrKyBiL2RyaXZlcnMvbmV0L3p4ZGgvenhkaF9tc2cuYw0KQEAgLTkyNiw3ICs5
MjYsMTEgQEAgenhkaF9iYXJfbXNnX3N5bmNfbXNnX3Byb2ModWludDY0X3QgcmVwbHlfYWRkciwN
CiAJdWludDE2X3QgcmVwc19sZW4gPSAwOw0KIAl1aW50OF90ICpyZXBzX2J1ZmZlciA9IE5VTEw7
DQogDQotCXJlcHNfYnVmZmVyID0gcnRlX21hbGxvYyhOVUxMLCBaWERIX0JBUl9NU0dfUEFZTE9B
RF9NQVhfTEVOLCAwKTsNCisJLyoNCisJICogUmVwbHkgaGFuZGxlcnMgbWF5IGxlYXZlIHRyYWls
aW5nIGJ5dGVzIHVud3JpdHRlbjsgbWFrZSBzdXJlIHRob3NlDQorCSAqIGJ5dGVzIGFyZSB6ZXJv
IHJhdGhlciB0aGFuIHdoYXRldmVyIHRoZSBhbGxvY2F0aW9uIHJldHVybmVkLg0KKwkgKi8NCisJ
cmVwc19idWZmZXIgPSBydGVfem1hbGxvYyhOVUxMLCBaWERIX0JBUl9NU0dfUEFZTE9BRF9NQVhf
TEVOLCAwKTsNCiAJaWYgKHJlcHNfYnVmZmVyID09IE5VTEwpDQogCQlyZXR1cm47DQogDQotLSAN
CjIuMjcuMA==


--=====_003_next=====
Content-Type: text/html ;
	charset="UTF-8"
Content-Transfer-Encoding: base64

enhkaF9iYXJfbXNnX3N5bmNfbXNnX3Byb2MoKSZuYnNwO2FsbG9jYXRlcyZuYnNwO3RoZSZuYnNw
O3JlcGx5Jm5ic3A7YnVmZmVyJm5ic3A7d2l0aCZuYnNwO3J0ZV9tYWxsb2MoKTxiciAvPmFuZCZu
YnNwO3Bhc3NlcyZuYnNwO2l0Jm5ic3A7dG8mbmJzcDt0aGUmbmJzcDtyZWdpc3RlcmVkJm5ic3A7
cmVjZWl2ZSZuYnNwO2hhbmRsZXIsJm5ic3A7d2hpY2gmbmJzcDtmaWxscyZuYnNwO2luJm5ic3A7
dGhlJm5ic3A7cmVwbHk8YnIgLz5hbmQmbmJzcDtzZXRzJm5ic3A7aXRzJm5ic3A7bGVuZ3RoLiZu
YnNwO3J0ZV9tYWxsb2MoKSZuYnNwO2RvZXMmbmJzcDtub3QmbmJzcDtndWFyYW50ZWUmbmJzcDt6
ZXJvZWQmbmJzcDttZW1vcnk6Jm5ic3A7d2hpbGU8YnIgLz5hJm5ic3A7bm9ybWFsJm5ic3A7YnVp
bGQmbmJzcDtjbGVhcnMmbmJzcDtmcmVlZCZuYnNwO2VsZW1lbnRzLCZuYnNwO21lbW9yeSZuYnNw
O2NhbiZuYnNwO2JlJm5ic3A7ZGlydHkmbmJzcDt3aGVuJm5ic3A7aHVnZXBhZ2VzPGJyIC8+YXJl
Jm5ic3A7bWFwcGVkJm5ic3A7d2l0aCZuYnNwOy0taHVnZS11bmxpbms9bmV2ZXImbmJzcDthbmQm
bmJzcDtpcyZuYnNwO2ZpbGxlZCZuYnNwO3dpdGgmbmJzcDsweDZiJm5ic3A7d2hlbjxiciAvPlJU
RV9NQUxMT0NfREVCVUcmbmJzcDtpcyZuYnNwO2VuYWJsZWQuJm5ic3A7V2hlbiZuYnNwO2EmbmJz
cDtoYW5kbGVyJm5ic3A7c2V0cyZuYnNwO2EmbmJzcDtyZXBseSZuYnNwO2xlbmd0aCZuYnNwO3Ro
YXQ8YnIgLz5jb3ZlcnMmbmJzcDtieXRlcyZuYnNwO2l0Jm5ic3A7ZGlkJm5ic3A7bm90Jm5ic3A7
d3JpdGUsJm5ic3A7dGhvc2UmbmJzcDtieXRlcyZuYnNwO2FyZSZuYnNwO3JldHVybmVkJm5ic3A7
dG8mbmJzcDt0aGUmbmJzcDtwZWVyJm5ic3A7YXM8YnIgLz5wYXJ0Jm5ic3A7b2YmbmJzcDt0aGUm
bmJzcDtyZXBseS48YnIgLz4NPGJyIC8+QWxsb2NhdGUmbmJzcDt0aGUmbmJzcDtyZXBseSZuYnNw
O2J1ZmZlciZuYnNwO3plcm9lZCZuYnNwO3NvJm5ic3A7YW55Jm5ic3A7cGFydCZuYnNwO29mJm5i
c3A7dGhlJm5ic3A7cmVwbHkmbmJzcDt0aGUmbmJzcDtoYW5kbGVyJm5ic3A7ZG9lczxiciAvPm5v
dCZuYnNwO3dyaXRlJm5ic3A7aXMmbmJzcDt6ZXJvJm5ic3A7YmVmb3JlJm5ic3A7aXQmbmJzcDtp
cyZuYnNwO3JldHVybmVkJm5ic3A7dG8mbmJzcDt0aGUmbmJzcDtwZWVyLjxiciAvPg08YnIgLz5G
aXhlczombmJzcDszNjMwYWM4YmQ4MWYmbmJzcDsoJnF1b3Q7bmV0L3p4ZGg6Jm5ic3A7Y29uZmln
dXJlJm5ic3A7aW50ZXJydXB0JnF1b3Q7KTxiciAvPkNjOiZuYnNwO3N0YWJsZUBkcGRrLm9yZzxi
ciAvPg08YnIgLz5TaWduZWQtb2ZmLWJ5OiZuYnNwO0p1bmxvbmcmbmJzcDtXYW5nJm5ic3A7Jmx0
O3dhbmcuanVubG9uZzFAenRlLmNvbS5jbiZndDsNPGJyIC8+LS0tPGJyIC8+Jm5ic3A7ZHJpdmVy
cy9uZXQvenhkaC96eGRoX21zZy5jJm5ic3A7fCZuYnNwOzYmbmJzcDsrKysrKy08YnIgLz4mbmJz
cDsxJm5ic3A7ZmlsZSZuYnNwO2NoYW5nZWQsJm5ic3A7NSZuYnNwO2luc2VydGlvbnMoKyksJm5i
c3A7MSZuYnNwO2RlbGV0aW9uKC0pPGJyIC8+DTxiciAvPmRpZmYmbmJzcDstLWdpdCZuYnNwO2Ev
ZHJpdmVycy9uZXQvenhkaC96eGRoX21zZy5jJm5ic3A7Yi9kcml2ZXJzL25ldC96eGRoL3p4ZGhf
bXNnLmM8YnIgLz5pbmRleCZuYnNwOzRkNzlkNTBhYjYuLjg1Y2I4NGM1NmEmbmJzcDsxMDA2NDQ8
YnIgLz4tLS0mbmJzcDthL2RyaXZlcnMvbmV0L3p4ZGgvenhkaF9tc2cuYzxiciAvPisrKyZuYnNw
O2IvZHJpdmVycy9uZXQvenhkaC96eGRoX21zZy5jPGJyIC8+QEAmbmJzcDstOTI2LDcmbmJzcDsr
OTI2LDExJm5ic3A7QEAmbmJzcDt6eGRoX2Jhcl9tc2dfc3luY19tc2dfcHJvYyh1aW50NjRfdCZu
YnNwO3JlcGx5X2FkZHIsPGJyIC8+Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7dWludDE2
X3QmbmJzcDtyZXBzX2xlbiZuYnNwOz0mbmJzcDswOzxiciAvPiZuYnNwOyZuYnNwOyZuYnNwOyZu
YnNwOyZuYnNwO3VpbnQ4X3QmbmJzcDsqcmVwc19idWZmZXImbmJzcDs9Jm5ic3A7TlVMTDs8YnIg
Lz4mbmJzcDsNPGJyIC8+LSZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwO3JlcHNfYnVmZmVyJm5ic3A7
PSZuYnNwO3J0ZV9tYWxsb2MoTlVMTCwmbmJzcDtaWERIX0JBUl9NU0dfUEFZTE9BRF9NQVhfTEVO
LCZuYnNwOzApOzxiciAvPismbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsvKjxiciAvPismbmJzcDsm
bmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsqJm5ic3A7UmVwbHkmbmJzcDtoYW5kbGVycyZuYnNwO21h
eSZuYnNwO2xlYXZlJm5ic3A7dHJhaWxpbmcmbmJzcDtieXRlcyZuYnNwO3Vud3JpdHRlbjsmbmJz
cDttYWtlJm5ic3A7c3VyZSZuYnNwO3Rob3NlPGJyIC8+KyZuYnNwOyZuYnNwOyZuYnNwOyZuYnNw
OyZuYnNwOyombmJzcDtieXRlcyZuYnNwO2FyZSZuYnNwO3plcm8mbmJzcDtyYXRoZXImbmJzcDt0
aGFuJm5ic3A7d2hhdGV2ZXImbmJzcDt0aGUmbmJzcDthbGxvY2F0aW9uJm5ic3A7cmV0dXJuZWQu
PGJyIC8+KyZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwOyovPGJyIC8+KyZuYnNwOyZuYnNw
OyZuYnNwOyZuYnNwO3JlcHNfYnVmZmVyJm5ic3A7PSZuYnNwO3J0ZV96bWFsbG9jKE5VTEwsJm5i
c3A7WlhESF9CQVJfTVNHX1BBWUxPQURfTUFYX0xFTiwmbmJzcDswKTs8YnIgLz4mbmJzcDsmbmJz
cDsmbmJzcDsmbmJzcDsmbmJzcDtpZiZuYnNwOyhyZXBzX2J1ZmZlciZuYnNwOz09Jm5ic3A7TlVM
TCk8YnIgLz4mbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsmbmJzcDsm
bmJzcDtyZXR1cm47PGJyIC8+Jm5ic3A7DTxiciAvPi0tJm5ic3A7DTxiciAvPjIuMjcuMDxiciAv
Pg==


--=====_003_next=====--

--=====_002_next=====--

--=====_001_next=====--

