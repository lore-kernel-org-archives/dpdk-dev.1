Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25582606A31F
	for <dpdk-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=To+1ozlj
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 26F7A40100;
	Wed, 30 Dec 2026 10:12:39 +0100 (CET)
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
 by mails.dpdk.org (Postfix) with ESMTPS id 065C0400FB
 for <dev@dpdk.org>; Wed, 30 Dec 2026 10:12:36 +0100 (CET)
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jzkqg5P07z8Xrrp
 for <dev@dpdk.org>; Wed, 30 Dec 2026 17:12:31 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxct.zte.com.cn (FangMail) with ESMTPS id 4jzkqY2Gv8z5B7RS;
 Wed, 30 Dec 2026 17:12:25 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
 s=z202610; t=1798621945;
 bh=0YGgY5KeYlCSPv+68sX3kmS73Zz6pu7O2xzUCWfpXdw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=To+1ozljJTA4YnQfnO8NFsmQvZKY5KonWcGNCxZIKimwSkgQiXQYQe+0Uga5RBeMm
 6xsiSxPzEvwBvLdMwDZ2l+GIrjr/0X4LfDKkgTRMcIafH3hJtK5OHDcLGgDn/FbaiF
 8dn9t1EeYwas94JP1/PWNwTAKDMeemhPTcbT4jgvjBuO5mm20d0P61RTDnx9KJjVlQ
 CslAVmsZboCGwAHyWvLUcbnLw93Iq56qwHo4ubDgIM+vkBq73ECM6TBrsOE32i/3IG
 7A20HWUEQD0uaHeO9/PN2QHgGUOYbGSiR/TIjlMa3XM0GeuY73QIR75DxwSi0VhLFs
 9ySHWuXmzX9Pg==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
 by mse-fl1.zte.com.cn with SMTP id 6BU9CIUr016757;
 Wed, 30 Dec 2026 17:12:18 +0800 (+08)
 (envelope-from wang.junlong1@zte.com.cn)
Received: from localhost.localdomain (unknown [192.168.6.15])
 by smtp (Zmail) with SMTP; Wed, 30 Dec 2026 17:12:21 +0800
X-Zmail-TransId: 3e816b34caf103d-d5421
X-Zmail-LocalSMTP: 1
X-Zmail-RealSender: wang.junlong1@zte.com.cn
From: Junlong Wang <wang.junlong1@zte.com.cn>
To: stephen@networkplumber.org
Cc: dev@dpdk.org, Junlong Wang <wang.junlong1@zte.com.cn>
Subject: [PATCH v2 0/2] net/zxdh: zero reply buffer and fix NP stats
Date: Wed, 30 Dec 2026 16:57:15 +0800
Message-ID: <20261230085717.578890-1-wang.junlong1@zte.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111635.547575-1-wang.junlong1@zte.com.cn>
References: <20261228111635.547575-1-wang.junlong1@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: multipart/mixed;
	boundary="=====_001_next====="
X-MAIL: mse-fl1.zte.com.cn 6BU9CIUr016757
X-TLS: YES
X-ENVELOPE-SENDER: wang.junlong1@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Wed, 30 Dec 2026 17:12:31 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B34CAFF.000/4jzkqg5P07z8Xrrp
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

VGhlIHYxIHBhdGNoIG9ubHkgY2hhbmdlZCB0aGUgbWFpbGJveCByZXBseSBhbGxvY2F0aW9uLiBS
ZXZpZXcgbm90ZWQgdGhhdA0KcnRlX21hbGxvYygpIG5vcm1hbGx5IHJldHVybnMgY2xlYXJlZCBt
ZW1vcnksIHNvIHRoZSB2MSBjb21taXQgbWVzc2FnZQ0Kb3ZlcnN0YXRlZCB0aGF0IGNhc2UsIGFu
ZCB0aGF0IHp4ZGhfdmZfbnBfc3RhdHNfdXBkYXRlKCkgbmV2ZXIgY29waWVzIHRoZQ0KdW5pY2Fz
dCwgbXVsdGljYXN0IGFuZCBicm9hZGNhc3QgY291bnRlcnMgaW50byB0aGUgcmVwbHkgd2hpbGUg
c2V0dGluZyB0aGUNCnJlcGx5IGxlbmd0aCB0byB0aGUgZnVsbCBzdHJ1Y3R1cmUuDQoNCnYyOg0K
ICAtIFJld29yZCB0aGUgY29tbWl0IG1lc3NhZ2UgdG8gc3RhdGUgdGhlIGNvbmRpdGlvbnMgd2hl
cmUgcnRlX21hbGxvYygpDQogICAgY2FuIHJldHVybiBub24temVybyBtZW1vcnksIHdpdGhvdXQg
aW1wbHlpbmcgdGhhdCB6ZXJvaW5nIHRoZSBidWZmZXINCiAgICBmaXhlcyB1bndyaXR0ZW4gcmVw
bHkgZmllbGRzLiBUaGUgY29kZSBjb21tZW50IGlzIHVwZGF0ZWQgdG8gbWF0Y2guDQogIC0gQWRk
IGEgcGF0Y2ggY29weWluZyB0aGUgdW5pY2FzdCwgbXVsdGljYXN0IGFuZCBicm9hZGNhc3QgY291
bnRlcnMgaW50bw0KICAgIHRoZSBOUCBzdGF0aXN0aWNzIHJlcGx5LCBhbmQgY2xlYXJpbmcgc3Rh
dHNfZGF0YSBiZWZvcmUgdGhlIFRYIGVncmVzcw0KICAgIHJlYWRzLg0KDQpUaGUgenhkaF9iYXJf
aXJxX3JlY3YoKSBsZWFrIG1lbnRpb25lZCBpbiB0aGUgcmV2aWV3IHdhcyBhbHJlYWR5IGZpeGVk
IGluDQpuZXh0LW5ldCBieSBjb21taXQgYWNhMjI2Njc0NyAoIm5ldC96eGRoOiBmcmVlIHJlY2Vp
dmUgYnVmZmVyIG9uIHRoZSBhc3luYw0Kbm8tYWNrIGV4aXQiKS4NCg0KSnVubG9uZyBXYW5nICgy
KToNCiAgbmV0L3p4ZGg6IHplcm8gbWFpbGJveCByZXBseSBidWZmZXINCiAgbmV0L3p4ZGg6IGZp
eCBWRiBOUCBzdGF0aXN0aWNzIHJlcGx5DQoNCiBkcml2ZXJzL25ldC96eGRoL3p4ZGhfbXNnLmMg
fCAyMSArKysrKysrKysrKysrKysrKysrKy0NCiAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9u
cygrKSwgMSBkZWxldGlvbigtKQ0KDQotLSANCjIuMjcuMA==


--=====_003_next=====
Content-Type: text/html ;
	charset="UTF-8"
Content-Transfer-Encoding: base64

VGhlJm5ic3A7djEmbmJzcDtwYXRjaCZuYnNwO29ubHkmbmJzcDtjaGFuZ2VkJm5ic3A7dGhlJm5i
c3A7bWFpbGJveCZuYnNwO3JlcGx5Jm5ic3A7YWxsb2NhdGlvbi4mbmJzcDtSZXZpZXcmbmJzcDtu
b3RlZCZuYnNwO3RoYXQ8YnIgLz5ydGVfbWFsbG9jKCkmbmJzcDtub3JtYWxseSZuYnNwO3JldHVy
bnMmbmJzcDtjbGVhcmVkJm5ic3A7bWVtb3J5LCZuYnNwO3NvJm5ic3A7dGhlJm5ic3A7djEmbmJz
cDtjb21taXQmbmJzcDttZXNzYWdlPGJyIC8+b3ZlcnN0YXRlZCZuYnNwO3RoYXQmbmJzcDtjYXNl
LCZuYnNwO2FuZCZuYnNwO3RoYXQmbmJzcDt6eGRoX3ZmX25wX3N0YXRzX3VwZGF0ZSgpJm5ic3A7
bmV2ZXImbmJzcDtjb3BpZXMmbmJzcDt0aGU8YnIgLz51bmljYXN0LCZuYnNwO211bHRpY2FzdCZu
YnNwO2FuZCZuYnNwO2Jyb2FkY2FzdCZuYnNwO2NvdW50ZXJzJm5ic3A7aW50byZuYnNwO3RoZSZu
YnNwO3JlcGx5Jm5ic3A7d2hpbGUmbmJzcDtzZXR0aW5nJm5ic3A7dGhlPGJyIC8+cmVwbHkmbmJz
cDtsZW5ndGgmbmJzcDt0byZuYnNwO3RoZSZuYnNwO2Z1bGwmbmJzcDtzdHJ1Y3R1cmUuPGJyIC8+
DTxiciAvPnYyOjxiciAvPiZuYnNwOyZuYnNwOy0mbmJzcDtSZXdvcmQmbmJzcDt0aGUmbmJzcDtj
b21taXQmbmJzcDttZXNzYWdlJm5ic3A7dG8mbmJzcDtzdGF0ZSZuYnNwO3RoZSZuYnNwO2NvbmRp
dGlvbnMmbmJzcDt3aGVyZSZuYnNwO3J0ZV9tYWxsb2MoKTxiciAvPiZuYnNwOyZuYnNwOyZuYnNw
OyZuYnNwO2NhbiZuYnNwO3JldHVybiZuYnNwO25vbi16ZXJvJm5ic3A7bWVtb3J5LCZuYnNwO3dp
dGhvdXQmbmJzcDtpbXBseWluZyZuYnNwO3RoYXQmbmJzcDt6ZXJvaW5nJm5ic3A7dGhlJm5ic3A7
YnVmZmVyPGJyIC8+Jm5ic3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7Zml4ZXMmbmJzcDt1bndyaXR0ZW4m
bmJzcDtyZXBseSZuYnNwO2ZpZWxkcy4mbmJzcDtUaGUmbmJzcDtjb2RlJm5ic3A7Y29tbWVudCZu
YnNwO2lzJm5ic3A7dXBkYXRlZCZuYnNwO3RvJm5ic3A7bWF0Y2guPGJyIC8+Jm5ic3A7Jm5ic3A7
LSZuYnNwO0FkZCZuYnNwO2EmbmJzcDtwYXRjaCZuYnNwO2NvcHlpbmcmbmJzcDt0aGUmbmJzcDt1
bmljYXN0LCZuYnNwO211bHRpY2FzdCZuYnNwO2FuZCZuYnNwO2Jyb2FkY2FzdCZuYnNwO2NvdW50
ZXJzJm5ic3A7aW50bzxiciAvPiZuYnNwOyZuYnNwOyZuYnNwOyZuYnNwO3RoZSZuYnNwO05QJm5i
c3A7c3RhdGlzdGljcyZuYnNwO3JlcGx5LCZuYnNwO2FuZCZuYnNwO2NsZWFyaW5nJm5ic3A7c3Rh
dHNfZGF0YSZuYnNwO2JlZm9yZSZuYnNwO3RoZSZuYnNwO1RYJm5ic3A7ZWdyZXNzPGJyIC8+Jm5i
c3A7Jm5ic3A7Jm5ic3A7Jm5ic3A7cmVhZHMuPGJyIC8+DTxiciAvPlRoZSZuYnNwO3p4ZGhfYmFy
X2lycV9yZWN2KCkmbmJzcDtsZWFrJm5ic3A7bWVudGlvbmVkJm5ic3A7aW4mbmJzcDt0aGUmbmJz
cDtyZXZpZXcmbmJzcDt3YXMmbmJzcDthbHJlYWR5Jm5ic3A7Zml4ZWQmbmJzcDtpbjxiciAvPm5l
eHQtbmV0Jm5ic3A7YnkmbmJzcDtjb21taXQmbmJzcDthY2EyMjY2NzQ3Jm5ic3A7KCZxdW90O25l
dC96eGRoOiZuYnNwO2ZyZWUmbmJzcDtyZWNlaXZlJm5ic3A7YnVmZmVyJm5ic3A7b24mbmJzcDt0
aGUmbmJzcDthc3luYzxiciAvPm5vLWFjayZuYnNwO2V4aXQmcXVvdDspLjxiciAvPg08YnIgLz5K
dW5sb25nJm5ic3A7V2FuZyZuYnNwOygyKTo8YnIgLz4mbmJzcDsmbmJzcDtuZXQvenhkaDombmJz
cDt6ZXJvJm5ic3A7bWFpbGJveCZuYnNwO3JlcGx5Jm5ic3A7YnVmZmVyPGJyIC8+Jm5ic3A7Jm5i
c3A7bmV0L3p4ZGg6Jm5ic3A7Zml4Jm5ic3A7VkYmbmJzcDtOUCZuYnNwO3N0YXRpc3RpY3MmbmJz
cDtyZXBseTxiciAvPg08YnIgLz4mbmJzcDtkcml2ZXJzL25ldC96eGRoL3p4ZGhfbXNnLmMmbmJz
cDt8Jm5ic3A7MjEmbmJzcDsrKysrKysrKysrKysrKysrKysrKy08YnIgLz4mbmJzcDsxJm5ic3A7
ZmlsZSZuYnNwO2NoYW5nZWQsJm5ic3A7MjAmbmJzcDtpbnNlcnRpb25zKCspLCZuYnNwOzEmbmJz
cDtkZWxldGlvbigtKTxiciAvPg08YnIgLz4tLSZuYnNwOw08YnIgLz4yLjI3LjA8YnIgLz4=


--=====_003_next=====--

--=====_002_next=====--

--=====_001_next=====--

