Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F5606A32E
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:26:51 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F26D54062C;
	Fri, 18 Dec 2026 18:26:48 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org
 [IPv6:2001:4b98:dc0:51:216:3eff:feac:53b])
 by mails.dpdk.org (Postfix) with ESMTPS id 418E84060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 18:26:47 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id EC4524049D; Fri, 18 Dec 2026 18:26:46 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2416] net/cnxk leaks 1500 bytes on every
 representor flow operation
Date: Fri, 18 Dec 2026 17:26:46 +0000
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
Message-ID: <bug-2416-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2416

            Bug ID: 2416
           Summary: net/cnxk leaks 1500 bytes on every representor flow
                    operation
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

Every flow operation on a cnxk representor port allocates a message
buffer and never frees it. The leak is 1500 bytes (MAX_BUFFER_SIZE)
per call, on both the success and the failure paths.

Each helper in drivers/net/cnxk/cnxk_rep_flow.c does:

        size =3D MAX_BUFFER_SIZE;
        buffer =3D plt_zmalloc(size, 0);
        ...
        rc =3D cnxk_rep_msg_send_process(rep_dev, buffer, len, adata);
        if (rc) {
                plt_err("Failed to process the message, err %d", rc);
                goto fail;
        }

        return 0;
fail:
        return rc;

Neither branch frees buffer, and the file has no plt_free() for it.
The callees do not take ownership either: cnxk_rep_msg_send_process()
passes it to send_control_message(), which hands it to
send_message_on_socket(). That is a socket send, so the bytes are
copied out of the buffer and the caller still owns it.


Affected allocations
--------------------

  cnxk_rep_flow.c:286   process_flow_destroy()
  cnxk_rep_flow.c:355   process_flow_dump()
  cnxk_rep_flow.c:399   process_flow_flush()
  cnxk_rep_flow.c:438   process_flow_query()
  cnxk_rep_flow.c:501   process_flow_rule()

Reached from every representor flow op:

  cnxk_rep_flow_create()     -> process_flow_rule()
  cnxk_rep_flow_validate()   -> process_flow_rule()
  cnxk_rep_flow_destroy()    -> process_flow_destroy()
  cnxk_rep_flow_query()      -> process_flow_query()
  cnxk_rep_flow_flush()      -> process_flow_flush()
  cnxk_rep_flow_dev_dump()   -> process_flow_dump()

Since validate and query leak too, an application does not have to
create a single rule to lose memory. A control loop that polls
counters with rte_flow_query() leaks 1500 bytes per poll.


Not affected
------------

msg_fq_meta in process_flow_query() is allocated at line 451 and is
freed at lines 479 and 484. Only the message buffers leak.


How to reproduce
----------------

Run any flow operation on a cnxk representor port in a loop and watch
the rte_malloc statistics. No failure injection is needed; the success
path leaks.

Control path only. The data path does not allocate these buffers, and
the leak is unreachable without a cnxk device configured with
representor ports.


Fix
---

Free the buffer before returning, on both paths, in all five helpers.

Found by auditing net/cnxk flow code while fixing the error reporting
reported in bug 2415. Separate defect, so filed separately.

Introduced by:

  aebe8cf310cc ("net/cnxk: create flow on representor ports")
  04fb6c74a1d4 ("net/cnxk: support remaining flow operations on representor=
")

--=20
You are receiving this mail because:
You are the assignee for the bug.=
