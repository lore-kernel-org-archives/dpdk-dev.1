Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D77606B2B1
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 22:26:59 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1262E40245;
	Wed, 16 Dec 2026 23:26:57 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org
 [IPv6:2001:4b98:dc0:51:216:3eff:feac:53b])
 by mails.dpdk.org (Postfix) with ESMTPS id DDCFC40240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 23:26:55 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id A57F74749E; Wed, 16 Dec 2026 23:26:55 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/other Bug 2153] ip_frag: all IPV6 fragments have ID of zero
Date: Wed, 16 Dec 2026 22:26:55 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: other
X-Bugzilla-Version: 26.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: stephen@networkplumber.org
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: DUPLICATE
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: konstantin.v.ananyev@yandex.ru
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: assigned_to bug_status resolution
Message-ID: <bug-2153-3-71Ewheufij@https.bugs.dpdk.org/>
In-Reply-To: <bug-2153-3@https.bugs.dpdk.org/>
References: <bug-2153-3@https.bugs.dpdk.org/>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
X-Bugzilla-URL: https://bugs.dpdk.org/
Auto-Submitted: auto-generated
X-Auto-Response-Suppress: All
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugs.dpdk.org/show_bug.cgi?id=3D2153

Stephen Hemminger (stephen@networkplumber.org) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
           Assignee|dev@dpdk.org                |konstantin.v.ananyev@yandex
                   |                            |.ru
             Status|UNCONFIRMED                 |RESOLVED
         Resolution|---                         |DUPLICATE

--- Comment #1 from Stephen Hemminger (stephen@networkplumber.org) ---
Already filed. Lower number wins

*** This bug has been marked as a duplicate of bug 2399 ***

--=20
You are receiving this mail because:
You are the assignee for the bug.=
