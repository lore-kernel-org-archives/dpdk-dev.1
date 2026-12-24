Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77183606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 04:16:11 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3B0ED40292;
	Thu, 24 Dec 2026 05:16:08 +0100 (CET)
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
 by mails.dpdk.org (Postfix) with ESMTPS id E8D2540236;
 Thu, 24 Dec 2026 05:16:05 +0100 (CET)
X-QQ-mid: tivesync8t1798085761t6bd6f375
Received: from 3DB253DBDE8942B29385B9DFB0B7E889 (jiawenwu@trustnetic.com
 [115.192.4.86])
X-QQ-SSF: 0000000000000000000000000000000
From: =?utf-8?b?Smlhd2VuIFd1?= <jiawenwu@trustnetic.com>
X-BIZMAIL-ID: 15765887269143919927
To: <dev@dpdk.org>
Cc: "'Andre Muezerie'" <andremue@linux.microsoft.com>,
	<stable@dpdk.org>
References: <21975EFAD48C9F0A+20261105014550.2893157-1-jiawenwu@trustnetic.com>
In-Reply-To: <21975EFAD48C9F0A+20261105014550.2893157-1-jiawenwu@trustnetic.com>
Subject: RE: [PATCH] devtools: fix packed attribute check false positive
Date: Thu, 24 Dec 2026 12:16:00 +0800
Message-ID: <062801dd935d$7b6d5fb0$72481f10$@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Content-Language: zh-cn
Thread-Index: AQIAHabfCxm768SeOguUc73pwrI60bcmfwRw
X-QQ-SENDSIZE: 520
Feedback-ID: tivesync:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MW//binZVb2sbfAJ+yO4/y+XdamIYXBZmszgnJhNqqK/eXMZiQBNNE50
 a4cuqZSqdixBmdQH7W0h7y0G9vbVkAiFkFSRMk0XErkiS9i35532P3z7EEgdlp/YPn18kuU
 6kaJiLND9qXP8uTjFHSHf5Oz48KHMwHCD8+Bd+t2fPJJNOuJMSSrLZqZSELrZAj9kjThF8u
 l6BCPdYepDjarIVO1znyosX8WASNdzz+9btR2w2gi8ZTry/6A6Yq+RoN60Xdr0qimcoMy7G
 Loj/ec6oJDjdQOY/eAouxxDfLs5IhFEuDAYev+s1WSNCaqoC2vAvZvkidvwbsQvARew1vLx
 mEJidk1C4rAZBd0osD9msZMgIEkdYY5cCre7mPSkGjAggblNRmk8bS4vPh4O5sD/CBnalks
 Vq9Ht/pZGs54v6OSbZJIuFv8/F1odXehzdArx3yOtISZvA/xNdRipzdZqPZrDZWOds1/Nx0
 irt57poe6nBLVA/cgT3quoLNXYoSeExsWsN6uiN7rU5td7N8XIAzb4W/5vZJsS4nzTxtLhn
 jyw86Zt+ITo6Hky+1Yn2kOnUn1E43qeUdOzU+n0pvXXbpChrXGN2w24iv4fJLLsRv2Rh24X
 dNODF3enQZMNJ/+FgeKLQnQgExUGrBgPBcplWzoMiJdDvRnJdrOfroNWToXBTDZS/e6KwwE
 SVHzndfFha31wKFXNIzfhC+ZpLCTjjAao24DnDYy+c9aXfSJWqC8D1s7raLE/ByupbSvKx4
 V3Wd3kgtLHYBk5RrMLaEZpLZxuLacJYXSKquUkBfMpO8cesL49nAIgD5en6CNjerEqCsR9d
 4BgygDDAxBj6Jy80gxCJsY7Fo/LuEdOBfcFYoDW+ftSsRftjr0/b9XssJYCanhDbOeweGy3
 RyVlR5yyHQqUmEplQDchyhmh2qf8uUM3XZZefvjvwGrqSa9LDjizxiC4SXReqxuDIQmycW5
 R1zMPbt6ZUljAtGZNBi64Kl7NDZsYbI64YJXCH6vXoBsEp1EnFwV1PPqZ4ZbLGMsNrz5FNB
 aulvBZn/gOQcVfjoO9zM1odViIlaPrYdNwgEZ9iKzuN+0S+gQILSBjuvP8KWy/WO0EvCYHM
 ZYC3hrMAW14
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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

Hi,

I think checkpatch still gives false positives now:

Please use __rte_cache_aligned only for struct or union types alignment.


> -----Original Message-----
> From: Jiawen Wu <jiawenwu@trustnetic.com>
> Sent: Thursday, November 5, 2026 9:46 AM
> To: dev@dpdk.org
> Cc: Andre Muezerie <andremue@linux.microsoft.com>; Jiawen Wu <jiawenwu@trustnetic.com>; stable@dpdk.org
> Subject: [PATCH] devtools: fix packed attribute check false positive
> 
> check_packed_attributes() counts __rte_packed_begin and __rte_packed_end
> in the whole patch text, including the hunk headers git generates.  Git
> labels a hunk with the nearest preceding line that starts in the first
> column, so when a patch adds a struct right after an existing packed
> struct, that label is the struct's own opening line and carries the
> marker.  The occurrence in the header is counted, the two counts differ,
> and a patch whose added lines are balanced is rejected with
> 
>     __rte_packed_begin and __rte_packed_end should always be used in pairs.
> 
> The trailing part of a hunk header is informational, so it should not
> contribute to the counts.  Restrict both greps to added lines, as the
> check above already does.
> 
> Fixes: fac4bc0d06c9 ("eal: add packing macros for MSVC")
> Cc: stable@dpdk.org
> Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
> ---
>  devtools/checkpatches.sh | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/devtools/checkpatches.sh b/devtools/checkpatches.sh
> index c52fb5d1b6..ab3c51e0f1 100755
> --- a/devtools/checkpatches.sh
> +++ b/devtools/checkpatches.sh
> @@ -395,8 +395,8 @@ check_packed_attributes() { # <patch>
>  		res=1
>  	fi
> 
> -	begin_count=$(grep '__rte_packed_begin' "$1" | wc -l)
> -	end_count=$(grep '__rte_packed_end' "$1" | wc -l)
> +	begin_count=$(grep -E '^\+.*__rte_packed_begin' "$1" | wc -l)
> +	end_count=$(grep -E '^\+.*__rte_packed_end' "$1" | wc -l)
>  	if [ $begin_count != $end_count ]; then
>  		echo "__rte_packed_begin and __rte_packed_end should always be used in pairs."
>  		res=1
> --
> 2.51.0
> 

