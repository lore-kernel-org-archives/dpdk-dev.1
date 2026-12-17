Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FC2606A685
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VLl3hbeZ
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5854E4042E;
	Thu, 17 Dec 2026 18:01:30 +0100 (CET)
Received: from mail-dy1-x1364.google.com (mail-dy1-x1364.google.com
 [IPv6:2607:f8b0:4864:20::1364])
 by mails.dpdk.org (Postfix) with ESMTPS id 09487402C4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 18:01:29 +0100 (CET)
Received: by mail-dy1-x1364.google.com with SMTP id
 5a478bee46e88-33fb4680717so36508eec.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 09:01:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526887; x=1798131687;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lZFGus3LxnkUUFT7auXicyFekt9QoSNwOcT0b1rvi1c=;
 b=0VUiku1C9BFVOfui0VX78XbMwKVbOfSOzSz8V1Xc3EQ/w2fSM04hm60LeLNEsuFR2W
 z8ToniQtAqQMbcq36UXYYkJIOVhkhqOUH0Y7z1XpC7vEkBcdaduq9mUGVeamrgO2Jq1D
 BR0kWVtCZAslqocfxKd09nZPfsuF5BsKJj0XWqbWck1jaQmiXpGdXob3cwLTcXyND1g7
 +MZodhODeeXjAe6yMn8Q8cRRvv/opDLUfPpXBZA3NDxZ2Bj2KHhqGqgyuRx8amArXleK
 NmsgkfuruCzsjqYZb9HEuaXx/CH+EzbXKb+/SipcDwuY9vqzcX88Pw5huQqdaTDIByFW
 nr2g==
X-Gm-Message-State: AB4q+uGh7jL7Iz0UsrwjM4Cjr8gh8l4Bf5Iz/HUA2CnSJjqtdId+y7hr
 /AWwUaFhnXrMzrmqFoEbsdoQ+7HcJ8aMuQ7LWUfUZkloZWTSMrXzt8itmpufyK46U+xzYwEeSGh
 hf81Y9EKCjTLqgxI5MunMqWOxSisIWBNAK/prghpoJILcaoVr//WWSoIyFXOnZTRVNlIMkcHj3a
 ArQYMvsB82AM9Te2uxPIDXM5teVuzUO1aHpgp1Edwh8peldLV4ocAgS5rOLh78q71fOSA8Er+Ra
 RXnXA==
X-Gm-Gg: AZFdTZf+9flg5Lfy7CJzMY60je8Lf04Z9i6TuLPajcgREqLzyvuE19UlugL+KQ/S3CP
 mqnIGcknWUm86Snt82cMJ8ZcQkF8j4NiqMpQZVlSXqdEueX0p0Nq+KN5NXRRh0Gainl6pMxJyQp
 93txFxUB31Pej9sCGt4du0h+Dg/0O3GefFlRh/bhX43uXtCJIX2wYYvKiC6AphUmTHG/hpgxA2Z
 nbDuYmf+mOkGHigbR5o/zIG5IW0zsz8NzEoYXvZBDahy1H4ScSF0Aw5ZaSG9tL0vjGiTe8HTy8x
 0o202F+CcFKsnoNtkBJh0HZHGReO8cj2BcDgA+SptTrGptoP5TFSJZtoiTCPPshBbV+VZewqngK
 vimn8r4oRSaRch478/jmH5LOmjJ3EQX4+dedKabGOnJf+DH0qop2hzH+83vQ8OUeQ5tzeV+5+XW
 Xf0Wg6FjJ493ioDI//AgurijIg+pte85F7S2rvvC3ToocmVH4Ozf6LoA==
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr3202036eec.28.1797526886832; 
 Thu, 17 Dec 2026 09:01:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
 by smtp-relay.gmail.com with ESMTPS id
 5a478bee46e88-38a418b5f0asm867830eec.6.2026.12.17.09.01.26
 for <dev@dpdk.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 17 Dec 2026 09:01:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6bc4889feefso833441a12.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 09:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1797526885; x=1798131685; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lZFGus3LxnkUUFT7auXicyFekt9QoSNwOcT0b1rvi1c=;
 b=VLl3hbeZJ1WqB47W9yBHJf7gMu6WvBr8491IG0Hy3qQen22R8rySFhHCz0wA+pEfpj
 91C4E6qhrm892rNMaLigStVp8SEZ0sa0zFA3tNJVrfvRIXYeZFuYGMF6cuO3I3VRtW48
 4I0EXUqreGCEWnwG+4X3RNZVSkS9ak8u50o5k=
X-Received: by 2002:a05:6402:42c8:b0:6ba:92c4:2314 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd01mr1477907a12.11.1797526884849; 
 Thu, 17 Dec 2026 09:01:24 -0800 (PST)
X-Received: by 2002:a05:6402:42c8:b0:6ba:92c4:2314 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd01mr1477888a12.11.1797526884377; Thu, 17 Dec 2026
 09:01:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
 <20261211184829.1063545-3-stephen@networkplumber.org>
In-Reply-To: <20261211184829.1063545-3-stephen@networkplumber.org>
From: Kishore Padmanabha <kishore.padmanabha@broadcom.com>
Date: Thu, 17 Dec 2026 12:01:07 -0500
X-Gm-Features: Aa3M54r_71s0PlXU8gbqLP4-xh593b0Fhfn5x3Ce9KdOI7rcJ0YEhlzQj-AWMN8
Message-ID: <CA+BST0mrgcORT60nLj2nS=uL=coaWutCe1+BYi7SjSDPm46YYA@mail.gmail.com>
Subject: Re: [PATCH v7 02/69] net/bnxt: propagate devargs parsing errors
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, stable@dpdk.org, Ajit Khaparde <ajit.khaparde@broadcom.com>, 
 Lance Richardson <lance.richardson@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="00000000000076fcf00662d75720"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000076fcf00662d75720
Content-Type: multipart/alternative; boundary="0000000000006b1a710662d75762"

--0000000000006b1a710662d75762
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:48=E2=80=AFPM Stephen Hemminger <
stephen@networkplumber.org> wrote:

> bnxt_parse_dev_args() placed the "err" label immediately after the last
> "goto err", in the middle of the fall-through path, so the jump skipped
> nothing. The seven handlers that follow it ran even when an earlier
> argument had already failed to parse, and their return values were
> discarded, so a bad value in any of them was ignored entirely.
>
> Move the label to just before the kvargs list is freed and check every
> handler, so that parsing stops at the first bad argument.
>
> Fixes: 29ce7059e8e7 ("net/bnxt: check kvargs parsing")
> Cc: stable@dpdk.org
>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
>
Acked-by: Kishore Padmanabha <kishore.padmanabha@broadcom.com>

> ---
>  drivers/net/bnxt/bnxt_ethdev.c | 47 ++++++++++++++++++++++------------
>  1 file changed, 30 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/net/bnxt/bnxt_ethdev.c
> b/drivers/net/bnxt/bnxt_ethdev.c
> index 4ecd2effdf..fc417cda07 100644
> --- a/drivers/net/bnxt/bnxt_ethdev.c
> +++ b/drivers/net/bnxt/bnxt_ethdev.c
> @@ -6379,65 +6379,78 @@ bnxt_parse_dev_args(struct bnxt *bp, struct
> rte_devargs *devargs)
>         if (ret)
>                 goto err;
>
> -err:
>         /*
>          * Handler for "mpc" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,mpc=3D1"
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
> -                          bnxt_parse_devarg_mpc, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,
> +                                bnxt_parse_devarg_mpc, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "app-id" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,app-id=3D1"
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
> -                          bnxt_parse_devarg_app_id, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,
> +                                bnxt_parse_devarg_app_id, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "ieee-1588" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,ieee-1588=3D1"
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
> -                          bnxt_parse_devarg_ieee_1588, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_1588,
> +                                bnxt_parse_devarg_ieee_1588, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "cqe-mode" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,cqe-mode=3D1"
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
> -                          bnxt_parse_devarg_cqe_mode, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE,
> +                                bnxt_parse_devarg_cqe_mode, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "representor" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,representor=3D1"
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
> -                          bnxt_parse_devarg_representor_mode, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESENTOR,
> +                                bnxt_parse_devarg_representor_mode, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "scalar-mode" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,scalar-mode=3D1"
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
> -                          bnxt_parse_devarg_scalar_mode, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_MODE,
> +                                bnxt_parse_devarg_scalar_mode, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "app-instance-id" devarg.
>          * Invoked as for ex: "-a 000:00:0d.0,app-instance-id=3D1"
>          * This argument is required for enabling truflow hot upgrade
> feature.
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
> -                          bnxt_parse_devarg_app_instance_id, bp);
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST_ID,
> +                                bnxt_parse_devarg_app_instance_id, bp);
> +       if (ret)
> +               goto err;
>
>         /*
>          * Handler for "func-error-support" devarg.
>          * Invoked as for ex: "-a 0000:00:0d.0,func-error-support=3D1"
>          * Opt-in only; default is off.
>          */
> -       rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT,
> +       ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERROR_SUPPORT=
,
>                            bnxt_parse_devarg_func_error_support, bp);
> -
> +err:
>         rte_kvargs_free(kvlist);
>         return ret;
>  }
> --
> 2.53.0
>
>

--0000000000006b1a710662d75762
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 11,=
 2026 at 1:48=E2=80=AFPM Stephen Hemminger &lt;<a href=3D"mailto:stephen@ne=
tworkplumber.org">stephen@networkplumber.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">bnxt_parse_dev_args() placed th=
e &quot;err&quot; label immediately after the last<br>
&quot;goto err&quot;, in the middle of the fall-through path, so the jump s=
kipped<br>
nothing. The seven handlers that follow it ran even when an earlier<br>
argument had already failed to parse, and their return values were<br>
discarded, so a bad value in any of them was ignored entirely.<br>
<br>
Move the label to just before the kvargs list is freed and check every<br>
handler, so that parsing stops at the first bad argument.<br>
<br>
Fixes: 29ce7059e8e7 (&quot;net/bnxt: check kvargs parsing&quot;)<br>
Cc: <a href=3D"mailto:stable@dpdk.org" target=3D"_blank">stable@dpdk.org</a=
><br>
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
=C2=A0drivers/net/bnxt/bnxt_ethdev.c | 47 ++++++++++++++++++++++-----------=
-<br>
=C2=A01 file changed, 30 insertions(+), 17 deletions(-)<br>
<br>
diff --git a/drivers/net/bnxt/bnxt_ethdev.c b/drivers/net/bnxt/bnxt_ethdev.=
c<br>
index 4ecd2effdf..fc417cda07 100644<br>
--- a/drivers/net/bnxt/bnxt_ethdev.c<br>
+++ b/drivers/net/bnxt/bnxt_ethdev.c<br>
@@ -6379,65 +6379,78 @@ bnxt_parse_dev_args(struct bnxt *bp, struct rte_dev=
args *devargs)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (ret)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto err;<br>
<br>
-err:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;mpc&quot; devarg.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,mpc=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_MPC,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_mpc, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
MPC,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_mpc, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;app-id&quot; devarg.<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,app-id=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_APP_ID,<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_app_id, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
APP_ID,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_app_id, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;ieee-1588&quot; devar=
g.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,ieee-1588=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_IEEE_158=
8,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_ieee_1588, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
IEEE_1588,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_ieee_1588, bp);<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;cqe-mode&quot; devarg=
.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,cqe-mode=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_CQE_MODE=
,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_cqe_mode, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
CQE_MODE,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_cqe_mode, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;representor&quot; dev=
arg.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,representor=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_REPRESEN=
TOR,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_representor_mode, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
REPRESENTOR,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_representor_mode, =
bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;scalar-mode&quot; dev=
arg.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,scalar-mode=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_SCALAR_M=
ODE,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_scalar_mode, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
SCALAR_MODE,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_scalar_mode, bp);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;app-instance-id&quot;=
 devarg.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 000:00:0d.0=
,app-instance-id=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* This argument is required for enabling =
truflow hot upgrade feature.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARD_APP_INST=
_ID,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_app_instance_id, bp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARD_=
APP_INST_ID,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bnxt_parse_devarg_app_instance_id, b=
p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Handler for &quot;func-error-support&qu=
ot; devarg.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Invoked as for ex: &quot;-a 0000:00:0d.=
0,func-error-support=3D1&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* Opt-in only; default is off.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_kvargs_process(kvlist, BNXT_DEVARG_FUNC_ERR=
OR_SUPPORT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D rte_kvargs_process(kvlist, BNXT_DEVARG_=
FUNC_ERROR_SUPPORT,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0bnxt_parse_devarg_func_error_support, bp);<br>
-<br>
+err:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 rte_kvargs_free(kvlist);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return ret;<br>
=C2=A0}<br>
-- <br>
2.53.0<br>
<br>
</blockquote></div></div>

--0000000000006b1a710662d75762--

--00000000000076fcf00662d75720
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
oIHHMC8GCSqGSIb3DQEJBDEiBCDTnNEs8cqm+wR+zo4btIulMFW6ihfhOFGehuEWkbMxNDAYBgkq
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMTcxNzAxMjVaMFwGCSqG
SIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZI
hvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCvqh8pf9Sa
SICF04YKNkpCmio8T92/5y+9mCUmw8HPpP1tYWN2scUmFaV3Kmk7ws/CFrAgRFe9QoISLBohpilT
ioRnPJsL/U0ZqqbblX3x7bu9yZ589julS+fBoZ42BFoNFrzYgs8H6n98D+l6ULxoa+zlEzyZcy7Y
Jq8htDUs1DJ0n+iMuLrzYn03CL/REa7yO//9iioc53lQzeE9freIAq9f9rMTwCsAoOSN6W3OMw4e
rVqBSsRUzk0yabZTu9bIq/95RQW0Vbwq4VnoprCzLHcAr1Ej1XH9j3SdXGWwjbvcuc6UH39cGEjD
r6ixrQArG76gHcLrMyizGKjNJ7QR
--00000000000076fcf00662d75720--
