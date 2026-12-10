Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFFD606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 00:29:57 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8FBF3402B3;
	Thu, 10 Dec 2026 01:29:56 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 228D24027D
 for <dev@dpdk.org>; Thu, 10 Dec 2026 01:29:55 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id EBF314D5BB; Thu, 10 Dec 2026 01:29:54 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/core Bug 1312] When iterating through the mbufs, mbuf->nb_segs
 indicates there are 21 segments, but when reaching the 8th mbuf, its
 mbuf->next pointer is NULL
Date: Thu, 10 Dec 2026 00:29:55 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: core
X-Bugzilla-Version: 20.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: stephen@networkplumber.org
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: INVALID
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: resolution cc bug_status
Message-ID: <bug-1312-3-juhd8Lac5Z@https.bugs.dpdk.org/>
In-Reply-To: <bug-1312-3@https.bugs.dpdk.org/>
References: <bug-1312-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D1312

Stephen Hemminger (stephen@networkplumber.org) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
         Resolution|---                         |INVALID
                 CC|                            |stephen@networkplumber.org
             Status|UNCONFIRMED                 |RESOLVED

--- Comment #9 from Stephen Hemminger (stephen@networkplumber.org) ---
(In reply to tingsong from comment #4)
> (In reply to Dmitry Kozlyuk from comment #2)
> > Please tell the PMD and the exact HW model (CPU, NIC).
>=20
> The DPDK driver for the PS1600 NIC is provided by the manufacturer of the
> NIC itself, based on DPDK v20.11.
>=20
> Thanks

Then you have a buggy network driver from the vendor.
This bugzilla is for stock DPDK

--=20
You are receiving this mail because:
You are the assignee for the bug.=
