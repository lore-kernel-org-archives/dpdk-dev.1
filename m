Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93C4606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 15:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=DxMGMgzw
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5219B40041;
	Mon, 21 Dec 2026 16:52:43 +0100 (CET)
Received: from rcdn-iport-5.cisco.com (rcdn-iport-5.cisco.com [173.37.86.76])
 by mails.dpdk.org (Postfix) with ESMTPS id D4A3A4002B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 16:52:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cisco.com; i=@cisco.com; l=238; q=dns/txt;
 s=iport01; t=1797868361; x=1799077961;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=a/VBLLpWaJ4CcX4dAbk1/nOITTninEZlStGSh1oLUlw=;
 b=DxMGMgzwxwLAVEHoAAKELP28lXEGFpRlcS4loZNSwhaIAC9scjB6d7mm
 GoDxdCrMU4vVX21mWXZsb+wXfh7F57gTJTYy273964tJnT31N3n3QHdKM
 PJ08Wr/v3lKNxeIQOpj01ddSVhd9g2J1Kj6VNsXo9Y4hO9IF8DNwL32pF
 3S6tR+ecnAzCcvJNasVqPcjDy8ap/2rj9xU0ae8z1xWL0ohBB/sXjzt5u
 ZQ8p0PsHvqo9/lJyHKISFy95DLMxTlp4ePcIzyhMKekNRIcIfX/ylbm/l
 mGRHLi4Ny6UQR3UC52Rwm6iM8ZOg8SCfsEF+GHhYD1LUu00Qt6/OosbMj w==;
X-CSE-ConnectionGUID: ZEwh94zNSAmuBGZzTzz44Q==
X-CSE-MsgGUID: 3xUZ1u1OSpGMgUMM7/8kaQ==
X-IPAS-Result: =?us-ascii?q?A0AnAADbSSlr/4v/Ja1aHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBhCxChSKIG6gFgX4LAQEBD0QEAQGEfQQCAgKOJgImNAkOAQIGBQEBA?=
 =?us-ascii?q?QEBCgEBBQEBAQIBBwWBDhOGXJATAgEDIw8BRhALGgImAgJGEIMbgnUDvg96g?=
 =?us-ascii?q?TKBAd5hgV0VgQouAYhjAYFyhAsbgjaCLycbgg2BR4J6PoRgMIMPgmoEgiKBD?=
 =?us-ascii?q?JpACUl4HANZLAFVExcLBwVjQkMDgQYjSwUtHYEjOxcRHlgbBgUSICpAQ0QEE?=
 =?us-ascii?q?4ESgQNbgSsmXQECH0QtFYF1AoJQgSNdAgFGQQ4HRVMJJUMSRyQiCBIJARMaL?=
 =?us-ascii?q?AqBGjU8CSY/FQxbDAsaBRlHCAILAgxvKBEQEx0cJC8FFyY8GweBDCccGhYOA?=
 =?us-ascii?q?iUGEx8LgQMYBQdoBxUnGQEEbT03FRkEPZsrgTWYDYwngiGhEaYpM4NxAacBm?=
 =?us-ascii?q?QipS4FoPCuBLnCDOFIZD+B8J3QHAgcPApNzAQE?=
IronPort-Data: A9a23:3ev/lq/+OI/CdlEG1JFpDrUD1H+TJUtcMsCJ2f8bNWPcYEJGY0x3y
 mIYXGHVafeCa2PweoxyPd6/8k4C78DRy9QxHAZv/31EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDhNs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kEEJIYq7plJ1pn8
 OEyBwIfUgKR276PlefTpulE3qzPLeHxN48Z/3UlxjbDALN+G9bIQr7B4plT2zJYasJmRKmFI
 ZFGL2AyMVKZOEwn1lQ/UPrSmM+ymnj0fhVTqUmeouw85G27IAlZjeW9aYqOJI3WLSlTth2Im
 1Cf4j3eOQk1EdOi7B/atSKvj9aayEsXX6pXTtVU7MVCjFCN7mALBB5QUkG0ydGilkOmW99ZA
 0oZ5jUpt6sq8FGuRNTnGRqirxa5UgU0QdFcFag+rQqK0KeRu1zfDWkfRTkHY9sj3CMreQEXO
 payt4uBLVRSXHe9EBpxKp/8QeuOBBUo
IronPort-HdrOrdr: A9a23:SQUXd6h6MPjxxTZqpXxku94zgnBQXvoji2hC6mlwRA09TyVXra
 yTdZMgpHrJYVcqKRMdcL+7VpVoLUm3yXcx2+ks1NSZLW3bURWTTb2KhLGKq1bd8m/Fh41gPM
 xbHJSWZuecMXFKyeDn/QK/D9EshPOD8KyumKPi6k0Fd3AMV0mlhD0Jczpy1SZNNW97OaY=
X-Talos-CUID: =?us-ascii?q?9a23=3A5a0MZ2rI3jhHehIIfM8dQN7mUfIIbX2MkGX2GGa?=
 =?us-ascii?q?9FExGeq+pW03MpJoxxg=3D=3D?=
X-Talos-MUID: 9a23:w2U2AQUwxxrNuY7q/GT8uQM7KZ5P2LyBLU8wtLBZ/JmHPBUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; d="scan'208";a="558183694"
Received: from rcdn-l-core-02.cisco.com ([173.37.255.139])
 by rcdn-iport-5.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384;
 21 Dec 2026 15:52:38 +0000
Received: from rtp-orb-10405.cisco.com (rtp-orb-10405.cisco.com [64.100.22.53])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by rcdn-l-core-02.cisco.com (Postfix) with ESMTPS id 995E61800036E;
 Mon, 21 Dec 2026 15:52:38 +0000 (GMT)
From: rtice@cisco.com
To: dev@dpdk.org
Cc: stephen@networkplumber.org
Subject: Re: [PATCH v2 0/1] log: add name query functions
Date: Mon, 21 Dec 2026 10:52:38 -0500
Message-Id: <179786835787.2.18178315877797313308.dpio773-v2-reminder.eml@cisco.com>
In-Reply-To: <179511123585.2.1521222824024636151.v2-0000-cover-letter.patch@cisco.com>
References: <179511123585.2.1521222824024636151.v2-0000-cover-letter.patch@cisco.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Outbound-Client-TLS: ANONYMOUS; rtp-orb-10405.cisco.com [64.100.22.53];
 TLSv1.2; ECDHE-RSA-AES256-GCM-SHA384; 256
X-Outbound-SMTP-Client: 64.100.22.53, rtp-orb-10405.cisco.com
X-Outbound-Node: rcdn-l-core-02.cisco.com
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Just following up on this v2 patch set. The v2 addresses the invalid-level
return convention discussed below. Could you let me know if there are any
remaining concerns, or if the series is suitable to proceed?

Thanks,
Randy
