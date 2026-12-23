Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165CA606A333
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 16:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg/dWQpL
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 86A67400D7;
	Wed, 23 Dec 2026 17:36:50 +0100 (CET)
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com
 [IPv6:2607:f8b0:4864:20::535])
 by mails.dpdk.org (Postfix) with ESMTPS id 7E9714003C
 for <dev@dpdk.org>; Wed, 23 Dec 2026 17:36:49 +0100 (CET)
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ce1d6df6071so1083634a12.3
 for <dev@dpdk.org>; Wed, 23 Dec 2026 08:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798043808; x=1798648608; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HvnDtr81Cn1PY66duKCVgLQXA8zoBL2JAknC4h8ZvMY=;
 b=Mg/dWQpL/VGtLjzADgNPfCHts32J8aHM20epLZCzHuKe0P8F22xRame383RugfhLNP
 GZOZ4j2z0FyHRfP8PBGhz3TuygcfirfYddA5xztdrYRbMlXnUK7NjKARhBZBxi6UyAeG
 RR8DLyFTu5HMGNnEJyLy1i++KDZtQZDNV3LIyinh7wkIOkXrHlyfvd+OPsT6yh6R/6v6
 sZDnskKzJehSFwfCJ/u3zmzUx+8AQxGFXP8lOgsaloEfjU7mQ6zmmtXMnMmPmfLbhWBw
 fztI2x8oed4jbwdZHCBDEtf/Pm28lrjvbImZKAtCq4F5nr1mKGkEQSjeA9X+/1d6O6kv
 7/Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798043808; x=1798648608;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HvnDtr81Cn1PY66duKCVgLQXA8zoBL2JAknC4h8ZvMY=;
 b=uNsy70sIwPT6PNnZ9jLnQKLRQPO1Oi8lcG+ZcovcA5Emj27LW+ZW6MMltbcLJQpBFR
 Wl/CfkbOmmyWQbtUW0k3ICAcfBPFW28qa0fGkKsPlD0/AbbcOCekAW52DZZVXGMkOi07
 LsKKfxJmOKNr3zAqpku6l2QmduyyCdoTO4bwhQr68fAK6dbiMFF79aQszfBWd1s8YZsP
 QiWIcJNkgBHt/G1JPHwOQlU4vCO/3UJ/6oSATANGsLpK70V6P0A2laGPNf2tdBG9GEkf
 QgQCs6RuWiVDsXbaO40CU+wU9EqC5Tr548WQJEKUQ7r8n+r7phUpxY/f4X9nSejleFbb
 NRtA==
X-Gm-Message-State: AB4q+uEbVF4W3WZVRpVw6AZlWtujJYFmuF4t39RK+94N5YDGSxRA5gkC
 SDgaDkPlmEXrcT173XKhSxymPpCq6AM4/d5jKkAx4lpMpNClPUtg7DNgjsAwVCcV
X-Gm-Gg: AZFdTZecIHq882y+uRRbSmOElI6v0DiFl1DNUSMjh6HaabjziRD6DgeI9dwNuGWKesj
 KE4Js1hyOBCbqZEa7eihyYaRw9MsnRZYYsyOEHkOVifQNCDYy8nAiR2TeTGSFhYNetn8xZxz/50
 /T6WXrU0HQjyJHHCQeko1PY/4NGqP4U5FhM+t41R/Gon0AzG+os0WI2tWFR2VAvxBK356RZzKCb
 pj93Wh0QaO9xUcXvSNk/habJELmFlUb63OxlxvWmt5sZe7x7KW6Gs3LeoRWBCYAYlGhN4mm5UQq
 3H35+7io33gEolZgvVsdVvVaQM5KBBi7e8urfTQZzOjQjBqiYSNgrc1LLX2j+tzqq+vbyKjQd0p
 3AlNgYpA1V3NHIcSDlf6nw7oAmbt1ddt7AqrI/POVC5O//50SCEpkmtyxoyezfiThTGIAEhxq8K
 6khKlJwGeMA/ZPvVQADgcyNzQrdzyd1vA/HeyWYE/7ysSFhgvYgQ/TK2Si7YdJsNHVeTAAprY4J
 48L6wtulvdkqKZD7kVbvSMD+Bqe3p4SANf81NIjozFRawQlRP9Cb5vnmHzbLHrSJMtnL2u9RCb0
 Tx19DvhTpueit53FNCBH59NMJxlPsIR/kpIpe8bvQFHMXSxXIKBcJpX3ttE=
X-Received: by 2002:a05:6a21:8286:b0:428:9113:8d0a with SMTP id
 adf61e73a8af0-430daddce60mr5321696637.8.1798043807801; 
 Wed, 23 Dec 2026 08:36:47 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce457d9a571sm1687466a12.24.2026.12.23.08.36.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:36:47 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: 
Cc: dev@dpdk.org, stephen@networkplumber.org, Zhang Tengfei <zhtfdev@gmail.com>
Subject: [PATCH 0/2] net/txgbe: fix FDIR input validation
Date: Thu, 24 Dec 2026 00:36:34 +0800
Message-ID: <20261223163636.43118-1-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series fixes two independent input validation issues in the
txgbe Flow Director (FDIR) configuration.

The first patch validates the pkt-filter-size and pkt-filter-drop-queue
device arguments. For each invalid argument, the driver logs an error
and uses the default value.

The second patch checks the 16-bit queue index in an rte_flow QUEUE
action before storing it in an 8-bit field. This prevents an invalid
index such as 256 from selecting queue 0 and applies the same check
to both PFs and VFs.

Zhang Tengfei (2):
  net/txgbe: fix missing validation of FDIR device arguments
  net/txgbe: fix queue index truncation in FDIR rules

 drivers/net/txgbe/txgbe_ethdev.c | 28 +++++++++++++++++++++-------
 drivers/net/txgbe/txgbe_flow.c   | 23 +++++++++++++----------
 2 files changed, 34 insertions(+), 17 deletions(-)

-- 
2.53.0

