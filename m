Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C526606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 18:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ttJkszyY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4884740609;
	Tue,  8 Dec 2026 19:51:14 +0100 (CET)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by mails.dpdk.org (Postfix) with ESMTPS id C081E4028D
 for <dev@dpdk.org>; Tue,  8 Dec 2026 19:51:12 +0100 (CET)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so75447a91.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 10:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796755871;
 x=1797360671; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xpWZnOZpl/lAHCFqZUPTyD2QsxcPW8teJqbeRmmHCmk=;
 b=ttJkszyY5r7W2jy7zUfBRHOKttiChTGnEmny1L5klmtk7B+66LeJb98y1pN1JXwhzR
 cPgTLklyAr9EIsVdLMLIawgeDB7vFY63I45nZTpOj8AX7aOrBDwVTS4F/beyyNO09OGP
 njBPmC63jxS0jObec3oK+zlNxS9NtcxZUfz30QMKuWYVoSZVhUPbsj6AcL5FNXEX4zT9
 NfYw0Lya+0Ox07TAo/XUKSkv/vEFUH6DfvhqKUetjxPaZHfcENakrQQFYAHfs5A2q4de
 rf9y3XVuNla4kQGT4xbpFwEqIVRY8y9BDklGtbt1BxgHcWp/W0cUEpHJIH75GneatgNs
 J5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755871; x=1797360671;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xpWZnOZpl/lAHCFqZUPTyD2QsxcPW8teJqbeRmmHCmk=;
 b=GefZH1zbq3f2PccoMxzZR4CNHHv9Ywmlp3hmHo3ni58W/Hd1zNjKBcLlNVjzlGxM2U
 gxeXx2IAxRABU2KNzOb+W9GtdRg1mt9tWegUke3jKvdb71OnrLZBid87niW2QKwVDJLp
 O8BukWlozz3SiZsOzcFsauy+5m3/N4tCetjqKvlp3uUl6iL/ppM1B4Y/wC8aGjnt14Xi
 CqTg8UJxUDI9M1vlK5hiuQC9k1PjEch1smu5BMCscKMMvoNYqYr0unYv89+rD4VMXVWp
 IAzaXaqqIUouj0vo4jTM0ZAXxBZtz1Fu+TGoHEv5SW3ZdIYhTFHY3EXpXututRdv27Iu
 tR9g==
X-Gm-Message-State: AB4q+uEYjl2mXqm4jl/0/1GZr9ztvs3P7OPooOGrow3AiZ1lFXLPH6L5
 5fh6YoIJk3iJLM+PwfXot5bXO2xq44bmSNot7f3emrq9Sk2jcXo8riWgbUDMFYo2GFB3eQtSbYr
 1+jJLqdpK4Q==
X-Gm-Gg: AZFdTZeyoQrzyBYYi4c9/FGJCZIGwrygLqaUzMfQoy2bAH05wv0XFJuGlmrjCZqQrcx
 2ptU0fNAORiDvZ/NVlf0Hi+Ch3fczag4lLi9qt9y+I+gs3YGs7PGJUXfudK94Fc3yE///W9Ri8w
 JztQsERna83+QKunFc+Opz2sqAIFMf7j2I/4ZmJkgUaaJ5Mfuca+FN4u8VWiNSVdHzI2eNblt7d
 vJO2zRlZX5Oaw/ObUe5kSOdPFhx9FHwhoRIyJRYpwpNQcHe0gsfZtl8Pjvh+vZcIwbPtEFYMyVp
 iXKjGd0sCJpLaqQvjRC4FAC1qXbLm92Jv03wArolm+e6AdctL2+yO5mTBe/o5YuL9h1FjZN8tHi
 QHMI+UuEg6vCw8x8MpGSXlc8wrewT+vswOSuUCmWMxaADWZCHCTbq7a22fBVyxuj+0AnjlX0pCu
 xIL5mRYI0gZAtK0P+4rMOYLgFi3Hd4ZZ5EEaY97JyzXxRzXgBA6BZhBGHXFshC5bniUOyYkrEXU
 KixpBiRm4Qi8KrkG4+BMinzzdl0BDWJrjt3exkMSAmPk9CJvFwItWFASBVpalUZ512SNPOr/JBS
 VYBRLWZItVyXXBtdHejM8pRUlSy6oJWDDYAJ/hYhRsURKIXaWwyM50TkCZ5303GDj6nL9SM=
X-Received: by 2002:a17:90b:1843:b0:3b5:dd3e:91a5 with SMTP id
 98e67ed59e1d1-3b86f38739emr497363a91.33.1796755870929; 
 Tue, 08 Dec 2026 10:51:10 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4f88fcfb4sm263008b3a.6.2026.12.08.10.51.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:51:10 -0800 (PST)
Date: Tue, 8 Dec 2026 10:51:08 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: stable@dpdk.org, Robin Jarry <rjarry@redhat.com>
Subject: Re: [PATCH] net/tap: fix segfault in secondary process receive
Message-ID: <20261208105108.5d00db18@phoenix.local>
In-Reply-To: <20261206195725.3173106-1-stephen@networkplumber.org>
References: <20261206195725.3173106-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  6 Dec 2026 11:57:25 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> The receive MAC filter dereferences pmd->dev, which points to
> the primary process copy of rte_eth_devices[]. That address is
> not valid in a secondary process, so receive crashes there.
> 
> Look up the shared device data via the port id in the rx queue,
> as the rest of the receive path already does.
> 
> Bugzilla ID: 2171
> Fixes: 213e70b3220d ("net/tap: add software MAC address filtering")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
Applied to next-net
