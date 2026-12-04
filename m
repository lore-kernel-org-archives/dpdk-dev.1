Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A80606A322
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iol.unh.edu header.i=@iol.unh.edu header.a=rsa-sha256 header.s=unh-iol header.b=Utki9I+u
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0B07740A6B;
	Fri,  4 Dec 2026 18:29:19 +0100 (CET)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 9296D40693
 for <dev@dpdk.org>; Fri,  4 Dec 2026 18:29:17 +0100 (CET)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b4e04eda5aso8336187b3.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 09:29:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405356; cv=none;
 d=google.com; s=arc-20260327;
 b=Ax2P0bFDHw+Ejkz1kshI/5oBTLSE8mG/uCBi64IrBAD2BlSd6zPAJCZzhaLJdaQzRq
 yBY3C+QTimuPQcWMm9LOvn4pvOekgMHQefjhvCCDWwwOSsYIohQAzWGHa3BbD5Vtg0qE
 Rvp39v9YqbRM+YSkGVKIMpp3M8/ao3Pd8CZSHS7gApOhMEgGMdXqe3srd7DTE6amK+7q
 is/YC52aDPUZUNjpsOCJwpa99zAuUIMsxmsPoumfUI/519oP5VG3V6atK9yOdcGwt/dW
 0VchiFMguGt4GYySUpiwor2fjGcBaDxQgStJRD9fcDHI5HaksMLZ3SrMfoLt22OYGCQe
 NX3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=IlVrvS+JuZScUEDCUWR/V2HAsRKymXEIAQzCdQjHxtg=;
 fh=eUqWHLlhrxpykrabbQYbmT5B5FclN6p18glcXqrZikU=;
 b=DBbMpm2Hu7Qh/usnoTG2qknGTBLQv+ULHKatSMG4IYRvA7KsPzLNPI8Z4smE20wur4
 wz6go5D5k+Tgbki7FpLUNgeCidujWdP+9Nn/tPyvDJt+3v0b8G2K5CI9pFvAamv8pFSR
 Dysz0W11QQMU+ebejWrsdF5WwBRkZpPCW/O0sBI24arptZtjqdokBXDXHT8bjPIrAbj8
 j1a+urdZPZZ/y+ATN/hNA3uT45LObMsuKYHYBigkGrphw8lPreKdTgHytqU3cfyMCLIM
 6mmcLOG6yI/9RdDMISK4QjeIp5m/LrnoMkGe4jzSPZkYkBDi4sqhqF5p/uHE/i8w5LJS
 1Xrg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=iol.unh.edu; s=unh-iol; t=1796405356; x=1797010156; darn=dpdk.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IlVrvS+JuZScUEDCUWR/V2HAsRKymXEIAQzCdQjHxtg=;
 b=Utki9I+ulplHfFdDSgfR4XJZ+zgtGI2UpzZbmwcxJzp9QMziU3sc6eLyzLFgVGb3oV
 MRtrqK4HiQyOx2R6Ps5QLehmAXmlWrcX9kTsrPUcmrXCCduQKqVWg035GhHJ9q9FQOmd
 9+sRFZc8MYuBaFC/3Zbmx0/0gK4fiHNqGMJio=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405356; x=1797010156;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IlVrvS+JuZScUEDCUWR/V2HAsRKymXEIAQzCdQjHxtg=;
 b=hCHjmIN1CCsQ9eJNeREU3xjFIt96NiNzzlSNrKpnIAfxvjmnTA2FnLhzSWHeUQCQOh
 Lq7akiCKrNjDru87Dysf8ZtvNQv9F4z+fiNu8SIzIDnAOpjcMbx/BhNzA85j82xedEXt
 z0zm70QEBHTcJ4HDWVDeYcSFAopcsxv3wDKws5STgV0/hCqcP8O1IJ57655j1luuQjhN
 xqw/xTLTLWcSoiKoT6isN9u+ZLD8H910kPCWQYhdhoOyLbRwwgni2IK+xXL7Lx3tT82W
 oorYzqsh7TUEgAIEkPFSW6LRSVlEkcuMqWTt6OfILpYYCQjObft47t3WV4bDpc/YFBp7
 OtDQ==
X-Gm-Message-State: AB4q+uGagTRetjNK0bA4yXfyA1oBIkbxRECIoA/fXGBjIShPWPOlL3nf
 JJ5N3mV9SogX3MxjvQw9UL/d5rcmOjFre32KHjnVNIVwmXEMErvgvzdi4ux/Tsq/3juUiU2+d2v
 T423TXRyP57CHBTv4fgIX6cCOpR+fAf23ITKdHqS+PfvmS06Xlv/Nwnnp4A==
X-Gm-Gg: AZFdTZcL9l3fBLtmswEQIWuSm7dBXb7ejWt7xXIoJ2TFMD6/LpLJGPDfNIQY1GU3QUy
 GnlBaoYk6NYgCm/Kgsu0SNHOdEOYx/pj/1ZKDN5oLqoNYbt+0hYS3uOIVsuxPSq5J9B/5egBPvW
 xwSadKLUYXVC1TBamkTVQChBxdDDeo9etJ+iA11LN8H2n4ypO7ewDjY6tYzXdAWq5rxbQpGu2WB
 uDzRUScA7MoulHNPA+YWYoyoBzGhkX/q0f/RIYctIuyoogoKcq3N10wDazXMyr4klAcBrmSu8Pn
 x005epF4g3xQ/8Npj01lzUFGKvo1vvTCD4i+N9zpfU1rKjmPEafOXj7OjiWgqIbG3E1EgW7MUT2
 Pi1i2asi2/CqEWKW5n12za7OquBf3b+jE0Vo+/JvJCxdbGtQp56hVg0ogvpu6/8bR169towE=
X-Received: by 2002:a05:690c:e21:b0:8b1:60a1:cd3b with SMTP id
 00721157ae682-8b660d4c8dbmr17964817b3.24.1796405356324; Fri, 04 Dec 2026
 09:29:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dillon Ladd <dladd@iol.unh.edu>
Date: Fri, 4 Dec 2026 12:28:40 -0500
X-Gm-Features: Aa3M54peh2vCH5uKKVvQwPyZP0o289VLfuDxu2CgrC4-CRLCrR3rVEtfcftoDL0
Message-ID: <CAJA6v3xqA363Gz-eXkpD-1W9jdhQxJdOrOfq6jAahd0acSay=A@mail.gmail.com>
Subject: December 3rd, 2026 DTS Working Group Meeting Notes
To: dev@dpdk.org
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Attendees
################################################
Dillon Ladd, UNH-IOL
Luca Vizzarro

General Discussions
==============================================
None

Patch Discussions
==============================================

New patches:

[v1] dts: add missing rss offload flag
* https://patches.dpdk.org/project/dpdk/patch/20261202230127.78137-1-abailey@iol.unh.edu/
* This is a bug fix that will allow the UNH-IOL to run new-dts on a
Marvell system that previously ran old-dts.

Feedback from Luca on patches submitted by UNH for 26.11
* When internal reviews are done at the IOL, ensure the reviewed-by
tag is added.
* Ensuring conformance with the contributing guidelines in terms of
proper formatting and wording in doc-strings/documentation and commit
subjects.
* There was mixing in patchsets, there should be more consistency with
code changes in relation to the commit messages.

26.11 DTS Roadmap
==============================================
27.03 Roadmap drafted
* Luca thinks the roadmap looks good, and has no preference on
including an AI assisted tag, to look into what has been established
for the project, if something has.

Any other business
==============================================
Neither Luca or Dillon can attend the meeting on December 17th so the
next meeting will be January 14th.

-- 
Dillon Ladd
Technical Manager, Open Source
UNH Interoperability Lab
21 Madbury Rd., Ste. 100, Durham, NH 03824
dladd@iol.unh.edu
https://www.iol.unh.edu
