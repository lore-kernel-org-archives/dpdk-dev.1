Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D441606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 06:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ideco.ru header.i=@ideco.ru header.a=rsa-sha256 header.s=ics header.b=PDB/tOgT
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0E7EE40116;
	Tue, 15 Dec 2026 07:15:56 +0100 (CET)
Received: from smtp.ideco.ru (smtp.ideco.ru [51.250.56.165])
 by mails.dpdk.org (Postfix) with ESMTPS id 38567400FE;
 Tue, 15 Dec 2026 07:15:55 +0100 (CET)
Received: from [169.254.254.254] (localhost [127.0.0.1])
 by smtp.ideco.ru (Postfix) with ESMTP id 54E99203A32F;
 Tue, 15 Dec 2026 11:15:54 +0500 (+05)
Received: from home.mcr.net (unknown [5.165.224.75])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp.ideco.ru (Postfix) with ESMTPSA id 027AF203A32E;
 Tue, 15 Dec 2026 11:15:52 +0500 (+05)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.ideco.ru 027AF203A32E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ideco.ru; s=ics;
 t=1797315353; bh=1eSZT59M32+7en4D2IIbry4dbsv3a5pToCgFCyt3amk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PDB/tOgTl0/b8va17+Er+5gtK52d0QVaVcu7AFklMgWsEj2rVYN+uXzGLyMgHUUC/
 9MPlS48QJNvelqNwfEl0BCrExBlhFxq/lSejsCQ3gUM4d5OMTSSFJe5oOUz2HT0pDM
 gF9CvN4vjuNUHEC7lfhXEW2c7iNNVI10Mx5eUcBF6aswZhxkuu9d7xipJs8Q6dCa+P
 dX0VZ71zQhxfWLFx3YIGB5PuNHciX4ohm3Wd/sGNA9SYA8lETIJsfEqlcJpmv5JYQt
 uG6L3a5oZaqwAhgCJMCLJo6FQJkNGln8AIPJCsB/IHfJuuwuqLH8VGMWG/OJmEaE1v
 3s1xiK+kes1RA==
From: Andrey Mokrushin <a.mokrushin@ideco.ru>
To: Thomas Monjalon <thomas@monjalon.net>
Cc: dev@dpdk.org, Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>, stable@dpdk.org
Subject: Re: [PATCH] lpm6: fix tbl8 reference counters after bulk delete
Date: Tue, 15 Dec 2026 11:15:52 +0500
Message-ID: <20261215061552.23590-1-a.mokrushin@ideco.ru>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109060113.34711-1-a.mokrushin@ideco.ru>
References: <20261109060113.34711-1-a.mokrushin@ideco.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas, Bruce, Vladimir,

Gentle ping on this patch, now that 26.11 is out. It fixes a bug
found by fuzzing (Linux Verification Center); there have been no
review comments so far. Please let me know if anything needs to be
changed.

Thanks,
Andrey

