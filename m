Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB43C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MHTShXVw
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2795D410F2;
	Sat,  5 Dec 2026 21:52:47 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 70469410EE
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:44 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f045b921caso14184465ad.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503963;
 x=1797108763; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=MHTShXVwkTX+D2js9SH89nN3thjWBkCdBhgsxu6s8JWnunPwcFo2xhRp4kpeksX4nA
 xqOzMZ/Ujm/xd54sqWxMOajTasp8kvLLuP0QcMy15lEfV8+2wP0iVoKw02UREnHyNmSU
 Dp5WAmmc4NtW4gjJ8ET4dlicG9udPtV1MOFQAYS5jKPQr6UGZoH7h1MpOxVm35wiucT+
 redgM3eykthFl1cUwzEn9fx4TZD1a6a7KljktE0MQ30kRLdMoxjauChvJ+32M/vhdcE0
 e38Wx8I9ATduK+CwBGwqg7MRLSnF7r7TrUEjv8zeAJLwWGEUQvWpEVVCBCTqJXYErUL0
 Z8KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503963; x=1797108763;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=2X27Ex/DGLLxQGkGK98apJpBPNlRQaaBfUqqq6LQH9IMvys0KbbwG7lPIlLmqnU1W7
 AWpIiUx5RcqjB12Jd6RuXYPcAWGiysayalSfFEZgltJ1yEXkOT8VoJftm2OnJVCwXwOV
 tuShq509VB5ipuKp9fqjBlTtxwoV0k604p65crzn5cyojVdLnN4o4yacmrrMrA+87ehc
 VDuOh00Oih4ulnoslEl9uOxuQB57zvLrV7iEdPZy4qctUdpG/30UAeR5gp5N2XXx/mks
 wo2wklqaFrhSoH3AJBERqz/Zr0fzSPJtdoGzOvNEJjHFOAu8/+XgmnPiSs8h6tXcWmyO
 x3sA==
X-Gm-Message-State: AB4q+uErrzLLTiA67VblArQ5eF12p5dj6kT9ciA+thnwpH+EIw1fBlK9
 3qP3UEqNhNzqyDtZtOLkdszb0QaePK/++7MR93iOtiAsV98Fj0hLiM4W42Xu/AiKRG8LA5enFLo
 pdgUIqik=
X-Gm-Gg: AZFdTZcWdEuEr6+iDOIky/qKGSuWvHAOIQlnUPeaAm2G9CumoHVu4EejVd3LhGTfyc2
 KqQ0a+m6kJBOrcqv8rt3bkB1bB0/r7GrPfrmS8er3a77nFQfQQhINly+tZOY2+KW49NWakxEEKx
 mUhNxOiGHgcL+K8j3VZM0evHweclSo+GEeAAZMHgd+vQe5m9iQii9TO2ZrEg3NMSYtdIovTE0AX
 JrDKILLVApqBMNmA6mps608UNbpbzcY1yWDWwAgNZsK9rZp2kJB1cfrCHYX8ZH56E5OHwPXCu5R
 F7djJe3XYNDh3hZ+AwvGo3TkKjcoqCTblqdGiHopc+XS+w40EU1W4+n7AOCG6/vOYcTwaAs6cC1
 XoER4kpYm4JkxYVENfzy9fdDozZpWbe/5+LJ7a9bArdjY14l1rZhWT4NM3gN/Pmy5UsUCKohnGw
 tHvjKcCKJYioTKzHQb3BJBmiRCGGtdQcoLYSguf+IFS3IoZwivxdkGLol3D0wBcPdPk2HMdpldh
 bpeeRM4P5SW5VUph2VwgubJvpJBAOpRACGEQHYoRMnrACRLVIwVGkLUzcaE2GdA2oIG0sxT6ugs
 WVwp/a1Hf5mmf/dccZEL7r1YY9ZgMv0E3KoPA1XLN9UXB1msmRxRmOqWIiuZiCmuYi2W
X-Received: by 2002:a17:90b:278c:b0:3aa:fc22:8aad with SMTP id
 98e67ed59e1d1-3b5e06a6525mr5636700a91.54.1796503962908; 
 Sat, 05 Dec 2026 12:52:42 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:42 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v5 15/68] vdpa/ifc: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:49:46 -0800
Message-ID: <20261205205221.1131118-16-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

parse_bool() checks errno without resetting it first, and rejects a
value above one with -1 rather than a negative errno. Both arguments
are booleans already stored in a bool, so the local handler adds
nothing over rte_kvargs_handle_bool().

Use rte_kvargs_process_opt(), so that a bare key with no value enables
the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/vdpa/ifc/ifcvf_vdpa.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/drivers/vdpa/ifc/ifcvf_vdpa.c b/drivers/vdpa/ifc/ifcvf_vdpa.c
index 508174ad39..8ba011dfed 100644
--- a/drivers/vdpa/ifc/ifcvf_vdpa.c
+++ b/drivers/vdpa/ifc/ifcvf_vdpa.c
@@ -1454,22 +1454,6 @@ static struct rte_vdpa_dev_ops ifcvf_net_ops = {
 	.get_dev_type = ifcvf_get_device_type,
 };
 
-static int
-parse_bool(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	char *endp = NULL;
-
-	if (value == NULL || extra_args == NULL || value[0] == '\0')
-		return -EINVAL;
-
-	unsigned long n = strtoul(value, &endp, 0);
-	if (*endp != '\0' || n > 1)
-		return -1;
-
-	*(bool *)extra_args = (n == 1);
-	return 0;
-}
-
 static int16_t
 ifcvf_pci_get_device_type(struct rte_pci_device *pci_dev)
 {
@@ -1636,8 +1620,8 @@ ifcvf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 		return 1;
 	}
 
-	ret = rte_kvargs_process(kvlist, IFCVF_VDPA_MODE, &parse_bool,
-			&vdpa_mode);
+	ret = rte_kvargs_process_opt(kvlist, IFCVF_VDPA_MODE,
+			rte_kvargs_handle_bool, &vdpa_mode);
 	if (ret < 0 || !vdpa_mode) {
 		rte_kvargs_free(kvlist);
 		return 1;
@@ -1730,8 +1714,8 @@ ifcvf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 	list->internal = internal;
 
 	if (rte_kvargs_count(kvlist, IFCVF_SW_FALLBACK_LM)) {
-		ret = rte_kvargs_process(kvlist, IFCVF_SW_FALLBACK_LM,
-				&parse_bool, &sw_fallback_lm);
+		ret = rte_kvargs_process_opt(kvlist, IFCVF_SW_FALLBACK_LM,
+				rte_kvargs_handle_bool, &sw_fallback_lm);
 		if (ret < 0)
 			goto error;
 	}
-- 
2.53.0

