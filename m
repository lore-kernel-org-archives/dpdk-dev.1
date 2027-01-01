Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB6A606A31F
	for <dpdk-dev@archiver.kernel.org>; Fri,  1 Jan 2027 03:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9cx4eLn
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 76238401C1;
	Fri,  1 Jan 2027 04:03:31 +0100 (CET)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by mails.dpdk.org (Postfix) with ESMTPS id 7DDF5400FC
 for <dev@dpdk.org>; Fri,  1 Jan 2027 04:03:30 +0100 (CET)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-33fb4680717so17570675eec.1
 for <dev@dpdk.org>; Thu, 31 Dec 2026 19:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798772609; x=1799377409; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fArzVTe+6thnTFxeX/CWZNF5QkBPwdM7CZDkHX46z5k=;
 b=q9cx4eLn80vJchRpKozXhXFel/vugCrD7tG2PrS/EWFiY3fdrg3jtnnq142PANrvJp
 QkatQno8GlVRknDgPsxWgUpTP6ufG4CEl/Hr9aCqQWmfP2ELGJWyUKHTbXf2w7UwpigK
 Ewp/NbqJ6fB59pu1lIy6icoDVanUcdYK4AzEjCkrEJYeqPGtjxGKYHdTfHQqrUU3AYzD
 1VaVUaTMeOr9ZBIWdkz73VmpBoR9F/yY+RhHlmASU6x61DFdq8M3rznc2eRKulgR1J7H
 8ElV02OAED9Q63rRv5/8DwCSv+AuwAV62W8x+qDRAxv3rzJsU1uZC314uL4pBLb4Hrk/
 2jPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798772609; x=1799377409;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fArzVTe+6thnTFxeX/CWZNF5QkBPwdM7CZDkHX46z5k=;
 b=qHihWC2YUDrd5VshgCKw8Uf24Vb0it+bN3c+15tBuI+ww8Hv0df5a5PwTyCE++md1+
 l++Nl4RYKJh1YF8Hz78ejSE++KJSKQkBqET4mEiVsOwDNrT4Rp0vqwx4AK4eFt48UX7Y
 Dh64kxOnbsHOLk80GkfpriFOf8MCa8RPvW3H8AgX2vnW5l1N/S6crZNVACM1/JzvGKXX
 V3OaRDnqI22RNgwnu6ZAbyW5kAMAKAnejBJgAo+pOH/zmyoq188lx1viXXCnC62ySpBK
 32x7qnlXywm27tJlFZ93deuxHAo+tpABtFSf8bY1c6hjWPoqOZOLcj7Xlba+xMfPw0T7
 OvNQ==
X-Gm-Message-State: AB4q+uH2541B8NcWGjxIPGJI1+mHvqR39jKcDcnWMdzCxZz9uOlPmpY2
 Wwi6k/HZ50ZuPeiXP4dh1XLvdm7wZXm6XaZYXNMxzt3u0ggH/fkP7rJB
X-Gm-Gg: AZFdTZdtfUbBClV4dAcZzoy7a4osJ/B4839VBLTuaMgYiKK0o+S/jYxS8imaxn/TFao
 KwaVYx9EaKHkTwQd1o3SwG8YgUeFC6f1jCxTNz9WvV2oB97G69/zBubvfTOgJR3k/XJsS4tcgzD
 rZQplMejm9afVewoZOKIdYh/wAHuK/X8RkGx6by3ACyaRTLQxVpTTZgfx/o0cKNMgjkvhIUwsF3
 elZ59v5HXEy7ZnbkyEp9NBtMJR3dNSc08y9Jhs7jcC3YAXd8HR+PU4J4fZjhEIMOfgdPgMOvKDe
 t3RW0YiiEsRukbCwIkfxDDRBxT4pCgYuavx4EW+Fe2cqlJmBQX9l/eg5G0NreTJZpiF+NSKrw4P
 l149X5hL3F6jZvvBhwCfsmTKAtUeg6VOTK/hgB8dmVT4DACmPqyIteLRrvFa86MsFkecAlCMo1a
 0Kq2whpIXRSCtLbjN8rAhENRQjprByH68xrdFjdYYqEmMkQ3Cf3m3x1ikMyj4X+0PQFsWsdRcVY
 RsnwC5vgKBfAyyfiH68eJ9ny3jWWe4DoZ+piW2O/ay/AreqeW48j4tIVq3EHC6TXxvuKd82B0R2
 /DK/RlParhQY2X/prTpbwVDuQmdBtd8aM79g7BKgMzaBSfbE
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id
 5a478bee46e88-38b278d06afmr47098003eec.8.1798772608525; 
 Thu, 31 Dec 2026 19:03:28 -0800 (PST)
Received: from zizu.. ([2601:646:8985:9d0e:11e0:ea9a:3e5:5305])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24cecsm57028252eec.10.2026.12.31.19.03.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 19:03:28 -0800 (PST)
From: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
To: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
Cc: dev@dpdk.org, Akhil Goyal <gakhil@marvell.com>,
 Anoob Joseph <anoobj@marvell.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: Re: [PATCH 1/2] test/ipsec: fix crash on security session creation
Date: Fri,  1 Jan 2027 03:03:16 +0000
Message-ID: <20270101030318.1962292-1-s.thilakraj@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <072d3520-375f-4797-9b02-cf160e5123a8@yandex.ru>
References: <9ad7bbadfc2d0af8b806a8656f6bdd18fde40715.1798690858.git.s.thilakraj@gmail.com>
 <072d3520-375f-4797-9b02-cf160e5123a8@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Konstantin,

Thanks for the review.

> Though looking at it a bit I think the fix is incomplete:
> rte_security_create() shouldn't call instance->ops->session_get_size()
> unconditionally.
> Instead it is has to check that the pointer is not NULL.
> If it is, then I suppose we have two choices:
> a) if session_get_size() is a mandatory ops, then rte_security_session_create() should fail
> b) if it is optional, then just skip the call and set sess_priv_size = 0.

Agreed. b) is fine with me. rte_security_session_get_size() already
checks the pointer before calling it.

All the rte_security_ops in drivers/ set session_get_size, so either
variant only changes the behaviour for contexts without it, like the
dummy one of this test. Keeping the callback in the test works with
both: needed with a), harmless with b).

Once Akhil and Anoob have chosen, I will send a v2 with the
lib/security change as a separate first patch, followed by these two.

Thanks,
Thilak
