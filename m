Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C52606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 18:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FyoQcLax
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 57311402E7;
	Thu,  3 Dec 2026 19:27:57 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id CEB21402E5
 for <dev@dpdk.org>; Thu,  3 Dec 2026 19:27:55 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f04fab527eso1743335ad.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 10:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796322474;
 x=1796927274; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xuL41eSwMDfv0cQ+iJBk6HtUWL2GaGberZMg2/tQ0t8=;
 b=FyoQcLaxK3zH90VYFAG1sxWFEE6AhDI15x95WVdvZkyYdH+fwTrsYNCXzYMoEmL3bM
 Q+urYtAldpsbKgQnj2ddWan5dTTXnri3Wac8cvttagR1MaCgFfnrKF4OOWFkFrrzPpHn
 D6EW5SAfOTKFS2MHiHVoq58rG5gc2Y7VI6NGgGa8BBtGP6BtPocDroVTztu1qwmHVaAs
 zxTP/QIMgRvypL4wGLiOO8lQilmVSTYLGaTJX/myFgBreRWyOR1yCFN2EDOHomQfU79i
 md8bjfFEvZBQ95jiNlbbBOio/ZjHanIy+Bhp1ZPbnxQK6Pe4sLWxgOAODCFsExQ/ukzt
 J9Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796322474; x=1796927274;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xuL41eSwMDfv0cQ+iJBk6HtUWL2GaGberZMg2/tQ0t8=;
 b=UV1fHkbuS0FitpobICVpTDGpJv9Tr6v9QHk+LMY5NeT4Fs5XNb4u1q0jYQ81MMv0n2
 FBSipNtVZCrZ1CPAU0xwPQkGse9VErwUkHSR9XP8O5aO7UzwjKhSoyDU4yb78UqMAfn2
 Jr6LgIPfpStmLQrerUEBHpVLKQuC1ZWSKqBOrZNX5wZ3IPccAw9bBMFzsdaxXiouCJXo
 AirutQXZTQMw4mwltXd2UI1qr0UCILXJR7d2p+pjjGJTXT+ThczA+MCCExSm3SgHTEpl
 NJ9ApgsS5sGvIdrHEywvILZLb2+0LDEEEPr+t1IGLbOIbVhAV3Da9vQrk2RdIQku5BgV
 7VZw==
X-Gm-Message-State: APuU4Z8ZFIu8+plmkfNiii4A3dXfDOSNxuNqgTcFZm5BoEenTNFWOWt3
 9EoTR34nmxBMsT75yOVK2M3nETkA4vCwiT9pflOu0k3EAdbfbllEEDAjR6b9ERuR+i0=
X-Gm-Gg: AZFdTZey8pV5dR5TH4gdWJr7yNi2fCSSt8fG8aStJ+J+A+xKmVGmGXhh/9Ha7lTdryb
 ccLM2EmmwzMdjLFi7fr3n4qFyo6sd8qEp7xQbj2MITInSDbVen22VvndNH4nCTPwQyx3kMa6r0n
 3BQZ0xIFyHWa3q22rqYEQz+SHlVggo8Q65xaic0BafCTfD9elGXHRoUdRH9bqsGcoW9KyeGPPgt
 izb/vZruM4cGgubA7gHbXQKGIpIsNCZNTuhv4xoJ+cg1RPOpgWQx1RPueEqOY7kIQuHHxzKJa4h
 5KDyMN2fRdzdWtpkPwwMtJ+TdM8Nl9KUNR4ND3bqFuHvt+DAEYQJc86CAWyLI2nDliQKVdbwiqA
 OXwLGRQmNn6dHwgGMiCLvlhbL1bzMs2BMxdh7s1dPXL6OPVvPOtseX+wjQ7kqu3wgm5AmsFmxOP
 7yNgcLSri3apkiLvQdVPHZMBUKMLo0HrJ5rsE7Gm5LEc+sCSeoYNhajvg7XJS7dXX+CRy/0Pmdp
 uwcKXh1yD0b1wCBYHlS4CFyxlq09zJVz3nNhmj+iZODms8wQL2JunrNMh6IV/AMAOiE/+pbcvYh
 9aA1s5hx/Z+cdEpcIxUtkVhr144w3XBd8CDj+++Wb+XNWfLD/AxXkO3q3rW1iDEqs6wtSQ==
X-Received: by 2002:a17:902:ec8a:b0:2f0:446d:30cb with SMTP id
 d9443c01a7336-2f0446d312emr507239525ad.15.1796322474323; 
 Thu, 03 Dec 2026 10:27:54 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1f2csm227478115ad.22.2026.12.03.10.27.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:27:54 -0800 (PST)
Date: Thu, 3 Dec 2026 10:27:51 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Hua Yang <yang.hua17@zte.com.cn>
Cc: dev@dpdk.org, wang.junlong1@zte.com.cn
Subject: Re: [PATCH v1] net/zxdh: support E310S/E312SD/E316L/E318 devices
Message-ID: <20261203102751.05aa2919@phoenix.local>
In-Reply-To: <20261203070207.35808-1-yang.hua17@zte.com.cn>
References: <20261203070207.35808-1-yang.hua17@zte.com.cn>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 15:02:07 +0800
Hua Yang <yang.hua17@zte.com.cn> wrote:

> Add PCI device IDs for the E310S, E312SD, E316L and E318
> ethernet controllers, covering PF and VF.
> 
> Signed-off-by: Hua Yang <yang.hua17@zte.com.cn>
> ---

Cleaned up the indentation of the #define (AI info) and applied to next-net
