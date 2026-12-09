Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D590606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 08:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=ssmK/X7i
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D99DB4026D;
	Wed,  9 Dec 2026 09:21:12 +0100 (CET)
Received: from forward503d.mail.yandex.net (forward503d.mail.yandex.net
 [31.44.14.19]) by mails.dpdk.org (Postfix) with ESMTPS id 0A9284013F
 for <dev@dpdk.org>; Wed,  9 Dec 2026 09:21:12 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-14
 (mail-nwsmtp-smtp-production-main-14.yp-c.yandex.net)
 by forward503d.mail.yandex.net (postfix) with ESMTPS id 4F49A10005D;
 Wed, 09 Dec 2026 11:21:10 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-14 with ESMTPSA id
 7LNqUZSeSuQ0-xlIExifp; Wed, 09 Dec 2026 11:21:09 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796804469; bh=JJYXB70NK/pCOpIoFfgVvrthn7u6ijYzQIFO+um4DEg=;
 h=In-Reply-To:Cc:Date:References:To:Subject:Message-ID:From;
 b=ssmK/X7ibNs1OnfFjYYzHPdJ0xPq1ldBrAb/ao99FtM8sWk/TDQuF+6pLOhPRKHjP
 W+dkY4XfdeOI38Jw+lTasUF6znLXCRKljJmBZDvl3m81UY/b+Gp5okSEUk/sA+dfdP
 K3DMYtlaHUpCGRA6t87ARFD5Vcfx33t+mlUBlweQ=
Authentication-Results: mail-nwsmtp-smtp-production-main-14;
 dkim=pass header.i=@yandex.ru
Content-Type: multipart/alternative;
 boundary="------------5eO9oKU7MVIUlufSQHXf9Prg"
Message-ID: <02e462f7-b40a-4650-a807-49dacd07ce5d@yandex.ru>
Date: Wed, 9 Dec 2026 08:21:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/68] kvargs: add numeric conversion helpers
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
 <20261205205221.1131118-10-stephen@networkplumber.org>
 <d940a692-2088-4650-9cdf-a24e593c711f@yandex.ru>
 <20261208124001.76ded484@phoenix.local>
Content-Language: en-US
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
In-Reply-To: <20261208124001.76ded484@phoenix.local>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-1.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------5eO9oKU7MVIUlufSQHXf9Prg
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


08.12.2026 20:40, Stephen Hemminger пишет:
> On Sun, 6 Dec 2026 10:03:57 +0000
> Konstantin Ananyev<konstantin.v.ananyev@yandex.ru> wrote:
>
>>> +
>>> +	base = kvargs_get_base(&str);
>>> +	if (base == 0)
>>> +		return -EINVAL;	/* doubled 0x prefix */
>> Stupid q: why just not use strtoul/strol() for base detection too?
>>
>> I.E. start with base==10.
>>
>> If *endptr == 'x' or 'X' (or 'b'/'B' if we also want to support binary
>> numbers),
>>
>> then give it another try with adjusted base?
>>
>> Probably the same can be done for sign.
> The longer answer from AI was:
>
>
> Not a stupid question, and the retry would work. The reason for doing it
> up front is that the obvious way to write the retry is to hand the string
> back to strtoul() with base 0, and base 0 means a leading zero selects
> octal:
>
> 	strtol("010", &end, 0)	== 8


I understand that part, but we can control the base precisely.

Something like that:

rc = strtoul(str, &end, 10);

if (*end == 0) { /*all good, we are done */};

else if (*end == 'x' || ' *end == 'X') {

/* probably hex, try again */

rc = strtoul(str, &end, 16);

...

} else {

error ("unknown format");

return -EINVAL;

}


>
> That has been a recurring surprise in devargs: no driver documents octal,
> and "010" meaning eight is not what anyone types. kvargs_get_base()
> returns 10 or 16 and never 0, so there is no code path where the C
> library can pick octal for us:
>
> 	static int
> 	kvargs_get_base(const char **str)
> 	{
> 		if (!kvargs_skip_hex_prefix(str))
> 			return 10;
>
> 		return kvargs_has_hex_prefix(*str) ? 0 : 16;
> 	}
>
> (the 0 there is an error signal for a doubled "0x0x" prefix, not a base).
>
> So "010" is ten:
>
> 	rte_kvargs_to_uint("010")	= 10
> 	rte_kvargs_to_uint("0x10")	= 16
> 	rte_kvargs_to_uint("0X1F")	= 31
> 	rte_kvargs_to_uint("0x0x1")	= -EINVAL
>
> On the sign, consuming it first is what lets the unsigned helpers reject
> a negative instead of wrapping it. strtoul() applies the minus sign to
> the unsigned result, so dev_caps_mask=-1 silently enables everything.
> Parsing the magnitude unsigned and applying the sign ourselves gives:
>
> 	rte_kvargs_to_uint("-1")	= -EINVAL
> 	rte_kvargs_to_int("-1")		= -1
>
> It also sidesteps INT64_MIN, whose magnitude is one past INT64_MAX, so
> strtoll() cannot represent it. There is a comment in rte_kvargs_to_int()
> about that.
>
> A retry would need the sign stripped before the prefix anyway, to handle
> "-0x10", so it ends up doing the same two steps in two passes rather
> than one.
--------------5eO9oKU7MVIUlufSQHXf9Prg
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">08.12.2026 20:40, Stephen Hemminger
      пишет:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20261208124001.76ded484@phoenix.local">
      <pre wrap="" class="moz-quote-pre">On Sun, 6 Dec 2026 10:03:57 +0000
Konstantin Ananyev <a class="moz-txt-link-rfc2396E" href="mailto:konstantin.v.ananyev@yandex.ru">&lt;konstantin.v.ananyev@yandex.ru&gt;</a> wrote:

</pre>
      <blockquote type="cite">
        <blockquote type="cite">
          <pre wrap="" class="moz-quote-pre">+
+	base = kvargs_get_base(&amp;str);
+	if (base == 0)
+		return -EINVAL;	/* doubled 0x prefix */  
</pre>
        </blockquote>
        <pre wrap="" class="moz-quote-pre">
Stupid q: why just not use strtoul/strol() for base detection too?

I.E. start with base==10.

If *endptr == 'x' or 'X' (or 'b'/'B' if we also want to support binary 
numbers),

then give it another try with adjusted base?

Probably the same can be done for sign.
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
The longer answer from AI was:


Not a stupid question, and the retry would work. The reason for doing it
up front is that the obvious way to write the retry is to hand the string
back to strtoul() with base 0, and base 0 means a leading zero selects
octal:

	strtol("010", &amp;end, 0)	== 8</pre>
    </blockquote>
    <p><br>
    </p>
    <p>I understand that part, but we can control the base precisely.</p>
    <p>Something like that:</p>
    <p>rc = <span style="white-space: pre-wrap">strtoul(str, &amp;end, 10);</span></p>
    <p><span style="white-space: pre-wrap">if (*end == 0) { /*all good, we are done */};</span></p>
    <p><span style="white-space: pre-wrap">else if (*end == 'x' || '	*end == 'X') {</span></p>
    <p><span style="white-space: pre-wrap">	/* probably hex, try again */</span></p>
    <p><span style="white-space: pre-wrap">	rc = strtoul(str, &amp;end, 16);</span></p>
    <p><span style="white-space: pre-wrap">        ...</span></p>
    <p><span style="white-space: pre-wrap">} else {</span></p>
    <p><span style="white-space: pre-wrap">	error ("unknown format");</span></p>
    <p><span style="white-space: pre-wrap">	return -EINVAL;</span></p>
    <p><span style="white-space: pre-wrap">}</span></p>
    <p><span style="white-space: pre-wrap">
</span></p>
    <p><span style="white-space: pre-wrap">
</span></p>
    <p><br>
    </p>
    <blockquote type="cite"
      cite="mid:20261208124001.76ded484@phoenix.local">
      <pre wrap="" class="moz-quote-pre">

That has been a recurring surprise in devargs: no driver documents octal,
and "010" meaning eight is not what anyone types. kvargs_get_base()
returns 10 or 16 and never 0, so there is no code path where the C
library can pick octal for us:

	static int
	kvargs_get_base(const char **str)
	{
		if (!kvargs_skip_hex_prefix(str))
			return 10;

		return kvargs_has_hex_prefix(*str) ? 0 : 16;
	}

(the 0 there is an error signal for a doubled "0x0x" prefix, not a base).

So "010" is ten:

	rte_kvargs_to_uint("010")	= 10
	rte_kvargs_to_uint("0x10")	= 16
	rte_kvargs_to_uint("0X1F")	= 31
	rte_kvargs_to_uint("0x0x1")	= -EINVAL

On the sign, consuming it first is what lets the unsigned helpers reject
a negative instead of wrapping it. strtoul() applies the minus sign to
the unsigned result, so dev_caps_mask=-1 silently enables everything.
Parsing the magnitude unsigned and applying the sign ourselves gives:

	rte_kvargs_to_uint("-1")	= -EINVAL
	rte_kvargs_to_int("-1")		= -1

It also sidesteps INT64_MIN, whose magnitude is one past INT64_MAX, so
strtoll() cannot represent it. There is a comment in rte_kvargs_to_int()
about that.

A retry would need the sign stripped before the prefix anyway, to handle
"-0x10", so it ends up doing the same two steps in two passes rather
than one.
</pre>
    </blockquote>
  </body>
</html>

--------------5eO9oKU7MVIUlufSQHXf9Prg--
