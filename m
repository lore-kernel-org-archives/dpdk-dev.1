Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92115606A6A8
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 01:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IT8yMlSL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 97E53402A7;
	Thu,  3 Dec 2026 02:21:11 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id D4A394028B
 for <dev@dpdk.org>; Thu,  3 Dec 2026 02:21:09 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8c6c06b3321so10913581b3a.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 17:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796260868;
 x=1796865668; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5a01QO0xR72sHafYafhUUQjivaUt8heF+nDHODLJ/PA=;
 b=IT8yMlSL5q1u4pqBhC9hIR+41M9EtAQOQP7fz0EMfauvpnGhdzUxVtnkE+e4d9nDY6
 SlwweuCQUos3NQTbAqc2FBvm4W6T4WDL+yaxDrpyHWKEjYGXIi50XR1SVtIAHW43EF0X
 0vmEalnKnRaiAjgWGV0PcfD1mACOHesGDmduy/S9ERTplbBa6++ES6EPPxvT3eXVE4gv
 U3SCQeeFwodx7g3mdnIuiPmb0LqPLpO6tHzmfrfO1qQtM02siwmRL9oEk+wF/xgD+2IW
 Hx8TdgrWYyt8oQfEzA2VvQj2p5MlHnampYdPxjkg6t7DvWJPEfB5zM0Bh+e6lZ2B1zIp
 OXdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796260868; x=1796865668;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5a01QO0xR72sHafYafhUUQjivaUt8heF+nDHODLJ/PA=;
 b=QIoS9S2KhubqDJrq2RrOKGB8QqcppSGi1jw6WcE8PZ6Fxnn03g3bZkitnvAUyUJ8Fe
 8vj4SVo6TgtzZK2b4MYS5f1SupqR4BKnMCPQne1RayTm6zYHihyhyYH5Ns0kFKRJT5K5
 OsgTrAQTWf5OM4uhryZIZS0Pkzts0fLJpar/4cSU/+Oddt7eNIc9tQFNB4q8Y1+TrxPv
 kEE825Zy9v9qxxiKysEqC7uLGcd/e50NffYEk2+0PLObeWXDxM9qJRDXp6VfE1F3J/em
 yN4GF14rH14Q4PzeVszSj+1A7XOGvTNg9i0Zq0gOxqq3p/HfTTo0MhuqW3QysCn8ci44
 p+lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGEmPQc5VCsvL7LXuLXPYjxCfuWqYzTg21nZlaLupIwXucJU++MsAct6FYrV8GZaBTmLVg=@dpdk.org
X-Gm-Message-State: APuU4Z9yV1ZpUt0QwkhR5Z0Wj9x6JLejBK1kpZeU6ev3ml75StaE63nS
 ltNRSaXf0yQdkxsLM9HfqIPLmCTIMugk4SFF33fZFRtfJCYGsu+g3PChC6ZI5Sf/he8=
X-Gm-Gg: AZFdTZeJY2bJL3VGiOQxOpYpHLl6ZSjP5MRdwi0WGX9mOQ5Joi00zi9DgpR0UXTX+wi
 dMkag9/FYO39a5DurwGqRop9hLucDbjAjCS0b8b/8tS0OjT60P8wQ7BeqRjQB42GHrZl3Ou88FN
 wfCli/VZXPNmSiUWukmwsAgDNl6TU5iaWujUcZslKOEL55X3xFuP8Hl22AB48Yt6PjyvSAzH/LW
 qH20q+sfo5MbdUKyE0AHte/Qq7mJeZHQ5mROEq1ynnfYrlMldMXvvwK3T+rq9O77VV9VAcgdbtS
 nuXQT5nLR922uQ6+fCiC8bue5hGMMrG7GuIm5+5Ld+mBy2DXuLEw9v0TcOpTuaasxnH+e1W4y8l
 /Ok7xpQz1sBG01lq9nAV4leBD72WBgZfqmd6zZu7kzpmyHxEHdsUfpNOQXTVinCZmfQhWxJRv8A
 /me64HbDbDxdPKjvY59YNy87Eiv/p8rDyPVNpTF4BwTuj9cfAPM+puDhXKhl47n0crSgqOLmcWY
 ri8aT3sZpRObk3d4aFEtivDBzeOV+stu0dH7AYmCiWY/+9X7uCO4p51jXBmW/T7eyFRk4T5A9nL
 TwaqL2NLlX3D1An080YQE1jlAODAAGIYOOFRvIO9son6+l3dDLwzaYt7lhZyw5wrtq0TEA==
X-Received: by 2002:a05:6a00:1485:b0:887:1bcc:3c25 with SMTP id
 d2e1a72fcca58-8c87d32ae7cmr43653928b3a.51.1796260868182; 
 Wed, 02 Dec 2026 17:21:08 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8db19a1e4d8sm2627079b3a.46.2026.12.02.17.21.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 17:21:07 -0800 (PST)
Date: Wed, 2 Dec 2026 17:21:03 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Maxime Coquelin <maxime.coquelin@redhat.com>
Cc: Morten =?UTF-8?B?QnLDuHJ1cA==?= <mb@smartsharesystems.com>, Chenbo Xia
 <chenbox@nvidia.com>, dev@dpdk.org, Robin Jarry <rjarry@redhat.com>, David
 Marchand <david.marchand@redhat.com>
Subject: Re: [RFC] virtio: VirtualBox GSO workaround
Message-ID: <20261202172103.198eeb38@phoenix.local>
In-Reply-To: <CAO55cszrrDx=HsnyH1CDQUp5jBiXAX+ixAvQE4+wNnqfgjdg=g@mail.gmail.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B61@smartserver.smartshare.dk>
 <20261202122213.645b3d3b@phoenix.local>
 <98CBD80474FA8B44BF855DF32C47DC35F65B62@smartserver.smartshare.dk>
 <CAO55csxtpTbc4uXr1ZPpJ6DrXchTMiW=pQ6-f+ZkWzF0O6v8+A@mail.gmail.com>
 <CAO55cszrrDx=HsnyH1CDQUp5jBiXAX+ixAvQE4+wNnqfgjdg=g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 21:51:08 +0100
Maxime Coquelin <maxime.coquelin@redhat.com> wrote:

> By the way, it seems VirtualBox is opensource, maybe better to fix the
> issue there?
> https://github.com/VirtualBox/virtualbox/blob/main/src/VBox/Devices/Network/DevVirtioNet.cpp

AI says it is a bug fixed by:

--- a/src/VBox/Devices/Network/DevVirtioNet.cpp	2026-12-02 17:05:24.097479346 -0800
+++ b/src/VBox/Devices/Network/DevVirtioNet.cpp	2026-12-02 17:05:24.169379356 -0800
@@ -2190,6 +2190,22 @@
     {
         LogFunc(("[%s] (%RTmac) \n", pThis->szInst, pvBuf));
 
+        /*
+         * VirtIO 1.1, 5.1.6.4.1: gso_type and NEEDS_CSUM may only be used if the
+         * guest negotiated the matching GUEST_xxx feature. Otherwise fail, the
+         * driver below then segments and checksums in software.
+         */
+        bool fGuestCanRecv;
+        switch (pGso->u8Type)
+        {
+            case PDMNETWORKGSOTYPE_IPV4_TCP: fGuestCanRecv = FEATURE_ENABLED(GUEST_TSO4); break;
+            case PDMNETWORKGSOTYPE_IPV6_TCP: fGuestCanRecv = FEATURE_ENABLED(GUEST_TSO6); break;
+            case PDMNETWORKGSOTYPE_IPV4_UDP: fGuestCanRecv = FEATURE_ENABLED(GUEST_UFO);  break;
+            default:                         fGuestCanRecv = false;                       break;
+        }
+        if (!fGuestCanRecv || FEATURE_DISABLED(GUEST_CSUM))
+            return VERR_NOT_SUPPORTED;
+
         rxPktHdr.uFlags        = VIRTIONET_HDR_F_NEEDS_CSUM;
         rxPktHdr.uHdrLen       = pGso->cbHdrsTotal;
         rxPktHdr.uGsoSize      = pGso->cbMaxSeg;
