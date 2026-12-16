Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BFF606A33E
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aYq46RJO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 44BF5402C0;
	Wed, 16 Dec 2026 19:17:55 +0100 (CET)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by mails.dpdk.org (Postfix) with ESMTPS id 82BEC402A4
 for <dev@dpdk.org>; Wed, 16 Dec 2026 19:17:54 +0100 (CET)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f53bb01f69so2107215ad.0
 for <dev@dpdk.org>; Wed, 16 Dec 2026 10:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797445073;
 x=1798049873; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=73kcS1g2leFDphIqhGW/0ndHc12fQPlvdMqBRmeqSY8=;
 b=aYq46RJO+kWo65pWb4/L+nkjLJP7tEReTSFFjzgcXdFa+yXH6c+KTtEJQpvwvyoIC+
 C/1qSrthgPEWqtiMsRv9LRu3XQ00/iYqTUfqKDF51JDcy0GwyHZrgcybPPCgCt4BNVmb
 JsdJ0BEDG19+e2w3vGPeqfNnUD88e/MOkcuB/Im3GlBLZ6CKeuwrDhSqlkHCVnMep1OY
 7fIN6xpcEg6Qjsg1ovY8wQ+6QDJvmbHAa4rcm5zj9HxJtR5PlQe4pkcMsga7kSTOaOAS
 23LgD9R3FPp/KxUa7WDTTlyAOX7ILpz4U15qpzOOU06fIlCtcB++HPJOeLh7B7f7Ak9K
 ZhuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445073; x=1798049873;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=73kcS1g2leFDphIqhGW/0ndHc12fQPlvdMqBRmeqSY8=;
 b=owQA8BFFnWpQe8+l4Cq8iIViZZdg0E9nv5XQY4vzCgEpE583WeMTchLnJafmvQtXGu
 NpOq8aTR3/32FTXALMx/BSLvP33GoPUj9jFlqmFvVM9LzL0dfcWy0Mj+8R/2ff3BPyI7
 r7LqabPFayGde4SZ1+4YGJR1R5ZexoM4J0IiQjMXcqVHDGcYaV7g+kbx8QiDAgdXgulU
 y6EAXXVSVepRAY8BdXZNALIVvIpP/nCPL0iy3q8fxbPrZuKy7S6plJuYZC7pZdAqg+iM
 NfksTCf7Gjc37PIWV2fwLBas2Z9aaeohl1QzJCSLU0O8Ep4JriervTMGwDimXuc7O8PG
 RjGA==
X-Gm-Message-State: AB4q+uESMfUHe+/RDBCFdce8e3zDsGnK5o7AbeBOiDMEdUVQ5sPcYo99
 tKhJIpvmE/38kbdPR6XwbFBGjnduISiQkZAintyC2/QCGudB10GQqsHrrNdIUEib1H75XoKKQ7u
 99npcK1w=
X-Gm-Gg: AZFdTZe/CljA1BnBi0TG+drDkakmmzZrQYNtPLnGQlEW78YVFiF6By2ybB8ZdyPFSUf
 +Q7brCBaCuh4PB6YwznEYVWgQ9QJPIE1pV0Nu3yk6hRN7sUiPFTT9pWXiFFFtiBBCq30joQ9shz
 nXEFCjD8UW9mL5ZrNVEiLMJf9sZWQ+FxvG/m+JaShw7YEtrGMnPL5I0bmET1XergcM9apqimrQ1
 EiJwXFnJD6s3HoyLiSjFL5J0dNfea1OBWiRs3k/YG4hFSmj8tkb5mq3zxWO0ymxCtIAC2/DUR6i
 2h8dKxAe8okKsBXm7UO07IkObP03mzEGP+tBqgaO0c93cs+qYHZeGm6z8+eJkRoUMQfA1AOn4qU
 vBqFh7Dg/5o67XnG4Nn3YMRNnIBlbxlpHN3PoiMV2hQdxb6GVv2LqYQoycBJuuAhBMiVnZUUOXr
 r/4GqKVjwxU7a8bWfUFhKjjVhBhx/RSzfK3EPasshWon6EYBc6QtgZJvbpQPEZ1G2L/hM2fgrs8
 8hR7xznCPzt7OnApO8kaW/95LzmoHzg0FZrU/XN/+x521aPYJn2mEIRE1UesZg1ATrutV7t7t+Y
 W5oqnUG5q2UgzWNROEnKFfEiaMlEJttbEFi1SzlucGuAW8fd1vQ3MnvHsvJG5kbja4QDAOThg/r
 /TYiAjLJtco1EDy0F
X-Received: by 2002:a17:902:d2ce:b0:2ed:2176:244f with SMTP id
 d9443c01a7336-2f51fef9c98mr33223545ad.51.1797445072956; 
 Wed, 16 Dec 2026 10:17:52 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc6895sm53548475ad.64.2026.12.16.10.17.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:17:52 -0800 (PST)
Date: Wed, 16 Dec 2026 09:44:45 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, stable@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam
 Chen <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v2 1/1] net/nbl: fix mailbox leak on channel setup failure
Message-ID: <20261216094445.66af942b@phoenix.local>
In-Reply-To: <20261216014916.1651098-2-dimon.zhao@nebula-matrix.com>
References: <20261215021958.866961-2-dimon.zhao@nebula-matrix.com>
 <20261216014916.1651098-1-dimon.zhao@nebula-matrix.com>
 <20261216014916.1651098-2-dimon.zhao@nebula-matrix.com>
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

On Wed, 16 Dec 2026 09:49:16 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> If state bitmap initialization fails, channel setup frees the
> channel manager but leaks the allocated mailbox information.
> 
> Free the mailbox on the bitmap initialization failure path.
> 
> Fixes: a1c5ffa13b2c ("net/nbl: add channel layer")
> Cc: stable@dpdk.org
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---

Applied to next-net
