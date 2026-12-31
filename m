Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1035606A683
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 11:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=sna4Cpem
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0B4AB40237;
	Thu, 31 Dec 2026 12:30:03 +0100 (CET)
Received: from forward504a.mail.yandex.net (forward504a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d504])
 by mails.dpdk.org (Postfix) with ESMTPS id 63696401F4;
 Thu, 31 Dec 2026 12:30:01 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-62
 (mail-nwsmtp-smtp-production-main-62.yp-c.yandex.net)
 by forward504a.mail.yandex.net (postfix) with ESMTPS id 7359BC0149;
 Thu, 31 Dec 2026 14:29:59 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-62 with ESMTPSA id
 tTmsKUhZCOs0-GYnRR1WL; Thu, 31 Dec 2026 14:29:58 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1798716598; bh=bYQK5A9cN1ejV39peYBkCb40NuJOUN8WL7OU21w7xC0=;
 h=In-Reply-To:Cc:Date:References:To:Subject:Message-ID:From;
 b=sna4Cpem/rfPCV07G2U9jbmJGmzjjni/FVFkP/Mppc5g1STQ0a88gLrf396lfzLjk
 BgrdhS4qUuaRZ84Wjq4BVfyIRu9tkH+X4Bw/hvsmoGqz1cp7pwLcfkedzO+a/5dcUX
 nvrJI7GDGZaZ4ZRkCPvVSH045chBmRQfGilZQVY4=
Authentication-Results: mail-nwsmtp-smtp-production-main-62;
 dkim=pass header.i=@yandex.ru
Content-Type: multipart/alternative;
 boundary="------------wcLDMaUirAixpUP91D9EdsDk"
Message-ID: <072d3520-375f-4797-9b02-cf160e5123a8@yandex.ru>
Date: Thu, 31 Dec 2026 11:29:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] test/ipsec: fix crash on security session creation
To: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Akhil Goyal <gakhil@marvell.com>, anoobj@marvell.com
Cc: dev@dpdk.org, stable@dpdk.org
References: <cover.1798690858.git.s.thilakraj@gmail.com>
 <9ad7bbadfc2d0af8b806a8656f6bdd18fde40715.1798690858.git.s.thilakraj@gmail.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <9ad7bbadfc2d0af8b806a8656f6bdd18fde40715.1798690858.git.s.thilakraj@gmail.com>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------wcLDMaUirAixpUP91D9EdsDk
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> Since the private mempool of security sessions was removed,
> rte_security_session_create() calls the session_get_size callback of
> the security context unconditionally. The dummy context of the IPsec
> unit tests has none, so ipsec_autotest crashes in its first test with
> an inline session, and the tests after it never run:
>
>    $ DPDK_TEST=ipsec_autotest dpdk-test --no-huge --vdev crypto_null
>    RTE>>ipsec_autotest
>    Segmentation fault (core dumped)
>
>    #0  0x0000000000000000 in ?? ()
>    #1  rte_security_session_create ()
>    #2  create_sa ()
>    #3  test_ipsec_inline_crypto_inb_burst_null_null_wrapper ()
>
> Add a session_get_size callback that returns 0: the dummy sessions
> have no private data.
>
> Fixes: 3f3fc3308bd0 ("security: remove private mempool usage")
> Cc:stable@dpdk.org
>
> Signed-off-by: Thilak Raj Surendra Babu<s.thilakraj@gmail.com>
> ---
>   .mailmap              | 1 +
>   app/test/test_ipsec.c | 8 ++++++++
>   2 files changed, 9 insertions(+)
>
> diff --git a/.mailmap b/.mailmap
> index a0096fb97a..224d4546ac 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -1719,6 +1719,7 @@ Thiago Martins<thiagocmartinsc@gmail.com>
>   Thibaut Collet<thibaut.collet@6wind.com>
>   Thierry Herbelot<thierry.herbelot@6wind.com>
>   Thierry Martin<thierry.martin.public@gmail.com>
> +Thilak Raj Surendra Babu<s.thilakraj@gmail.com>
>   Thinh Tran<thinhtr@linux.vnet.ibm.com>
>   Thiyagarajan P<thiyagarajan.p@amd.com>
>   Thomas F Herbert<therbert@redhat.com>
> diff --git a/app/test/test_ipsec.c b/app/test/test_ipsec.c
> index b5a430996d..b02602f517 100644
> --- a/app/test/test_ipsec.c
> +++ b/app/test/test_ipsec.c
> @@ -178,8 +178,16 @@ dummy_sec_destroy(void *device, struct rte_security_session *sess)
>   	return 0;
>   }
>   
> +static unsigned int
> +dummy_sec_get_size(void *device)
> +{
> +	RTE_SET_USED(device);
> +	return 0;
> +}
> +
>   static const struct rte_security_ops dummy_sec_ops = {
>   	.session_create = dummy_sec_create,
> +	.session_get_size = dummy_sec_get_size,
>   	.session_destroy = dummy_sec_destroy,
>   };
>   

Thanks for the catch and for the patch.
Though looking at it a bit I think the fix is incomplete:
rte_security_create() shouldn't call instance->ops->session_get_size()
unconditionally.
Instead it is has to check that the pointer is not NULL.
If it is, then I suppose we have two choices:
a) if session_get_size() is a mandatory ops, then rte_security_session_create() should fail
b) if it is optional, then just skip the call and set sess_priv_size = 0.
Something like:
-       sess_priv_size = instance->ops->session_get_size(instance->device);
+       sess_priv_size = (instance->ops->session_get_size == NULL) ? 0 :
+               instance->ops->session_get_size(instance->device);

I am for variant b).
Akhil and Anoob what would be your preference here?
Konstantin
    



--------------wcLDMaUirAixpUP91D9EdsDk
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <pre class="moz-cite-prefix">
</pre>
    <blockquote type="cite"
cite="mid:9ad7bbadfc2d0af8b806a8656f6bdd18fde40715.1798690858.git.s.thilakraj@gmail.com">
      <pre wrap="" class="moz-quote-pre">Since the private mempool of security sessions was removed,
rte_security_session_create() calls the session_get_size callback of
the security context unconditionally. The dummy context of the IPsec
unit tests has none, so ipsec_autotest crashes in its first test with
an inline session, and the tests after it never run:

  $ DPDK_TEST=ipsec_autotest dpdk-test --no-huge --vdev crypto_null
  RTE&gt;&gt;ipsec_autotest
  Segmentation fault (core dumped)

  #0  0x0000000000000000 in ?? ()
  #1  rte_security_session_create ()
  #2  create_sa ()
  #3  test_ipsec_inline_crypto_inb_burst_null_null_wrapper ()

Add a session_get_size callback that returns 0: the dummy sessions
have no private data.

Fixes: 3f3fc3308bd0 ("security: remove private mempool usage")
Cc: <a class="moz-txt-link-abbreviated" href="mailto:stable@dpdk.org">stable@dpdk.org</a>

Signed-off-by: Thilak Raj Surendra Babu <a class="moz-txt-link-rfc2396E" href="mailto:s.thilakraj@gmail.com">&lt;s.thilakraj@gmail.com&gt;</a>
---
 .mailmap              | 1 +
 app/test/test_ipsec.c | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/.mailmap b/.mailmap
index a0096fb97a..224d4546ac 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1719,6 +1719,7 @@ Thiago Martins <a class="moz-txt-link-rfc2396E" href="mailto:thiagocmartinsc@gmail.com">&lt;thiagocmartinsc@gmail.com&gt;</a>
 Thibaut Collet <a class="moz-txt-link-rfc2396E" href="mailto:thibaut.collet@6wind.com">&lt;thibaut.collet@6wind.com&gt;</a>
 Thierry Herbelot <a class="moz-txt-link-rfc2396E" href="mailto:thierry.herbelot@6wind.com">&lt;thierry.herbelot@6wind.com&gt;</a>
 Thierry Martin <a class="moz-txt-link-rfc2396E" href="mailto:thierry.martin.public@gmail.com">&lt;thierry.martin.public@gmail.com&gt;</a>
+Thilak Raj Surendra Babu <a class="moz-txt-link-rfc2396E" href="mailto:s.thilakraj@gmail.com">&lt;s.thilakraj@gmail.com&gt;</a>
 Thinh Tran <a class="moz-txt-link-rfc2396E" href="mailto:thinhtr@linux.vnet.ibm.com">&lt;thinhtr@linux.vnet.ibm.com&gt;</a>
 Thiyagarajan P <a class="moz-txt-link-rfc2396E" href="mailto:thiyagarajan.p@amd.com">&lt;thiyagarajan.p@amd.com&gt;</a>
 Thomas F Herbert <a class="moz-txt-link-rfc2396E" href="mailto:therbert@redhat.com">&lt;therbert@redhat.com&gt;</a>
diff --git a/app/test/test_ipsec.c b/app/test/test_ipsec.c
index b5a430996d..b02602f517 100644
--- a/app/test/test_ipsec.c
+++ b/app/test/test_ipsec.c
@@ -178,8 +178,16 @@ dummy_sec_destroy(void *device, struct rte_security_session *sess)
 	return 0;
 }
 
+static unsigned int
+dummy_sec_get_size(void *device)
+{
+	RTE_SET_USED(device);
+	return 0;
+}
+
 static const struct rte_security_ops dummy_sec_ops = {
 	.session_create = dummy_sec_create,
+	.session_get_size = dummy_sec_get_size,
 	.session_destroy = dummy_sec_destroy,
 };
 </pre>
    </blockquote>
    <pre>Thanks for the catch and for the patch.
Though looking at it a bit I think the fix is incomplete:
rte_security_create() shouldn't call instance-&gt;ops-&gt;session_get_size()
unconditionally.
Instead it is has to check that the pointer is not NULL.
If it is, then I suppose we have two choices:
a) if session_get_size() is a mandatory ops, then rte_security_session_create() should fail
b) if it is optional, then just skip the call and set sess_priv_size = 0.
Something like:
-       sess_priv_size = instance-&gt;ops-&gt;session_get_size(instance-&gt;device);
+       sess_priv_size = (instance-&gt;ops-&gt;session_get_size == NULL) ? 0 :
+               instance-&gt;ops-&gt;session_get_size(instance-&gt;device);

I am for variant b).
Akhil and Anoob what would be your preference here?
Konstantin
   </pre>
    <p><br>
    </p>
    <p><br>
    </p>
    <blockquote type="cite"
cite="mid:9ad7bbadfc2d0af8b806a8656f6bdd18fde40715.1798690858.git.s.thilakraj@gmail.com">
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
  </body>
</html>

--------------wcLDMaUirAixpUP91D9EdsDk--
