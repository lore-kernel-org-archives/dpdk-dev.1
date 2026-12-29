Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F903606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 29 Dec 2026 22:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFySpTAx
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 347C940100;
	Tue, 29 Dec 2026 23:06:20 +0100 (CET)
Received: from mail-oi1-x247.google.com (mail-oi1-x247.google.com
 [IPv6:2607:f8b0:4864:20::247])
 by mails.dpdk.org (Postfix) with ESMTPS id 0354E40034
 for <dev@dpdk.org>; Tue, 29 Dec 2026 23:06:18 +0100 (CET)
Received: by mail-oi1-x247.google.com with SMTP id
 5614622812f47-5804343488cso7376825b6e.1
 for <dev@dpdk.org>; Tue, 29 Dec 2026 14:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798581978; x=1799186778; darn=dpdk.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=46mx132uLqzLV/O6mrOXs/zkGHm720xNOuegM0xUYrQ=;
 b=PFySpTAxGIQzkM1kdR5JmuDOSBtwJU6xpuXu7GXeeegWhbU0Vtbrp/uK3e0lnIwhZC
 IhhEmq/B5cQNmYxg98JipbGcw8apI9Rz9Aee8JAkYcpf/b7pvhEGexFyhQQSHzMLE9bM
 KXtk3nTxv8/AkZJllHhg6w7PiZz5B8VjFxK3euJAbx3goBF0Pa1I41HdzGllVE4+VVaQ
 dvpUP0cvEji8P8wesURpZ68ED+5hlRmHqGNBDt4B2/Hs7ka4K/qOYn38xpZy92syuy+W
 HPw5+lMj1zgblsYfX4T2LRec3n5GZfz3VgliFnY8YKVUNnepU+8DMdgHpQLNWJO9wWlC
 iHcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798581978; x=1799186778;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=46mx132uLqzLV/O6mrOXs/zkGHm720xNOuegM0xUYrQ=;
 b=mFJJkcVzFk2SAD6AIMsln0KrKOOcyljU+d6hh9s4dPWODt3fU7wlfgchyfH3n1lEUq
 BJ7982KRQrCd6d35jmymRNUzaLMPuqGzkdb7weifsilNT3jXx6MFmPgvb9JJlrZYJln5
 tX+XAdExHDqdZ1j2a+oIUxnJqLn/d888rnuufXPnYmjYFCnxdhYwWRvJRxLMSECKKXYQ
 7MoERvkf/xQYs+aONjyoSE0j3l7D9uoXK6pAQ06jwjLKBL+67VLfwoRL5PHLFN1mmjw2
 HeSOYP1MqC1JeHcgKJ4Fedcy6X6UR67o/GqUCXTBt85z1BQfIZ6R81oYcIp/4dnc4wse
 IG+g==
X-Gm-Message-State: AB4q+uH6JRvTTaQz6j7TDFVHhBLdejahF1cKM765sjTZ4X8BFmo3RVEJ
 aB9JB0FOFrhWPL+EOUZyEUeMHLUEiN1zS8GIg23gIcljvbTa4nelfy7HMB7l5y/9bFg3PNaHHNk
 sO8i2EYxXCnuhmA==
X-Received: from ioit14-n2.prod.google.com
 ([2002:a05:6602:89ce:20b0:9ee:3927:96a0])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:11:20b0:595:b956:c6de with SMTP id
 5614622812f47-595b956cd4amr1801172b6e.29.1798581977502; 
 Tue, 29 Dec 2026 14:06:17 -0800 (PST)
Date: Tue, 29 Dec 2026 14:06:15 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229220615.485968-1-joshwash@google.com>
Subject: [PATCH] devtools: add reasoning effort option to AI review scripts
From: Joshua Washington <joshwash@google.com>
To: Stephen Hemminger <stephen@networkplumber.org>,
 Aaron Conole <aconole@redhat.com>
Cc: dev@dpdk.org, Joshua Washington <joshwash@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AI review scripts currently use a model's default reasoning level
(often medium). This can result in lower quality review feedback, as
deeper reasoning generally finds more issues and produces fewer false
positives.

Add a --reasoning-effort option (none, minimal, low, medium, high,
xhigh, max) to the patch and documentation review scripts, validated
against each provider's supported tiers:
- Anthropic: enable adaptive thinking and set output_config.effort
- Google: set generationConfig.thinkingConfig.thinkingLevel
- OpenAI/xAI: set reasoning_effort and use max_completion_tokens

Because reasoning tokens count toward output token limits, raise the
default max tokens to 16384 when --reasoning-effort is enabled (unless
-t/--tokens is specified explicitly).

Signed-off-by: Joshua Washington <joshwash@google.com>
---
 devtools/ai/_common.py      | 77 +++++++++++++++++++++++++++++++++++++
 devtools/ai/review-doc.py   | 22 +++++++++--
 devtools/ai/review-patch.py | 28 +++++++++++---
 3 files changed, 119 insertions(+), 8 deletions(-)

diff --git a/devtools/ai/_common.py b/devtools/ai/_common.py
index 07a0411aaf..30bd34ae4c 100644
--- a/devtools/ai/_common.py
+++ b/devtools/ai/_common.py
@@ -52,6 +52,26 @@
 }
 
 
+REASONING_EFFORT_LEVELS = (
+    "none",
+    "minimal",
+    "low",
+    "medium",
+    "high",
+    "xhigh",
+    "max",
+)
+
+PROVIDER_REASONING_EFFORTS: dict[str, tuple[str, ...]] = {
+    "anthropic": ("low", "medium", "high", "xhigh", "max"),
+    "openai": ("none", "minimal", "low", "medium", "high", "xhigh", "max"),
+    "xai": ("none", "low", "medium", "high", "xhigh"),
+    "google": ("minimal", "low", "medium", "high", "xhigh"),
+}
+
+DEFAULT_REASONING_TOKENS = 16384
+
+
 def error(msg: str) -> NoReturn:
     """Print error message to stderr and exit with status 1."""
     print(f"Error: {msg}", file=sys.stderr)
@@ -132,6 +152,43 @@ def add_token_args(parser: argparse.ArgumentParser) -> None:
     )
 
 
+def add_reasoning_args(parser: argparse.ArgumentParser) -> None:
+    """Add the --reasoning-effort flag to an ArgumentParser."""
+    levels = ", ".join(REASONING_EFFORT_LEVELS)
+    parser.add_argument(
+        "--reasoning-effort",
+        choices=REASONING_EFFORT_LEVELS,
+        help=(
+            f"Reasoning/thinking effort level ({levels}; "
+            "availability varies by provider and model)"
+        ),
+    )
+
+
+def validate_reasoning_effort(provider: str, effort: str | None) -> None:
+    """Validate that the requested reasoning effort is supported by provider."""
+    if not effort:
+        return
+    supported = PROVIDER_REASONING_EFFORTS.get(provider, ())
+    if effort not in supported:
+        supported_str = ", ".join(supported)
+        error(
+            f"--reasoning-effort '{effort}' is not supported for provider "
+            f"'{provider}' (supported: {supported_str})"
+        )
+
+
+def resolve_max_tokens(
+    tokens: int | None, default: int, reasoning_effort: str | None
+) -> int:
+    """Return effective max output tokens, raising default when reasoning is enabled."""
+    if tokens is not None:
+        return tokens
+    if reasoning_effort and reasoning_effort != "none":
+        return max(default, DEFAULT_REASONING_TOKENS)
+    return default
+
+
 def print_token_summary(
     usage: TokenUsage, provider: str, model: str, show: bool
 ) -> None:
@@ -369,6 +426,22 @@ def _print_verbose_usage(usage: TokenUsage) -> None:
     print("===================", file=sys.stderr)
 
 
+def _apply_reasoning_effort(
+    provider: str, request_data: dict[str, Any], reasoning_effort: str
+) -> None:
+    """Apply provider-specific reasoning effort fields to request_data."""
+    if provider == "anthropic":
+        request_data["thinking"] = {"type": "adaptive"}
+        request_data["output_config"] = {"effort": reasoning_effort}
+    elif provider == "google":
+        gen_cfg = request_data.setdefault("generationConfig", {})
+        gen_cfg["thinkingConfig"] = {"thinkingLevel": reasoning_effort.upper()}
+    else:  # openai, xai
+        if "max_tokens" in request_data:
+            request_data["max_completion_tokens"] = request_data.pop("max_tokens")
+        request_data["reasoning_effort"] = reasoning_effort
+
+
 def send_request(
     provider: str,
     auth: str,
@@ -377,6 +450,7 @@ def send_request(
     *,
     timeout: int = 120,
     verbose: bool = False,
+    reasoning_effort: str | None = None,
 ) -> tuple[str, TokenUsage]:
     """Send a prebuilt request to a provider and return (response_text, usage).
 
@@ -391,10 +465,13 @@ def send_request(
         request_data: Provider-specific request payload
         timeout: Request timeout in seconds
         verbose: Show detailed token usage
+        reasoning_effort: Optional provider reasoning/thinking effort level
 
     Returns:
         Tuple of (response_text, token_usage)
     """
+    if reasoning_effort:
+        _apply_reasoning_effort(provider, request_data, reasoning_effort)
     url, headers, request_data = _build_request_meta(provider, auth, model, request_data)
     body = json.dumps(request_data).encode("utf-8")
     req = Request(url, data=body, headers=headers)
diff --git a/devtools/ai/review-doc.py b/devtools/ai/review-doc.py
index e01be077fe..54a5f5d0bb 100755
--- a/devtools/ai/review-doc.py
+++ b/devtools/ai/review-doc.py
@@ -23,15 +23,19 @@
 from typing import Any
 
 from _common import (
+    DEFAULT_REASONING_TOKENS,
     PROVIDERS,
     TokenUsage,
+    add_reasoning_args,
     add_token_args,
     error,
     get_auth_string,
     get_git_config,
     list_providers,
     print_token_summary,
+    resolve_max_tokens,
     send_request,
+    validate_reasoning_effort,
 )
 
 # Map output format to file extension
@@ -360,6 +364,7 @@ def call_api(
     include_diff_markers: bool = False,
     verbose: bool = False,
     timeout: int = 120,
+    reasoning_effort: str | None = None,
 ) -> tuple[str, TokenUsage]:
     """Build the per-provider request body and dispatch via _common."""
     if provider == "anthropic":
@@ -399,6 +404,7 @@ def call_api(
         request_data,
         timeout=timeout,
         verbose=verbose,
+        reasoning_effort=reasoning_effort,
     )
 
 
@@ -610,8 +616,11 @@ def main() -> None:
         "-t",
         "--tokens",
         type=int,
-        default=8192,
-        help="Max tokens for response (default: 8192)",
+        default=None,
+        help=(
+            f"Max tokens for response (default: 8192, "
+            f"or {DEFAULT_REASONING_TOKENS} with --reasoning-effort)"
+        ),
     )
     parser.add_argument(
         "-o",
@@ -626,6 +635,7 @@ def main() -> None:
         help="Show API request details",
     )
     add_token_args(parser)
+    add_reasoning_args(parser)
     parser.add_argument(
         "--auth",
         choices=["auto", "direct", "vertex"],
@@ -710,6 +720,9 @@ def main() -> None:
     config = PROVIDERS[args.provider]
     model = args.model or config["default_model"]
 
+    validate_reasoning_effort(args.provider, args.reasoning_effort)
+    max_tokens = resolve_max_tokens(args.tokens, 8192, args.reasoning_effort)
+
     # Get authentication string
     auth = get_auth_string(args.auth, args.provider)
 
@@ -784,6 +797,8 @@ def main() -> None:
             print(f"Provider: {args.provider}", file=sys.stderr)
             print(f"Auth method: {'vertex' if auth == 'vertex' else 'direct'}", file=sys.stderr)
             print(f"Model: {model}", file=sys.stderr)
+            if args.reasoning_effort:
+                print(f"Reasoning effort: {args.reasoning_effort}", file=sys.stderr)
             print(f"Output format: {args.output_format}", file=sys.stderr)
             print(f"AGENTS file: {args.agents}", file=sys.stderr)
             print(f"Doc file: {doc_file}", file=sys.stderr)
@@ -802,7 +817,7 @@ def main() -> None:
             args.provider,
             auth,
             model,
-            args.tokens,
+            max_tokens,
             agents_content,
             doc_content,
             doc_file,
@@ -811,6 +826,7 @@ def main() -> None:
             args.diff,
             args.verbose,
             args.timeout,
+            args.reasoning_effort,
         )
         total_usage.add(call_usage)
 
diff --git a/devtools/ai/review-patch.py b/devtools/ai/review-patch.py
index 9b5b36f40d..9825c706be 100755
--- a/devtools/ai/review-patch.py
+++ b/devtools/ai/review-patch.py
@@ -21,15 +21,19 @@
 from typing import Any, Iterator
 
 from _common import (
+    DEFAULT_REASONING_TOKENS,
     PROVIDERS,
     TokenUsage,
+    add_reasoning_args,
     add_token_args,
     error,
     get_auth_string,
     get_git_config,
     list_providers,
     print_token_summary,
+    resolve_max_tokens,
     send_request,
+    validate_reasoning_effort,
 )
 
 # Output formats
@@ -714,6 +718,7 @@ def call_api(
     output_format: str = "text",
     verbose: bool = False,
     timeout: int = 300,
+    reasoning_effort: str | None = None,
 ) -> tuple[str, TokenUsage]:
     """Build the per-provider request body and dispatch via _common."""
     if provider == "anthropic":
@@ -750,6 +755,7 @@ def call_api(
         request_data,
         timeout=timeout,
         verbose=verbose,
+        reasoning_effort=reasoning_effort,
     )
 
 
@@ -952,8 +958,11 @@ def main() -> None:
         "-t",
         "--tokens",
         type=int,
-        default=4096,
-        help="Max tokens for response (default: 4096)",
+        default=None,
+        help=(
+            f"Max tokens for response (default: 4096, "
+            f"or {DEFAULT_REASONING_TOKENS} with --reasoning-effort)"
+        ),
     )
     parser.add_argument(
         "-v",
@@ -962,6 +971,7 @@ def main() -> None:
         help="Show API request details",
     )
     add_token_args(parser)
+    add_reasoning_args(parser)
     parser.add_argument(
         "--auth",
         choices=["auto", "direct", "vertex"],
@@ -1085,6 +1095,9 @@ def main() -> None:
     config = PROVIDERS[args.provider]
     model = args.model or config["default_model"]
 
+    validate_reasoning_effort(args.provider, args.reasoning_effort)
+    max_tokens = resolve_max_tokens(args.tokens, 4096, args.reasoning_effort)
+
     # Get authentication string
     auth = get_auth_string(args.auth, args.provider)
 
@@ -1196,7 +1209,7 @@ def main() -> None:
                     args.provider,
                     auth,
                     model,
-                    args.tokens,
+                    max_tokens,
                     system_prompt,
                     agents_content,
                     patch,
@@ -1204,6 +1217,7 @@ def main() -> None:
                     args.output_format,
                     args.verbose,
                     args.timeout,
+                    args.reasoning_effort,
                 )
                 total_usage.add(call_usage)
                 all_reviews.append((patch_label, review_text))
@@ -1266,7 +1280,7 @@ def main() -> None:
                     args.provider,
                     auth,
                     model,
-                    args.tokens,
+                    max_tokens,
                     system_prompt,
                     agents_content,
                     chunk,
@@ -1274,6 +1288,7 @@ def main() -> None:
                     args.output_format,
                     args.verbose,
                     args.timeout,
+                    args.reasoning_effort,
                 )
                 total_usage.add(call_usage)
                 all_reviews.append((chunk_label, review_text))
@@ -1294,6 +1309,8 @@ def main() -> None:
             file=sys.stderr,
         )
         print(f"Model: {model}", file=sys.stderr)
+        if args.reasoning_effort:
+            print(f"Reasoning effort: {args.reasoning_effort}", file=sys.stderr)
         print(f"Review date: {review_date}", file=sys.stderr)
         if args.release:
             lts_status = " (LTS)" if is_lts_release(args.release) else ""
@@ -1323,7 +1340,7 @@ def main() -> None:
             args.provider,
             auth,
             model,
-            args.tokens,
+            max_tokens,
             system_prompt,
             agents_content,
             patch_content,
@@ -1331,6 +1348,7 @@ def main() -> None:
             args.output_format,
             args.verbose,
             args.timeout,
+            args.reasoning_effort,
         )
         total_usage.add(call_usage)
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

