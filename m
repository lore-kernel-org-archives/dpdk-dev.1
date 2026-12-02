Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D084606A329
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:47 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 50794402ED;
	Wed,  2 Dec 2026 09:51:44 +0100 (CET)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 3E6CF402D9
 for <dev@dpdk.org>; Wed,  2 Dec 2026 09:51:43 +0100 (CET)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b4d07494b0so133483227b3.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 00:51:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796201502; cv=none;
 d=google.com; s=arc-20260327;
 b=sJ22LcmfmaxOeh+oXgdMCevYOq+fZLmL6Hc898qcnh3VmQ1rQbjG79j7/7qus5cUkk
 q7x7s/CwEBKaxxVWOZ32K2KYJqrPQXtBXUuYC4Eu91oYGvQZBRh09eMbXDWqgy63ZKTf
 NzORcC/BZtYJossE4ayUhxkVB+YsTfLCeDJrjv5rA6jmUKQuzG4+1EALWZxLSM/THO18
 dlHqkgKqJLf96BqsUQgd79A2QsInhJ7v3lpMyHfx6F3BN4+1VCpY4Y9igwHv1vJP/ewU
 n2yWV3duqFqDcW+7wSDGcCTU3XsWvZfJk6wHzKOH/DiulMUiSIQFG2oVR9ELPdZudGft
 MuYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version;
 bh=p7BH0voyOZgnztgwnrIbsBf3jWgeFuee63D356At5MU=;
 fh=ne4qPjmXvxKoVtTsJa21uXC/SDZs/YWGD4u+YbM+gEU=;
 b=ilOlQiyJCTDV0xLWsIn/uAIMqCWIapPiLhY6MRJSy5sMbUjSx+d5sJiuhAmFHZksN6
 5BFFHpQAsX6XwBH2p0P9BAGhRGZQeGrBtzAZddqaQ3wNd3UiRj5nZ/10RpbV6tSsNlgP
 e5aDp3InqdN108pJaxup1r4UNaxs2j2yVY0UmjgpKxf2+eIweI641RzDTa7qFYdQ5DOm
 8bV49laDaGFPFP7STsOJgw9MDKYjQGmD3BoNu6KHr8XCtyJ+DiYWQkCtYCbFajD67uoo
 6ZVK7Au20IJLfNtvwEQn7yD5mFmJ40jLdAOvqdN8r2FfrC7lXZIupmEu6X6VGJfCuIG9
 262A==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201502; x=1796806302;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p7BH0voyOZgnztgwnrIbsBf3jWgeFuee63D356At5MU=;
 b=d9avj5+e5mJ78t47cx9xsfCBv+Z/18SEc1SZXqpyDEA9DGzozEEawLZ6vAk80U1kS6
 tUef5m1B0BiIeo18B2p+3+10ZLWRZflolaIZLMEETNXLFg1MisfniEbLRzakMmQOsemI
 t7JynE4vn6JuyJGJqhAgtYVL56SKYoPyXZa7Zngekd8w3fu3JFEiAA3G30eLwtC6j6gq
 rv/f17l9zVw+zW1LNAyTEnKCgatMvai0g1T+a+nujlbB0e6KXVUM9e13sfZli8tybh4b
 osNkTTmgGfuczqBTh0KFGmeDMpmd9lG/bptEAH2v04jJ9Op9Oyi8zT2hOgMvcwtt/zoZ
 wdWw==
X-Gm-Message-State: APuU4Z+seE0DT7JjaMm0UFriieMH4b5XV02gAhbPgbIbednjisSkREhF
 qyyA2P7VqAgr9cZ+zYPqipiCtrSnm4/cMPsh203PxS+xxGuO4yMCtdU7khcISA1ekuclv1XKt+Q
 X3sHQeonLWKMcpJ8ytsb+m+/4dPNFnYY=
X-Gm-Gg: AZFdTZe/gJfedUX604PTbKJeDPLenI5oT/laxg0N1RWFUiowaLqqj6jVpN/vYKcijvB
 81bUR+1pWnyS/rd5zcDvfTKVk3VYEi8S/AUlZRzwTa6WOUmeLvTG8zLQ4jBBMK5Sek09UkadFLd
 yFHifF6MYeqf4HLd8LakAOsDMMHY86Q12fcfVuqzqcQeIZ7jGS3lO5vByN9PM1qeJSjXyOQwZf+
 cG083cZV4/0UUZgJSMcbnD23/6/UjYx2yoVYfdbtO3AYCRo7VLX07xov3cLskV7A4LOsdGBP2GH
 NbeoNKiqQgiRbHstbuhRmnFmsH/+bdEHYGqvsA1A0f6wHZeWtcggsJZtNH5LI/VqTph5AAVWR1r
 tlT5YlHtkLOExTZZTDzUyji4oN8sigBdjuEML61JksDksCyJ3vTQ6VKlqdOxL01paJKSWJMv9IJ
 UBFmEFTFQJ5gGRQL6mq92uJrsSlpozfrEY8tm9dpTiK6ypO2A=
X-Received: by 2002:a05:690e:e82:b0:67b:f25f:2bfa with SMTP id
 956f58d0204a3-67dec509421mr15732583d50.51.1796201501813; Wed, 02 Dec 2026
 00:51:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201231324.722109-1-rsanford2@gmail.com>
In-Reply-To: <20261201231324.722109-1-rsanford2@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
Date: Wed, 2 Dec 2026 09:51:30 +0100
X-Gm-Features: Aa3M54pVWTN7vy49XegHgHxIg4qjogbRXYtgPooN8BaJNVkhxFk6wW-iaXhqo9s
Message-ID: <CAHHRULUREdXW7zfFyb0t2pY26Pc=e5CWYpVeEUZO5xPTPoZ02A@mail.gmail.com>
Subject: Re: [PATCH] fib6: fix tbl8 over-reservation for sibling prefixes
To: Robert Sanford <rsanford2@gmail.com>
Cc: dev@dpdk.org, vladimir.medvedkin@intel.com, 
 Robert Sanford <rsanford@akamai.com>, stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 12:13=E2=80=AFAM Robert Sanford <rsanford2@gmail.com=
> wrote:
>
> From: Robert Sanford <rsanford@akamai.com>
>
> count_empty_levels() treats the tbl8 levels from
> RTE_ALIGN_CEIL(parent depth, 8) to RTE_ALIGN_CEIL(depth, 8) as the
> node's own. When the parent depth is a multiple of 8 and the node has a
> sibling, the sibling already occupies the level at the parent depth,
> and the node counts it again. Each such ADD reserves one tbl8 group too
> many, so ADD fails with -ENOSPC while groups are still free.
>
> For example, 2001:db8:aa00::/48 and 2001:db8:aa80::/48 sit below a /40
> branch node and use three tbl8 groups, but four are reserved. On a real
> table of 921,787 IPv6 prefixes, 1,553,579 groups were reserved for
> 1,495,269 used.
>
> Skip the level at the parent depth when the node has a sibling. DEL
> runs the same count before it removes the node, so ADD and DEL stay
> balanced.
>
> Fixes: 7ff51847e270 ("fib6: fix tbl8 reservation drift in trie")
> Cc: stable@dpdk.org
>
> Signed-off-by: Robert Sanford <rsanford@akamai.com>
> ---
>  app/test/test_fib6.c    | 128 ++++++++++++++++++++++++++++++++++++++++
>  lib/fib/trie.c          |   7 +++
>  lib/rib/rib6_internal.h |   4 ++
>  lib/rib/rte_rib6.c      |   9 +++
>  4 files changed, 148 insertions(+)
>
> diff --git a/app/test/test_fib6.c b/app/test/test_fib6.c
> index 7204047941..ecc7b588ce 100644
> --- a/app/test/test_fib6.c
> +++ b/app/test/test_fib6.c
> @@ -31,6 +31,9 @@ static int32_t test_drift_compression(void);
>  static int32_t test_drift_multilevel(void);
>  static int32_t test_drift_stress(void);
>  static int32_t test_drift_tight_pool(void);
> +static int32_t test_sibling_branch(void);
> +static int32_t test_sibling_tbl24(void);
> +static int32_t test_sibling_route(void);
>  static int32_t test_tbl8_install_peak(void);
>  static int32_t test_tbl8_install_peak_dq(void);
>  static int32_t test_tbl8_dq_modify(void);
> @@ -1034,6 +1037,128 @@ test_drift_tight_pool(void)
>         return TEST_SUCCESS;
>  }
>
> +/*
> + * Two /48 siblings that differ in bit 41 sit below a /40 branch node an=
d
> + * share the tbl8 groups for bits 25-32, 33-40 and 41-48: three in all. =
The
> + * second /48 must not reserve the /40 level again.
> + */
> +static int32_t
> +test_sibling_branch(void)
> +{
> +       struct rte_fib6_conf config =3D { 0 };
> +       struct rte_fib6 *fib;
> +       struct rte_ipv6_addr left =3D RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, =
0, 0, 0, 0);
> +       struct rte_ipv6_addr right =3D RTE_IPV6(0x2001, 0xdb8, 0xaa80, 0,=
 0, 0, 0, 0);
> +       int ret;
> +
> +       config.max_routes =3D 16;
> +       config.rib_ext_sz =3D 0;
> +       config.default_nh =3D 0;
> +       config.type =3D RTE_FIB6_TRIE;
> +       config.trie.nh_sz =3D RTE_FIB6_TRIE_4B;
> +       config.trie.num_tbl8 =3D 3;
> +
> +       fib =3D rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
> +       RTE_TEST_ASSERT(fib !=3D NULL, "Failed to create FIB\n");
> +
> +       ret =3D rte_fib6_add(fib, &left, 48, 1);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "ADD left /48 failed (ret=3D%d)\n",=
 ret);
> +       ret =3D rte_fib6_add(fib, &right, 48, 2);
> +       RTE_TEST_ASSERT(ret =3D=3D 0,
> +               "ADD right /48 spuriously failed (ret=3D%d)\n", ret);
> +       ret =3D rte_fib6_delete(fib, &left, 48);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /48 failed (ret=3D%d)\n",=
 ret);
> +       ret =3D rte_fib6_add(fib, &left, 48, 1);
> +       RTE_TEST_ASSERT(ret =3D=3D 0,
> +               "Re-ADD left /48 spuriously failed (ret=3D%d)\n", ret);
> +       ret =3D rte_fib6_delete(fib, &right, 48);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL right /48 failed (ret=3D%d)\n"=
, ret);
> +       ret =3D rte_fib6_delete(fib, &left, 48);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /48 failed (ret=3D%d)\n",=
 ret);
> +
> +       rte_fib6_free(fib);
> +       return TEST_SUCCESS;
> +}
> +
> +/*
> + * Two /32 siblings that differ in bit 25 sit below a /24 branch node an=
d
> + * share the one tbl8 group for bits 25-32.
> + */
> +static int32_t
> +test_sibling_tbl24(void)
> +{
> +       struct rte_fib6_conf config =3D { 0 };
> +       struct rte_fib6 *fib;
> +       struct rte_ipv6_addr left =3D RTE_IPV6(0x2001, 0x0d00, 0, 0, 0, 0=
, 0, 0);
> +       struct rte_ipv6_addr right =3D RTE_IPV6(0x2001, 0x0d80, 0, 0, 0, =
0, 0, 0);
> +       int ret;
> +
> +       config.max_routes =3D 16;
> +       config.rib_ext_sz =3D 0;
> +       config.default_nh =3D 0;
> +       config.type =3D RTE_FIB6_TRIE;
> +       config.trie.nh_sz =3D RTE_FIB6_TRIE_4B;
> +       config.trie.num_tbl8 =3D 1;
> +
> +       fib =3D rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
> +       RTE_TEST_ASSERT(fib !=3D NULL, "Failed to create FIB\n");
> +
> +       ret =3D rte_fib6_add(fib, &left, 32, 1);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "ADD left /32 failed (ret=3D%d)\n",=
 ret);
> +       ret =3D rte_fib6_add(fib, &right, 32, 2);
> +       RTE_TEST_ASSERT(ret =3D=3D 0,
> +               "ADD right /32 spuriously failed (ret=3D%d)\n", ret);
> +       ret =3D rte_fib6_delete(fib, &left, 32);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /32 failed (ret=3D%d)\n",=
 ret);
> +       ret =3D rte_fib6_delete(fib, &right, 32);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL right /32 failed (ret=3D%d)\n"=
, ret);
> +
> +       rte_fib6_free(fib);
> +       return TEST_SUCCESS;
> +}
> +
> +/*
> + * A /40 route with two /48 children that differ in bit 41: the children=
 share
> + * the tbl8 group for bits 41-48 below the /40, three groups in all.
> + */
> +static int32_t
> +test_sibling_route(void)
> +{
> +       struct rte_fib6_conf config =3D { 0 };
> +       struct rte_fib6 *fib;
> +       struct rte_ipv6_addr parent =3D RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0=
, 0, 0, 0, 0);
> +       struct rte_ipv6_addr left =3D RTE_IPV6(0x2001, 0xdb8, 0xaa00, 0, =
0, 0, 0, 0);
> +       struct rte_ipv6_addr right =3D RTE_IPV6(0x2001, 0xdb8, 0xaa80, 0,=
 0, 0, 0, 0);
> +       int ret;
> +
> +       config.max_routes =3D 16;
> +       config.rib_ext_sz =3D 0;
> +       config.default_nh =3D 0;
> +       config.type =3D RTE_FIB6_TRIE;
> +       config.trie.nh_sz =3D RTE_FIB6_TRIE_4B;
> +       config.trie.num_tbl8 =3D 3;
> +
> +       fib =3D rte_fib6_create(__func__, SOCKET_ID_ANY, &config);
> +       RTE_TEST_ASSERT(fib !=3D NULL, "Failed to create FIB\n");
> +
> +       ret =3D rte_fib6_add(fib, &parent, 40, 1);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "ADD /40 failed (ret=3D%d)\n", ret)=
;
> +       ret =3D rte_fib6_add(fib, &left, 48, 2);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "ADD left /48 failed (ret=3D%d)\n",=
 ret);
> +       ret =3D rte_fib6_add(fib, &right, 48, 3);
> +       RTE_TEST_ASSERT(ret =3D=3D 0,
> +               "ADD right /48 spuriously failed (ret=3D%d)\n", ret);
> +       ret =3D rte_fib6_delete(fib, &left, 48);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL left /48 failed (ret=3D%d)\n",=
 ret);
> +       ret =3D rte_fib6_delete(fib, &right, 48);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL right /48 failed (ret=3D%d)\n"=
, ret);
> +       ret =3D rte_fib6_delete(fib, &parent, 40);
> +       RTE_TEST_ASSERT(ret =3D=3D 0, "DEL /40 failed (ret=3D%d)\n", ret)=
;
> +
> +       rte_fib6_free(fib);
> +       return TEST_SUCCESS;
> +}
> +
>  /*
>   * Byte-aligned prefixes must not take a temporary tbl8: a /32 fits a po=
ol of
>   * one, a /24 and a /16 still fit once the pool is full, and the /32 can=
 be
> @@ -1292,6 +1417,9 @@ static struct unit_test_suite fib6_fast_tests =3D {
>         TEST_CASE(test_drift_multilevel),
>         TEST_CASE(test_drift_stress),
>         TEST_CASE(test_drift_tight_pool),
> +       TEST_CASE(test_sibling_branch),
> +       TEST_CASE(test_sibling_tbl24),
> +       TEST_CASE(test_sibling_route),
>         TEST_CASE(test_tbl8_install_peak),
>         TEST_CASE(test_tbl8_install_peak_dq),
>         TEST_CASE(test_tbl8_dq_modify),
> diff --git a/lib/fib/trie.c b/lib/fib/trie.c
> index 871bb923ab..bfc230f0f6 100644
> --- a/lib/fib/trie.c
> +++ b/lib/fib/trie.c
> @@ -592,6 +592,13 @@ count_empty_levels(const struct rte_rib6_node *node)
>         parent =3D rte_rib6_get_parent(node);
>         if (parent !=3D NULL) {
>                 rte_rib6_get_depth(parent, &parent_depth);
> +               /*
> +                * A sibling shares the first parent_depth bits and is lo=
nger,
> +                * so it already occupies the level at a byte-aligned par=
ent
> +                * depth: count from the next one.
> +                */
> +               if (rte_rib6_node_has_sibling(node))
> +                       parent_depth++;
>                 parent_depth =3D RTE_MAX(parent_depth, 24);
>         }
>
> diff --git a/lib/rib/rib6_internal.h b/lib/rib/rib6_internal.h
> index 6d5218a08f..2b4b76abe9 100644
> --- a/lib/rib/rib6_internal.h
> +++ b/lib/rib/rib6_internal.h
> @@ -15,6 +15,10 @@ __rte_internal
>  bool
>  rte_rib6_node_has_children(const struct rte_rib6_node *node);
>
> +__rte_internal
> +bool
> +rte_rib6_node_has_sibling(const struct rte_rib6_node *node);
> +
>  __rte_internal
>  struct rte_rib6_node *
>  rte_rib6_get_parent(const struct rte_rib6_node *node);
> diff --git a/lib/rib/rte_rib6.c b/lib/rib/rte_rib6.c
> index 808aac79ce..847bd95319 100644
> --- a/lib/rib/rte_rib6.c
> +++ b/lib/rib/rte_rib6.c
> @@ -432,6 +432,15 @@ rte_rib6_node_has_children(const struct rte_rib6_nod=
e *node)
>         return node->left !=3D NULL || node->right !=3D NULL;
>  }
>
> +RTE_EXPORT_INTERNAL_SYMBOL(rte_rib6_node_has_sibling)
> +bool
> +rte_rib6_node_has_sibling(const struct rte_rib6_node *node)
> +{
> +       const struct rte_rib6_node *parent =3D node->parent;
> +
> +       return parent !=3D NULL && parent->left !=3D NULL && parent->righ=
t !=3D NULL;
> +}
> +
>  RTE_EXPORT_INTERNAL_SYMBOL(rte_rib6_get_parent)
>  struct rte_rib6_node *
>  rte_rib6_get_parent(const struct rte_rib6_node *node)
> --
> 2.34.1
>

Reviewed-by: Maxime Leroy <maxime@leroys.fr>
Tested-by: Maxime Leroy <maxime@leroys.fr>
