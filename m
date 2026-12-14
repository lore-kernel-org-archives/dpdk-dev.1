Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FC1606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 05:18:47 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3D30F40430;
	Mon, 14 Dec 2026 06:18:45 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 1C876400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 06:18:44 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id DD2F44724D; Mon, 14 Dec 2026 06:18:43 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2282] net/mana: NULL pointer dereference in
 mana_mp_req_on_rxtx() on VF removal
Date: Mon, 14 Dec 2026 05:18:43 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: ethdev
X-Bugzilla-Version: 24.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: critical
X-Bugzilla-Who: amiyaranjan.mohakud@gmail.com
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2282-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2282

            Bug ID: 2282
           Summary: net/mana: NULL pointer dereference in
                    mana_mp_req_on_rxtx() on VF removal
           Product: DPDK
           Version: 24.11
          Hardware: All
                OS: Linux
            Status: UNCONFIRMED
          Severity: critical
          Priority: Normal
         Component: ethdev
          Assignee: dev@dpdk.org
          Reporter: amiyaranjan.mohakud@gmail.com
  Target Milestone: ---

mana_mp_req_on_rxtx() in drivers/net/mana/mp.c dereferences mana_shared_data
without a NULL check. This causes a crash when a MANA VF is hot-plugged out
(e.g., via net_netvsc) because mana_pci_remove() frees the shared memzone a=
nd
sets mana_shared_data =3D NULL before all delayed callbacks have completed.

Description:

Race condition sequence:
1. MANA PCI device is removed (VF hotplug via net_netvsc)
2. mana_pci_remove() is called =E2=80=94 it frees the shared memzone
(rte_memzone_free(mana_shared_mz)) and sets mana_shared_data =3D NULL (see =
mana.c
lines ~1639-1641)
3. hn_remove_delayed() fires later via EAL alarm callback
4. It calls rte_eth_dev_stop() =E2=86=92 mana_dev_stop() =E2=86=92 mana_mp_=
req_on_rxtx()
5. mana_mp_req_on_rxtx() dereferences mana_shared_data->secondary_cnt witho=
ut
checking for NULL, causing a segfault

Affected code (drivers/net/mana/mp.c, mana_mp_req_on_rxtx()):
/* BUG: no NULL guard =E2=80=94 mana_shared_data may have been freed */
if (rte_atomic_load_explicit(&mana_shared_data->secondary_cnt,
                             rte_memory_order_relaxed) =3D=3D 0)
    return;

Introduced by: upstream commit 1c24ef6781da ("net/mana: fix multi-process
tracking") which restructured the shared data lifecycle but did not add NULL
protection in mana_mp_req_on_rxtx().


Fix:

Add a NULL guard on mana_shared_data before accessing secondary_cnt:

if (!mana_shared_data ||
    rte_atomic_load_explicit(&mana_shared_data->secondary_cnt,
                             rte_memory_order_relaxed) =3D=3D 0)
    return;

How to reproduce:
1. Set up an Azure VM with MANA NIC using net_netvsc failsafe driver
2. Trigger VF removal (e.g., accelerated networking toggle, or live migrati=
on)
3. The delayed removal alarm fires after mana_pci_remove() has already clea=
ned
up =E2=86=92 crash

--=20
You are receiving this mail because:
You are the assignee for the bug.=
