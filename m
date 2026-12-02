Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACF6606A680
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wamOBw1h
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B6C1A402D5;
	Wed,  2 Dec 2026 19:52:41 +0100 (CET)
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com
 [209.85.217.53])
 by mails.dpdk.org (Postfix) with ESMTPS id C4DEE402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:52:39 +0100 (CET)
Received: by mail-vs1-f53.google.com with SMTP id
 ada2fe7eead31-7d2ccd3c7a2so4686976137.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:52:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237558; cv=none;
 d=google.com; s=arc-20260327;
 b=LDT6uG+5enxosGNYIef0JiZKBBQ80aONTktwMs8tKeGJPkitFU8DxhkELIkQ16QzGk
 4LlxHKMt6yy8G0ui3lHWBzaJvrWTG1c0VZk5G8RVnQBCSpb1Hz5+4pw/DQBQpcBU6sXs
 H4zJCPV3KjxHHTZscrBRPvBjZDlYHEP90xvcxrDBU9frlWbvLNaoWoYGOnU0+A9T31cm
 VTfWTaXCEsMUZwq+aNFWvx1oAsJaAkcWgXk1SD5Iy5hoxG6qOYT3WLt7MCqMyIt96Awu
 g98aNNxCqITshEwZj7klEnA60eD/LkCmD2LR3Mz/W66kKvsvPMHtJmhkOIx4gFrQeVQ+
 6aPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=htcuxxhRG6UqCmAUCWMMvgVlqvEon5ccWtEnS92szk0=;
 fh=t33Egyn4DAOwVRnwraldPtDjoBFAjogf3LzpsEMwxHQ=;
 b=UsYsnOuHyclpbDFt60pQyIU6X+agYTcnP/KRG6vh4OCQ3pAkhL5PesMsmqhzXs56uY
 r9Hkft99sFsM7ewt8pVKYv4O7M88fhF+khvRHXIU3uLZ41ZcbC5DYUFh4copbPaLV3hb
 mtER2n7u33TtrgfqGzJ7nbiR5cun23bxqpk1YcPKhtpiPFFk/fZqgWKiAz1aHol5lxYR
 ThBtqvCaUds6wjPzXAFSc7bYqO1vqjO1Bx/r9tyYO7ZhP2L3UhUHi9BaeXTxNJ9V3ZEA
 RLK9wGXp9cvxtKEJeVIsXsNc1+jh6L6zrbMDQwZ5mRC8diRf8M7p5mPQnEDoV0xJtalU
 6zqQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796237558; x=1796842358; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=htcuxxhRG6UqCmAUCWMMvgVlqvEon5ccWtEnS92szk0=;
 b=wamOBw1hH7yYLhyENGr4hcuW6K2QSH7A1kxObNkx1HorklzwDclyszVh9AMB10Kg1l
 VQwPgkOO15LH47w5LggoJrafq9zLwkuWTvx9PdnSKHPrPYBFuWbP2bkUdokgSOI33UB9
 q5hyvW/L28yAMBq/asVAvAS5QnLwloQTGKwrwaWn2ItlfpYUvV4otQjRMLTTTPcdGOT4
 vE9/C4cJucNAGucqVhAHyi5CT10DGPdPtjNyVeU8YMarC7xTHKPK0F6Qwcc6Ysf3MPYk
 Y84yue4GBbiX01fVOWdttivO9eZFToqFmkVd9VlRxAmtk3qUXVU2czRWSVHcMIjaUWRB
 V24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237558; x=1796842358;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=htcuxxhRG6UqCmAUCWMMvgVlqvEon5ccWtEnS92szk0=;
 b=gYNNqnmSyxJ3JZ4Xfs0kKb7cG5uUCrFpHI2pVw6IuusGaCWQzWQzUz3Ped1gS2wHVk
 HKvKzzBW7sZUrrsBMbuJV1OBm6Qv1ITGBNxbpa20oeO7reJWT9E30MqLhj98zpqyxL87
 uu/QJllpwmEq+pRLNxC2OZ+sAClUxNaKVqWU2i0OXw7o1rJ5Vi9ie+FJLv+mIsdGYTaq
 kEY56KcsquHPkbwjFsv9E9bPP9lzrK2OmCBxMWC0erS5WR4vOU+AVCMMQZCSie+heknk
 rmpbkk29uGswS3LKPyYjB8GHC+dfMiBfO1Zc9N++IQPFJsFylpIsniS4rBwdFKFS06YF
 d0XQ==
X-Gm-Message-State: APuU4Z9VKBzJYl5xf753FVxPn0aslXJdR4Yr224/V2/kIdbe6Ejswx0p
 o+MkRm8z7ORrZUhQ4f66M0q5TaKd8Vo/8lR4d/YRKkiR3WIB8b5u++2CJF2XspQSwUoEJWu9fCY
 c2/Y6aq7THwo9BpqkObVqsmjyP0frWCwM0w==
X-Gm-Gg: AZFdTZfUoN3+rKUz95ew02Q3pXUmRhh+IdtROPk8jCbzpzwFE6zf/ksdIKB9P8Og6jH
 hMZBpjGNhe+L8YPh98OBAj0c02DfnflpkyN3+MyWVZfbAV03LXjrylSY8RXtGeVbUuq8o2GjEHg
 cHh5HgfpGsfpYkhBQ5NaVDaZFYNr1189lqsEr3AeUS1o+yMKiwTDBB1RWrLeqQG9VLw03lVYGVX
 MPTA/ChiPNsL2xpXgUouR5QM7RfO2J4Rl9H8Gc1NCIufRunJz1onOtk+PHhUk+QvUqWpRQKnYMT
 J17SXEEw0Br0Uefs0Uq/LWLarYZMd4WrXHt0YRarjQ0c/sgHix+hcNb0axuC3b70IoYvAY0EYD2
 ytzcEPYde7Pdu0xl4qEXFmnOxzPrBkHLmuZrysL+tFI9HKL8o+9y8ejnWxKzahfmH
X-Received: by 2002:a05:6102:3ec7:b0:7ae:c2ca:8e1 with SMTP id
 ada2fe7eead31-7d7393581a8mr25108514137.11.1796237558412; Wed, 02 Dec 2026
 10:52:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
 <20261201223626.97745-1-scott.k.mitch1@gmail.com>
 <CAFn2buBpt+XQoVLxDb1eo_jO0-=rdrjUTzGO2sYx0UMJEOZizA@mail.gmail.com>
 <20261202091629.493ffee6@phoenix.local>
In-Reply-To: <20261202091629.493ffee6@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Wed, 2 Dec 2026 10:52:27 -0800
X-Gm-Features: Aa3M54rEFf4fahSOAxVHItAVAq29-7DDePDD61uQLM-RQCq43cvXgVKgz2IVHMg
Message-ID: <CAFn2buAYwgtkAXAYxDeeNdfAu54SBN0eoFCGk6b0ksdKp4jOKQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2] net/af_packet: add io_uring TX acceleration
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org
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

Thanks for the feedback Stephen! I will address your feedback in
followup and move from RFC to patch.
