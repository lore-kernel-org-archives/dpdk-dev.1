Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E07D606A338
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:00 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3D463401BD;
	Tue, 22 Dec 2026 04:16:58 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id 495B1401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:16:54 +0100 (CET)
X-QQ-mid: zesmtpgz4t1797909405t8372924a
X-QQ-Originating-IP: Cv89h/QXuhGG/KM/KD+bMSg39H9w+wU061ZnsyuwpN8=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Tue, 22 Dec 2026 11:16:43 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7611173813909369564
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Wenbo Cao <caowenbo@mucse.com>, Thomas Monjalon <thomas@monjalon.net>,
 dev@dpdk.org, Anatoly Burakov <anatoly.burakov@intel.com>,
 yaojun@mucse.com, dong100@mucse.com
Subject: Re: [RFC 00/26] net/rnpgbe: add Mucse N210 and N500 PMD
Date: Tue, 22 Dec 2026 11:16:42 +0800
Message-ID: <D63BCC037C3779C0+20261222031642.2160375-1-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094042.022ad5a4@phoenix.local>
References: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
 <20261219103358.2d2d93f4@phoenix.local>
 <471ACFF84FC71E71+20261221024025.1868692-1-caowenbo@mucse.com>
 <gYKtQaJLQMO_Au9J0swo_g@monjalon.net> <20261221094042.022ad5a4@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NMMSTmykDl9b2vvpHMcYt+X9sn2TB8umqpPNLVXflwNacOIf592HpiGA
 D573JYGfVLRuJBr6zBkg1zBvCYig8CenyIr5JcXblF7sMNEJrT+iECtnN+pLWM7pbVfx4E3
 VruwQemgt41v2yBFpRZ9BcHIEZ7PrCkj7ZpE/UGgnLtsn635aqcqYPwyvJj+XmVAEXy4AoP
 fHd/myPE4Z/1I+1lgknBOF7otUzuFQe5anXyAlsTlYYRWdG6gXrHtcg6141b3XX0w7TxkWj
 ss71vGBKlLC/lRrsuYJVAdDOgauFxyQPp+t+2QeLNVQKh2KXOfDMlxXA6XZUrl0GRT4rwoy
 MxFmjF8dAzq80YFI7K4W/kN0OYL3kgtM9xg4hZFVEAG2hf8OeJYz0zJU79wtFNzgIcGf7Eh
 U6dNlsIF0l8Y1iWKMJmqhUCtqROtAmC4t+eCMbVg2MXmjvuWZrVCpOhv1EbWoXlGpUb69/z
 DLkbIKWhDOuQR4mfEaq65yumWCFTKykqIRPLetpGqW88dTeRmjsDluuyfHfA7wWz/nz8ES0
 NUpHHqBS0w2+iJMxfYTpekmsLsDfsNNS0enR64JRencF0bRFWAV5+EgxLTvNpY44IoTUL35
 fn+wYAfd/3Ostw7vnLtTxSlGX0dPnb9xQ7oR5z42nPpTvuShZEaFBzt2DtFCLt5sSQtqAzx
 IwKc7X8ViXb6qHwKLOgberE/DX0GDFgIDKUGzI2hzBNXdyHH+AqazssgV4P/TrB2YOYWgOO
 jgNcmjV+mxeAHYO0z/TW6DXQlBkyZRP8DPogNUgEIqeI/Hp4xZUqZM5RuyUNHG5KwPefWP6
 wR1e1qy8uaii5YYQ75eBz+UP8VIUHcHkwLdXPRfgA/XqEgVVyCZd0zHb7oSUSjd0LlpUjY7
 xNC0wFCly2e10j1y8/nGGW3o1861/p2Hw8ABVwnFje7WHZ+CcgBY3jpQatubB+k+2B6TPb0
 sEKI/DmOIxRqf6g7fgtd/ai6QewEpN7vNq5Kazhc5166816zHryN1OsJUIG73+/gs06sBdu
 kzoMzsXfGJRWtM1xx2hVvy0IaDSUmccepIVyZbW16mDtA+v4G3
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stephen, Thomas,

Thanks for the suggestion and the e1000 example.

We also looked at how the Intel PMDs share code under
drivers/net/intel/common/ and would like to propose a similar
layout for Mucse:

    drivers/net/mucse/
        common/
        rnp/
        rnpgbe/

The two hardware families have different feature sets and
offload capabilities. Separate build targets would allow their
build dependencies and platform requirements to evolve
independently, while allowing users to build and deploy only
the PMD they need.

We would retain the existing librte_net_rnp library name and
share firmware definitions, mailbox helpers, DMA register
definitions, and common RSS and VLAN operations in common/.

Would this approach be acceptable?

Thanks,
Wenbo
