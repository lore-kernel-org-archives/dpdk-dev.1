Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD65606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y40wX1X1
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3845E40A6C;
	Wed,  9 Dec 2026 18:09:59 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 60A6740A82
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:09:57 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so510066b3a.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 09:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796836196;
 x=1797440996; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jHRHfOkygOngeBGwDbhdnefxqGU4U+7JPJ9Sit6lxtk=;
 b=Y40wX1X1m46TroOzW+C25laC39eODCAASG6ePtlYnudEFnA9D4GZys+CHtzYe392IZ
 tnMrVXhKashFFk1LAEeVs8ZaOe0o+Ac6++dpib82/1D6HnUDKFHQ02rgBw7hZyu+7zIz
 9uLi/Js2SA5v/qaJPI2VlEYLpmyr/CAPKUX2ouPkwQUcMgEuuWMiNGaLc1Or/g3rSDi5
 lQ4cR/csr7bLnTeCO81eJ/KJgUAUZvjKpRPmEjPlFKl3bUUPYcnDyvU+8EcNKpEDGBxV
 6BYPUCM3es8QsBjuLr26d5fu4qhbsNv9l+UQqHA+AOJJISnj8OIImsJApsuLIMheaiIC
 ygtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796836196; x=1797440996;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jHRHfOkygOngeBGwDbhdnefxqGU4U+7JPJ9Sit6lxtk=;
 b=leoczRFwSD3Z7fzuxOHX+XQ+kjVVWfeFW1hgpIW+YP2q+3Wh9j7TOxk4rtx5+QK/w8
 od0qny4+XnfBUbDu+03U7UcWM0gjP9Vtj2duSMmTiQRQKXBN5z53NTr/+hyjWXj9ES+0
 VNjwccPbN01FLM6MEU7hnhuQukrzRlKu7obZ+E/sZyrTtRs/3tXi7CeCDhQMRl3v5sIo
 9uyNTlVBlGCqi3+kRt/PBH50dEqj/dlev5S3GEV6+7N0uZj7nImn+DHAjLJusAzzZcut
 3j4Vuj88rtj6MrpJLs7rItDH7FSLUsHNX+giNOf0oCuz23cdjIq7gUVS/b4eIabda5ON
 Vz5A==
X-Forwarded-Encrypted: i=1;
 AL+hErEXqTyG7Yx78VkWtMzTGH4FkvTVWU+47d3Rb9zWmYA1xtUx30VVYTpAzCIE+kbjgAYdutE=@dpdk.org
X-Gm-Message-State: AB4q+uFs1wiWVk+Ihc0W1AvcdTx+vrKeQ3NgNfZaDv3yIH7sZJfcVmho
 9D1zVag7wdEGop8YsPWML/ygI/gX31RqI9U8XYZU3+9ATxDnY2NJuutYyGdAQyC8Ymg=
X-Gm-Gg: AZFdTZeIMQjvI29EEetq84g+6sYQdLkW7LbKU77R9/ffiduo8h/Mdzo8eOZ0e4j0dtS
 j3HAzx7YrP/Lr19xDmO32OHCNaf4ta2JAda/JTZcWr801iebcm4kHNAwC3pQ69qhNN7GJMG1tcj
 IxO0Bxk8VzCr5kjexZ3fELzImF9fxUigWTJeiANSwLheF1w7/rdTo0GC7uCJt3cob/JRwB19ZTs
 74o3qQtVRZ/0E860O0EGU3tfJamT1NLw5F0dE4knDss9OpbHPom4ZhGaFcqFgFbrtaKHn4bW7m4
 ERV8VHgYOiAvmkDhmgoxOy7Suz1Ywpode0fBNVhae1giJrCURFF+VonA00IvswaI0M0ZG8GFpS/
 DzUpzu3oo6Itavz2IZudDpX2pTiFHWCGOWu45ljSXqecFBa62e8miIvQgmM5lnVvWld2guIv67g
 K/kyaqOhcM/s8FckG3wGB1OZ1vWG8UojtxxbFdPFvdsU0naHnti6PPrBDgGh3kbRwzNpYZshIED
 XzsN724ksu8OkVuFadE0CXITS3qz2gU8kQ6c4KzRSq1fCOT8D+L5nRtLuRgkRLgYYRtxbCaaZ6+
 geIXl85yBMateqwjJokdDp+vlfX+CVVKjFayoJh4m8Bg7Ti5xZ2yfBpzVwibDVeFLNMz0g==
X-Received: by 2002:a17:90b:5744:b0:3b0:9976:c1c6 with SMTP id
 98e67ed59e1d1-3b86f8605e8mr3600472a91.66.1796836195458; 
 Wed, 09 Dec 2026 09:09:55 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89ce3a96csm138581a91.0.2026.12.09.09.09.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:09:55 -0800 (PST)
Date: Wed, 9 Dec 2026 09:09:52 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Cc: Devendra Singh Rawat <dsinghrawat@marvell.com>, Alok Prasad
 <palok@marvell.com>, Sony Chacko <sony.chacko@qlogic.com>, Rasesh Mody
 <rmody@marvell.com>, Harish Patil <harish.patil@cavium.com>, dev@dpdk.org,
 stable@dpdk.org, Alexey Simakov <bigalex934@gmail.com>
Subject: Re: [PATCH] net/qede/base: fix division by zero
Message-ID: <20261209090952.7d7beca6@phoenix.local>
In-Reply-To: <CAEyM3Y0tcXjcVYw14UWy47e1PTGGNUutfyOMWJATVP2C7TZE9Q@mail.gmail.com>
References: <20261113140702.4485-1-ms.bulatov7@gmail.com>
 <CAEyM3Y0tcXjcVYw14UWy47e1PTGGNUutfyOMWJATVP2C7TZE9Q@mail.gmail.com>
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

On Wed, 9 Dec 2026 11:45:20 +0300
=D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <ms.bul=
atov7@gmail.com> wrote:

> Hi,
> Gentle ping on this patch. Please let me know if any changes or further
> information are needed (I will fix the tag "Fixes" and the "From" field in
> version 2 of the patch).
> Thanks,
> Mark.
>=20
> On Fri, 13 Nov 2026 at 17:07, Bulatov Mark <ms.bulatov7@gmail.com> wrote:
> >
> > From: Mark Bulatov <ms.bulatov7@gmail.com>
> >
> > In the ecore_init_wfq_param() function, calculating left_rate_per_vp wi=
ll
> > result in a division by zero if num_vports and req_count are configured
> > to have equal values.
> >
> > Fix this by adding an extra check.
> >
> > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> >
> > Fixes: ec94dbc573 ("qede: add base driver")
> > Cc: stable@dpdk.org
> >
> > Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
> > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > ---
> >  drivers/net/qede/base/ecore_dev.c | 7 +++++++
> >  1 file changed, 7 insertions(+)
> >
> > diff --git a/drivers/net/qede/base/ecore_dev.c b/drivers/net/qede/base/=
ecore_dev.c
> > index e895dee405..2082971b0b 100644
> > --- a/drivers/net/qede/base/ecore_dev.c
> > +++ b/drivers/net/qede/base/ecore_dev.c
> > @@ -6481,6 +6481,13 @@ static enum _ecore_status_t ecore_init_wfq_param=
(struct ecore_hwfn *p_hwfn,
> >                 return ECORE_INVAL;
> >         }
> >
> > +       /* Validate non_requested_count is non-zero */
> > +       if (non_requested_count =3D=3D 0) {
> > +               DP_VERBOSE(p_hwfn, ECORE_MSG_LINK,
> > +                          "The number of vports is equal to the number=
 of requests\n");
> > +               return ECORE_INVAL;
> > +       }
> > +
> >         /* Data left for non requested vports */
> >         total_left_rate =3D min_pf_rate - total_req_min_rate;
> >         left_rate_per_vp =3D total_left_rate / non_requested_count;
> > --
> > 2.39.5
> > =20

AI review identified that the you identified a real issue but the fix is wr=
ong.

Review: [PATCH] net/qede/base: fix division by zero
drivers/net/qede/base/ecore_dev.c


Warning

Returning ECORE_INVAL when non_requested_count =3D=3D 0 rejects a
configuration that is legal.  non_requested_count is zero exactly when
every vport has an explicit min rate, and the sum of those rates has
already been validated a few lines above:

	if (total_req_min_rate > min_pf_rate) {
		...
		return ECORE_INVAL;
	}

So there is simply no leftover bandwidth to distribute.  The check that
follows the division concerns non requested vports only, of which there
are none, and the assignment loop at the end skips every vport with
wfq_data[i].configured set, so it writes nothing either.  Only the
division itself needs guarding:

	/* Data left for non requested vports */
	total_left_rate =3D min_pf_rate - total_req_min_rate;

	if (non_requested_count !=3D 0) {
		left_rate_per_vp =3D total_left_rate / non_requested_count;

		/* validate if non requested get < 1% of min bw */
		if (left_rate_per_vp < min_pf_rate / ECORE_WFQ_UNIT) {
			DP_VERBOSE(p_hwfn, ECORE_MSG_LINK,
				   "Non WFQ configured vports rate [%d Mbps] is less than one percent o=
f configured PF min rate[%d Mbps]\n",
				   left_rate_per_vp, min_pf_rate);
			return ECORE_INVAL;
		}
	}

left_rate_per_vp is initialised to 0 at declaration, so the rest of the
function needs no change.  This keeps the requested rate and returns
ECORE_SUCCESS where the patch now fails the call.


Info

The added comment restates the test on the line below it and should be
dropped:

+	/* Validate non_requested_count is non-zero */

The added log text is not actionable:

+			   "The number of vports is equal to the number of requests\n");

"requests" appears nowhere else in this function.  If any message is
kept here, state that all vports have an explicit min rate.

The commit message says num_vports and req_count "are configured to
have equal values".  req_count is not configured; it is counted in the
loop above from wfq_data[i].configured, plus one for the vport being
set.

This code is not reachable from DPDK.  The only entry point that marks
a vport configured is ecore_configure_vport_wfq(), reached from
ecore_iov_configure_min_tx_rate() (ecore_sriov.c:4931), and that
function has no caller in the tree.  The other path,
__ecore_configure_vp_wfq_on_link_change(), revalidates only vports that
are already configured, so with none configured it never calls
ecore_init_wfq_param().  The same function exists in the Linux kernel
qed driver, where ndo_set_vf_rate does reach it, so the fix is worth
having -- but routing it through Marvell keeps the imported base code
from diverging from the kernel copy.

Pre-existing, not introduced by this patch: vp_id is never bounds
checked against qm_info.num_vports, although the API comment on
ecore_configure_vport_wfq() documents the range as
"[0 - (total_num_vports_per_pf - 1)]".  A vp_id at or above num_vports
makes req_count exceed num_vports, leaving non_requested_count negative
(so the new =3D=3D 0 test does not catch it), and

	p_hwfn->qm_info.wfq_data[vport_id].min_speed =3D req_rate;

writes past the end of the array.

Review-Result: WARNING
