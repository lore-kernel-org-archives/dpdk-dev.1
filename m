Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F54606A31A
	for <dpdk-dev@archiver.kernel.org>; Sun, 27 Dec 2026 00:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QbL7nOiO
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 41E44401B9;
	Sun, 27 Dec 2026 01:07:09 +0100 (CET)
Received: from mail-pg1-x52a.google.com (mail-pg1-x52a.google.com
 [IPv6:2607:f8b0:4864:20::52a])
 by mails.dpdk.org (Postfix) with ESMTPS id 44812401B8
 for <dev@dpdk.org>; Sun, 27 Dec 2026 01:07:08 +0100 (CET)
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-ce1d97764b4so3456874a12.1
 for <dev@dpdk.org>; Sat, 26 Dec 2026 16:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798330026;
 x=1798934826; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Xepk1FozgP92gssCFW+pKkk93ftWqxal07lJUiE/q3U=;
 b=QbL7nOiObwYV6cBFjfcdMfFw03Ou2+9Mx3tr+hDZrIZLiGkUEn+Q/KEjtNn3tz7Ouk
 YhFWgH8/1QJnQSZRsrfd3sc9Nr3tnxmZOClMWddGuPWPv+JMemaLPXmUFGCkskj4wDMx
 jdijyvVwuDdiOXn7simhEPzpkHhf/P05i/VdnfaNjM0zEIaIu4Ox8DUzus5izfL4TpGj
 QfoKBSm6P2gomG1HpqY07Bx5BkdqsedOaGj9JOvExcYVwnCDk+tjTc+BJYRDVNadfsEE
 WepiV6O9T9bH25ugSvYuseyAvA1DInAhf7lN6uXSTtzlKJegl9zFL+uhIEQE9dq0I1Fa
 w8SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330026; x=1798934826;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xepk1FozgP92gssCFW+pKkk93ftWqxal07lJUiE/q3U=;
 b=cJw9x8zNIlnlCvViMpPfxwgkxVYe+kepNNekwfpKNq4mroho/4CnkN6xQ6iCmMQlo+
 owUAii8pA6G9kEo9bCVFvC1U85Ui9BD0QsOM9PD8p9JuxgzR5+ryPa59J+UnHuKoPUgi
 vppdUFaD+mloTVinOTs+LKUc3NNAYB+S3a9imob9cPrvpAyQkGopqzTDWICixmVfCZ5H
 eIJZAUsgAiDNvl2Xneind8T3YGJc22CvW9lonocnOTmid0iKQePi2Hiy1+8RxvyDq9MX
 Uhhi7mZCVEwPsuFVf2bziUZ6d3lqA69SkB4yjHvo5IqZ7yKxTHvCHaOyql4WCLnbpinC
 15CA==
X-Forwarded-Encrypted: i=1;
 AL+hErFvhyzt+be8BVsIAaket/HRVS4ezhV+j/ocEPlXhUsD/g/ldtp818+qan3TKHL1peY53wU=@dpdk.org
X-Gm-Message-State: AB4q+uGqHlkmeq629H0MXcw+LkSbRDTBNY2RbB9fccG2iG8MRan4XK38
 oP8flVO6cwix7sB4RJclL4NVwF3jhrHAHkq/NEiZXbJz6/1x8+fleq4gksw1xpFjggA=
X-Gm-Gg: AZFdTZcA/zR5772fj+6LirVFXPMPYVLrAZebNJqE/4QRhMU1DZCyQNuB69I5BcGth+0
 ZnYXt1KloGgeJzvdwvncZH/UEKQVkOv85nhNyNP5N2QsGvZ5a/PRPVKBDd2jvpNLpKxs7TBFbEO
 GFF7Dwn9N/e1Sy1yDiOrqJfQGhLPBVlQu63rTdIkVh0u7bf1S2t6Y8T6evWCeV6Z6Wnfk8rX7k8
 CjqPvHwiujKLOygXNnCpkFBG7PwUEJYSn0uAMlXKr82K/OOp7F0OoxhaMay5QzNgtB01IIHSlhh
 W+DzGNRyVA/9YlC6jmZP6DGQEKLiWJh5q/j9C7hvwt7TF2kNIN9jf0GpC3PrHKVGJ07ouzvr5O7
 3p+7jIN0FeCs5TkTvfWWB4FFX8t2gWhHL0maABsQmPBHPLwT0iArWG1BWANL/aUXrWGtG57ihaS
 ZJWRLGOuPV4sp0kqEkECbs7Qr22fSGL9hCOa2C/VQr+EVM15S8DAGN6gUiO4zVyfmNpQwvXj+RB
 hOWRQxSbspvhVM+L6Sw52pYgmuWUX9caSad26uhn4yIwe1M8kT72PP9b2iY5v4UWxC0xi1W/iTb
 rDIZUEl/SbbZtLl1Ceboun42s5iH3vr6kkVdeRG6K6wvOBLqJ2OkLGeB35/5GZ8hZ9ScuILi5Lk
 K/7AccP5z05MyzYtf
X-Received: by 2002:a05:6a21:e081:b0:42f:9446:a1f8 with SMTP id
 adf61e73a8af0-430dce3ab7emr13969206637.17.1798330026486; 
 Sat, 26 Dec 2026 16:07:06 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d08f7c0sm17284554a12.1.2026.12.26.16.07.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:07:06 -0800 (PST)
Date: Sat, 26 Dec 2026 16:07:04 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: <aman.deep.singh@intel.com>, <dev@dpdk.org>, <stable@dpdk.org>
Subject: Re: [PATCH] app/testpmd: fix reading peer MAC addresses from a file
Message-ID: <20261226160704.465a07bd@phoenix.local>
In-Reply-To: <20261225065926.3841202-1-wangliangxing@hygon.cn>
References: <20261225065926.3841202-1-wangliangxing@hygon.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 14:59:26 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> When using --eth-peers-configfile, fgets() retains the trailing
> newline, causing rte_ether_unformat_addr() to reject an otherwise
> valid MAC address with the following error:
> 
>     Bad MAC address format on line 1
> 
> This affects all multi-line configuration files as well as
> single-line files ending with a newline.
> 
> Strip trailing CR and LF characters before parsing each MAC address.
> 
> Fixes: d036e6a149b7 ("net: be more restrictive with ethernet address format")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> ---

Yes, this code is broken. Probably no one ever used it.
But CR shouldn't be in Linux files.

More verbose AI answer.

On Fri, 25 Dec 2026 14:59:26 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> +		len = strlen(buf);
> +		while (len > 0 && (buf[len - 1] == '\n' || buf[len - 1] == '\r'))
> +			buf[--len] = '\0';
> +

The bug is real, but the open-coded loop is more than is needed.

Warning: replace the loop with strcspn(). Is there a real use case for
CR? If not, drop it and just do:

	/* fgets() keeps the newline, the address parser rejects it */
	buf[strcspn(buf, "\n")] = '\0';

Then size_t len is not needed.

Info: the rest of this function is fragile. All of this is pre-existing:

 - A blank line, including one at the end of the file, is reported as
   a bad MAC address.
 - Read errors are ignored. Passing a directory succeeds with zero
   addresses, because fopen() works and fgets() then fails.
 - Lines after RTE_MAX_ETHPORTS are silently ignored.
 - The error messages do not include the file name.
 - There is no way to put comments in the file.

Please consider a second patch, without Cc: stable, to harden this.
Something like the following. Splitting on white space takes care of
the newline (and CR) without special code.

static int
init_peer_eth_addrs(const char *config_filename)
{
	static const char whitespace[] = " \t\r\n";
	FILE *config_file;
	unsigned int line = 0;
	portid_t n = 0;
	char buf[128];
	int ret = -1;

	config_file = fopen(config_filename, "r");
	if (config_file == NULL) {
		fprintf(stderr, "Failed to open %s: %s\n",
			config_filename, strerror(errno));
		return -1;
	}

	while (fgets(buf, sizeof(buf), config_file) != NULL) {
		char *addr, *save;

		line++;

		/* No newline before EOF means the line did not fit in buf */
		if (strchr(buf, '\n') == NULL && !feof(config_file)) {
			fprintf(stderr, "%s:%u: line too long\n",
				config_filename, line);
			goto out;
		}

		/* Skip blank lines and anything after '#' */
		buf[strcspn(buf, "#")] = '\0';
		addr = strtok_r(buf, whitespace, &save);
		if (addr == NULL)
			continue;

		if (n == RTE_MAX_ETHPORTS) {
			fprintf(stderr, "%s:%u: more than %u addresses\n",
				config_filename, line, RTE_MAX_ETHPORTS);
			goto out;
		}

		if (strtok_r(NULL, whitespace, &save) != NULL ||
		    rte_ether_unformat_addr(addr, &peer_eth_addrs[n]) < 0) {
			fprintf(stderr, "%s:%u: bad MAC address format\n",
				config_filename, line);
			goto out;
		}
		n++;
	}

	if (ferror(config_file)) {
		fprintf(stderr, "Error reading %s: %s\n",
			config_filename, strerror(errno));
		goto out;
	}

	nb_peer_eth_addrs = n;
	ret = 0;
out:
	fclose(config_file);
	return ret;
}

The description of --eth-peers-configfile in run_app.rst should also
say that blank lines and '#' comments are allowed.

Info: also pre-existing, the caller prints "Cannot open logfile" for
any failure here. That should refer to the peer address file.
