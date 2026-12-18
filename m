Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069B8606A31D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 00:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nMt742/+
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 021C7402B0;
	Fri, 18 Dec 2026 01:18:28 +0100 (CET)
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by mails.dpdk.org (Postfix) with ESMTPS id BDFDB40283
 for <dev@dpdk.org>; Fri, 18 Dec 2026 01:18:26 +0100 (CET)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso224746966b.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 16:18:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797553106; cv=none;
 d=google.com; s=arc-20260327;
 b=V0LiW7ZFepx2p7mksHsRP9P76/jMrHXoOs3oCJRz8MYbDmH14o7lMlW+tvIeEaW7XZ
 BRjVbXSk/ULwxMNL63I7NkEfj+6kIPZiVlZjnZktJB0OepS18VGKjSrIJQgf7XTv3CtT
 BwEIyrzcZmsajHACU9NLURWoT+ri9u+YZSxax07+I8R2oNiLxjmlkRlPLr9VMBiT4wwu
 vjweS5vwXOf7n9rWeKQpIhdQ2yLgelmvRvgWuZ/XnHsxxE6b3See6iiB0zYMeYTp9zZ+
 HvzBHuXkI38SAAk7dn7V6ELARqro7KkXjSP0pasQKb3ODUq1gbLbKI7tuVO0fRdJ378o
 QOoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ew9GWEocrDb2+57PN9K81MjKKgueo+oZf4dgxbrd/R8=;
 fh=t33Egyn4DAOwVRnwraldPtDjoBFAjogf3LzpsEMwxHQ=;
 b=EcvaZvLgfgD9eup37VdZx+UFiZGLVpg4Jkdcgjg75PkGV7AAQbr1agp8Kq3FO7pc60
 glqCsghODXcX3h3fd8bGptsNVbWIGBvQVwtbPis3GPFLzfO0JojBtPA/bIaVLx9n8VGw
 xg+L7KlKE4yt9p0ugbGFumdTOyNwL5rYAb+ferjE1XU6/DYzYdGGTemvamwYSIlP7o/N
 SjpVUhnQd4i/o2QRTTSbd0dG6wd9wBzs22HHZoV7uu3rV6N2jqBVT5SIZglp4DyLQI7q
 YirvPA+7rF9a217ofh4eEnn88qKOwFYu9DaPfhQMsE51/KAgJ3nZhmIeEp4Vq/JtoBu2
 KUjg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797553106; x=1798157906; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ew9GWEocrDb2+57PN9K81MjKKgueo+oZf4dgxbrd/R8=;
 b=nMt742/+XRNTnykbmYaN4+yQOdQKiTWCEdVlwImA2qVL3fkUVuJRkICkHFjUDrRKLF
 l8LOX7H53l5sU9KsJ1r0zJbRcWsveJg5KpkZz4O+YuY+AB+r7I45CNhfl7tyvelQLHmW
 Vthg4fOTPsI6xM3AIdA1mhFm2vDzZjXe+s4ruYhjLMuWvMnI/f78jiFgdME5Ok49cwUx
 7bSgqge7J+x/kRUg5AKaCYUF3ysh/NY2c7QnBOHWveMOaqGF8JAJGkuBWT3Pr6CBtw9l
 nmSj/u2UQNFdtBnu/+qiIe9lbcFkeEiHgpZBBIXjTze6tIXiuezXkYohwlAzc2B2r3Wv
 V7CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797553106; x=1798157906;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ew9GWEocrDb2+57PN9K81MjKKgueo+oZf4dgxbrd/R8=;
 b=1SdeB0Vj3M9LropwcWJiR8n4DSE++xc9lvYfNzAU1bWFgg/UxRyRC3j4qN6v7AnRm6
 wTiuMh7am70/S/oLRv0AlI2c83/Up1SfSyNRFkoJSQ7z0aM6F6ejYKn8iG5zfq8CSt+p
 vLER2GKXMGOh++5IXZa7uTZeXe/lVGzm1wJ/cmHq+GpgD74YG3gJ6m1KiYgZnIUBlSLi
 +gZNrawSZXoZU/epu0YP4oHU4Mxa70Luo09VYSxnDSeRbYuPqtb6t/mZnhp7c0izlps0
 nYoskgOvTM0otah/85XpuDeY3xVzeZMoYOzoK2kdGWDLG2dHfTdTtOIeb+UfKb6ClZWa
 TFUw==
X-Gm-Message-State: AB4q+uFXPXm0l0r+fi4OBNwCNWR12dpG5CbA7MkH86VGGbbVK2+2Rl8/
 hCzq51nbKK2Ab66WMNEaZvgGZiBUT2QoSfisflDM/en9myjwxHdOFVyPwv8dAr2E1w/eZ7yDL68
 NAq9cYVc35nDvNmitFkb0cl0hcMLqCIKqkJctxTOp3DJglHilyvcQCUm9
X-Gm-Gg: AZFdTZcePAUi8h5ONs8xxpxANcj0mr+AxTZRVL831PbVMMSnMZyEiZir+3wT2jOJEAj
 FwqcPx4rlJGofJrROAUdCIy1GIUmZBckhlRK5ftiIkzHAqe+S5xTkPlCZVXMjbb7aZvU0InP0kv
 P/zV+d/IhIdd9HpHD63S37T4ctVhx58s0p2rGa0swaa6ogkYbr8dYtODbiiSPF98zydDdsBSQss
 k9ob9v3XdtSxmXFdjllLbB1jxFCsFZp/wKUJXc3c0Xyk2dnzEdbUtfSUmiryeN/LpjFiiwqgNYm
 bhUcTlpO+Da3esX60l3MK5HPDXeYTgCF7Hen5TnvAzVUrMotPeGJE8EE3o0sRBLiz92vT/z9/L6
 aQ/aFEIKx5uYlMYQh+qbTbNmGAX+A+v/FIovYKI236ZDcYoR8EY8VZl4ty5VxKkNt2nWgtaQ8MB
 rdsxPJFDIKqCS6
X-Received: by 2002:a17:907:658d:b0:c55:8c17:379c with SMTP id
 a640c23a62f3a-c56bf445897mr25816466b.2.1797553105799; Thu, 17 Dec 2026
 16:18:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
 <20261217202845.1535754-11-stephen@networkplumber.org>
In-Reply-To: <20261217202845.1535754-11-stephen@networkplumber.org>
From: Joshua Washington <joshwash@google.com>
Date: Thu, 17 Dec 2026 16:18:13 -0800
X-Gm-Features: Aa3M54ofC32nak7T2tNwuT9HgHN2Bal4tcktY0o_0SG0NF-3rt6lQOODbxL8wkM
Message-ID: <CALuQH+XtrovQRXbNPdwhW_9oxzHdNjcCOLAebBqXmNDCTVEUiw@mail.gmail.com>
Subject: Re: [PATCH v2 10/22] net/gve: remove redundant flow argument checks
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:28=E2=80=AFPM Stephen Hemminger
<stephen@networkplumber.org> wrote:
>
> The checking of flow API args is now done in ethdev.
>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Reviewed-by: Joshua Washington <joshwash@google.com>
> ---
>  drivers/net/gve/gve_flow_rule.c | 20 --------------------
>  1 file changed, 20 deletions(-)
>
> diff --git a/drivers/net/gve/gve_flow_rule.c b/drivers/net/gve/gve_flow_r=
ule.c
> index aec039c32b..108ec70daf 100644
> --- a/drivers/net/gve/gve_flow_rule.c
> +++ b/drivers/net/gve/gve_flow_rule.c
> @@ -11,12 +11,6 @@ static int
>  gve_validate_flow_attr(const struct rte_flow_attr *attr,
>                        struct rte_flow_error *error)
>  {
> -       if (attr =3D=3D NULL) {
> -               rte_flow_error_set(error, EINVAL,
> -                               RTE_FLOW_ERROR_TYPE_ATTR, NULL,
> -                               "Invalid flow attribute");
> -               return -EINVAL;
> -       }
>         if (attr->egress || attr->transfer) {
>                 rte_flow_error_set(error, EINVAL,
>                                 RTE_FLOW_ERROR_TYPE_ATTR, attr,
> @@ -167,13 +161,6 @@ gve_validate_and_parse_flow_pattern(const struct rte=
_flow_item pattern[],
>         enum rte_flow_item_type l3_type =3D RTE_FLOW_ITEM_TYPE_VOID;
>         enum rte_flow_item_type l4_type =3D RTE_FLOW_ITEM_TYPE_VOID;
>
> -       if (pattern =3D=3D NULL) {
> -               rte_flow_error_set(error, EINVAL,
> -                               RTE_FLOW_ERROR_TYPE_ITEM_NUM, NULL,
> -                               "Invalid flow pattern");
> -               return -EINVAL;
> -       }
> -
>         for (; item->type !=3D RTE_FLOW_ITEM_TYPE_END; item++) {
>                 if (item->last) {
>                         /* Last and range are not supported as match crit=
eria. */
> @@ -336,13 +323,6 @@ gve_validate_and_parse_flow_actions(struct rte_eth_d=
ev *dev,
>         const struct rte_flow_action *action =3D actions;
>         int num_queue_actions =3D 0;
>
> -       if (actions =3D=3D NULL) {
> -               rte_flow_error_set(error, EINVAL,
> -                                  RTE_FLOW_ERROR_TYPE_ACTION_NUM, NULL,
> -                                  "Invalid flow actions");
> -               return -EINVAL;
> -       }
> -
>         while (action->type !=3D RTE_FLOW_ACTION_TYPE_END) {
>                 switch (action->type) {
>                 case RTE_FLOW_ACTION_TYPE_VOID:
> --
> 2.53.0
>

Thanks!
