Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295114;
	b=Lpp7HuwPEcctNnbWubKRsSJq2gN2JLoNk6hsF1Vpmh6R0eaXt5qmXy5Td88WtIR7akIM
	 mnZY2/8CQDiE7ixgl2hqnnRUgQJDGxcTH+z5MBxOhimRRjXhl/QsQSLy2RI1cx7LoHJGS
	 AYjpX5uiduqXhO5PgWDyfR6MR0eama9Iz46Huus3bnVTYBRYZ/VBRTLI/TeoAeW/KbQEi
	 M2IPVgDNC954VHSmK5U0U8VBrrlnbvRTxwZob1NnMhIHyIhsLdDFh2IN2OsAOr6UMLiZ1
	 rkge+QDbdBuMlCR39JiczGuXWK+v23FoqaRyyP1cCuYawScyIju3mJtwKnN+h312pdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References;
	bh=9tJBquancy5pyeFGTbupVk8v6rsZcGDqsmDig56con0=;
	b=LFqgG4EQo7BJoffyvfJn3j/osXWSZEkUSudB0Dp0TL3zcqCDZg0v5MXRsKAq2gDHJaE7
	 s5jO8DOpOJ3FrEZ7GD231Y2XcbMBzbOMn7wNxCwFln+X/4CFJxdlcIhA9gA2tS3G+0u+G
	 zNYSL6ftPfxF0PS3fvAl8qbktfp4qw0Qb6wU+Go9FYHyOeat8AIaI3MUKNeEGbywGLRSa
	 oeYoh5nZgAq4JZ+Tp1k2FdpXpP79+7yDU9mwtkM2K3s6PK0yUWb15K5meuRIabh+dS3cM
	 r1/+49TGYiSZetjeAcqZK+8sQyYgAxqhACfyEpuo07rOGJ/oRVqlr3xQ4oji5mClGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQS3bxuX;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62019606A31A
	for <dash@vger.kernel.org>; Sat, 26 Dec 2026 14:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62019606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQS3bxuX
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1354235b3a.2
        for <dash@vger.kernel.org>; Sat, 26 Dec 2026 06:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295114; x=1798899914; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9tJBquancy5pyeFGTbupVk8v6rsZcGDqsmDig56con0=;
        b=KQS3bxuXU5bTtb1uOab5NBaXDKyRiNPXHqkICYV+fJQaxfHHtc0sUW3Uzy7kQb1VbV
         +F3uMphHOylPh/PH2827yycbXx2AYpGdxOxQgCmnXlnDkO1AfnmxHNzHwd90iTj0Dicy
         95XDOer1IXaFohy9DM2j2bSskX3pWsEGBnL1VY7TGPtJHOdL0Cug5Y9e6NOMqfms6gAK
         dOAafNIsJVxjUnffxOSwFaqSdBvjSfq39q/fr5mQC6UIoP9b8Vn8+D+qPXfdNAxMPFQ4
         28g8yztcnGF4rkPSPVy7KNIKNOIL+5qGUajnFpyNR2VBsWMrYV16As47PmdMWv/ZS3Sj
         NqHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295114; x=1798899914;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tJBquancy5pyeFGTbupVk8v6rsZcGDqsmDig56con0=;
        b=g57iLcT7heqFPWwhsZu1+5SH/F/mmOWGzVlJBLGI1fwNLQeiDd6PARIwb6fWZLnqUl
         zIVUnJtmxgphKOtP5LlBEknrzjtc84DXpmiLOeot2Db640aM+MtAJSjjIiu13F/3q4ib
         jjvSUZnDU7Yc3L1O7GzlnjqJ/kOTkjMpBysYYCNQmYsqCun2x9tZVY0xp2MfKoBfp8lC
         6Jz40N6nALcJIbJ11GGe/d2zTFtCbhgkxWq6zOrQL7Kp91x0+0pgjIjaSRb7fvbZvPtZ
         fxEdZ7zcW5g4bLqtb11wYnQ/uae85RsEbLi746HWKn6DxcERTBDOiVbpWIeqm79V+y0E
         AmTQ==
X-Forwarded-Encrypted: i=1; AL+hErFMA8J7KX0dZr518wo6w+EjOfnQAZISsuuhyro+FxEg6STVjvRyKaa3sEq2D4nkxbnLzAx4@vger.kernel.org
X-Gm-Message-State: AB4q+uHooDBWjFxzf3qiA0wBSph7Fwzz00XGEHZLkHAPjUegEKBFVAap
	R9QnFSmroevzbsc/ZryBWl/20Ar4ue9heIDjpJ0wnPRcBOYfI+8pg6SQ
X-Gm-Gg: AZFdTZeBkHdBtH0xhWlW+H5G9i7Phz9u2VwbWFJI+C+EN7PL9NN74PDaqmCvPP89JYc
	OK96CUoZF2mFA62WSPdSE/LiXFSjSwLFw3JjRfcnSzU6eW/CfKPeE65Gr21OHLPM0gtUxjb8/55
	zzjEg0Jo8q5o5K5BC9k+1BwTRw12kKjvrug8Aamr8uVkSjXMof96lEXVMHVWoO3Ac8lzpXFWJ6v
	hXNd6VW4d2YYDGN4RCIMhBoEkFjn+DkFaJxjk8rLz7YS1pRQcFYeeerOj8GqafXFZZQz76Paw/5
	+6u4jFVDwBD50VQjbnfUvCzvkwucFUBG51ZeBa9DjjNZHobnnThkZs3lhtFzr1f4hPnYxDX9NjH
	5ytzBcdzd0GifonPLFyHrJTSyio8ond5Tjm4oS44373a0aR4SheA+1s+JFV07Y7QFEdlxL+BZIo
	Vn1hYndP0sryTNSzmhdh5WHW4Qyxt1oLImgMXHKx6M5DvogpF2KOXxOTSPnAAT2aaWLeWDMJpzE
	rqAPxmVSAoyvGv9CNO6W4HEwTcvL7CyT0cCDZ++LgedvEKWKs14V06ZURzjfeYw1bcMisuSCw/e
	1ElNX1zc/sK3oi0BlItAk9hPeiOW5ueixjGVHkTK
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr11275701b3a.7.1798295113640;
        Sat, 26 Dec 2026 06:25:13 -0800 (PST)
Received: from dash-upstream-email.txt ([91.106.44.59])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm16455731b3a.54.2026.12.26.06.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:25:13 -0800 (PST)
Message-ID: <6b2fce49.80308ceb.219432.154f@mx.google.com>
Date: Sat, 26 Dec 2026 06:25:13 -0800 (PST)
From: Ahmed Yasir <alidkiekdokk@gmail.com>
To: Anders Kaseorg <andersk@mit.edu>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 Vladimir Kudrya <vladimir.csp@gmail.com>,
 dash@vger.kernel.org
Subject: Re: [PATCH] var: Call setlocale when LC variables are set
In-Reply-To: <6e24ef04-bdbe-4d7c-9ed4-993735c2439e@mit.edu>
References: <ai1MN3hk3ihI7FBf@gondor.apana.org.au>
 <6e24ef04-bdbe-4d7c-9ed4-993735c2439e@mit.edu>
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list

Hi,

I hit the use-after-free Anders pointed out on 11 November as a real crash on Gentoo with musl 1.2.6 and dash 0.5.13.6. Patch below.

It showed up while building man-db 2.13.3, at this line:

    LC_ALL=C nroff -me man_db.pp > man_db.cat.new && mv -f ...

It's the shell that segfaults, not nroff. This also crashed here, though not
every time, probably depending on memory layout:

    env LC_ALL=en_US.utf8 dash -c 'LC_ALL=C /usr/bin/true; :'

changelocale() hands dash's own string to putenv(), which keeps the pointer.
dash frees the string while environ still points to it, and the next putenv()
reads it. Using setenv()/unsetenv() avoids that, since libc keeps its own
copy.

With LC_ALL=en_US.utf8, man-db fails to build with unpatched dash as SHELL and
builds with the patch. A free() wrapper that checks environ also catches
unpatched dash freeing live entries; with the patch, the only hits are musl
freeing its own setenv() copies.

Memory use after 100000 locale assignments was about the same (1232 kB
patched, 1156 kB unpatched). A libc that never frees setenv() copies could
use more.

This doesn't fix the other problem Anders described, with the locale not being
updated after unset.

Thanks,
Ahmed

Fixes: 552c2b2f679d ("var: Call setlocale when LC variables are set")
Signed-off-by: Ahmed Yasir <alidkiekdokk@gmail.com>
---
--- a/src/var.c
+++ b/src/var.c
@@ -36,6 +36,7 @@
 #include <unistd.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #ifdef HAVE_PATHS_H
 #include <paths.h>
 #endif
@@ -84,7 +85,17 @@
 
 static void changelocale(const char *val)
 {
-	putenv((char *)val);
+	/* putenv() would keep a pointer that setvareq() frees; setenv() copies */
+	const char *eq = strchr(val, '=');
+
+	if (eq) {
+		char *name = savestr(val);
+
+		name[eq - val] = '\0';
+		setenv(name, eq + 1, 1);
+		ckfree(name);
+	} else
+		unsetenv(val);
 	setlocale(LC_ALL, nullstr);
 }
 
