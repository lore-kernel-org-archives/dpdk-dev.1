Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5831E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 04:32:04 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 474FF40292;
	Thu, 24 Dec 2026 05:32:01 +0100 (CET)
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
 by mails.dpdk.org (Postfix) with ESMTPS id EBC6F40236;
 Thu, 24 Dec 2026 05:31:57 +0100 (CET)
X-QQ-mid: tivesync3t1798086711t56302c84
Received: from 3DB253DBDE8942B29385B9DFB0B7E889 (jiawenwu@trustnetic.com
 [115.192.4.86])
X-QQ-SSF: 0000000000000000000000000000000
From: =?utf-8?b?Smlhd2VuIFd1?= <jiawenwu@trustnetic.com>
X-BIZMAIL-ID: 11505112462468705296
To: <dev@dpdk.org>
Cc: "'Andre Muezerie'" <andremue@linux.microsoft.com>,
	<stable@dpdk.org>
References: <21975EFAD48C9F0A+20261105014550.2893157-1-jiawenwu@trustnetic.com>
 <062801dd935d$7b6d5fb0$72481f10$@trustnetic.com>
In-Reply-To: <062801dd935d$7b6d5fb0$72481f10$@trustnetic.com>
Subject: RE: [PATCH] devtools: fix packed attribute check false positive
Date: Thu, 24 Dec 2026 12:31:50 +0800
Message-ID: <062901dd935f$b211cc70$16356550$@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Content-Language: zh-cn
Thread-Index: AQIAHabfCxm768SeOguUc73pwrI60QJ83NcctxKcy4A=
X-QQ-SENDSIZE: 520
Feedback-ID: tivesync:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N/oRM4EK9mGpv5GqSwlbQoxk4GkAuSDB6M9xpdhDz7vHbHpAkTiMVTW7
 L5Gs+tVEUsiycUH7yY6jr9aHy2N2zZLNwBXEM/h1HJIaTts9XyrLXtIL0y7ppVjYk5FF8vj
 UYPD4hLKOa9H3SMUt+hkj2LwbZ0gYdlscqc7xEe215CKo+4IjyZWmp64PE262SPYTO7OjfF
 UV+jnJmwL+0cdoIw4D98i40ANcCTqZut0HySyF2DCBMuVgZL95HJVsydP/rTl71eSbiO+J5
 vVLE/9vGrBKh1wz/UpW/J2O2gtZ6bM78t1MsdtZASvovydeSfXhi9HCDxKZFzj8c3kTYns0
 nFlqmVHOYFR/8xZG9lMA4S6OiUGqKktv5fGuvdbIoYcSgalN0MiaDqtA/0DkWgL4UQw/e+H
 MLJwEogNEe/yoTFK+QsFjTHpgMjuvz+Ri/dQXS4K3HU7a3P1igzCZEjDWhbRaerMwSYCk/s
 jCayUXVR7vLHtszfBgz7TatdVnjC4tfnV3ASm4qc67a63zP/b+eLy+6S71rW8v4ZcGxpYIU
 ze2AZmLQVT5Zsh2iaSp+hi4/922Qr3CJR3ZqOFB1WpoWRi8iphn20pVME4AdCZlqUV+Xamu
 lErl/fs1Ma/gTZiBbVzVLd/GAfQH7bvydr1OBf1ar5ZlqHSxBJr/Isno2qTv+G5KXmE7V3M
 icY0dub3gNzra0cNECl2iwGKfcWHBnKOM6h3lddNY22BWcAmtfy9gPdLPz6cpzJMMnmpxLx
 KNvPx9GLrMfyNrRxRaLt0FjYm5PTjch/LgzVcQuYiRABerSwZd/pq/VXGaNiBCXmtPklZT1
 QSY3TVXsYQOaqDTAUUgnuqlmgd8h4TyQspUW8Lgd+99U2KPbOvgJ3gaK5AojnJ+hmVhO6rh
 +RvyDiOHGVfpzDVaqG9rAYOdcw9DsgDQxqZgWcy583aFl2GgQVGudATfryNufhBufCjQFah
 FdmSxgUAyBpLLjjsA3FIJ4ieMfqtW5t5CAeLpt8hhZikbLJphkq2l/Y/4GOgjP7TJ1Vj40I
 on5+fw0q3J2CRTmi/cigRSTE1lUBi4PaXPpeO9VQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,FROM_EXCESS_BASE64,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Jiawen Wu <jiawenwu@trustnetic.com>
> Sent: Thursday, December 24, 2026 12:16 PM
> To: dev@dpdk.org
> Cc: 'Andre Muezerie' <andremue@linux.microsoft.com>; stable@dpdk.org
> Subject: RE: [PATCH] devtools: fix packed attribute check false positive
> 
> Hi,
> 
> I think checkpatch still gives false positives now:
> 
> Please use __rte_cache_aligned only for struct or union types alignment.

Please ignore this message, I misread it.

> 
> 
> > -----Original Message-----
> > From: Jiawen Wu <jiawenwu@trustnetic.com>
> > Sent: Thursday, November 5, 2026 9:46 AM
> > To: dev@dpdk.org
> > Cc: Andre Muezerie <andremue@linux.microsoft.com>; Jiawen Wu <jiawenwu@trustnetic.com>; stable@dpdk.org
> > Subject: [PATCH] devtools: fix packed attribute check false positive
> >
> > check_packed_attributes() counts __rte_packed_begin and __rte_packed_end
> > in the whole patch text, including the hunk headers git generates.  Git
> > labels a hunk with the nearest preceding line that starts in the first
> > column, so when a patch adds a struct right after an existing packed
> > struct, that label is the struct's own opening line and carries the
> > marker.  The occurrence in the header is counted, the two counts differ,
> > and a patch whose added lines are balanced is rejected with
> >
> >     __rte_packed_begin and __rte_packed_end should always be used in pairs.
> >
> > The trailing part of a hunk header is informational, so it should not
> > contribute to the counts.  Restrict both greps to added lines, as the
> > check above already does.
> >
> > Fixes: fac4bc0d06c9 ("eal: add packing macros for MSVC")
> > Cc: stable@dpdk.org
> > Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
> > ---
> >  devtools/checkpatches.sh | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/devtools/checkpatches.sh b/devtools/checkpatches.sh
> > index c52fb5d1b6..ab3c51e0f1 100755
> > --- a/devtools/checkpatches.sh
> > +++ b/devtools/checkpatches.sh
> > @@ -395,8 +395,8 @@ check_packed_attributes() { # <patch>
> >  		res=1
> >  	fi
> >
> > -	begin_count=$(grep '__rte_packed_begin' "$1" | wc -l)
> > -	end_count=$(grep '__rte_packed_end' "$1" | wc -l)
> > +	begin_count=$(grep -E '^\+.*__rte_packed_begin' "$1" | wc -l)
> > +	end_count=$(grep -E '^\+.*__rte_packed_end' "$1" | wc -l)
> >  	if [ $begin_count != $end_count ]; then
> >  		echo "__rte_packed_begin and __rte_packed_end should always be used in pairs."
> >  		res=1
> > --
> > 2.51.0
> >
> 

