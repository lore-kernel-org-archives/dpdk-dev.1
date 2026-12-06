Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D2D606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 10:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=Fv9P01X9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E541240296;
	Sun,  6 Dec 2026 11:04:03 +0100 (CET)
Received: from forward502d.mail.yandex.net (forward502d.mail.yandex.net
 [31.44.14.18]) by mails.dpdk.org (Postfix) with ESMTPS id C86864026A
 for <dev@dpdk.org>; Sun,  6 Dec 2026 11:04:01 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-93 (unknown)
 by forward502d.mail.yandex.net (postfix) with ESMTPS id E0850C03A7;
 Sun, 06 Dec 2026 13:04:00 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-93 with ESMTPSA id
 w3M09OnWBSw0-2PxZElmj; Sun, 06 Dec 2026 13:04:00 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796551440; bh=XB+JEO/KZoYgRDljVMAMXE3kliBj9Somrpu42UxyTT0=;
 h=In-Reply-To:From:Date:References:To:Subject:Message-ID;
 b=Fv9P01X9LHgfIuv/KWVFTiTmg09e48cWUIGsq5pEsimbQ78C6lqOxZAASldzjq2ow
 Z0H2MKqu1r3m3eD3FE6ljhIB35jy3fuPLDUm90yWbKxJD57uTJZlHfd6tTTPCDB2au
 dC4RolzUe+ATyuVQEtQ4bR2C1JhYW35GxnvJqe8I=
Authentication-Results: mail-nwsmtp-smtp-production-main-93;
 dkim=pass header.i=@yandex.ru
Message-ID: <d940a692-2088-4650-9cdf-a24e593c711f@yandex.ru>
Date: Sun, 6 Dec 2026 10:03:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/68] kvargs: add numeric conversion helpers
To: Stephen Hemminger <stephen@networkplumber.org>, dev@dpdk.org
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-10-stephen@networkplumber.org>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261205205221.1131118-10-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


05.12.2026 20:49, Stephen Hemminger пишет:
> Drivers which take numeric values in devargs each open code the
> conversion from string to integer, and often get it wrong.
> A survey of the tree finds at least fifteen separate
> implementations of "parse an unsigned integer devarg", of which two are
> exported from lib/ and byte for byte identical to each other.
>
> The recurring bugs are:
>
>    - atoi() is used, so overflow is undefined and nothing is validated;
>    - errno is checked without being reset first, so an unrelated earlier
>      failure rejects a valid value;
>    - errno is checked but endptr is not, so "foo" is silently accepted
>      as zero;
>    - endptr is checked but errno is not, so an overflowing value is
>      accepted as ULLONG_MAX;
>    - the result is stored into a narrower type with no range check, so
>      nb_desc=65537 silently becomes 1;
>    - strtoul() is used for an unsigned target, so a leading '-' is
>      accepted and wrapped around, and dev_caps_mask=-1 enables
>      everything;
>    - the value is dereferenced without checking for NULL, so a key given
>      with no value segfaults;
>    - base 0 is passed, so a leading zero unexpectedly selects octal.
>
> Add a set of helpers matching arg_handler_t, so they can be passed
> straight to rte_kvargs_process(), covering the integer types drivers
> actually store into. Each validates the whole string and only writes
> the target on success, so a caller supplied default survives a bad
> argument.
>
> Add rte_kvargs_handle_bool for on/off style arguments. It accepts the
> word forms which only sfc supports today, and treats a key given
> without a value as true.
>
> Where a driver needs a range narrower than the target type, expose the
> underlying rte_kvargs_to_uint and rte_kvargs_to_int.
>
> Octal is deliberately not supported: no driver documents it, and
> reading "010" as eight has been a recurring surprise.
>
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>   app/test/test_kvargs.c                 | 221 +++++++++++++
>   doc/guides/prog_guide/devargs.rst      |  18 +
>   doc/guides/rel_notes/release_27_03.rst |   9 +
>   lib/kvargs/rte_kvargs.c                | 441 +++++++++++++++++++++++++
>   lib/kvargs/rte_kvargs.h                | 186 +++++++++++
>   5 files changed, 875 insertions(+)
>
> diff --git a/app/test/test_kvargs.c b/app/test/test_kvargs.c
> index a14b75948a..b74dfd6acb 100644
> --- a/app/test/test_kvargs.c
> +++ b/app/test/test_kvargs.c
> @@ -2,6 +2,8 @@
>    * Copyright 2014 6WIND S.A.
>    */
>   
> +#include <errno.h>
> +#include <stdint.h>
>   #include <stdlib.h>
>   #include <stdio.h>
>   #include <string.h>
> @@ -328,6 +330,221 @@ static int test_invalid_kvargs(void)
>   	return -1;
>   }
>   
> +/* Check the numeric conversion helpers on a value passed through kvargs. */
> +static int
> +handle_one(arg_handler_t handler, const char *value, void *opaque)
> +{
> +	struct rte_kvargs *kvlist;
> +	char args[128];
> +	int ret;
> +
> +	if (value != NULL)
> +		snprintf(args, sizeof(args), "k=%s", value);
> +	else
> +		snprintf(args, sizeof(args), "k");
> +
> +	kvlist = rte_kvargs_parse(args, NULL);
> +	if (kvlist == NULL)
> +		return -1;
> +
> +	ret = rte_kvargs_process_opt(kvlist, "k", handler, opaque);
> +	rte_kvargs_free(kvlist);
> +
> +	/* rte_kvargs_process_opt() flattens the handler error to -1. */
> +	return ret;
> +}
> +
> +/* A handler must accept a good value, and leave the target alone otherwise. */
> +#define CHECK_GOOD(handler, type, str, expected) do { \
> +	type v = (type)0x5a; \
> +	TEST_ASSERT_SUCCESS(handle_one(handler, str, &v), \
> +			    "%s rejected \"%s\"", #handler, str); \
> +	TEST_ASSERT_EQUAL(v, (type)(expected), \
> +			  "%s(\"%s\") gave the wrong value", #handler, str); \
> +} while (0)
> +
> +#define CHECK_BAD(handler, type, str) do { \
> +	type v = (type)0x5a; \
> +	TEST_ASSERT_FAIL(handle_one(handler, str, &v), \
> +			 "%s accepted \"%s\"", #handler, str); \
> +	TEST_ASSERT_EQUAL(v, (type)0x5a, \
> +			  "%s clobbered the target on \"%s\"", #handler, str); \
> +} while (0)
> +
> +static int
> +test_handle_unsigned(void)
> +{
> +	CHECK_GOOD(rte_kvargs_handle_u8, uint8_t, "0", 0);
> +	CHECK_GOOD(rte_kvargs_handle_u8, uint8_t, "255", 255);
> +	CHECK_GOOD(rte_kvargs_handle_u8, uint8_t, "0xff", 255);
> +	CHECK_GOOD(rte_kvargs_handle_u8, uint8_t, "0XFF", 255);
> +	CHECK_GOOD(rte_kvargs_handle_u8, uint8_t, "+7", 7);
> +	/* A leading zero must not select octal. */
> +	CHECK_GOOD(rte_kvargs_handle_u8, uint8_t, "010", 10);
> +	CHECK_BAD(rte_kvargs_handle_u8, uint8_t, "256");
> +	CHECK_BAD(rte_kvargs_handle_u8, uint8_t, "-1");
> +
> +	CHECK_GOOD(rte_kvargs_handle_u16, uint16_t, "65535", 65535);
> +	CHECK_BAD(rte_kvargs_handle_u16, uint16_t, "65536");
> +
> +	CHECK_GOOD(rte_kvargs_handle_u32, uint32_t, "4294967295", UINT32_MAX);
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "4294967296");
> +
> +	CHECK_GOOD(rte_kvargs_handle_u64, uint64_t, "18446744073709551615",
> +		   UINT64_MAX);
> +	CHECK_GOOD(rte_kvargs_handle_u64, uint64_t, "0xffffffffffffffff",
> +		   UINT64_MAX);
> +	CHECK_BAD(rte_kvargs_handle_u64, uint64_t, "18446744073709551616");
> +
> +	CHECK_GOOD(rte_kvargs_handle_uint, unsigned int, "42", 42);
> +	CHECK_GOOD(rte_kvargs_handle_size, size_t, "42", 42);
> +
> +	/* Malformed values, rejected for every width. */
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "abc");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "12abc");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "12 34");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "0x");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "0x0x10");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "0X0X10");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "--1");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "+-1");
> +	/* strtoull() would skip the space and negate what follows. */
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "+ 1");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "- 1");
> +	CHECK_BAD(rte_kvargs_handle_u32, uint32_t, "+ -1");
> +	/* Trailing white space is fine, though. */
> +	CHECK_GOOD(rte_kvargs_handle_u32, uint32_t, " 12 ", 12);
> +
> +	/* A key with no value at all. */
> +	{
> +		uint32_t v = 0x5a;
> +
> +		TEST_ASSERT_FAIL(handle_one(rte_kvargs_handle_u32, NULL, &v),
> +				 "u32 accepted a key with no value");
> +		TEST_ASSERT_EQUAL(v, 0x5aU, "target clobbered");
> +	}
> +
> +	return TEST_SUCCESS;
> +}
> +
> +static int
> +test_handle_signed(void)
> +{
> +	CHECK_GOOD(rte_kvargs_handle_i8, int8_t, "-128", -128);
> +	CHECK_GOOD(rte_kvargs_handle_i8, int8_t, "127", 127);
> +	CHECK_BAD(rte_kvargs_handle_i8, int8_t, "-129");
> +	CHECK_BAD(rte_kvargs_handle_i8, int8_t, "128");
> +
> +	CHECK_GOOD(rte_kvargs_handle_i16, int16_t, "-32768", -32768);
> +	CHECK_BAD(rte_kvargs_handle_i16, int16_t, "32768");
> +
> +	CHECK_GOOD(rte_kvargs_handle_i32, int32_t, "-2147483648", INT32_MIN);
> +	CHECK_BAD(rte_kvargs_handle_i32, int32_t, "2147483648");
> +
> +	/* INT64_MIN has a magnitude one past INT64_MAX. */
> +	CHECK_GOOD(rte_kvargs_handle_i64, int64_t, "-9223372036854775808",
> +		   INT64_MIN);
> +	CHECK_GOOD(rte_kvargs_handle_i64, int64_t, "9223372036854775807",
> +		   INT64_MAX);
> +	CHECK_BAD(rte_kvargs_handle_i64, int64_t, "9223372036854775808");
> +	CHECK_BAD(rte_kvargs_handle_i64, int64_t, "-9223372036854775809");
> +
> +	/* A sign in front of a hex value. */
> +	CHECK_GOOD(rte_kvargs_handle_i32, int32_t, "-0x10", -16);
> +	CHECK_BAD(rte_kvargs_handle_i32, int32_t, "-0x0x10");
> +
> +	CHECK_GOOD(rte_kvargs_handle_int, int, "-1", -1);
> +	CHECK_GOOD(rte_kvargs_handle_int, int, "+1", 1);
> +	CHECK_BAD(rte_kvargs_handle_int, int, "");
> +	CHECK_BAD(rte_kvargs_handle_int, int, "1x");
> +	CHECK_BAD(rte_kvargs_handle_int, int, "-");
> +	CHECK_BAD(rte_kvargs_handle_int, int, "- 1");
> +	CHECK_BAD(rte_kvargs_handle_int, int, "--1");
> +
> +	CHECK_GOOD(rte_kvargs_handle_long, long, "-1", -1);
> +	CHECK_GOOD(rte_kvargs_handle_long, long, "+1", 1);
> +	CHECK_BAD(rte_kvargs_handle_long, long, "");
> +	CHECK_BAD(rte_kvargs_handle_long, long, "1x");
> +
> +	CHECK_GOOD(rte_kvargs_handle_ulong, unsigned long, "1", 1);
> +	CHECK_GOOD(rte_kvargs_handle_ulong, unsigned long, "0x10", 16);
> +	CHECK_BAD(rte_kvargs_handle_ulong, unsigned long, "-1");
> +	CHECK_BAD(rte_kvargs_handle_ulong, unsigned long, "1x");
> +
> +	return TEST_SUCCESS;
> +}
> +
> +static int
> +test_handle_bool(void)
> +{
> +	static const char * const yes[] = {
> +		"1", "y", "Y", "yes", "YES", "on", "On", "true", "TRUE",
> +	};
> +	static const char * const no[] = {
> +		"0", "n", "N", "no", "NO", "off", "Off", "false", "FALSE",
> +	};
> +	unsigned int i;
> +	bool v;
> +
> +	for (i = 0; i < RTE_DIM(yes); i++) {
> +		v = false;
> +		TEST_ASSERT_SUCCESS(handle_one(rte_kvargs_handle_bool, yes[i], &v),
> +				    "bool rejected \"%s\"", yes[i]);
> +		TEST_ASSERT(v, "\"%s\" should be true", yes[i]);
> +	}
> +
> +	for (i = 0; i < RTE_DIM(no); i++) {
> +		v = true;
> +		TEST_ASSERT_SUCCESS(handle_one(rte_kvargs_handle_bool, no[i], &v),
> +				    "bool rejected \"%s\"", no[i]);
> +		TEST_ASSERT(!v, "\"%s\" should be false", no[i]);
> +	}
> +
> +	/* A bare key is enough to enable the option. */
> +	v = false;
> +	TEST_ASSERT_SUCCESS(handle_one(rte_kvargs_handle_bool, NULL, &v),
> +			    "bool rejected a key with no value");
> +	TEST_ASSERT(v, "a key with no value should be true");
> +
> +	/* But a blank value is not a missing one. */
> +	CHECK_BAD(rte_kvargs_handle_bool, bool, "");
> +	CHECK_BAD(rte_kvargs_handle_bool, bool, "2");
> +	CHECK_BAD(rte_kvargs_handle_bool, bool, "yep");
> +
> +	return TEST_SUCCESS;
> +}
> +
> +static int
> +test_kvargs_to_range(void)
> +{
> +	uint64_t u = 0x5a;
> +	int64_t s = 0x5a;
> +
> +	TEST_ASSERT_SUCCESS(rte_kvargs_to_uint("10", 0, 10, &u), "10 in [0,10]");
> +	TEST_ASSERT_EQUAL(u, 10U, "wrong value");
> +
> +	TEST_ASSERT_EQUAL(rte_kvargs_to_uint("11", 0, 10, &u), -ERANGE,
> +			  "11 should be out of [0,10]");
> +	TEST_ASSERT_EQUAL(u, 10U, "target clobbered on range error");
> +
> +	TEST_ASSERT_EQUAL(rte_kvargs_to_uint("0", 1, 10, &u), -ERANGE,
> +			  "0 should be out of [1,10]");
> +	TEST_ASSERT_EQUAL(rte_kvargs_to_uint(NULL, 0, 10, &u), -EINVAL,
> +			  "NULL should be rejected");
> +	TEST_ASSERT_EQUAL(rte_kvargs_to_uint("x", 0, 10, &u), -EINVAL,
> +			  "\"x\" should be rejected");
> +	TEST_ASSERT_EQUAL(rte_kvargs_to_uint("5", 0, 10, NULL), -EINVAL,
> +			  "a NULL result should be rejected");
> +
> +	TEST_ASSERT_SUCCESS(rte_kvargs_to_int("-5", -10, 10, &s), "-5 in [-10,10]");
> +	TEST_ASSERT_EQUAL(s, -5, "wrong value");
> +	TEST_ASSERT_EQUAL(rte_kvargs_to_int("-11", -10, 10, &s), -ERANGE,
> +			  "-11 should be out of [-10,10]");
> +
> +	return TEST_SUCCESS;
> +}
> +
>   static struct unit_test_suite kvargs_test_suite  = {
>   	.suite_name = "Kvargs Unit Test Suite",
>   	.setup = NULL,
> @@ -354,6 +571,10 @@ static struct unit_test_suite kvargs_test_suite  = {
>   		TEST_CASE(test_parse_empty_elements),
>   		TEST_CASE(test_parse_with_only_key),
>   		TEST_CASE(test_invalid_kvargs),
> +		TEST_CASE(test_handle_unsigned),
> +		TEST_CASE(test_handle_signed),
> +		TEST_CASE(test_handle_bool),
> +		TEST_CASE(test_kvargs_to_range),
>   		TEST_CASES_END() /**< NULL terminate unit test array */
>   	}
>   };
> diff --git a/doc/guides/prog_guide/devargs.rst b/doc/guides/prog_guide/devargs.rst
> index c8a7224aa0..b73ad20cf6 100644
> --- a/doc/guides/prog_guide/devargs.rst
> +++ b/doc/guides/prog_guide/devargs.rst
> @@ -248,6 +248,24 @@ PMD drivers can parse devargs using the kvargs library:
>          return 0;
>      }
>   
> +Rather than writing a handler for each numeric argument, use the
> +conversion handlers provided by kvargs, which do the range checking:
> +
> +.. code-block:: c
> +
> +   uint16_t queues = 1;
> +   bool scalar = false;
> +
> +   rte_kvargs_process(kvlist, "queues", rte_kvargs_handle_u16, &queues);
> +   rte_kvargs_process_opt(kvlist, "scalar", rte_kvargs_handle_bool, &scalar);
> +
> +Boolean arguments accept ``1``, ``y``, ``yes``, ``on`` and ``true``,
> +case insensitively, and their negative counterparts. A bare ``scalar``
> +with no value means true, but reaches the handler only through
> +rte_kvargs_process_opt(); rte_kvargs_process() rejects a missing value
> +first. An empty ``scalar=`` is rejected, since that is what an unset
> +shell variable expands to.
> +
>   For Ethernet devices, use ``rte_eth_devargs_parse()``
>   to parse standard Ethernet arguments like representors:
>   
> diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
> index 36101f52d6..f98efba364 100644
> --- a/doc/guides/rel_notes/release_27_03.rst
> +++ b/doc/guides/rel_notes/release_27_03.rst
> @@ -55,6 +55,15 @@ New Features
>        Also, make sure to start the actual text at the margin.
>        =======================================================
>   
> +* **Added conversion helpers to kvargs.**
> +
> +  Added ``arg_handler_t`` compatible helpers which convert a device argument
> +  and check its range, so that a malformed or out of range value is reported
> +  and rejected instead of being truncated, wrapped around or taken as zero.
> +  See ``rte_kvargs.h`` for the full list.
> +
> +  * Added handlers storing into the integer types and ``bool``.
> +
>   
>   Removed Items
>   -------------
> diff --git a/lib/kvargs/rte_kvargs.c b/lib/kvargs/rte_kvargs.c
> index 4e3198b33f..46241ba944 100644
> --- a/lib/kvargs/rte_kvargs.c
> +++ b/lib/kvargs/rte_kvargs.c
> @@ -3,15 +3,28 @@
>    * Copyright(c) 2014 6WIND S.A.
>    */
>   
> +#include <ctype.h>
> +#include <errno.h>
> +#include <inttypes.h>
> +#include <limits.h>
>   #include <string.h>
>   #include <stdlib.h>
>   #include <stdbool.h>
> +#include <stdint.h>
>   
>   #include <eal_export.h>
> +#include <rte_common.h>
> +#include <rte_log.h>
>   #include <rte_os_shim.h>
>   
>   #include "rte_kvargs.h"
>   
> +RTE_LOG_REGISTER_DEFAULT(kvargs_logtype, INFO);
> +#define RTE_LOGTYPE_KVARGS kvargs_logtype
> +
> +#define KVARGS_LOG(level, ...) \
> +	RTE_LOG_LINE(level, KVARGS, __VA_ARGS__)
> +
>   /*
>    * Receive a string with a list of arguments following the pattern
>    * key=value,key=value,... and insert them into the list.
> @@ -309,3 +322,431 @@ rte_kvargs_parse_delim(const char *args, const char * const valid_keys[],
>   	free(copy);
>   	return kvlist;
>   }
> +
> +/*
> + * Determine the base of a numeric value and skip over its prefix.
> + *
> + * Only decimal and 0x/0X hexadecimal are recognized. Octal is deliberately
> + * not supported: no driver documents it, and silently reading "010" as eight
> + * has been a recurring source of surprise.
> + *
> + * Returns the base, and advances *str past the "0x" prefix if there is one.
> + * Returns 0 if what follows the prefix is a second one: strtoull() would
> + * strip that itself, making "0x0x10" sixteen rather than the garbage it is.
> + */
> +static int
> +kvargs_get_base(const char **str)
> +{
> +	const char *s = *str;
> +
> +	if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X') &&
> +	    isxdigit((unsigned char)s[2])) {
> +		s += 2;
> +		if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X'))
> +			return 0;
> +		*str = s;
> +		return 16;
> +	}
> +
> +	return 10;
> +}
> +
> +/* Skip trailing white space, and tell whether anything else is left. */
> +static bool
> +kvargs_at_end(const char *str)
> +{
> +	while (isspace((unsigned char)*str))
> +		str++;
> +
> +	return *str == '\0';
> +}
> +
> +/*
> + * Consume an optional sign, and report whether it was negative.
> + *
> + * strtoull() skips white space and a sign of its own, and negates on '-',
> + * so the sign has to be taken away from it: it is handled here and anything
> + * that follows must be a digit or an 0x prefix. That rejects "+-1" and
> + * "- 1", which strtoull() would otherwise accept.
> + */
> +static bool
> +kvargs_get_sign(const char **str)
> +{
> +	const char *s = *str;
> +	bool negative;
> +
> +	while (isspace((unsigned char)*s))
> +		s++;
> +
> +	negative = (*s == '-');
> +	if (*s == '-' || *s == '+')
> +		s++;
> +
> +	*str = s;
> +	return negative;
> +}
> +
> +RTE_EXPORT_EXPERIMENTAL_SYMBOL(rte_kvargs_to_uint, 27.03)
> +int
> +rte_kvargs_to_uint(const char *value, uint64_t min, uint64_t max,
> +		   uint64_t *result)
> +{
> +	const char *str = value;
> +	unsigned long long val;
> +	char *endptr;
> +	int base;
> +
> +	if (str == NULL || result == NULL)
> +		return -EINVAL;
> +
> +	/* "-1" would otherwise be silently wrapped around to UINT64_MAX. */
> +	if (kvargs_get_sign(&str))
> +		return -EINVAL;
> +
> +	base = kvargs_get_base(&str);
> +	if (base == 0)
> +		return -EINVAL;	/* doubled 0x prefix */

Stupid q: why just not use strtoul/strol() for base detection too?

I.E. start with base==10.

If *endptr == 'x' or 'X' (or 'b'/'B' if we also want to support binary 
numbers),

then give it another try with adjusted base?

Probably the same can be done for sign.


> +
> +	/* Nothing may sit between the sign and the digits. */
> +	if (!isxdigit((unsigned char)*str))
> +		return -EINVAL;
> +
> +	errno = 0;
> +	val = strtoull(str, &endptr, base);
> +	if (endptr == str)
> +		return -EINVAL;	/* no digits in this base */
> +	if (errno == ERANGE)
> +		return -ERANGE;
> +	if (errno != 0)
> +		return -EINVAL;
> +	if (!kvargs_at_end(endptr))
> +		return -EINVAL;	/* trailing garbage */
> +
> +	if (val < min || val > max)
> +		return -ERANGE;
> +
> +	*result = val;
> +	return 0;
> +}
> +
>
