Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA80606A68A
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHeaRnd9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0460B402E5;
	Thu,  3 Dec 2026 20:58:55 +0100 (CET)
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com
 [209.85.221.181])
 by mails.dpdk.org (Postfix) with ESMTPS id E07A940292
 for <dev@dpdk.org>; Thu,  3 Dec 2026 20:58:53 +0100 (CET)
Received: by mail-vk1-f181.google.com with SMTP id
 71dfb90a1353d-5ece3ab2e91so39549e0c.2
 for <dev@dpdk.org>; Thu, 03 Dec 2026 11:58:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796327932; cv=none;
 d=google.com; s=arc-20260327;
 b=FnC6IqA/0sRsA+WNGE9hx/mUMkqevS9BGAlOhgtGrSCuTaIPdIPdRI9+AmRUefg8wW
 jjLRVH+nxguhUMpREnYOdFv9+FbE65WBVyNz0J675kHkyzKqBTdixnz+iu4CmSq1yuXR
 EuOfyXCa0utOXGbiX2tFw9guclSJxOp8E9UvVpLUT9kZP3dLn0u3jzkeCAk0WFzaEapQ
 zLXDt+XZNGGrA85SgGBFJWsPe12x9jSFe3o0/t/EVuXkD98U9daQLcjytsNHYUxEzUK/
 xkVSPtNTItOLscDdSToV2Z63jecy40x2i7C4GdGqb7xLC+gKSpRb8aIB0zVYyY3MFb7q
 pdXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=I6KVSU/F27VaMqVMVd67qaRKKtOGEmd9zGPePyK4Vso=;
 fh=2WjViije9L75ewcOOVpsLfAZ6FrYuF9HjLaIm6fTOd8=;
 b=JpRILrrsWheGF66c8s8kpBz2ZaAaXJFZvONr7UbLK83tG7XvodeTDUEmPPOMNHfUm/
 fmNMa9s1m9u2ImFLRRBAKEklsxgMPQ3L/wgvsb5k5kQAXimR0od9EuDYVYj5Pyfbpmt4
 iNA9altPlQ4p0aY5o/7xlKmySIYewWuklxeI5iuBRchFP2CI/FiCdvaAu7HOW13iomVP
 AkLY3kboZqCVHRs/khmJdoSL17eC+KCm3aXLfEC3Vruc9XC//3Q3DhG6yuk+xsS6TFJf
 3UaPyj2YrtytvhfK51svpLzVldXNqJKJPlMjouMfcKWts69MZmGefowz2Q0MVXWJielX
 bMvQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796327932; x=1796932732; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=I6KVSU/F27VaMqVMVd67qaRKKtOGEmd9zGPePyK4Vso=;
 b=bHeaRnd9zYgjQI6D3kgAwWVNq20TbVTMMkFJ1cr1vj7meRYq9kLUVQGYHLLhZ0yNYb
 iqKl95dNSl5Jvyyh55pB/df0rSASMcLfOkNTWrAWr6ZRCw7jFonYnfd2uxUPWUGOWefQ
 KNDU02MZbDnNxAUV9vIAnXsXDJRUo1b0T+obtjAEKnGKmJTcH1wg9hhu2axirX7B5LTG
 nr5jlcC7DXuqPxE39qOHkfZt47cKS5uH8FHmpRHKevzalWkp8O9D/Rp/t1NPNh8ESiZV
 JaBvVUsj+krCd+di9txnhQJv6SqjMky+G46gnRuIBw4uyuz7ovY5V8TpKssy2JtIJMDQ
 afzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327932; x=1796932732;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I6KVSU/F27VaMqVMVd67qaRKKtOGEmd9zGPePyK4Vso=;
 b=CO+4M93mds3dVgXo4LolxJwAypled3k2xRsjy4w3926hV8N0kXcnV7T/BSzFvBXgsZ
 ScU1a80pbXA1Ce+qDG0i6nk4O5Tmw1KWP2F479IABfI/ZC1ursTqgbGEQXxhHaq8MxlL
 /Xzzt6NHU+GOjmpIrVidvkY+uHZ2weDqdNagIzbGVXixEy4ydPt8OdOqgJ76dEF0Vy0w
 Fz/AC2lQTvl4lomFm7LxptCvJzbEeBxEd/jprI8F64LIlS1oD5UYbQYYnnoIITHU3GdL
 JseXcumFmGEcGtCDaAt9Hon0fMIyKyJddRB3tD2NjVFXPywzCYgC6Z48dSS7Ldb5E5sy
 L6QQ==
X-Gm-Message-State: APuU4Z/3/txhjQwik0TnwaphcA96Z0HkEILBTnk14UghuMbb5bZPYxjW
 eCtu9e6n5EJXFxfsp7lk+zfv05JbcHEcwGi9GVtg9GZ0kyfjaxSSVKX8lcYzZFUTmZjK7daz9EV
 3rKsRQhdrZVLaSP+/UxVbthxNtMDBXaA=
X-Gm-Gg: AZFdTZc1csDINgy7hZjJoEhYd944EtL/3n3TkIi+zIoXOMCkG++mmvefW/kU5JBVicK
 yMVpueV0DrklMuYl5wcd9iNb8LcUOE0DslkF0jeT0BoW39vEKvgt52O31T2pUe1SZmipcfO6jqE
 kO7AnHgrYaeKnBOZMCDOkFNvnaCNyx9RoR0aA4U7l56FTGfTCEeR946YVmyS7TVPDHPpqTOlyiD
 YSofRJyW1EAGaSJ2Z/kK20PJmCKBVn7lTY4ZX6q7mE0s9C8iR2co7imM0pLrZFxXRnech3Klq0P
 DVRbgDMNj4Ue3G1jIvjPBF1VTfljmmiQyoDIDuXmL3yjjHDaMp9VkmvILqjoUDf5wlVGNKebnZP
 xjMhu8G0NGKwvCr+M7ADjS5jU9wCt8T/APKsjdRDLURERq1InyRTrjdGwyZ0qhOTboBWlGgz7uc
 f5wbjPdzmS/pNv4Ra0VAP6QP3kAlRqaGLD2ms4s9D3KYx0eO54hw==
X-Received: by 2002:a05:6122:e44b:b0:5ec:b4ec:e93f with SMTP id
 71dfb90a1353d-5ee8aef5b41mr28416221e0c.10.1796327932455; Thu, 03 Dec 2026
 11:58:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261203164211.48531-1-scott.k.mitch1@gmail.com>
 <20261203103118.22c14304@phoenix.local>
In-Reply-To: <20261203103118.22c14304@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Thu, 3 Dec 2026 11:58:40 -0800
X-Gm-Features: Aa3M54r82lu1sEuo6faFb525l6zW1nK0nRa9dYk_rOLzzi-B8DaPKKQSMl8AWk0
Message-ID: <CAFn2buDU_tDKSyW4b8JUv_01c_uswaOgU4uDPT8DC93qOFuSDw@mail.gmail.com>
Subject: Re: [PATCH v9 0/8] net/af_packet fixes and Tx features
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com, 
 mb@smartsharesystems.com
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks Stephen, all addressed in v10 except VLAN insertion. Your
suggestion is right, but I'd propose deferring that fix to a follow-up
series: this patch doesn't change the behavior, and it keeps this
series' scope focused.
