Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E90606A325
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YsdgCj9T
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F2AA3402DF;
	Wed,  9 Dec 2026 22:33:30 +0100 (CET)
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com
 [209.85.214.228])
 by mails.dpdk.org (Postfix) with ESMTPS id 225944028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 22:33:29 +0100 (CET)
Received: by mail-pl1-f228.google.com with SMTP id
 d9443c01a7336-2f041f88577so9571275ad.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 13:33:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796852007; x=1797456807;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dgkiOQtlhyJXMWcfO7FTmBAJVp+aqDK9lo0hNxXg9IA=;
 b=CylXN6fmbADUf+l70GzwRfGuqkv6KoxEjHeAyGOAkPCoZPIBxvBjljI1+YjgMCjIg9
 Joy59HUhK6P8symdX8Nj9XSdo/5PwXYNnZ9D/PfnzJNYml/Kuy2UFYj4es3m7jpgiIaT
 1vFH289UPeDI74PfRebBBX/YuSI/jNQn7qE1JbNlzSr0ChEUqcS4Yq8OsuX4v9n6IuXY
 3EJY/bpLcqSvbdqWFh1VSutxryGBaNLnsh9MlCB4/p8STLJZ6ThtYxcmi8DkI1OmoBUo
 XUGaB8NDBbSweL/pPdNf5mTduhJaHt4r2IInUnC+8DWi6LOZvS5OeGt4yrGFH6jdGFRH
 kxwQ==
X-Gm-Message-State: AB4q+uEmJfXijRs3hOkqWNaE11iUgSqTwl9YMToKE0wTHYC1dFq04hZe
 bjYpkag8bd34sAMkDO3yBmRhxChK7lz5RPHkcpmC+f7/dMChRDPsPefNgV1NKncmDitlZrdMaue
 Hu/MZ2YCaKnWTiYpaRRWzRwL9J4tOlNWi4F2ldYDVfUTd261P4RK70HQ4HUPpjKzjRqxZFEcUe8
 JwK2Mt/xo5VoMpQJ7QxXJ87nwWstw2sC6lEnHSrTpRAsTFkZLIhcyyBP6AW+fCgB0SVkuVKeUbY
 ysS6Q==
X-Gm-Gg: AZFdTZdeTYzkARiNfEMRDvba5oaP7W9t5NivoSkfo0axgjwBHCYKyVRG81cqI9foZ3F
 7mgfWVZljHI4MmhxqGLi93dkeMGl4oWC5C6LhvR3VVYa/G2FrqBFIvWpz/8Jcq4TjXe8HJ86KEn
 NgGCqoQY7yDckn91Eid9Gyz+gHsXDHt+aTMJZz0ux1XosJolACID4iYKEEZvy9oPzkeGqcLiRrp
 E/g9p2TwzW7hx1YoCrAkSFaymdnhoh5apcbo/CuCnVrTixpmWn6Xow6GKzPcY2u/sDzzHly13b+
 zzQxYDOjkVnJuvhz+9P2VuN0QcG5+ZMHYX3dYHFlrW11PngbSmRR2qz0zkEvwph2vAeW7w2bgF+
 GzA/CG54+Qwuf3Np5V1gaYrI/NB1CCXkWMyZyPrVGww0eKMDRZ8+NFluiZ1k31uNe/CpM0LYP6S
 F7eqm0HreTqBAoPoDGRYj/0KBZNnpaEfPFFtCkllZtlBTd6Q==
X-Received: by 2002:a17:90b:270e:b0:3b0:aaa3:ce8c with SMTP id
 98e67ed59e1d1-3b86f2f2377mr4165534a91.14.1796852007120; 
 Wed, 09 Dec 2026 13:33:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b89f745461sm85107a91.1.2026.12.09.13.33.26
 for <dev@dpdk.org>
 (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
 Wed, 09 Dec 2026 13:33:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-c50c9af44d6so27340666b.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 13:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1796852005; x=1797456805; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dgkiOQtlhyJXMWcfO7FTmBAJVp+aqDK9lo0hNxXg9IA=;
 b=YsdgCj9T7IybQt4StA6kmjJXUygJNFFfxKllLEZwJxMkfsonduUFK2XKjl6QU0KMLM
 Z9BnbzFoE/7sY+Bdm/YcuXCbi6MMato7Vg27aHsCx8e+7qIYpqy4YWeJkMaEpnSdJ45J
 Wibpy8gTaAL6DDeCByVNBYKjD6a1bZEuMQfz0=
X-Received: by 2002:a17:907:7295:b0:c48:a838:c17e with SMTP id
 a640c23a62f3a-c55ac760232mr43435066b.14.1796852004762; 
 Wed, 09 Dec 2026 13:33:24 -0800 (PST)
X-Received: by 2002:a17:907:7295:b0:c48:a838:c17e with SMTP id
 a640c23a62f3a-c55ac760232mr43433766b.14.1796852004137; Wed, 09 Dec 2026
 13:33:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
 <20261208230338.1352062-52-stephen@networkplumber.org>
In-Reply-To: <20261208230338.1352062-52-stephen@networkplumber.org>
From: Kishore Padmanabha <kishore.padmanabha@broadcom.com>
Date: Wed, 9 Dec 2026 16:33:06 -0500
X-Gm-Features: Aa3M54oCYYMM-obq_Adg9vh90oQaGonW3XGI-gMFz0xb6EvtfxQuyfSoinZYdOM
Message-ID: <CA+BST0n18-xsCKNku_K=ttk=TzBk+E2hoNbDm3nCASBXU7R8CQ@mail.gmail.com>
Subject: Re: [PATCH v6 51/68] net/bnxt: use kvargs numeric helpers
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, Ajit Khaparde <ajit.khaparde@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="0000000000007a5a3106623a3525"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000007a5a3106623a3525
Content-Type: multipart/alternative; boundary="0000000000006bcbc906623a35be"

--0000000000006bcbc906623a35be
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:05=E2=80=AFPM Stephen Hemminger <stephen@networkpl=
umber.org>
wrote:

> All fourteen handlers repeat the same open coded conversion, testing
> errno for ERANGE without ever clearing it first. A stale ERANGE left by
> earlier code therefore rejects a valid value, and the test only fires at
> all when the result happens to be ULONG_MAX.
>
> The per-argument range checks are left as they are, since they carry the
> documented limits for each devarg.
>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
>
Acked-by: Kishore Padmanabha <kishore.padmanabha@broadcom.com>

> ---
>  drivers/net/bnxt/bnxt_ethdev.c | 106 ++++++++++-----------------------
>  1 file changed, 32 insertions(+), 74 deletions(-)
>
> diff --git a/drivers/net/bnxt/bnxt_ethdev.c
> b/drivers/net/bnxt/bnxt_ethdev.c
> index fc417cda07..696a5a9ab8 100644
> --- a/drivers/net/bnxt/bnxt_ethdev.c
> +++ b/drivers/net/bnxt/bnxt_ethdev.c
> @@ -5850,8 +5850,7 @@ bnxt_parse_devarg_flow_xstat(__rte_unused const cha=
r
> *key,
>                              const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long flow_xstat;
> -       char *end =3D NULL;
> +       uint64_t flow_xstat;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -5859,9 +5858,7 @@ bnxt_parse_devarg_flow_xstat(__rte_unused const cha=
r
> *key,
>                 return -EINVAL;
>         }
>
> -       flow_xstat =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (flow_xstat =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &flow_xstat) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to flow_xstat
> devarg.");
>                 return -EINVAL;
> @@ -5885,8 +5882,7 @@ bnxt_parse_devarg_max_num_kflows(__rte_unused const
> char *key,
>                                         const char *value, void
> *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long max_num_kflows;
> -       char *end =3D NULL;
> +       uint64_t max_num_kflows;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -5894,9 +5890,7 @@ bnxt_parse_devarg_max_num_kflows(__rte_unused const
> char *key,
>                 return -EINVAL;
>         }
>
> -       max_num_kflows =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -               (max_num_kflows =3D=3D ULONG_MAX && errno =3D=3D ERANGE))=
 {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &max_num_kflows) < 0=
)
> {
>                 PMD_DRV_LOG_LINE(ERR,
>                         "Invalid parameter passed to max_num_kflows
> devarg.");
>                 return -EINVAL;
> @@ -5910,8 +5904,8 @@ bnxt_parse_devarg_max_num_kflows(__rte_unused const
> char *key,
>
>         bp->max_num_kflows =3D max_num_kflows;
>         if (bp->max_num_kflows)
> -               PMD_DRV_LOG_LINE(INFO, "max_num_kflows set as %ldK.",
> -                               max_num_kflows);
> +               PMD_DRV_LOG_LINE(INFO, "max_num_kflows set as %uK.",
> +                               (unsigned int)max_num_kflows);
>
>         return 0;
>  }
> @@ -5921,8 +5915,7 @@ bnxt_parse_devarg_cqe_mode(__rte_unused const char
> *key,
>                            const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long cqe_mode;
> -       char *end =3D NULL;
> +       uint64_t cqe_mode;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -5931,9 +5924,7 @@ bnxt_parse_devarg_cqe_mode(__rte_unused const char
> *key,
>                 return -EINVAL;
>         }
>
> -       cqe_mode =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (cqe_mode =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &cqe_mode) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to cqe-mode "
>                             "devargs.");
> @@ -5958,8 +5949,7 @@ bnxt_parse_devarg_app_instance_id(__rte_unused cons=
t
> char *key,
>                                   const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long app_instance_id;
> -       char *end =3D NULL;
> +       uint64_t app_instance_id;
>
>         if (!opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -5967,9 +5957,7 @@ bnxt_parse_devarg_app_instance_id(__rte_unused cons=
t
> char *key,
>                 return -EINVAL;
>         }
>
> -       app_instance_id =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (app_instance_id =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &app_instance_id) <
> 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                                  "Invalid parameter passed to instance
> devargs");
>                 return -EINVAL;
> @@ -5992,8 +5980,7 @@ bnxt_parse_devarg_app_id(__rte_unused const char
> *key,
>                                  const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long app_id;
> -       char *end =3D NULL;
> +       uint64_t app_id;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6002,9 +5989,7 @@ bnxt_parse_devarg_app_id(__rte_unused const char
> *key,
>                 return -EINVAL;
>         }
>
> -       app_id =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (app_id =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &app_id) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to app_id "
>                             "devargs.");
> @@ -6028,8 +6013,7 @@ bnxt_parse_devarg_ieee_1588(__rte_unused const char
> *key,
>                             const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long ieee_1588;
> -       char *end =3D NULL;
> +       uint64_t ieee_1588;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6038,9 +6022,7 @@ bnxt_parse_devarg_ieee_1588(__rte_unused const char
> *key,
>                 return -EINVAL;
>         }
>
> -       ieee_1588 =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (ieee_1588 =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &ieee_1588) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to ieee_1588 "
>                             "devargs.");
> @@ -6072,8 +6054,7 @@ bnxt_parse_devarg_rep_is_pf(__rte_unused const char
> *key,
>                             const char *value, void *opaque_arg)
>  {
>         struct bnxt_representor *vfr_bp =3D opaque_arg;
> -       unsigned long rep_is_pf;
> -       char *end =3D NULL;
> +       uint64_t rep_is_pf;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6081,9 +6062,7 @@ bnxt_parse_devarg_rep_is_pf(__rte_unused const char
> *key,
>                 return -EINVAL;
>         }
>
> -       rep_is_pf =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep_is_pf =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep_is_pf) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to rep_is_pf
> devargs.");
>                 return -EINVAL;
> @@ -6109,8 +6088,7 @@ bnxt_parse_devarg_rep_based_pf(__rte_unused const
> char *key,
>                                const char *value, void *opaque_arg)
>  {
>         struct bnxt_representor *vfr_bp =3D opaque_arg;
> -       unsigned long rep_based_pf;
> -       char *end =3D NULL;
> +       uint64_t rep_based_pf;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6119,9 +6097,7 @@ bnxt_parse_devarg_rep_based_pf(__rte_unused const
> char *key,
>                 return -EINVAL;
>         }
>
> -       rep_based_pf =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep_based_pf =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep_based_pf) < 0) =
{
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to rep_based_pf "
>                             "devargs.");
> @@ -6147,8 +6123,7 @@ bnxt_parse_devarg_rep_q_r2f(__rte_unused const char
> *key,
>                             const char *value, void *opaque_arg)
>  {
>         struct bnxt_representor *vfr_bp =3D opaque_arg;
> -       unsigned long rep_q_r2f;
> -       char *end =3D NULL;
> +       uint64_t rep_q_r2f;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6157,9 +6132,7 @@ bnxt_parse_devarg_rep_q_r2f(__rte_unused const char
> *key,
>                 return -EINVAL;
>         }
>
> -       rep_q_r2f =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep_q_r2f =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep_q_r2f) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to rep_q_r2f "
>                             "devargs.");
> @@ -6184,8 +6157,7 @@ bnxt_parse_devarg_rep_q_f2r(__rte_unused const char
> *key,
>                             const char *value, void *opaque_arg)
>  {
>         struct bnxt_representor *vfr_bp =3D opaque_arg;
> -       unsigned long rep_q_f2r;
> -       char *end =3D NULL;
> +       uint64_t rep_q_f2r;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6194,9 +6166,7 @@ bnxt_parse_devarg_rep_q_f2r(__rte_unused const char
> *key,
>                 return -EINVAL;
>         }
>
> -       rep_q_f2r =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep_q_f2r =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep_q_f2r) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to rep_q_f2r "
>                             "devargs.");
> @@ -6221,8 +6191,7 @@ bnxt_parse_devarg_rep_fc_r2f(__rte_unused const cha=
r
> *key,
>                              const char *value, void *opaque_arg)
>  {
>         struct bnxt_representor *vfr_bp =3D opaque_arg;
> -       unsigned long rep_fc_r2f;
> -       char *end =3D NULL;
> +       uint64_t rep_fc_r2f;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6231,9 +6200,7 @@ bnxt_parse_devarg_rep_fc_r2f(__rte_unused const cha=
r
> *key,
>                 return -EINVAL;
>         }
>
> -       rep_fc_r2f =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep_fc_r2f =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep_fc_r2f) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to rep_fc_r2f "
>                             "devargs.");
> @@ -6248,7 +6215,7 @@ bnxt_parse_devarg_rep_fc_r2f(__rte_unused const cha=
r
> *key,
>
>         vfr_bp->flags |=3D BNXT_REP_FC_R2F_VALID;
>         vfr_bp->rep_fc_r2f =3D rep_fc_r2f;
> -       PMD_DRV_LOG_LINE(INFO, "rep-fc-r2f =3D %lu", rep_fc_r2f);
> +       PMD_DRV_LOG_LINE(INFO, "rep-fc-r2f =3D %u", (unsigned
> int)rep_fc_r2f);
>
>         return 0;
>  }
> @@ -6258,8 +6225,7 @@ bnxt_parse_devarg_rep_fc_f2r(__rte_unused const cha=
r
> *key,
>                              const char *value, void *opaque_arg)
>  {
>         struct bnxt_representor *vfr_bp =3D opaque_arg;
> -       unsigned long rep_fc_f2r;
> -       char *end =3D NULL;
> +       uint64_t rep_fc_f2r;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6268,9 +6234,7 @@ bnxt_parse_devarg_rep_fc_f2r(__rte_unused const cha=
r
> *key,
>                 return -EINVAL;
>         }
>
> -       rep_fc_f2r =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep_fc_f2r =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep_fc_f2r) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                             "Invalid parameter passed to rep_fc_f2r "
>                             "devargs.");
> @@ -6285,7 +6249,7 @@ bnxt_parse_devarg_rep_fc_f2r(__rte_unused const cha=
r
> *key,
>
>         vfr_bp->flags |=3D BNXT_REP_FC_F2R_VALID;
>         vfr_bp->rep_fc_f2r =3D rep_fc_f2r;
> -       PMD_DRV_LOG_LINE(INFO, "rep-fc-f2r =3D %lu", rep_fc_f2r);
> +       PMD_DRV_LOG_LINE(INFO, "rep-fc-f2r =3D %u", (unsigned
> int)rep_fc_f2r);
>
>         return 0;
>  }
> @@ -6295,8 +6259,7 @@ bnxt_parse_devarg_representor_mode(__rte_unused
> const char *key,
>                                    const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long rep;
> -       char *end =3D NULL;
> +       uint64_t rep;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6304,9 +6267,7 @@ bnxt_parse_devarg_representor_mode(__rte_unused
> const char *key,
>                 return -EINVAL;
>         }
>
> -       rep =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                                  "Invalid param passed to rep mode in
> devargs");
>                 return -EINVAL;
> @@ -6324,8 +6285,7 @@ bnxt_parse_devarg_scalar_mode(__rte_unused const
> char *key,
>                               const char *value, void *opaque_arg)
>  {
>         struct bnxt *bp =3D opaque_arg;
> -       unsigned long rep;
> -       char *end =3D NULL;
> +       uint64_t rep;
>
>         if (!value || !opaque_arg) {
>                 PMD_DRV_LOG_LINE(ERR,
> @@ -6333,9 +6293,7 @@ bnxt_parse_devarg_scalar_mode(__rte_unused const
> char *key,
>                 return -EINVAL;
>         }
>
> -       rep =3D strtoul(value, &end, 10);
> -       if (end =3D=3D NULL || *end !=3D '\0' ||
> -           (rep =3D=3D ULONG_MAX && errno =3D=3D ERANGE)) {
> +       if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &rep) < 0) {
>                 PMD_DRV_LOG_LINE(ERR,
>                                  "Invalid param passed to scalar mode in
> devargs");
>                 return -EINVAL;
> --
> 2.53.0
>
>

--0000000000006bcbc906623a35be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><div dir=3D"ltr"><div dir=3D"lt=
r"><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail=
_attr">On Tue, Dec 8, 2026 at 6:05=E2=80=AFPM Stephen Hemminger &lt;<a href=
=3D"mailto:stephen@networkplumber.org" target=3D"_blank">stephen@networkplu=
mber.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex">All fourteen handlers repeat the same open coded conversion, testin=
g<br>
errno for ERANGE without ever clearing it first. A stale ERANGE left by<br>
earlier code therefore rejects a valid value, and the test only fires at<br=
>
all when the result happens to be ULONG_MAX.<br>
<br>
The per-argument range checks are left as they are, since they carry the<br=
>
documented limits for each devarg.<br>
<br>
Signed-off-by: Stephen Hemminger &lt;<a href=3D"mailto:stephen@networkplumb=
er.org" target=3D"_blank">stephen@networkplumber.org</a>&gt;<br></blockquot=
e><div><span style=3D"font-family:Calibri;font-size:11pt;background-color:t=
ransparent">Acked-by:=C2=A0Kishore
Padmanabha &lt;<a href=3D"mailto:kishore.padmanabha@broadcom.com">kishore.p=
admanabha@broadcom.com</a>&gt;</span>=C2=A0</div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">
---<br>
=C2=A0drivers/net/bnxt/bnxt_ethdev.c | 106 ++++++++++----------------------=
-<br>
=C2=A01 file changed, 32 insertions(+), 74 deletions(-)<br>
<br>
diff --git a/drivers/net/bnxt/bnxt_ethdev.c b/drivers/net/bnxt/bnxt_ethdev.=
c<br>
index fc417cda07..696a5a9ab8 100644<br>
--- a/drivers/net/bnxt/bnxt_ethdev.c<br>
+++ b/drivers/net/bnxt/bnxt_ethdev.c<br>
@@ -5850,8 +5850,7 @@ bnxt_parse_devarg_flow_xstat(__rte_unused const char =
*key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long flow_xstat;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t flow_xstat;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -5859,9 +5858,7 @@ bnxt_parse_devarg_flow_xstat(__rte_unused const char =
*key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0flow_xstat =3D strtoul(value, &amp;end, 10);<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(flow_xstat =3D=3D ULONG_MAX &amp=
;&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;flow_xstat) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to flow_xstat devar=
g.&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
@@ -5885,8 +5882,7 @@ bnxt_parse_devarg_max_num_kflows(__rte_unused const c=
har *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const ch=
ar *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long max_num_kflows;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t max_num_kflows;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -5894,9 +5890,7 @@ bnxt_parse_devarg_max_num_kflows(__rte_unused const c=
har *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0max_num_kflows =3D strtoul(value, &amp;end, 10)=
;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(max_num_kflows =3D=
=3D ULONG_MAX &amp;&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;max_num_kflows) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;Invalid parameter passed to max_num_kflows devarg.&quot;);=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
@@ -5910,8 +5904,8 @@ bnxt_parse_devarg_max_num_kflows(__rte_unused const c=
har *key,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bp-&gt;max_num_kflows =3D max_num_kflows;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (bp-&gt;max_num_kflows)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PMD_DRV_LOG_LINE(IN=
FO, &quot;max_num_kflows set as %ldK.&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max_num_kflows);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0PMD_DRV_LOG_LINE(IN=
FO, &quot;max_num_kflows set as %uK.&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned int)max_num_kflows);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0}<br>
@@ -5921,8 +5915,7 @@ bnxt_parse_devarg_cqe_mode(__rte_unused const char *k=
ey,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long cqe_mode;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t cqe_mode;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -5931,9 +5924,7 @@ bnxt_parse_devarg_cqe_mode(__rte_unused const char *k=
ey,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0cqe_mode =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(cqe_mode =3D=3D ULONG_MAX &amp;&=
amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;cqe_mode) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to cqe-mode &quot;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -5958,8 +5949,7 @@ bnxt_parse_devarg_app_instance_id(__rte_unused const =
char *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *value, void *opaq=
ue_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long app_instance_id;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t app_instance_id;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -5967,9 +5957,7 @@ bnxt_parse_devarg_app_instance_id(__rte_unused const =
char *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0app_instance_id =3D strtoul(value, &amp;end, 10=
);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(app_instance_id =3D=3D ULONG_MAX=
 &amp;&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;app_instance_id) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Invalid parameter passed=
 to instance devargs&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
@@ -5992,8 +5980,7 @@ bnxt_parse_devarg_app_id(__rte_unused const char *key=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void *opaqu=
e_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long app_id;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t app_id;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6002,9 +5989,7 @@ bnxt_parse_devarg_app_id(__rte_unused const char *key=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0app_id =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(app_id =3D=3D ULONG_MAX &amp;&am=
p; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;app_id) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to app_id &quot;<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6028,8 +6013,7 @@ bnxt_parse_devarg_ieee_1588(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long ieee_1588;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t ieee_1588;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6038,9 +6022,7 @@ bnxt_parse_devarg_ieee_1588(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ieee_1588 =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(ieee_1588 =3D=3D ULONG_MAX &amp;=
&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;ieee_1588) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to ieee_1588 &quot;=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6072,8 +6054,7 @@ bnxt_parse_devarg_rep_is_pf(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt_representor *vfr_bp =3D opaque_arg;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep_is_pf;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep_is_pf;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6081,9 +6062,7 @@ bnxt_parse_devarg_rep_is_pf(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep_is_pf =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep_is_pf =3D=3D ULONG_MAX &amp;=
&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep_is_pf) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to rep_is_pf devarg=
s.&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
@@ -6109,8 +6088,7 @@ bnxt_parse_devarg_rep_based_pf(__rte_unused const cha=
r *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void *opaque_arg)<=
br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt_representor *vfr_bp =3D opaque_arg;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep_based_pf;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep_based_pf;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6119,9 +6097,7 @@ bnxt_parse_devarg_rep_based_pf(__rte_unused const cha=
r *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep_based_pf =3D strtoul(value, &amp;end, 10);<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep_based_pf =3D=3D ULONG_MAX &a=
mp;&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep_based_pf) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to rep_based_pf &qu=
ot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6147,8 +6123,7 @@ bnxt_parse_devarg_rep_q_r2f(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt_representor *vfr_bp =3D opaque_arg;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep_q_r2f;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep_q_r2f;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6157,9 +6132,7 @@ bnxt_parse_devarg_rep_q_r2f(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep_q_r2f =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep_q_r2f =3D=3D ULONG_MAX &amp;=
&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep_q_r2f) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to rep_q_r2f &quot;=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6184,8 +6157,7 @@ bnxt_parse_devarg_rep_q_f2r(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt_representor *vfr_bp =3D opaque_arg;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep_q_f2r;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep_q_f2r;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6194,9 +6166,7 @@ bnxt_parse_devarg_rep_q_f2r(__rte_unused const char *=
key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep_q_f2r =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep_q_f2r =3D=3D ULONG_MAX &amp;=
&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep_q_f2r) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to rep_q_f2r &quot;=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6221,8 +6191,7 @@ bnxt_parse_devarg_rep_fc_r2f(__rte_unused const char =
*key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt_representor *vfr_bp =3D opaque_arg;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep_fc_r2f;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep_fc_r2f;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6231,9 +6200,7 @@ bnxt_parse_devarg_rep_fc_r2f(__rte_unused const char =
*key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep_fc_r2f =3D strtoul(value, &amp;end, 10);<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep_fc_r2f =3D=3D ULONG_MAX &amp=
;&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep_fc_r2f) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to rep_fc_r2f &quot=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6248,7 +6215,7 @@ bnxt_parse_devarg_rep_fc_r2f(__rte_unused const char =
*key,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 vfr_bp-&gt;flags |=3D BNXT_REP_FC_R2F_VALID;<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 vfr_bp-&gt;rep_fc_r2f =3D rep_fc_r2f;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0PMD_DRV_LOG_LINE(INFO, &quot;rep-fc-r2f =3D %lu=
&quot;, rep_fc_r2f);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0PMD_DRV_LOG_LINE(INFO, &quot;rep-fc-r2f =3D %u&=
quot;, (unsigned int)rep_fc_r2f);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0}<br>
@@ -6258,8 +6225,7 @@ bnxt_parse_devarg_rep_fc_f2r(__rte_unused const char =
*key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt_representor *vfr_bp =3D opaque_arg;=
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep_fc_f2r;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep_fc_f2r;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6268,9 +6234,7 @@ bnxt_parse_devarg_rep_fc_f2r(__rte_unused const char =
*key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep_fc_f2r =3D strtoul(value, &amp;end, 10);<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep_fc_f2r =3D=3D ULONG_MAX &amp=
;&amp; errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep_fc_f2r) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;Invalid parameter passed to rep_fc_f2r &quot=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 &quot;devargs.&quot;);<br>
@@ -6285,7 +6249,7 @@ bnxt_parse_devarg_rep_fc_f2r(__rte_unused const char =
*key,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 vfr_bp-&gt;flags |=3D BNXT_REP_FC_F2R_VALID;<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 vfr_bp-&gt;rep_fc_f2r =3D rep_fc_f2r;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0PMD_DRV_LOG_LINE(INFO, &quot;rep-fc-f2r =3D %lu=
&quot;, rep_fc_f2r);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0PMD_DRV_LOG_LINE(INFO, &quot;rep-fc-f2r =3D %u&=
quot;, (unsigned int)rep_fc_f2r);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
=C2=A0}<br>
@@ -6295,8 +6259,7 @@ bnxt_parse_devarg_representor_mode(__rte_unused const=
 char *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *value, void=
 *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6304,9 +6267,7 @@ bnxt_parse_devarg_representor_mode(__rte_unused const=
 char *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep =3D=3D ULONG_MAX &amp;&amp; =
errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Invalid param passed to =
rep mode in devargs&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
@@ -6324,8 +6285,7 @@ bnxt_parse_devarg_scalar_mode(__rte_unused const char=
 *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *value, void *opaque_arg)<br>
=C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct bnxt *bp =3D opaque_arg;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long rep;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint64_t rep;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!value || !opaque_arg) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
@@ -6333,9 +6293,7 @@ bnxt_parse_devarg_scalar_mode(__rte_unused const char=
 *key,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rep =3D strtoul(value, &amp;end, 10);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (end =3D=3D NULL || *end !=3D &#39;\0&#39; |=
|<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(rep =3D=3D ULONG_MAX &amp;&amp; =
errno =3D=3D ERANGE)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_kvargs_to_uint(value, 0, UINT32_MAX, &a=
mp;rep) &lt; 0) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 PMD_DRV_LOG_LINE(ER=
R,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;Invalid param passed to =
scalar mode in devargs&quot;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br>
-- <br>
2.53.0<br>
<br>
</blockquote></div></div>
</div>

--0000000000006bcbc906623a35be--

--0000000000007a5a3106623a3525
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGpzCCBI+g
AwIBAgIMTxuM8PbwRQIs9uJeMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTIxOFoXDTI3MDYyMTEzNTIxOFowgekxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzETMBEGA1UEBBMKUGFkbWFuYWJoYTEQMA4GA1UEKhMHS2lzaG9yZTEWMBQGA1UEChMNQlJP
QURDT00gSU5DLjEoMCYGA1UEAwwfa2lzaG9yZS5wYWRtYW5hYmhhQGJyb2FkY29tLmNvbTEuMCwG
CSqGSIb3DQEJARYfa2lzaG9yZS5wYWRtYW5hYmhhQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcN
AQEBBQADggEPADCCAQoCggEBALtFWP+ax39qiJZsJuukdoqMyp0GWGaJ6MdaHvAxXWiEY5zmTiVU
QnpmNYp5SO1Cd1cBqDB0dcelQbiQ1qh+lnlUchJLR63y0ysUvUNvqV493q8+pHCm/2jPb0/R9rec
/jxwM9jaPAVkhGBwvudSfOAQlMPORtAHZyLHKFINcsNfLrGP/3lx+zj30v5tmDN7isOLWos7Jm/U
qRdC7UuUiXgX7q8xXd1MQlA95O73IY/Qb/y0ChEjGPb+U1wr+OsAWJ5fcjQXA/ffBb2GmMp9OUOs
wVNq8iHfie9nzNaaRw+yoyn0ovoiq2W3Q6r+U53ha/lz0itqCrJZN+G0MFf+cX8CAwEAAaOCAeMw
ggHfMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggr
BgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1l
Y2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2Ny
NnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGg
MgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5
LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWlt
ZWNhMjAyMy5jcmwwKgYDVR0RBCMwIYEfa2lzaG9yZS5wYWRtYW5hYmhhQGJyb2FkY29tLmNvbTAT
BgNVHSUEDDAKBggrBgEFBQcDBDAfBgNVHSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNV
HQ4EFgQURIyot+ZP/mdwQsofZexqAvOm5pMwDQYJKoZIhvcNAQELBQADggIBAKc5gYnhyTf+f6cm
kAHy1a4cLIWou43yaS+M/r69Pv44EVYvHxqt0mMvKh3U40Y+pHKph+VCjdoINKCd1SaqAFIqqEO4
XHWrFi3QAI3snUB6spPIoHN/srAcpX9tdrnAlyK593pq+H+mTMoFIGBP/oc8XCtaDgHp37rpuK9Q
qhF9h5cEJWgShmD7/Q02YydW3jsioy8HdTUD9fib1fRwiSc9uGq8JV5NJsYiJsi9FUz7kTUPohO0
h6U9tRUVmAf9gPbU46rin9By5X4Lt1jKge5O0vFEawCTr/pLmDcIf7CqRZfBoNalKOsBDovoeAOf
pXmQzQEMhnaf93MvbFvZaxC9Ir92DR45BH42xZuLKcQVUsqyLKwC6kEZg81AnZsRAUVpMvqiGbVb
hZnabsHragNY7Br3VCA2OaWk9yRRjt1UwzfIEEMNWqZeQzzAqKIR3XdXIrqAUlMQOX42tSV9FaIv
PSmR3uaH2M0/bRtz4TE1qRuTsLlr+XEGMxHssK7u7+WYM7EGF3ueZLcE7WmnwXEFli5Y5QX0SnmT
W8uDQvdvRdxXg4lkBLyifOudYTP3fULjpD6RWQPFlUPlh8F5QQEdKlfKW94rGD+O0u4sWi/msZw0
6VTvZ6C2BbUMJAo7coFff48NkW2xfICC8Kn1eU1eiWCrPSAls8STm9q25wOQMYICVzCCAlMCAQEw
YjBSMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xv
YmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0EgMjAyMwIMTxuM8PbwRQIs9uJeMA0GCWCGSAFlAwQCAQUA
oIHHMC8GCSqGSIb3DQEJBDEiBCDh03PrG2cDtqzON+2zrf8xcXq+bvy6P8RZZfbyaIOMIDAYBgkq
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMDkyMTMzMjVaMFwGCSqG
SIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZI
hvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQAPEzYObyPH
ReSYyYKK2KamLN/EN4wg7/OLeyHlZ5eVpe11RZdvQY7W3vLlrviubnbiu9cpsz0eIL/azv38+5ux
bUYJSkuIT0Ilbf2yTer8HCWWGu5/SdS1LG1IOJAK/XBykh04/ZrSEv2uDFAZOIQXbsO4+OqeMbM1
nyao17Q9aQKbRTFxx2geWwZbLXgHFR18VZ/A+E2m+Jopa/UJ2nXpmaQLggvQ8s1p+hspp49yAxUA
LiKhgvvE2D19UQbu6zNDeJRJMQAE5zJYB5O7VF5/6AqSniO22LTCoh5DL2+NWXDHnbqyhYRFm0Y2
MmNINBCzKngbTkTaO1zy4sK8OtUK
--0000000000007a5a3106623a3525--
