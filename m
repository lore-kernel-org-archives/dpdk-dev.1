Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F381606A321
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 13:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=cIN/2BmX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 1311940299;
	Sun,  6 Dec 2026 14:58:07 +0100 (CET)
Received: from forward501d.mail.yandex.net (forward501d.mail.yandex.net
 [31.44.14.17]) by mails.dpdk.org (Postfix) with ESMTPS id E605440296
 for <dev@dpdk.org>; Sun,  6 Dec 2026 14:58:04 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-83
 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
 by forward501d.mail.yandex.net (postfix) with ESMTPS id 2C5E98011A;
 Sun, 06 Dec 2026 16:58:02 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id
 rvPIZnoZp8c0-2608ZyJb; Sun, 06 Dec 2026 16:57:58 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796565481; bh=AIywXKtVnkXmfROs3rrqZiTBZYMTks7lOKhySOB9+VQ=;
 h=In-Reply-To:Cc:Date:References:To:Subject:Message-ID:From;
 b=cIN/2BmX0QccvkHc4nxcDire7mhCgNsV3QFkUCiGiyTQr7kivrHXgmtqapCwYa6Wj
 DDXYINOVppS9YQOaRZqzx++aYeswVjb6Gp/EDo5KbdJca/0IvSVz2tjGNhKqdoJyh4
 bau2/lO6fxa9Wzt0OLp32aDqXwdk9ra3UNnuWYwE=
Authentication-Results: mail-nwsmtp-smtp-production-main-83;
 dkim=pass header.i=@yandex.ru
Content-Type: multipart/alternative;
 boundary="------------g0xA5fvIS8w9fqMSwhrwLfoY"
Message-ID: <3d2148b9-39b7-455d-aa6e-f9062fd7d05e@yandex.ru>
Date: Sun, 6 Dec 2026 13:57:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] bpf/arm64: detect atomics at build time or runtime
From: Konstantin Ananyev <konstantin.v.ananyev@yandex.ru>
To: "Hudson, Nick" <nhudson@akamai.com>
Cc: "dev@dpdk.org" <dev@dpdk.org>,
 Wathsala Vithanage <wathsala.vithanage@arm.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Marat Khalili <qm2k21@gmail.com>
References: <20261130163306.11116-1-nhudson@akamai.com>
 <20261130163306.11116-4-nhudson@akamai.com>
 <65025e7b-e69f-4483-93dd-3e689fc03554@yandex.ru>
 <75CA7358-FCC8-4B4D-8140-DE41791AFDBF@akamai.com>
 <029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru>
Content-Language: en-US
In-Reply-To: <029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru>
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
--------------g0xA5fvIS8w9fqMSwhrwLfoY
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


>>
>>> On Dec 1, 2026, at 10:57 AM, Konstantin Ananyev 
>>> <konstantin.v.ananyev@yandex.ru> wrote:
>>>
>>> Just to understand: so we'll have all other dpdk binaries build 
>>> without RM_FEATURE_ATOMICS,
>>> i.e. not allowed to use stadd/swapl instructions, but we still want 
>>> to generate bpf binary code
>>> that would use these instructions, correct?
>>
>>
>> A generic build already uses LSE atomics at runtime for all <128-bit
>> operations: the compiler builds the __atomic_* builtins with outlined
>> helpers (-moutline-atomics, default since GCC 10), which select LSE or
>> LL/SC based on HWCAP at startup. __ARM_FEATURE_ATOMICS is only defined
>> when the target guarantees LSE (armv8.1-a and later, or armv8-a+lse),
>> so an armv8-a generic build never sets it - runtime detection is the
>> only way such a build can use LSE.
>
> Interesting, didn't know that.
>
> I wonder what would happen now if let say one part (let say native 
> dpdk code)
>
> uses ldaddal, while bpf jit-ed code still uses old-fashioned 
> (ldaxr/stlxr) loop?
>
> Trying to understand how severe is the problem with current 
> implementation -
>
> would at least it still work correctly?
>
I meant for the same variable.

According to AI - yes, it is safe...

So the only drawback with current code is possible not optimal bpf 
jit-ed code for atomics, right?

>>
>> This series just extends that to the two places that bypass the
>> compiler: the hand-written 128-bit CAS in EAL (patch 2) and the
>> JIT-generated atomics here, same as the Linux kernel arm64 eBPF JIT
>> does.
>>
>> LL/SC loops have no forward-progress guarantee under contention,
>> which is one of the reasons -moutline-atomics became the default.
--------------g0xA5fvIS8w9fqMSwhrwLfoY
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
    <blockquote type="cite"
      cite="mid:029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru">
      <blockquote type="cite"
        cite="mid:75CA7358-FCC8-4B4D-8140-DE41791AFDBF@akamai.com">
        <div><br>
          <blockquote type="cite">
            <div>On Dec 1, 2026, at 10:57 AM, Konstantin Ananyev <a
                class="moz-txt-link-rfc2396E"
                href="mailto:konstantin.v.ananyev@yandex.ru"
                moz-do-not-send="true">&lt;konstantin.v.ananyev@yandex.ru&gt;</a>
              wrote:</div>
            <br class="Apple-interchange-newline">
            <div><span
style="caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: none; float: none; display: inline !important;">Just
                to understand: so we'll have all other dpdk binaries
                build without RM_FEATURE_ATOMICS,</span><br
style="caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-line: none; text-decoration-thickness: auto; text-decoration-style: solid;">
              <span
style="caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: none; float: none; display: inline !important;">i.e.
                not allowed to use stadd/swapl instructions, but we
                still want to generate bpf binary code</span><br
style="caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-line: none; text-decoration-thickness: auto; text-decoration-style: solid;">
              <span
style="caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration: none; float: none; display: inline !important;">that
                would use these instructions, correct?</span><br
style="caret-color: rgb(0, 0, 0); font-family: Helvetica; font-size: 12px; font-style: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-line: none; text-decoration-thickness: auto; text-decoration-style: solid;">
            </div>
          </blockquote>
        </div>
        <br>
        <div>
          <div><br>
          </div>
          <div>
            <div>A generic build already uses LSE atomics at runtime for
              all &lt;128-bit</div>
            <div>operations: the compiler builds the __atomic_* builtins
              with outlined</div>
            <div>helpers (-moutline-atomics, default since GCC 10),
              which select LSE or</div>
            <div>LL/SC based on HWCAP at startup. __ARM_FEATURE_ATOMICS
              is only defined</div>
            <div>when the target guarantees LSE (armv8.1-a and later, or
              armv8-a+lse),</div>
            <div>so an armv8-a generic build never sets it - runtime
              detection is the</div>
            <div>only way such a build can use LSE.</div>
          </div>
        </div>
      </blockquote>
      <p>Interesting, didn't know that.</p>
      <p>I wonder what would happen now if let say one part (let say
        native dpdk code)</p>
      <p>uses ldaddal, while bpf jit-ed code still uses old-fashioned
        (ldaxr/stlxr) loop?</p>
      <p>Trying to understand how severe is the problem with current
        implementation -  </p>
      <p>would at least it still work correctly?</p>
    </blockquote>
    <p>I meant for the same variable.</p>
    <p>According to AI - yes, it is safe...</p>
    <p>So the only drawback with current code is possible not optimal
      bpf jit-ed code for atomics, right?</p>
    <blockquote type="cite"
      cite="mid:029ce379-5c9f-4419-ae13-52b3ce90e463@yandex.ru">
      <blockquote type="cite"
        cite="mid:75CA7358-FCC8-4B4D-8140-DE41791AFDBF@akamai.com">
        <div>
          <div>
            <div><br>
            </div>
            <div>This series just extends that to the two places that
              bypass the</div>
            <div>compiler: the hand-written 128-bit CAS in EAL (patch 2)
              and the</div>
            <div>JIT-generated atomics here, same as the Linux kernel
              arm64 eBPF JIT</div>
            <div>does.</div>
            <div><br>
            </div>
            <div>LL/SC loops have no forward-progress guarantee under
              contention,</div>
            <div>which is one of the reasons -moutline-atomics became
              the default.</div>
          </div>
        </div>
      </blockquote>
    </blockquote>
  </body>
</html>

--------------g0xA5fvIS8w9fqMSwhrwLfoY--
