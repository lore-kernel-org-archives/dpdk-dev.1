Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F060F606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sASgKXFC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 10957402E7;
	Thu,  3 Dec 2026 17:27:42 +0100 (CET)
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com
 [209.85.221.181])
 by mails.dpdk.org (Postfix) with ESMTPS id B819340291
 for <dev@dpdk.org>; Thu,  3 Dec 2026 17:27:40 +0100 (CET)
Received: by mail-vk1-f181.google.com with SMTP id
 71dfb90a1353d-5ee2ad94713so8903374e0c.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 08:27:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315259; cv=none;
 d=google.com; s=arc-20260327;
 b=UDcNAXWxqsOnKrHaznjqu2UEgOG29BpNzYhBSbmhcBXrKpNFtR4MuHNS6DUgyzH2+4
 iAA/gSH5rbGyuXC+xYeHdZJMiBXPvSwMdPiDebM+MjJFAPBh5T9d9zztd4+QrhU5+eZw
 j369Zw5uwHLaauwbhLihkNs/kVUNhqNv2B/GrRzuVluu4vpkpHveGgMPgAeve8X3BXHe
 AnxIGWIV8yMRr0fMhtwxiPoAcpels8r9tMRYjYl4nEK+HYftPlK/g5jdBLjAKOFUhhhR
 1GtUP8q61+btI+5Y/aw8K+LwKuRsIYdZ7tW4bPTVnzQZvSRQunuxmrXfY5ArR9u+4tSr
 N57A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=CAhRaKLuPCEpSawqSWXU3WyucvJKbIRXlwDDMW7XJh8=;
 fh=nL4Dkt5bsgz5++UQZsL6njIqKVPdouA9UgCsd8xlIhU=;
 b=UV8OAzADdfogFx+tuu/eexdRXilvqNqSas8Os581AbeI5vVFrBMf8xwLDrZQ9nos5V
 06HKoqoDsnAZ2g+6rKf5w6i/JrcbVG2CvlhLedghjmYZGK9mcC+NFw7kU9ChWCZEfLxq
 iiEHOMI/QNeEC29xxAGtMN5O6tEBSz+5wZn9auYuIcgHb7Q76TgR6aOjiSF5n198IbaN
 zRWai55jRUt22c4ZJTAqA4LalcDI4vocNUywCwSW4QGff3/5pLAtwZQD4nKx22+v0a98
 OdAHcnVffRULT82BuSBXuVRpKZBf4EzGNjUshZST1xad8p8Jy3FNSPv+XNU9AIM4iuNV
 QP9Q==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796315259; x=1796920059; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CAhRaKLuPCEpSawqSWXU3WyucvJKbIRXlwDDMW7XJh8=;
 b=sASgKXFCAWpK7bos3AUaGzyYHyrRsEK/UtoKaWIPHah51EcrWHMZPuvSK2Odj6levS
 rz2iCajnaeQJ2tn/TOmvvonWXKehKnuKfPkyac2JFXdhq9FyPUJLqEF1DXkYigFPg4Z3
 8O4gXoZjbItawqVQQQZ+/miSH4Aw0MuKO0opYnDdyCQ2jml1WRt1EPKqCXq09mTerJHT
 MHes2rMtlzLnqK64VZVep1mZccD2MjcaQLvDdsXCCqIaiAq9Yo/4CFinF+0CRwUfjt3E
 CNHhGrleC+2vt8569UPq058pB0+lGX/eb+WR/GmAfsKx0HKgo0SzlEfX9oGi5iFV9SJm
 2ohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796315259; x=1796920059;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=CAhRaKLuPCEpSawqSWXU3WyucvJKbIRXlwDDMW7XJh8=;
 b=ierqrGumFWtp5gH8IG/AY19VnKaag9AZ7oaSUcx6KNwUaneVzgaJOeIfGUO1cIJ2Gj
 iqzGDE5L2bLP4QS8K4dCexBCeMIa/5EfvtARxKCvgGYngcL9ZAsxJswgURznAKJTEHRK
 CDWRlBB0u2BUrrgUlwR3t7BvD02NUpN8nDeB2Q49lYkfdVpQsnmGrxx4cLxmTJnZX1Ci
 TMKm5R5bHZOh9PrgqP44vKgdOFjkslXbGO/+el6nGnhe5+zuYPkvn7B5bEpByta+0nGg
 byjXupti3eEzaqSgvfxUDa0qXhr//RXz4j5KXXnE+f4ZXcefS2ikVlWFNs2kHs7X1iq7
 iI1A==
X-Gm-Message-State: APuU4Z+SQ8jHGAxPCY1DMPKoeTbiS1cjt1wvS7A36nhHg1Jaenx0xsyy
 gZyPVfERLluO4Hh4/abn1WJ/dlpb8snVK8pvaP4Dr3DdAGsBiG6JAu7iGZmCopJwJ4jOrgRceVv
 AI1GG5MXQ8EzxuoTZ1QUPAj57DCqLxmc=
X-Gm-Gg: AZFdTZdixNG0dSz6wLN+BTB0b0o+dvLOwKn9+bS4ZRdS2SXJe7uARscKX97yC4wcGER
 oV34iEyxkJLhwrdJAJTYnpG5ggjpJ8/2cP9UvgC8C85wi+ypqwvvXI9/MeOzFi2c8HBl9RY7Nlf
 USSnv9ZZDTHakIZc7U+E/jR5fF0mIUhSR3dOBKPklhx28r5M8UYnX5y3q5iA182RQYOPSq5INfe
 pfusxYs/g55HjFPB1dtuB3EXfANTcM9L68yKk19LjIoq6PB/s9xWo0/17MoWa7M5E+LzhQMGRuP
 rAtgkhiWAvCxVHBAG4yf9Df0Ik3fpfTBcvUxil3n5Z6zc8Q9zW5gHvnlnPY3H0IqszkTv54Dsar
 fD8VSukDexKZkVSlq1BGmxM/q7wmImWSChgTs8+E392bIbtU6xQl5TFC5X5dc9hU3f8i4Pk2EmL
 FHmvGUuVmiY5AWjalcu50DnixP
X-Received: by 2002:a05:6122:8b1c:b0:5ee:4235:8a74 with SMTP id
 71dfb90a1353d-5ee8afd906emr32244860e0c.22.1796315259497; Thu, 03 Dec 2026
 08:27:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201201801.23189-1-scott.k.mitch1@gmail.com>
 <20261202173051.59927-1-scott.k.mitch1@gmail.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B67@smartserver.smartshare.dk>
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B67@smartserver.smartshare.dk>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Thu, 3 Dec 2026 08:27:26 -0800
X-Gm-Features: Aa3M54oIKs71suifodhyBYGzwk3iyd5t8cnOoJ51l_bV9o5JOjkRywLt2R-YPSY
Message-ID: <CAFn2buDz+dcnnc6GBJOsOrAMtuJ7ONMT-vg0SE9KVsEy7BfARA@mail.gmail.com>
Subject: Re: [PATCH v21] eal: add may_alias to unaligned typedefs
To: =?UTF-8?Q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>
Cc: dev@dpdk.org, david.marchand@redhat.com, thomas@monjalon.net, 
 stephen@networkplumber.org, Cyril Chemparathy <cchemparathy@ezchip.com>,
 stable@dpdk.org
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

sounds good, done in v22
