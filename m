Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B61A606A325
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 22:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q30nYQ7M
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A1C90402DA;
	Sat, 12 Dec 2026 23:58:18 +0100 (CET)
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com
 [209.85.219.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 7E123402D5
 for <dev@dpdk.org>; Sat, 12 Dec 2026 23:58:17 +0100 (CET)
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-921d253bb28so19805626d6.1
 for <dev@dpdk.org>; Sat, 12 Dec 2026 14:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797116296; x=1797721096; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uK7oUhI99PgsleQr2dKqg3j75bvhVwP6DHjBnAxgRks=;
 b=q30nYQ7MJi1y9uliRtCXvTsmTGjEgqdxA86OBszLSoj8igzXOibnMP9+ksdDoeoDFt
 wbyphf2jNe+k6rvgv4xDOpc8iLmL20TRVM/gMQFtGn5Foy8Jt9IQNxuxd/fy8nRLrx7R
 Hrih4CKTj432A5DH4RtPU/XSnSmocmfOmIeo2ygFpDuoSkUTkVX3+jaaptQpWSTwa7J5
 xu1vgXGjwCuAg9oe88cPm/2OY6o6H8ronjvkUT6kTawvGsb3feHRk0FTENhzQNyRjvC2
 r6dy0/nnN/r+DwtSiW6KI4SU/3F6dlVWji/NQ/W/WVEI9vXd0cNNbfIyMx3DFknpFo5x
 73jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797116296; x=1797721096;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uK7oUhI99PgsleQr2dKqg3j75bvhVwP6DHjBnAxgRks=;
 b=HQF+JbT6SPqHglaS9e2dD+Cyu9cgRtZHC3sihN4zulTeGm15lW4PFXtDjCEcUPQSzh
 u5x8NrosbxV1zcopc2XH3Uluh1Bryf2K8bmAcjF42UQ9yG3izeN39XoX3n69FkQV0ECs
 qT30DQGvHDuJ7YuW7gjNPHWdcKNFMYZUUkQVyikt+tuugBbUlAWrGe/obRca7veV6NBR
 l6Gnihl3NhUeTmtqEqFAqBaLqqpHEgyVI7aCNeZIa2+o/sO8Y2+n+0KsIohaqHDMoq8Z
 V20/PDdnNzRS6xCn5nqbOKghfG4PxYFTHw5xoup9QsC2/dJqoHkcKFx0vHZmzwz8GQ0z
 iSLA==
X-Gm-Message-State: AB4q+uHrRqkTr+NEjpZUMtEIHV+CMU/yd7emXNL63plALC6SyviFF9ra
 bcBInOW1mOmhcMVDobENt++6+ETEP2+p/1vNbpM/JvE19EEAsbQJomtIEKfbaw==
X-Gm-Gg: AZFdTZfXcGpGodhld6WQjvVsavTwK6PDo9RRqE5F7YgiTsdTA7NkQZ9lvajLR73b2SC
 EO3r//G9CXnZjbWe/E8aVZPHug03mGDlruSd89hf7DKT02+WVvP24mZAA9Tza0dOtnvFEvniA57
 lJnpfeqKwmsF/tvfnY7PkpsYTrJIoocY3J3kjKtSyGvDJ8FJ9IsixD0iAPRh0S8ManzH8KV2swf
 M60nBn64sB44zZNF8ZhfHrjaX2n5eBMkVe7ua+Tv6nbnOKMzVsNcODSEHTQeM+6rtz0XADFjqFq
 81IZ6fid52OYAX+nK+tW2l1bHf/FPPHkCfmKVmx49uDZ/kjy/Azmlh+0KPby3dkyH2X/J2Wy2o2
 6dGUKVDFsZNSYzmUzI0Y3Q5EbeC71IUeEG8YWQVvbcoOk5QqcB09cps3WoEzrfoZjgfeXsy/1kt
 NXGhrJxZ5sW3oWv4O5WzuC+NRTMHUhTf1+j466eKnXac8KtFvglT0S+YVc7U/TqK5UkQGO7wm/r
 FTXey8BkLOPWurElaRqodhyEdCAMyvVdH2LvWZY8RTqSbspA3CjChLFl1HFSL0vkvHlHJ+q+Itj
 lf/swf4EdzTdv+0mw5CmLzcvs8lKeEpJtr4Y21XoWdnvDRv9uRoMhXHPzngVZYZPvgdoGnuKp+3
 9dFqxrdR/t3G5+MEUsw58F3hE5lvn/boFRGvsKcT5FeYWa8ipHWk=
X-Received: by 2002:a05:6214:590a:b0:91e:9074:19da with SMTP id
 6a1803df08f44-923fc1b52c8mr36227566d6.22.1797116296309; 
 Sat, 12 Dec 2026 14:58:16 -0800 (PST)
Received: from pravin-HP-Z840 (ool-944c2819.dyn.optonline.net. [148.76.40.25])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92407cae267sm691446d6.45.2026.12.12.14.58.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:58:15 -0800 (PST)
From: Pravin Pathak <pravinpathakdev@gmail.com>
To: dev@dpdk.org
Cc: jerinj@marvell.com, bruce.richardson@intel.com, thomas@monjalon.net,
 david.marchand@redhat.com, nipun.gupta@amd.com, chenbox@nvidia.com,
 tirthendu.sarkar@intel.com, mattias.ronnblom@ericsson.com,
 stephen@networkplumber.org, Pravin Pathak <pravin.pathak.dev@gmail.com>
Subject: [PATCH v3 0/8] event/slb: introducing software load balancer eventdev
 PMD
Date: Sat, 12 Dec 2026 17:58:02 -0500
Message-ID: <20261212225811.3975504-1-pravinpathakdev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261107013011.2443138-9-pravinpathakdev@gmail.com>
References: <20261107013011.2443138-9-pravinpathakdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pravin Pathak <pravin.pathak.dev@gmail.com>

This series introduces the Software Load Balancer (SLB) Eventdev PMD
(`event_slb`) supporting parallel, atomic and ordered queues. It is
a distributed software scheduler that scales well.

v3:
    - Addressed v2 feedback
    - Removed access to internals of ring lib
    - Fixed bug in selecting atomic flow for migration
    - Fixed atomic flow hash function to use all bits
	- Additional bug fixes from internal testing and reviews

v2:
    - Fixed ARM64 build issue
    - Fixed reorder queue early credit release
    - Made all internal functions static
    - Fixed all AI review feedback


Pravin Pathak (8):
  event/slb: introduce software load balancer PMD
  event/slb: add support for ordered queues
  event/slb: add support for atomic queues
  event/slb: add dynamic flow migration for atomic queues
  event/slb: add extended statistics and diagnostics
  event/slb: add self-test and documentation
  event/slb: all internal and AI review fixes
  event/slb: address review feedback and ring lib access

 MAINTAINERS                            |    6 +
 app/test/test_eventdev.c               |    7 +
 doc/guides/eventdevs/features/slb.ini  |   25 +
 doc/guides/eventdevs/index.rst         |    1 +
 doc/guides/eventdevs/slb.rst           |   66 ++
 doc/guides/rel_notes/release_26_11.rst |    7 +
 drivers/event/meson.build              |    1 +
 drivers/event/slb/meson.build          |   21 +
 drivers/event/slb/slb_evdev.c          | 1031 +++++++++++++++++++
 drivers/event/slb/slb_evdev.h          |  356 +++++++
 drivers/event/slb/slb_event.c          | 1306 ++++++++++++++++++++++++
 drivers/event/slb/slb_selftest.c       |  838 +++++++++++++++
 drivers/event/slb/slb_xstats.c         |  350 +++++++
 13 files changed, 4015 insertions(+)
 create mode 100644 doc/guides/eventdevs/features/slb.ini
 create mode 100644 doc/guides/eventdevs/slb.rst
 create mode 100644 drivers/event/slb/meson.build
 create mode 100644 drivers/event/slb/slb_evdev.c
 create mode 100644 drivers/event/slb/slb_evdev.h
 create mode 100644 drivers/event/slb/slb_event.c
 create mode 100644 drivers/event/slb/slb_selftest.c
 create mode 100644 drivers/event/slb/slb_xstats.c

-- 
2.53.0

