Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB5E606A31F
	for <dpdk-dev@archiver.kernel.org>; Fri,  1 Jan 2027 12:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TLsNl0Dk
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B8C09401C1;
	Fri,  1 Jan 2027 13:09:43 +0100 (CET)
Received: from forward504d.mail.yandex.net (forward504d.mail.yandex.net
 [IPv6:2a02:6b8:c41:1300:1:45:d181:d504])
 by mails.dpdk.org (Postfix) with ESMTPS id BBA61400FC;
 Fri,  1 Jan 2027 13:09:41 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-98 (unknown)
 by forward504d.mail.yandex.net (postfix) with ESMTPS id D6B371000ED;
 Fri, 01 Jan 2027 15:09:40 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-98 with ESMTPSA id
 b9olZJXXeW20-Ggb8WjOX; Fri, 01 Jan 2027 15:09:39 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1798805379; bh=priuw7QikGyxJ9dFzy28a1+OpIG3xVf1EUvt4HB3Jzk=;
 h=In-Reply-To:Cc:Date:References:To:Subject:Message-ID:From;
 b=TLsNl0DkoZrxaUFlUYJT6hBsLIXWzfswYU4ky85Pd+0ATiRX3swBX12uUz6/wD/tV
 2RC5/DxCri2xWQxglwB32gyrQNOw9vAobiNpGGjhQsJH7hvp9dobOeNuoMNGd4nkr2
 XvfrleTRfqjVrjjLuAf7z3RtfwSig5MXfIO5NHaI=
Authentication-Results: mail-nwsmtp-smtp-production-main-98;
 dkim=pass header.i=@yandex.ru
Content-Type: multipart/alternative;
 boundary="------------wKxdzeTyFBNtAmoaJC4SDcCH"
Message-ID: <764eea81-d377-4909-8e51-3893508ab531@yandex.ru>
Date: Fri, 1 Jan 2027 12:09:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] test/ipsec: create a null crypto device if none is
 found
To: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Cc: dev@dpdk.org, stable@dpdk.org
References: <cover.1798690858.git.s.thilakraj@gmail.com>
 <3c3c03106104ceb600ca0ad34a9cd2a35c4b1534.1798690858.git.s.thilakraj@gmail.com>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <3c3c03106104ceb600ca0ad34a9cd2a35c4b1534.1798690858.git.s.thilakraj@gmail.com>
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
--------------wKxdzeTyFBNtAmoaJC4SDcCH
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



> ipsec_autotest needs a crypto device that supports the NULL algorithms,
> but does not create one. Unless one is given on the command line, e.g.
> with --vdev crypto_null, the whole suite is skipped, including in the
> fast tests run by meson test, so its tests do not run in the CI:
>
>    $ meson test -C build --suite fast-tests ipsec_autotest
>    1/1 DPDK:fast-tests / ipsec_autotest SKIP  0.06s  exit status 77
>
>    USER1: No crypto devices found?
>     + Tests Total :       15
>     + Tests Skipped :     15
>     + Tests Executed :     0
>
> Create a NULL crypto device when no compatible device is found, and
> remove it in the teardown. The suite is still skipped if the NULL
> crypto driver is not built.
>
> Fixes: 05fe65eb66b2 ("test/ipsec: introduce functional test")
> Cc:stable@dpdk.org
>
> Signed-off-by: Thilak Raj Surendra Babu<s.thilakraj@gmail.com>
> ---
>   app/test/test_ipsec.c | 57 ++++++++++++++++++++++++++++---------------
>   1 file changed, 37 insertions(+), 20 deletions(-)
>
> diff --git a/app/test/test_ipsec.c b/app/test/test_ipsec.c
> index b02602f517..7cae7e7586 100644
> --- a/app/test/test_ipsec.c
> +++ b/app/test/test_ipsec.c
> @@ -72,6 +72,7 @@ struct ipsec_testsuite_params {
>   
>   	uint8_t valid_dev;
>   	uint8_t valid_dev_found;
> +	uint8_t null_dev_created;
>   };
>   
>   struct ipsec_unitest_params {
> @@ -287,6 +288,25 @@ check_cryptodev_capability(const struct ipsec_unitest_params *ut,
>   	return rc;
>   }
>   
> +/* Find the first crypto device that supports the algorithms of the tests. */
> +static int
> +find_valid_dev(struct ipsec_testsuite_params *ts_params,
> +	const struct ipsec_unitest_params *ut_params)
> +{
> +	uint8_t i, nb_devs;
> +
> +	nb_devs = rte_cryptodev_count();
> +	for (i = 0; i < nb_devs; i++) {
> +		if (check_cryptodev_capability(ut_params, i) == 0) {
> +			ts_params->valid_dev = i;
> +			ts_params->valid_dev_found = 1;
> +			return 0;
> +		}
> +	}
> +
> +	return -ENODEV;
> +}
> +
>   static int
>   testsuite_setup(void)
>   {
> @@ -295,9 +315,8 @@ testsuite_setup(void)
>   	const struct supported_auth_algo *auth_algo;
>   	const struct supported_cipher_algo *cipher_algo;
>   	struct rte_cryptodev_info info;
> -	uint32_t i, nb_devs, dev_id;
> +	uint32_t dev_id;
>   	size_t sess_sz;
> -	int rc;
>   
>   	memset(ts_params, 0, sizeof(*ts_params));
>   	memset(ut_params, 0, sizeof(*ut_params));
> @@ -313,27 +332,20 @@ testsuite_setup(void)
>   	cipher_algo = find_match_cipher_algo(uparams.cipher_algo);
>   	fill_crypto_xform(ut_params, auth_algo, cipher_algo);
>   
> -	nb_devs = rte_cryptodev_count();
> -	if (nb_devs < 1) {
> -		RTE_LOG(WARNING, USER1, "No crypto devices found?\n");
> -		return TEST_SKIPPED;
> -	}
> -
> -	/* Find first valid crypto device */
> -	for (i = 0; i < nb_devs; i++) {
> -		rc = check_cryptodev_capability(ut_params, i);
> -		if (rc == 0) {
> -			ts_params->valid_dev = i;
> -			ts_params->valid_dev_found = 1;
> -			break;
> +	/*
> +	 * Without a compatible device given on the command line, create a
> +	 * NULL crypto device, so that the tests run by default.
> +	 */
> +	if (find_valid_dev(ts_params, ut_params) != 0) {
> +		if (rte_vdev_init(RTE_STR(CRYPTODEV_NAME_NULL_PMD), NULL) == 0)
> +			ts_params->null_dev_created = 1;
> +		if (find_valid_dev(ts_params, ut_params) != 0) {
> +			RTE_LOG(WARNING, USER1,
> +				"No compatible crypto device found.\n");
> +			return TEST_SKIPPED;
>   		}
>   	}
>   
> -	if (ts_params->valid_dev_found == 0) {
> -		RTE_LOG(WARNING, USER1, "No compatible crypto device found.\n");
> -		return TEST_SKIPPED;
> -	}
> -
>   	ts_params->mbuf_pool = rte_pktmbuf_pool_create(
>   			"CRYPTO_MBUFPOOL",
>   			NUM_MBUFS, MBUF_CACHE_SIZE, 0, MBUF_SIZE,
> @@ -426,6 +438,11 @@ testsuite_teardown(void)
>   		rte_mempool_free(ts_params->qp_conf.mp_session);
>   		ts_params->qp_conf.mp_session = NULL;
>   	}
> +
> +	if (ts_params->null_dev_created) {
> +		rte_vdev_uninit(RTE_STR(CRYPTODEV_NAME_NULL_PMD));
> +		ts_params->null_dev_created = 0;
> +	}
>   }
>   
>   static int

Acked-by: Konstantin Ananyev<konstantin.v.ananyev@yandex.ru>
Tested-by: Konstantin Ananyev<konstantin.v.ananyev@yandex.ru>


--------------wKxdzeTyFBNtAmoaJC4SDcCH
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
    <div class="moz-cite-prefix"><br>
    </div>
    <blockquote type="cite"
cite="mid:3c3c03106104ceb600ca0ad34a9cd2a35c4b1534.1798690858.git.s.thilakraj@gmail.com">
      <pre wrap="" class="moz-quote-pre">ipsec_autotest needs a crypto device that supports the NULL algorithms,
but does not create one. Unless one is given on the command line, e.g.
with --vdev crypto_null, the whole suite is skipped, including in the
fast tests run by meson test, so its tests do not run in the CI:

  $ meson test -C build --suite fast-tests ipsec_autotest
  1/1 DPDK:fast-tests / ipsec_autotest SKIP  0.06s  exit status 77

  USER1: No crypto devices found?
   + Tests Total :       15
   + Tests Skipped :     15
   + Tests Executed :     0

Create a NULL crypto device when no compatible device is found, and
remove it in the teardown. The suite is still skipped if the NULL
crypto driver is not built.

Fixes: 05fe65eb66b2 ("test/ipsec: introduce functional test")
Cc: <a class="moz-txt-link-abbreviated" href="mailto:stable@dpdk.org">stable@dpdk.org</a>

Signed-off-by: Thilak Raj Surendra Babu <a class="moz-txt-link-rfc2396E" href="mailto:s.thilakraj@gmail.com">&lt;s.thilakraj@gmail.com&gt;</a>
---
 app/test/test_ipsec.c | 57 ++++++++++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 20 deletions(-)

diff --git a/app/test/test_ipsec.c b/app/test/test_ipsec.c
index b02602f517..7cae7e7586 100644
--- a/app/test/test_ipsec.c
+++ b/app/test/test_ipsec.c
@@ -72,6 +72,7 @@ struct ipsec_testsuite_params {
 
 	uint8_t valid_dev;
 	uint8_t valid_dev_found;
+	uint8_t null_dev_created;
 };
 
 struct ipsec_unitest_params {
@@ -287,6 +288,25 @@ check_cryptodev_capability(const struct ipsec_unitest_params *ut,
 	return rc;
 }
 
+/* Find the first crypto device that supports the algorithms of the tests. */
+static int
+find_valid_dev(struct ipsec_testsuite_params *ts_params,
+	const struct ipsec_unitest_params *ut_params)
+{
+	uint8_t i, nb_devs;
+
+	nb_devs = rte_cryptodev_count();
+	for (i = 0; i &lt; nb_devs; i++) {
+		if (check_cryptodev_capability(ut_params, i) == 0) {
+			ts_params-&gt;valid_dev = i;
+			ts_params-&gt;valid_dev_found = 1;
+			return 0;
+		}
+	}
+
+	return -ENODEV;
+}
+
 static int
 testsuite_setup(void)
 {
@@ -295,9 +315,8 @@ testsuite_setup(void)
 	const struct supported_auth_algo *auth_algo;
 	const struct supported_cipher_algo *cipher_algo;
 	struct rte_cryptodev_info info;
-	uint32_t i, nb_devs, dev_id;
+	uint32_t dev_id;
 	size_t sess_sz;
-	int rc;
 
 	memset(ts_params, 0, sizeof(*ts_params));
 	memset(ut_params, 0, sizeof(*ut_params));
@@ -313,27 +332,20 @@ testsuite_setup(void)
 	cipher_algo = find_match_cipher_algo(uparams.cipher_algo);
 	fill_crypto_xform(ut_params, auth_algo, cipher_algo);
 
-	nb_devs = rte_cryptodev_count();
-	if (nb_devs &lt; 1) {
-		RTE_LOG(WARNING, USER1, "No crypto devices found?\n");
-		return TEST_SKIPPED;
-	}
-
-	/* Find first valid crypto device */
-	for (i = 0; i &lt; nb_devs; i++) {
-		rc = check_cryptodev_capability(ut_params, i);
-		if (rc == 0) {
-			ts_params-&gt;valid_dev = i;
-			ts_params-&gt;valid_dev_found = 1;
-			break;
+	/*
+	 * Without a compatible device given on the command line, create a
+	 * NULL crypto device, so that the tests run by default.
+	 */
+	if (find_valid_dev(ts_params, ut_params) != 0) {
+		if (rte_vdev_init(RTE_STR(CRYPTODEV_NAME_NULL_PMD), NULL) == 0)
+			ts_params-&gt;null_dev_created = 1;
+		if (find_valid_dev(ts_params, ut_params) != 0) {
+			RTE_LOG(WARNING, USER1,
+				"No compatible crypto device found.\n");
+			return TEST_SKIPPED;
 		}
 	}
 
-	if (ts_params-&gt;valid_dev_found == 0) {
-		RTE_LOG(WARNING, USER1, "No compatible crypto device found.\n");
-		return TEST_SKIPPED;
-	}
-
 	ts_params-&gt;mbuf_pool = rte_pktmbuf_pool_create(
 			"CRYPTO_MBUFPOOL",
 			NUM_MBUFS, MBUF_CACHE_SIZE, 0, MBUF_SIZE,
@@ -426,6 +438,11 @@ testsuite_teardown(void)
 		rte_mempool_free(ts_params-&gt;qp_conf.mp_session);
 		ts_params-&gt;qp_conf.mp_session = NULL;
 	}
+
+	if (ts_params-&gt;null_dev_created) {
+		rte_vdev_uninit(RTE_STR(CRYPTODEV_NAME_NULL_PMD));
+		ts_params-&gt;null_dev_created = 0;
+	}
 }
 
 static int</pre>
    </blockquote>
    <pre>Acked-by: Konstantin Ananyev <a class="moz-txt-link-rfc2396E"
    href="mailto:konstantin.v.ananyev@yandex.ru">&lt;konstantin.v.ananyev@yandex.ru&gt;</a>
Tested-by: Konstantin Ananyev <a class="moz-txt-link-rfc2396E"
    href="mailto:konstantin.v.ananyev@yandex.ru">&lt;konstantin.v.ananyev@yandex.ru&gt;</a></pre>
    <p><br>
    </p>
    <blockquote type="cite"
cite="mid:3c3c03106104ceb600ca0ad34a9cd2a35c4b1534.1798690858.git.s.thilakraj@gmail.com">
      <pre wrap="" class="moz-quote-pre">
</pre>
    </blockquote>
  </body>
</html>

--------------wKxdzeTyFBNtAmoaJC4SDcCH--
