Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBCC606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dtlTrWDB
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 35036402C4;
	Thu, 17 Dec 2026 17:59:44 +0100 (CET)
Received: from mail-pg1-x561.google.com (mail-pg1-x561.google.com
 [IPv6:2607:f8b0:4864:20::561])
 by mails.dpdk.org (Postfix) with ESMTPS id B6A0E402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 17:59:42 +0100 (CET)
Received: by mail-pg1-x561.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so418313a12.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 08:59:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526781; x=1798131581;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=m1iZ78PQ7q0dDWQf+bFTLHSXMCIS0JYdmWTuNDxpApQ=;
 b=sSdg6nFTiZOqYMy30IReGrCNsA6HAOK65u4AfjfAwACHpGyAEofislv2T64sinIxU4
 ezQFv1TiuMrvOHV1AclfKzq94pcIwQg+2rOjRnkmIZ8e0wyd0qtnWxdmod4Y0zkFU0J1
 Hvi5RlGUZZ+Lb1Nd212LBX3d9J++AXctLyCsbsImGm1yemCoGeTYijJdLuz7fzfGC0ui
 fXOVTIMZIK1nPjutjjE5c/Wj3eGpeoFGUlogbx5mPUzWV3kqPyv6c70i9foWmii7mfrp
 MReg1Gx66GTrco4vX2pMp5TXSGieS2maMQJyjcqmSKusSoqdGOzvBQRcJEhAx1sppoj3
 yu0w==
X-Gm-Message-State: AB4q+uEl++63BQQOIGY9GqyQcPJQnHWZk+rC62Z9iHuuQf88oQO1GrWA
 +3QKi3u0bGq9LGo1qFZuvHLbyIxCldclgS68VTvUiyH/hMorA6HMkoeRows3KQOzhc5acicm8PK
 8PIecyZjn4shQc0BRpZXMdwduPhXZ23J7MCGUNc5WblmVXBcGfZDa8Nubwqg0uhqUJ4p9M5c/2V
 86GUrnh22Jf0ABHZjZ66hj1ckeZ6pGBkV0wIKxUaep0xC9SHPwcs+mvIg7YFa4bVMxcWscaZ2YI
 TW1sw==
X-Gm-Gg: AZFdTZcwAapvgQ3ic0BuAflpPpu2uV/W++QW/F43bKux42oPb7wm+FIdIZiR3hWeQXM
 CujB/fOiy9p/T3YIJ/HJbDXuXa5wX/4y7Exn9FwSLnYh/vDuZldl9Kx/TWx9xstFuxCnHtAvS+Y
 FjW2DIzuGon6NCHAXHLFOL1OOZR0yOoUkC2S2OenOV6vuwwG9sEjUlSjPzx6jgUOns+rWZ+kpUW
 1hXSXMgHRGkwPhfd6HJfLqOwG24u+0J++2LNxZz9KN1Aa7r2+Y5IfcxQ/fkfbI8+NzQFNz+2iBk
 xRizMR2Q6wlbbaZAQDMIRih3mzbVNq2stOwCLyyw8xmTqqmt5rrMfqzqc5mtysacHxPs+ExrO3k
 lPkn4lVwluWC05fubpZQo4L+x9h8KYXDkLSMRDotDtD9LNn85xcWJOMtA6x5S+4/DEijPQNNlxy
 RDrADmb8D+Hv3UfJtyIfcY7RSXI1YuZG+YJcANCIaZ7T6tqSMjknvpCg==
X-Received: by 2002:a17:90b:4a12:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b97029e867mr1992397a91.45.1797526780898; 
 Thu, 17 Dec 2026 08:59:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b934df640esm3853829a91.1.2026.12.17.08.59.40
 for <dev@dpdk.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 17 Dec 2026 08:59:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-c52763ecaa5so105570266b.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 08:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1797526779; x=1798131579; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m1iZ78PQ7q0dDWQf+bFTLHSXMCIS0JYdmWTuNDxpApQ=;
 b=dtlTrWDBChP1P99eikVoXUHDUjNJ6f0qeebsE3aqYtcWXiAXIPjoBtfHC0cPIl6LWy
 p/dvgMDyLSPqp30yGvw/emQFpQsdYjqWna/4FDGAd3AHIC9Dajf0alFEd9T8UfDFSJhC
 MvvrR4GOeAy/VzojBZC6BqY6/7ELksOmpp2bw=
X-Received: by 2002:a17:907:9482:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c56a35a1f9amr186115066b.15.1797526779006; 
 Thu, 17 Dec 2026 08:59:39 -0800 (PST)
X-Received: by 2002:a17:907:9482:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c56a35a1f9amr186113866b.15.1797526778576; Thu, 17 Dec 2026
 08:59:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261211183019.955767-6-stephen@networkplumber.org>
In-Reply-To: <20261211183019.955767-6-stephen@networkplumber.org>
From: Kishore Padmanabha <kishore.padmanabha@broadcom.com>
Date: Thu, 17 Dec 2026 11:59:21 -0500
X-Gm-Features: Aa3M54rC3HNn9ZcG-F68fZKUaETrzJsM6oSukZwfo40uWkk79rGkL7KWhGZfz_8
Message-ID: <CA+BST0nAg+WrKUVSHZ8EKtvdEcewz6rJsoLir=Wbha4k0mXW9w@mail.gmail.com>
Subject: Re: [PATCH 05/19] net/bnxt: remove redundant flow argument checks
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, Ajit Khaparde <ajit.khaparde@broadcom.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="0000000000002712990662d7516d"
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

--0000000000002712990662d7516d
Content-Type: multipart/alternative; boundary="0000000000001cb7100662d75167"

--0000000000001cb7100662d75167
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:30=E2=80=AFPM Stephen Hemminger <
stephen@networkplumber.org> wrote:

> The checking of flow API args is now done in ethdev.
>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
>
 Acked-by: Kishore Padmanabha <kishore.padmanabha@broadcom.com>

> ---
>  drivers/net/bnxt/bnxt_flow.c | 47 ------------------------------------
>  1 file changed, 47 deletions(-)
>
> diff --git a/drivers/net/bnxt/bnxt_flow.c b/drivers/net/bnxt/bnxt_flow.c
> index 66c2a9bbc1..faa4f47812 100644
> --- a/drivers/net/bnxt/bnxt_flow.c
> +++ b/drivers/net/bnxt/bnxt_flow.c
> @@ -22,42 +22,6 @@
>  #include "bnxt_vnic.h"
>  #include "hsi_struct_def_dpdk.h"
>
> -static int
> -bnxt_flow_args_validate(const struct rte_flow_attr *attr,
> -                       const struct rte_flow_item pattern[],
> -                       const struct rte_flow_action actions[],
> -                       struct rte_flow_error *error)
> -{
> -       if (!pattern) {
> -               rte_flow_error_set(error,
> -                                  EINVAL,
> -                                  RTE_FLOW_ERROR_TYPE_ITEM_NUM,
> -                                  NULL,
> -                                  "NULL pattern.");
> -               return -rte_errno;
> -       }
> -
> -       if (!actions) {
> -               rte_flow_error_set(error,
> -                                  EINVAL,
> -                                  RTE_FLOW_ERROR_TYPE_ACTION_NUM,
> -                                  NULL,
> -                                  "NULL action.");
> -               return -rte_errno;
> -       }
> -
> -       if (!attr) {
> -               rte_flow_error_set(error,
> -                                  EINVAL,
> -                                  RTE_FLOW_ERROR_TYPE_ATTR,
> -                                  NULL,
> -                                  "NULL attribute.");
> -               return -rte_errno;
> -       }
> -
> -       return 0;
> -}
> -
>  static const struct rte_flow_item *
>  bnxt_flow_non_void_item(const struct rte_flow_item *cur)
>  {
> @@ -1758,11 +1722,6 @@ bnxt_flow_validate(struct rte_eth_dev *dev,
>         int ret =3D 0;
>
>         bnxt_acquire_flow_lock(bp);
> -       ret =3D bnxt_flow_args_validate(attr, pattern, actions, error);
> -       if (ret !=3D 0) {
> -               bnxt_release_flow_lock(bp);
> -               return ret;
> -       }
>
>         filter =3D bnxt_get_unused_filter(bp);
>         if (filter =3D=3D NULL) {
> @@ -2037,12 +1996,6 @@ bnxt_flow_create(struct rte_eth_dev *dev,
>         }
>
>         bnxt_acquire_flow_lock(bp);
> -       ret =3D bnxt_flow_args_validate(attr, pattern, actions, error);
> -       if (ret !=3D 0) {
> -               PMD_DRV_LOG_LINE(ERR, "Not a validate flow.");
> -               goto free_flow;
> -       }
> -
>         filter =3D bnxt_get_unused_filter(bp);
>         if (filter =3D=3D NULL) {
>                 rte_flow_error_set(error, ENOSPC,
> --
> 2.53.0
>
>

--0000000000001cb7100662d75167
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBkaXI9Imx0ciI+PGRpdiBkaXI9Imx0ciI+PGJyPjwvZGl2Pjxicj48ZGl2IGNsYXNzPSJn
bWFpbF9xdW90ZSBnbWFpbF9xdW90ZV9jb250YWluZXIiPjxkaXYgZGlyPSJsdHIiIGNsYXNzPSJn
bWFpbF9hdHRyIj5PbiBGcmksIERlYyAxMSwgMjAyNiBhdCAxOjMw4oCvUE0gU3RlcGhlbiBIZW1t
aW5nZXIgJmx0OzxhIGhyZWY9Im1haWx0bzpzdGVwaGVuQG5ldHdvcmtwbHVtYmVyLm9yZyI+c3Rl
cGhlbkBuZXR3b3JrcGx1bWJlci5vcmc8L2E+Jmd0OyB3cm90ZTo8YnI+PC9kaXY+PGJsb2NrcXVv
dGUgY2xhc3M9ImdtYWlsX3F1b3RlIiBzdHlsZT0ibWFyZ2luOjBweCAwcHggMHB4IDAuOGV4O2Jv
cmRlci1sZWZ0OjFweCBzb2xpZCByZ2IoMjA0LDIwNCwyMDQpO3BhZGRpbmctbGVmdDoxZXgiPlRo
ZSBjaGVja2luZyBvZiBmbG93IEFQSSBhcmdzIGlzIG5vdyBkb25lIGluIGV0aGRldi48YnI+DQo8
YnI+DQpTaWduZWQtb2ZmLWJ5OiBTdGVwaGVuIEhlbW1pbmdlciAmbHQ7PGEgaHJlZj0ibWFpbHRv
OnN0ZXBoZW5AbmV0d29ya3BsdW1iZXIub3JnIiB0YXJnZXQ9Il9ibGFuayI+c3RlcGhlbkBuZXR3
b3JrcGx1bWJlci5vcmc8L2E+Jmd0Ozxicj48L2Jsb2NrcXVvdGU+PGRpdj7CoDxzcGFuIHN0eWxl
PSJmb250LWZhbWlseTpDYWxpYnJpO2ZvbnQtc2l6ZToxMXB0O2JhY2tncm91bmQtY29sb3I6dHJh
bnNwYXJlbnQiPkFja2VkLWJ5OsKgS2lzaG9yZQ0KUGFkbWFuYWJoYSAmbHQ7PGEgaHJlZj0ibWFp
bHRvOmtpc2hvcmUucGFkbWFuYWJoYUBicm9hZGNvbS5jb20iPmtpc2hvcmUucGFkbWFuYWJoYUBi
cm9hZGNvbS5jb208L2E+Jmd0Ozwvc3Bhbj48L2Rpdj48YmxvY2txdW90ZSBjbGFzcz0iZ21haWxf
cXVvdGUiIHN0eWxlPSJtYXJnaW46MHB4IDBweCAwcHggMC44ZXg7Ym9yZGVyLWxlZnQ6MXB4IHNv
bGlkIHJnYigyMDQsMjA0LDIwNCk7cGFkZGluZy1sZWZ0OjFleCI+DQotLS08YnI+DQrCoGRyaXZl
cnMvbmV0L2JueHQvYm54dF9mbG93LmMgfCA0NyAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS08YnI+DQrCoDEgZmlsZSBjaGFuZ2VkLCA0NyBkZWxldGlvbnMoLSk8YnI+DQo8YnI+
DQpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvYm54dC9ibnh0X2Zsb3cuYyBiL2RyaXZlcnMvbmV0
L2JueHQvYm54dF9mbG93LmM8YnI+DQppbmRleCA2NmMyYTliYmMxLi5mYWE0ZjQ3ODEyIDEwMDY0
NDxicj4NCi0tLSBhL2RyaXZlcnMvbmV0L2JueHQvYm54dF9mbG93LmM8YnI+DQorKysgYi9kcml2
ZXJzL25ldC9ibnh0L2JueHRfZmxvdy5jPGJyPg0KQEAgLTIyLDQyICsyMiw2IEBAPGJyPg0KwqAj
aW5jbHVkZSAmcXVvdDtibnh0X3ZuaWMuaCZxdW90Ozxicj4NCsKgI2luY2x1ZGUgJnF1b3Q7aHNp
X3N0cnVjdF9kZWZfZHBkay5oJnF1b3Q7PGJyPg0KPGJyPg0KLXN0YXRpYyBpbnQ8YnI+DQotYm54
dF9mbG93X2FyZ3NfdmFsaWRhdGUoY29uc3Qgc3RydWN0IHJ0ZV9mbG93X2F0dHIgKmF0dHIsPGJy
Pg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgY29uc3Qgc3RydWN0IHJ0ZV9m
bG93X2l0ZW0gcGF0dGVybltdLDxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoGNvbnN0IHN0cnVjdCBydGVfZmxvd19hY3Rpb24gYWN0aW9uc1tdLDxicj4NCi3CoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHN0cnVjdCBydGVfZmxvd19lcnJvciAqZXJyb3Ip
PGJyPg0KLXs8YnI+DQotwqAgwqAgwqAgwqBpZiAoIXBhdHRlcm4pIHs8YnI+DQotwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqBydGVfZmxvd19lcnJvcl9zZXQoZXJyb3IsPGJyPg0KLcKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIEVJTlZBTCw8YnI+DQotwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgUlRFX0ZMT1df
RVJST1JfVFlQRV9JVEVNX05VTSw8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgTlVMTCw8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgJnF1b3Q7TlVMTCBwYXR0ZXJuLiZxdW90Oyk7PGJy
Pg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcmV0dXJuIC1ydGVfZXJybm87PGJyPg0KLcKgIMKg
IMKgIMKgfTxicj4NCi08YnI+DQotwqAgwqAgwqAgwqBpZiAoIWFjdGlvbnMpIHs8YnI+DQotwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqBydGVfZmxvd19lcnJvcl9zZXQoZXJyb3IsPGJyPg0KLcKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIEVJTlZBTCw8YnI+
DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgUlRF
X0ZMT1dfRVJST1JfVFlQRV9BQ1RJT05fTlVNLDxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBOVUxMLDxicj4NCi3CoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCAmcXVvdDtOVUxMIGFjdGlvbi4mcXVv
dDspOzxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHJldHVybiAtcnRlX2Vycm5vOzxicj4N
Ci3CoCDCoCDCoCDCoH08YnI+DQotPGJyPg0KLcKgIMKgIMKgIMKgaWYgKCFhdHRyKSB7PGJyPg0K
LcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcnRlX2Zsb3dfZXJyb3Jfc2V0KGVycm9yLDxicj4NCi3C
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBFSU5WQUws
PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IFJURV9GTE9XX0VSUk9SX1RZUEVfQVRUUiw8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgTlVMTCw8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgJnF1b3Q7TlVMTCBhdHRyaWJ1dGUuJnF1
b3Q7KTs8YnI+DQotwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqByZXR1cm4gLXJ0ZV9lcnJubzs8YnI+
DQotwqAgwqAgwqAgwqB9PGJyPg0KLTxicj4NCi3CoCDCoCDCoCDCoHJldHVybiAwOzxicj4NCi19
PGJyPg0KLTxicj4NCsKgc3RhdGljIGNvbnN0IHN0cnVjdCBydGVfZmxvd19pdGVtICo8YnI+DQrC
oGJueHRfZmxvd19ub25fdm9pZF9pdGVtKGNvbnN0IHN0cnVjdCBydGVfZmxvd19pdGVtICpjdXIp
PGJyPg0KwqB7PGJyPg0KQEAgLTE3NTgsMTEgKzE3MjIsNiBAQCBibnh0X2Zsb3dfdmFsaWRhdGUo
c3RydWN0IHJ0ZV9ldGhfZGV2ICpkZXYsPGJyPg0KwqAgwqAgwqAgwqAgaW50IHJldCA9IDA7PGJy
Pg0KPGJyPg0KwqAgwqAgwqAgwqAgYm54dF9hY3F1aXJlX2Zsb3dfbG9jayhicCk7PGJyPg0KLcKg
IMKgIMKgIMKgcmV0ID0gYm54dF9mbG93X2FyZ3NfdmFsaWRhdGUoYXR0ciwgcGF0dGVybiwgYWN0
aW9ucywgZXJyb3IpOzxicj4NCi3CoCDCoCDCoCDCoGlmIChyZXQgIT0gMCkgezxicj4NCi3CoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoGJueHRfcmVsZWFzZV9mbG93X2xvY2soYnApOzxicj4NCi3CoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoHJldHVybiByZXQ7PGJyPg0KLcKgIMKgIMKgIMKgfTxicj4NCjxi
cj4NCsKgIMKgIMKgIMKgIGZpbHRlciA9IGJueHRfZ2V0X3VudXNlZF9maWx0ZXIoYnApOzxicj4N
CsKgIMKgIMKgIMKgIGlmIChmaWx0ZXIgPT0gTlVMTCkgezxicj4NCkBAIC0yMDM3LDEyICsxOTk2
LDYgQEAgYm54dF9mbG93X2NyZWF0ZShzdHJ1Y3QgcnRlX2V0aF9kZXYgKmRldiw8YnI+DQrCoCDC
oCDCoCDCoCB9PGJyPg0KPGJyPg0KwqAgwqAgwqAgwqAgYm54dF9hY3F1aXJlX2Zsb3dfbG9jayhi
cCk7PGJyPg0KLcKgIMKgIMKgIMKgcmV0ID0gYm54dF9mbG93X2FyZ3NfdmFsaWRhdGUoYXR0ciwg
cGF0dGVybiwgYWN0aW9ucywgZXJyb3IpOzxicj4NCi3CoCDCoCDCoCDCoGlmIChyZXQgIT0gMCkg
ezxicj4NCi3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoFBNRF9EUlZfTE9HX0xJTkUoRVJSLCAmcXVv
dDtOb3QgYSB2YWxpZGF0ZSBmbG93LiZxdW90Oyk7PGJyPg0KLcKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgZ290byBmcmVlX2Zsb3c7PGJyPg0KLcKgIMKgIMKgIMKgfTxicj4NCi08YnI+DQrCoCDCoCDC
oCDCoCBmaWx0ZXIgPSBibnh0X2dldF91bnVzZWRfZmlsdGVyKGJwKTs8YnI+DQrCoCDCoCDCoCDC
oCBpZiAoZmlsdGVyID09IE5VTEwpIHs8YnI+DQrCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBydGVf
Zmxvd19lcnJvcl9zZXQoZXJyb3IsIEVOT1NQQyw8YnI+DQotLSA8YnI+DQoyLjUzLjA8YnI+DQo8
YnI+DQo8L2Jsb2NrcXVvdGU+PC9kaXY+PC9kaXY+DQo=
--0000000000001cb7100662d75167--

--0000000000002712990662d7516d
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIIVcQYJKoZIhvcNAQcCoIIVYjCCFV4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0BBwGg
ghLeMIIGqDCCBJCgAwIBAgIQfofDCS7XZu8vIeKo0KeY9DANBgkqhkiG9w0BAQwFADBMMSAwHgYD
VQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBSNjETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UE
AxMKR2xvYmFsU2lnbjAeFw0yMzA0MTkwMzUzNTNaFw0yOTA0MTkwMDAwMDBaMFIxCzAJBgNVBAYT
AkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBS
NiBTTUlNRSBDQSAyMDIzMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAwjAEbSkPcSyn
26Zn9VtoE/xBvzYmNW29bW1pJZ7jrzKwPJm/GakCvy0IIgObMsx9bpFaq30X1kEJZnLUzuE1/hlc
hatYqyORVBeHlv5V0QRSXY4faR0dCkIhXhoGknZ2O0bUJithcN1IsEADNizZ1AJIaWsWbQ4tYEYj
ytEdvfkxz1WtX3SjtecZR+9wLJLt6HNa4sC//QKdjyfr/NhDCzYrdIzAssoXFnp4t+HcMyQTrj0r
pD8KkPj96sy9axzegLbzte7wgTHbWBeJGp0sKg7BAu+G0Rk6teO1yPd75arbCvfY/NaRRQHk6tmG
71gpLdB1ZhP9IcNYyeTKXIgfMh2tVK9DnXGaksYCyi6WisJa1Oa+poUroX2ESXO6o03lVxiA1xyf
G8lUzpUNZonGVrUjhG5+MdY16/6b0uKejZCLbgu6HLPvIyqdTb9XqF4XWWKu+OMDs/rWyQ64v3mv
Sa0te5Q5tchm4m9K0Pe9LlIKBk/gsgfaOHJDp4hYx4wocDr8DeCZe5d5wCFkxoGc1ckM8ZoMgpUc
4pgkQE5ShxYMmKbPvNRPa5YFzbFtcFn5RMr1Mju8gt8J0c+dxYco2hi7dEW391KKxGhv7MJBcc+0
x3FFTnmhU+5t6+CnkKMlrmzyaoeVryRTvOiH4FnTNHtVKUYDsCM0CLDdMNgoxgkCAwEAAaOCAX4w
ggF6MA4GA1UdDwEB/wQEAwIBhjBMBgNVHSUERTBDBggrBgEFBQcDAgYIKwYBBQUHAwQGCisGAQQB
gjcUAgIGCisGAQQBgjcKAwwGCisGAQQBgjcKAwQGCSsGAQQBgjcVBjASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBQAKTaeXHq6D68tUC3boCOFGLCgkjAfBgNVHSMEGDAWgBSubAWjkxPioufi
1xzWx/B/yGdToDB7BggrBgEFBQcBAQRvMG0wLgYIKwYBBQUHMAGGImh0dHA6Ly9vY3NwMi5nbG9i
YWxzaWduLmNvbS9yb290cjYwOwYIKwYBBQUHMAKGL2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5j
b20vY2FjZXJ0L3Jvb3QtcjYuY3J0MDYGA1UdHwQvMC0wK6ApoCeGJWh0dHA6Ly9jcmwuZ2xvYmFs
c2lnbi5jb20vcm9vdC1yNi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUAA4IC
AQCRkUdr1aIDRmkNI5jx5ggapGUThq0KcM2dzpMu314mJne8yKVXwzfKBtqbBjbUNMODnBkhvZcn
bHUStur2/nt1tP3ee8KyNhYxzv4DkI0NbV93JChXipfsan7YjdfEk5vI2Fq+wpbGALyyWBgfy79Y
IgbYWATB158tvEh5UO8kpGpjY95xv+070X3FYuGyeZyIvao26mN872FuxRxYhNLwGHIy38N9ASa1
Q3BTNKSrHrZngadofHglG5W3TMFR11JOEOAUHhUgpbVVvgCYgGA6dSX0y5z7k3rXVyjFOs7KBSXr
dJPKadpl4vqYphH7+P40nzBRcxJHrv5FeXlTrb+drjyXNjZSCmzfkOuCqPspBuJ7vab0/9oeNERg
nz6SLCjLKcDXbMbKcRXgNhFBlzN4OUBqieSBXk80w2Nzx12KvNj758WavxOsXIbX0Zxwo1h3uw75
AI2v8qwFWXNclO8qW2VXoq6kihWpeiuvDmFfSAwRLxwwIjgUuzG9SaQ+pOomuaC7QTKWMI0hL0b4
mEPq9GsPPQq1UmwkcYFJ/Z4I93DZuKcXmKMmuANTS6wxwIEw8Q5MQ6y9fbJxGEOgOgYL4QIqNULb
5CYPnt2LeiIiEnh8Uuh8tawqSjnR0h7Bv5q4mgo3L1Z9QQuexUntWD96t4o0q1jXWLyrpgP7Zcnu
CzCCBYMwggNroAMCAQICDkXmuwODM8OFZUjm/0VRMA0GCSqGSIb3DQEBDAUAMEwxIDAeBgNVBAsT
F0dsb2JhbFNpZ24gUm9vdCBDQSAtIFI2MRMwEQYDVQQKEwpHbG9iYWxTaWduMRMwEQYDVQQDEwpH
bG9iYWxTaWduMB4XDTE0MTIxMDAwMDAwMFoXDTM0MTIxMDAwMDAwMFowTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjYxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wggIiMA0GCSqGSIb3DQEBAQUAA4ICDwAwggIKAoICAQCVB+hzymb57BTKezz3DQjxtEUL
LIK0SMbrWzyug7hBkjMUpG9/6SrMxrCIa8W2idHGsv8UzlEUIexK3RtaxtaH7k06FQbtZGYLkoDK
RN5zlE7zp4l/T3hjCMgSUG1CZi9NuXkoTVIaihqAtxmBDn7EirxkTCEcQ2jXPTyKxbJm1ZCatzEG
xb7ibTIGph75ueuqo7i/voJjUNDwGInf5A959eqiHyrScC5757yTu21T4kh8jBAHOP9msndhfuDq
jDyqtKT285VKEgdt/Yyyic/QoGF3yFh0sNQjOvddOsqi250J3l1ELZDxgc1Xkvp+vFAEYzTfa5MY
vms2sjnkrCQ2t/DvthwTV5O23rL44oW3c6K4NapF8uCdNqFvVIrxclZuLojFUUJEFZTuo8U4lptO
TloLR/MGNkl3MLxxN+Wm7CEIdfzmYRY/d9XZkZeECmzUAk10wBTt/Tn7g/JeFKEEsAvp/u6P4W4L
sgizYWYJarEGOmWWWcDwNf3J2iiNGhGHcIEKqJp1HZ46hgUAntuA1iX53AWeJ1lMdjlb6vmlodiD
D9H/3zAR+YXPM0j1ym1kFCx6WE/TSwhJxZVkGmMOeT31s4zKWK2cQkV5bg6HGVxUsWW2v4yb3BPp
DW+4LtxnbsmLEbWEFIoAGXCDeZGXkdQaJ783HjIH2BRjPChMrwIDAQABo2MwYTAOBgNVHQ8BAf8E
BAMCAQYwDwYDVR0TAQH/BAUwAwEB/zAdBgNVHQ4EFgQUrmwFo5MT4qLn4tcc1sfwf8hnU6AwHwYD
VR0jBBgwFoAUrmwFo5MT4qLn4tcc1sfwf8hnU6AwDQYJKoZIhvcNAQEMBQADggIBAIMl7ejR/ZVS
zZ7ABKCRaeZc0ITe3K2iT+hHeNZlmKlbqDyHfAKK0W63FnPmX8BUmNV0vsHN4hGRrSMYPd3hckSW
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
oIHHMC8GCSqGSIb3DQEJBDEiBCDcI49i33P5JY3hjzjO80fzCiS4PPyHOJMjRT6kOmzLjzAYBgkq
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMTcxNjU5MzlaMFwGCSqG
SIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZI
hvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQADJqocf7RT
k8ZSqBap2ruZTLBnlGA2DnVyfsxEOKKRVlbuOsMiETe4Uv9lBWtF4XeJrwbt6Ks7xrKHNm86XUW8
PL0+cFKVzb1lezrx45wsdEWPTVyUvYoE24JakG5I5DmSf3KPjgEOrwYrPJOKyVlv+/YyQRG2IPOk
xLIr4pYO50eP9BC4SJhshL7/40r2BgwyxEFvlVn6RMwNrMC2VTl9U65Xf2R3AVyRQxGu/w3RnZ5/
1aC7Rd3U+NXVYKE1DY7nQTLJzHulsgyw8+gBnMfNaSCEBdGcz/AFkms50B8pVThsx/5dqjjbdXVd
dfOdWMYzbs9+qUrA8pZ/Q6j140c0
--0000000000002712990662d7516d--
