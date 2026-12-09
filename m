Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8553F606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BG1egltc
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 33B52402DF;
	Wed,  9 Dec 2026 18:11:05 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id A246D402DF
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:11:03 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso706377b3a.3
 for <dev@dpdk.org>; Wed, 09 Dec 2026 09:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796836262;
 x=1797441062; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tJKLNUy7bajtz4RHW28iOZ0XbfqkhGXH47K+hlXefVk=;
 b=BG1egltc8X3KbL4tZAH/VoMKEocwmlJtAsucrOW0fVSY7AnPsvNgRNfIAA4AbBxqFR
 R8z3tjlt8ljpZp5kREeetqxUHmt9oZfvT85vimwIODDxmRzcb7sJVe+w8QwvSj2CN6Tp
 tPHbLMsnC/sxOgUe868eG1VfsmL3FCdPloMOzJsSrz6nZVFH+ozSFP+jRHs6l8VUYyKs
 8Dwo+8MI3k50wPM6Fh5flkTfBsgb/m/6nl4qCw46kVRyJhtM+OyvqcmYt2cvUb2qOkCa
 OrZqUaXzZHUO0amhaPyLIoyYrDvm3iCXLbxlR/0hDdpvgFbFZC24nFGN9r+vR45JdCdc
 v2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796836262; x=1797441062;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tJKLNUy7bajtz4RHW28iOZ0XbfqkhGXH47K+hlXefVk=;
 b=K5VJnDrvCR6Y4cq15ljv7bqwuXyEmeS4G3P5MFtqURAGTGuR0/1mceToBYPjqoV0Z8
 vGWPgNlJaAsLYRW+ewzqdJurDxFVQoc24FhSnynsX3eKZpt14G4AC8rUrtJt5xEhfPbh
 U5FDK9g6e++tCIYt2WGu8937b5YusMrpHYvqlI+q/LR8RNY//nK5fv0mHeSN1//fch/w
 F8sV+FrIjhwFqAXBhT29m7APFd4vGSmXeViMWEjJuGG6HaOQetiU5xTSJ+TslqVLtP+g
 zVNKwbEM7VyM7PlgoIKl7PXltBlfEzGP/vlUNg2VOj2g3HEjBcj14zJ18hn3hnSxbotH
 ynMw==
X-Forwarded-Encrypted: i=1;
 AL+hErGzCFnMh3VNpfPSWHEO0oFZphu6QIei2kPq8rD+q0Avg6bykLkIIjsfmL3lLToe2vou5eE=@dpdk.org
X-Gm-Message-State: AB4q+uEKCFXdt2mChiiSE10QxAjwKWZH4T8PeSGDPCT7RibguxbIj7Gd
 QgAN4L+5N96eFePvISeFYVcyHUwRnjDfNe8Q0yR3UlOIhIxk8dz116U0ZZQyLe2o98E=
X-Gm-Gg: AZFdTZdN7fGj7ygwB3o9+q/QZOlti3l0Te4GOzFiAs8v5kTRSn0wEhfFlotz2FJIHab
 kPiIsLdSvVVPGWV2nd69Ksh9yAJdUtei+S22DhhFZ/EQmyk27YdByioVk5Hrre3RNOzqsbObRqy
 ZTU4DJ0d4I3nMKrLfQ9HpVJrH0PSqBoe7bpXmoayjcylSiwn9kVPJxpw0xiUT3wWQE1zLbdFeLp
 N3ipExtSkEf7yTldtCxGxjb7Snio7Egfy+WX49Xd3K9AA0rI9ULSVvSx2Tew2HHmb1zwR0qblxU
 /1/xQRy/bH8bit5n4gic30kdHJqKSGuDYWOt23wr9upDTdyQq9mJfwue+jgj4IYx8KaxFKjf5UZ
 bd6jmiEtLFVfkzZ/Pwy/FcUmPmLYdNQdZkB3NUl8+628Hsqd3EVWr1o1uMC5dvYTVrR7hzSX2nA
 mR3KPXopgSuLUh801YBm31kWP8RPqDxZFLauaD3fmubrjaxHjdPHofg6n0HOo6RyVuG0SEkXpbY
 +I1cllGdMdufsAKMjAgXGo6/K27PMJacXtRnkQbfWkdN/zS30Qd/oisGYKcxQoRNWeoIYoP1mDl
 s5slch0Ev65bsww3vgext59+Me9exMTp4wPHYc/Pep6h7ob7V3h8n2LrbNmuDYxZ3+evaBo=
X-Received: by 2002:a05:6a00:4b54:b0:8e2:1c28:59c2 with SMTP id
 d2e1a72fcca58-8e4ff1f5457mr3670847b3a.30.1796836262066; 
 Wed, 09 Dec 2026 09:11:02 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e653220303sm232132b3a.17.2026.12.09.09.11.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:11:01 -0800 (PST)
Date: Wed, 9 Dec 2026 09:10:55 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Cc: Devendra Singh Rawat <dsinghrawat@marvell.com>, Alok Prasad
 <palok@marvell.com>, Rasesh Mody <rmody@marvell.com>, Sony Chacko
 <sony.chacko@qlogic.com>, Harish Patil <harish.patil@cavium.com>,
 dev@dpdk.org, stable@dpdk.org, Alexey Simakov <bigalex934@gmail.com>
Subject: Re: [PATCH] net/qede: initialize ptt to prevent derefence
Message-ID: <20261209091055.6f648d44@phoenix.local>
In-Reply-To: <CAEyM3Y3tX1SnbkUxY7-B6SGXNx_Ud1ebmF8rmO_BrcSkVi20EA@mail.gmail.com>
References: <20261113140051.4300-1-ms.bulatov7@gmail.com>
 <CAEyM3Y3tX1SnbkUxY7-B6SGXNx_Ud1ebmF8rmO_BrcSkVi20EA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 11:50:06 +0300
=D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <ms.bul=
atov7@gmail.com> wrote:

> Hi,
> Gentle ping on this patch. Please let me know if any changes or further
> information are needed (I will fix the tags "Fixes" and the "From" field =
in
> version 2 of the patch. I see the feedback from the AI, and I can
> incorporate adjustments based on it in the second version of the patch).
> Thanks,
> Mark.
>=20
> On Fri, 13 Nov 2026 at 17:01, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
> >
> > From: Mark Bulatov <ms.bulatov7@gmail.com>
> >
> > In the qed_fill_dev_info() function, ptt is passed as NULL into the else
> > block, which will lead to a null pointer dereference in
> > ecore_ptt_get_hw_addr().
> >
> > Fix this by adding ptt initialization.
> >
> > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> >
> > Fixes: 86a2265e59 ("qede: add SRIOV support")
> > Cc: stable@dpdk.org
> >
> > Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > ---
> >  drivers/net/qede/qede_main.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/net/qede/qede_main.c b/drivers/net/qede/qede_main.c
> > index fd63262f3a..1aa30a0462 100644
> > --- a/drivers/net/qede/qede_main.c
> > +++ b/drivers/net/qede/qede_main.c
> > @@ -415,8 +415,10 @@ qed_fill_dev_info(struct ecore_dev *edev, struct q=
ed_dev_info *dev_info)
> >                         ecore_ptt_release(ECORE_LEADING_HWFN(edev), ptt=
);
> >                 }
> >         } else {
> > -               ecore_mcp_get_mfw_ver(ECORE_LEADING_HWFN(edev), ptt,
> > -                                     &dev_info->mfw_rev, NULL);
> > +               ptt =3D ecore_ptt_acquire(ECORE_LEADING_HWFN(edev));
> > +               if (ptt)
> > +                       ecore_mcp_get_mfw_ver(ECORE_LEADING_HWFN(edev),=
 ptt,
> > +                                             &dev_info->mfw_rev, NULL);
> >         }
> >
> >         return 0;
> > --
> > 2.39.5
> > =20

Your tool is batting 0 for 4 patches against proper AI review.

Review: [PATCH] net/qede: initialize ptt to prevent derefence
        (patchwork 172876)

Errors

1. The reported NULL dereference does not exist.

The else branch is the VF case (IS_PF() is the exact complement of
IS_VF()), and ecore_mcp_get_mfw_ver() returns on the VF path before
p_ptt is ever used:

	if (IS_VF(p_hwfn->p_dev)) {
		if (p_hwfn->vf_iov_info) {
			struct pfvf_acquire_resp_tlv *p_resp;

			p_resp =3D &p_hwfn->vf_iov_info->acquire_resp;
			*p_mfw_ver =3D p_resp->pfdev_info.mfw_ver;
			return ECORE_SUCCESS;
		} else {
			...
			return ECORE_INVAL;
		}
	}

	global_offsize =3D ecore_rd(p_hwfn, p_ptt, ...);

A VF reads mfw_ver out of the acquire response; it never touches the
PTT window. ecore_ptt_get_hw_addr() is not reachable from here with a
NULL ptt. This is an SVACE false positive: the tool cannot see that
the IS_PF() test in the caller and the IS_VF() test in the callee
select the same branch.

2. The patch introduces the dereference it claims to prevent.

+		ptt =3D ecore_ptt_acquire(ECORE_LEADING_HWFN(edev));

ecore_ptt_acquire() starts with:

		OSAL_SPIN_LOCK(&p_hwfn->p_ptt_pool->lock);

p_ptt_pool is only allocated for a PF. In
ecore_hw_prepare_single():

	if (IS_VF(p_dev))
		return ecore_vf_hw_prepare(p_hwfn, p_params);
	...
	/* Allocate PTT pool */
	rc =3D ecore_ptt_pool_alloc(p_hwfn);

So on a VF p_ptt_pool is NULL, and the added call dereferences it on
every VF probe.

3. The acquired PTT is never released.

+		ptt =3D ecore_ptt_acquire(ECORE_LEADING_HWFN(edev));
+		if (ptt)
+			ecore_mcp_get_mfw_ver(ECORE_LEADING_HWFN(edev), ptt,
+					      &dev_info->mfw_rev, NULL);

The PF branch above pairs its acquire with ecore_ptt_release(); this
one does not. Even on a PF this would leak a PTT entry per call.

No change is needed here. If the SVACE report has to be silenced,
do it where the tool is wrong rather than by adding a hardware
access to the VF path.

Review-Result: ERROR
