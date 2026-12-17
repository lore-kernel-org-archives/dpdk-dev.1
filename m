Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630A9606A323
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:19:31 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D88A402C4;
	Thu, 17 Dec 2026 21:19:29 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org
 [IPv6:2001:4b98:dc0:51:216:3eff:feac:53b])
 by mails.dpdk.org (Postfix) with ESMTPS id BDCBA402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:19:27 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 86E0348E6C; Thu, 17 Dec 2026 21:19:27 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2415] net/cnxk: reports flow errors incorrectly
Date: Thu, 17 Dec 2026 20:19:26 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: ethdev
X-Bugzilla-Version: 26.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: stephen@networkplumber.org
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2415-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2415

            Bug ID: 2415
           Summary: net/cnxk: reports flow errors incorrectly
           Product: DPDK
           Version: 26.11
          Hardware: All
                OS: All
            Status: UNCONFIRMED
          Severity: normal
          Priority: Normal
         Component: ethdev
          Assignee: dev@dpdk.org
          Reporter: stephen@networkplumber.org
  Target Milestone: ---

Summary: net/cnxk reports flow errors with a negative rte_errno, and
         five representor ops report success on failure

Component: ethdev (net/cnxk)
Version: 27.03-rc0 (ddb3b0c47d), present in all stable branches
Severity: normal


Description
-----------

rte_flow_error_set() ends with

        rte_errno =3D code;
        return -code;

so the code argument must be a positive errno. Most of the flow paths
in net/cnxk pass a negative value, which leaves rte_errno negative. An
application that follows the documented contract and reads rte_errno,
or compares the return against -EINVAL, sees a value it cannot match.

A second group of calls passes a value that is not an errno at all, or
is only negative on some paths, so rte_errno is either meaningless or
cleared to 0 while a failure is being reported.


Affected call sites
-------------------

Negative errno passed directly:

  cnxk_rep_flow.c:607,646,679,706,719,753,786
        rte_flow_error_set(error, rc, ...)
        rc comes from process_flow_rule(), a negative errno.

  cn10k_flow.c:129, cn20k_flow.c:129
        rte_flow_error_set(error, rc, ...) inside "if (rc < 0)".

  cnxk_flow_common.c:169,181
        rc from cnxk_mtr_configure() / cnxk_mcs_flow_configure(),
        both negative errno.

  cnxk_rep_flow.c:595,641
        adata.u.sval, inside "if (adata.u.sval < 0)".

Negated literal:

  cnxk_rep_flow.c:583,629,666,699,740,773
        rte_flow_error_set(error, -EAGAIN, ...)
        rte_errno becomes -EAGAIN.

Not an errno:

  cnxk_rep_flow.c:602
        adata.u.sval on the path where sval is NOT negative, so this
        clears rte_errno while reporting a failure.

  cnxk_flow.c:1028
        rc from roc_npc_flow_destroy(), which propagates codes from the
        mailbox helpers; not all are errno values.

Two further sites, in cnxk_flow_validate_common() and
cnxk_flow_create_common(), pass a value where the
enum rte_flow_error_type argument belongs, leaving error->type outside
the range of that enum. cnxk_flow_validate_common() also returned an
NPC_ERR_* value (NPC_ERR_PARAM =3D -1024 and up) straight to the
application, which is not an errno and disagrees with rte_errno.


Success reported on failure
---------------------------

More serious than the sign errors. Five representor ops detect that
the represented VF is not ready, report an error, and then return 0:

  cnxk_rep_flow.c   cnxk_rep_flow_validate()     line 631
                    cnxk_rep_flow_destroy()      line 668
                    cnxk_rep_flow_query()        line 701
                    cnxk_rep_flow_flush()        line 742
                    cnxk_rep_flow_dev_dump()     line 775

Each reads:

        rte_flow_error_set(error, -EAGAIN, RTE_FLOW_ERROR_TYPE_UNSPECIFIED,
                           NULL, "Represented VF not active yet");
        return 0;

rte_flow_validate() and rte_flow_destroy() return that 0 unchanged, so
an application is told the rule validated, or the rule was destroyed,
when neither happened. A rule the application believes is installed
is not, and a handle it believes is released is still live.

The same path in cnxk_rep_flow_create() is correct, because that
function returns struct rte_flow * and 0 is a NULL handle.


How to reproduce
----------------

Call any of the five ops on a representor port before the represented
VF has come up. The call returns 0 while error->message says the VF is
not active. No hardware-specific setup is needed to see the sign
errors: any failing flow call on a cnxk port leaves rte_errno negative.

These are control path errors only. Neither problem affects the data
path, and neither is reachable without a cnxk device.


Fix
---

Posted as patches 2 and 3 of

  [PATCH v3 00/22] ethdev: rte_flow argument validation

Patch 2 covers cnxk_flow_validate_common() and
cnxk_flow_create_common(); patch 3 covers the remaining files and the
five bogus success returns. Both are marked for stable.

Found by auditing callers of rte_flow_error_set() while adding
argument validation at the ethdev layer. Not found by testing: these
paths appear never to have been exercised.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
