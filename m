Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C7D606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Yqhmw7Iv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AA353402DF;
	Wed,  9 Dec 2026 19:31:48 +0100 (CET)
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by mails.dpdk.org (Postfix) with ESMTPS id D726F4028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 19:31:47 +0100 (CET)
Received: from [127.0.1.1] (unknown [88.175.0.64])
 (Authenticated sender: vjardin@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPSA id 9212919F5A5;
 Wed,  9 Dec 2026 19:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796841107;
 bh=C0YxPZq29/QhLseqcvf2vohxaE4fVYEo54HU+MBKpUU=;
 h=From:Date:Subject:To:Cc:From;
 b=Yqhmw7IvlHzDkqcK68U2GEJ9DYG8uPP7JKOPKvNkTjyk3lRmiJ68B752Lv+pp/c++
 ailjl+04oyLwVeLzbqC65gB8EzwEhtAh1UnNYVUMsBk8dR6rShJ08D2bRNEdZoamt3
 BTgrLdhQIQ8uXAHz5i6lprMgMdyBJmhHUHSMaz1p6oUxahjFT5e8vLTwB98OtUuJ8D
 WknLllDbxjkw+t6/Z2DnZb3QwGQBYeIyeWc4l0flQt1n8j9y5V8hPHu0xC0tIm4suF
 xtGHfGqRbLnpymN3/6eXNOFlg24hAIQ86/XYOR3u4D9epoCytfIXAhZ53WLOHh6iDi
 GzdqCTBABC0Zw==
From: Vincent Jardin <vjardin@free.fr>
Date: Wed, 09 Dec 2026 19:31:42 +0100
Subject: [PATCH] doc: send patches with b4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-vj_contribute_b4_v1-v1-1-e6bf129c984a@free.fr>
X-B4-Tracking: v=1; b=H4sIAI2eGWsC/x3MQQrCMBBA0auUWRtIQqrEq4iESRztCE5l0gah9
 O5Gl2/x/waVlKnCedhAqXHlWTrcYYAyoTzI8K0bvPVH52007ZnKLItyXhdKOaTmTBwD2nByI8U
 AvXwr3fnzv16u3RkrmawoZfq9XsgC+/4FsZ4b6HwAAAA=
To: dev@dpdk.org
Cc: Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841106; l=5538;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=C0YxPZq29/QhLseqcvf2vohxaE4fVYEo54HU+MBKpUU=;
 b=2uIvUjtBXc+eu83UgXIRzrGs6IFKrYgKFkpOCfOY4WblXSMDV3Hq8vC7twFqDSd2jJY6GNftx
 WUcjX0NtTykABjdTb4RB/AuRao5uQjihDikuD5pAs+O8Dmk78Wo6aRw
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe b4 à la kernel.org but for its configuration for DPDK.

The mailing list dev@dpdk.org is archived on lore.kernel.org,
so b4 retrieves a series and the tags received
with its default configuration.

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 doc/guides/contributing/patches.rst | 115 ++++++++++++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/doc/guides/contributing/patches.rst b/doc/guides/contributing/patches.rst
index f4996fd195..5bd3f006b7 100644
--- a/doc/guides/contributing/patches.rst
+++ b/doc/guides/contributing/patches.rst
@@ -657,6 +657,8 @@ Once submitted, your patches appear on the mailing list and in Patchwork.
 Experienced committers may send patches directly with ``git send-email`` without the ``git format-patch`` step.
 The options ``--annotate`` and ``confirm = always`` are recommended for checking patches before sending.
 
+An alternative is to use the ``b4`` tool see :ref:`contrib_b4`.
+
 
 Backporting patches for Stable Releases
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -672,6 +674,119 @@ using ``git send-email --subject-prefix='PATCH 16.11' ...``
 and also optionally in the cover letter or in the annotation.
 
 
+.. _contrib_b4:
+
+Sending Patches with b4
+~~~~~~~~~~~~~~~~~~~~~~~
+
+The `b4 <https://b4.docs.kernel.org/>`_ tool can replace
+``git format-patch`` and ``git send-email``.
+It keeps the cover letter, the recipients and the revision number of a series
+with its branch,
+and it retrieves the tags given on the mailing list.
+The archive it queries by default, ``lore.kernel.org``, includes ``dev@dpdk.org``.
+
+b4 sends the emails through the SMTP server of the ``[sendemail]`` configuration
+described above.
+Its web submission endpoint is reserved for the projects hosted on kernel.org.
+
+Configure b4 once in the DPDK repository::
+
+   git config b4.send-auto-to-cmd devtools/get-maintainer.sh
+   git config b4.send-series-cc dev@dpdk.org
+   git config b4.prep-cover-strategy branch-description
+   git config b4.send-same-thread yes
+
+``send-auto-to-cmd``
+   Command giving the ``To:`` addresses.
+   b4 runs it from the top of the tree for each patch, passed on the standard input.
+   The script ``get-maintainer.sh`` requires the variable ``DPDK_GETMAINTAINER_PATH``:
+   the path of the script ``get_maintainer.pl`` of the Linux kernel sources.
+   Set it in the same files as ``DPDK_CHECKPATCH_PATH``, see `Checking the Patches`_.
+
+``send-series-cc``
+   Address added in ``Cc:`` of every email.
+
+``prep-cover-strategy``
+   Where b4 keeps the cover letter.
+   By default, it is an empty commit at the start of the branch,
+   which ``checkpatches.sh`` and ``check-git-log.sh`` report as an invalid patch
+   when checking the commits of the branch.
+   With ``branch-description``, it is in the git configuration of the branch,
+   which then has only the commits to send.
+
+``send-same-thread``
+   Send a new version in the thread of the previous one,
+   as described above with ``--in-reply-to``.
+
+Track a branch having the commits to send on top of ``main``, or create a new one::
+
+   # Track the current branch as a series based on main.
+   b4 prep --enroll main
+
+   # Or create the branch b4/my-series from main.
+   b4 prep --new my-series --fork-point main
+
+Then prepare the series::
+
+   # Add the maintainers in To: and the mailing list in Cc:.
+   b4 prep --auto-to-cc
+
+   # Write the cover letter, and adjust the To: and Cc: lines stored with it.
+   b4 prep --edit-cover
+
+A single patch is sent without a cover letter:
+b4 inserts the text of the cover letter in the patch, after the ``---`` separator.
+
+Check the commits as described in `Checking the Patches`_,
+then check the emails before sending them to the mailing list::
+
+   # Print the emails.
+   b4 send --dry-run
+
+   # Write the emails in a directory.
+   b4 send -o ~/patch/
+
+   # Send the emails to yourself only.
+   b4 send --reflect
+
+Send the series::
+
+   b4 send
+
+b4 shows the recipients and the subjects, then waits for a confirmation.
+It adds in ``Cc:`` the addresses found in the tags of the commits,
+such as ``Cc: stable@dpdk.org``.
+By default, it signs the emails, which requires a patatt or PGP key:
+without such a key, use the option ``--no-sign``,
+or set ``b4.send-no-patatt-sign`` to ``yes``.
+
+Once the series is sent, b4 tags it (``sent/<change-id>-v1``),
+increments the revision number of the branch,
+and adds a changelog template with a link to the sent series in the cover letter.
+
+For a new version, rework the commits in the same branch, then::
+
+   # Add in the commits the tags received on the mailing list.
+   b4 trailers --update
+
+   # Compare with the version sent before.
+   b4 prep --compare-to v1
+
+   # Describe the changes in the changelog of the cover letter.
+   b4 prep --edit-cover
+
+   b4 send
+
+b4 generates the subject prefix, like ``[PATCH v2]``, from the revision number.
+
+b4 can also retrieve a series from the archive, with the tags received on the mailing list,
+given the Message ID of one of its emails::
+
+   # Create a mailbox file to apply with git am.
+   b4 am 1234-foo@bar.com
+
+
 The Review Process
 ------------------
 

---
base-commit: ddb3b0c47d172d951b1b3660e8acd754a6a92eb0
change-id: 20261209-vj_contribute_b4_v1-954a04715e94

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>

