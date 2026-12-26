Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295016;
	b=RpORdvzIFaZZLnC7Lovn5pjqqRimewDJ7o9HwhtVopFe+HHOmpF6e5Gf+NA23d7G7B6c
	 dWKXnpdSROIzFr8Nfx4Qbh4PGvhvO1H3R1F1cuVBx//Uln3b1IIijiezvMB7/YogpIzkP
	 J/hK2O+dJaLPlR0Oal+J8E0mGsIJ5FyGhLnhugfmPyK5HC7eBDwpmVEsOSkVXrUGAxvl4
	 2YAXoYaHJTNqLw9S8dqsK0s2/yzRCqZxGVjCWYxmMz5P7TgjsNii5jZXMTnf9GakeL/Tk
	 jVpYQBhKkkHolJJFVNNowthAHzmNdXrLI43ycFxLpdZ9N5JotsJvebQcBpenXcunk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References;
	bh=9tJBquancy5pyeFGTbupVk8v6rsZcGDqsmDig56con0=;
	b=K5azUKxOXYI6wdzf7Ju33izJI1r9b04PPhE9zgiUnLXM8tdCu/U0mBOehxJpgdSz/Am6
	 gQrJ14rQ72YbJLgX3KaZweBY071GLuBfPrC9BujcHlgXd0QwISo0DfDhyXqfYtJkq11iq
	 Uxf5IQGU7EaiuR/igFf7qQVCvs4m/cBtr0GOMytWhAaLQIGaGScSTmcianp30qOxZqaGq
	 vHuzer+yCpKTIO9bSPPFYqjRJc0Zvg9I29MZkdPyTu4QRlc/Be1b5te158ZwVz/O6B0T+
	 Eu60QT50baRQIQulDi8YxO/5D+GJzO8Js+QkwvaikskarND7XO9CJ7srQubOWYGOMGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ynxc8Sk6;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5403606A31A
	for <dash@vger.kernel.org>; Sat, 26 Dec 2026 14:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5403606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ynxc8Sk6
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1536840b3a.1
        for <dash@vger.kernel.org>; Sat, 26 Dec 2026 06:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295015; x=1798899815; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9tJBquancy5pyeFGTbupVk8v6rsZcGDqsmDig56con0=;
        b=Ynxc8Sk695oPz1oAdFAowoWIM62L86wPlKi/W7VTZxA9F0iY5TgKgAC117NTo/7f35
         pGC6g4yyQdPcsPTkj7lTjqDjMXyNTXKuusaE+xJE6QfWzyD2U6aQ9zOr7Vhcxk44P/El
         xI6a0MztW6V7rd0EaJvVoFSCxx7IlP6ej/7TDkOIu3/hL290YehbpKOsZ3k163CenfvN
         MMJrLW7OwnswLJ+fJkWDcF6268Bz8QZby704BT11DDy8S+ZCIxhfrfhl2xSrg9XZWS8T
         kkXYiEX4mwWhOX+b4sZNST6sMCeTUU8GDKlsZYW5KJrwYdOWaRiQQgyZEDAZBBx84DxY
         ZDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295015; x=1798899815;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9tJBquancy5pyeFGTbupVk8v6rsZcGDqsmDig56con0=;
        b=kJkfkRNGd7xQDtKcfBcWD/MVHK8aleqGLlt72ygEmA9FnJO9B9nL3PsDrHV7x9dEq3
         t+XTOJyR9OpO+QZFn51ZF730nxadJrRzXBklfhTbRwjndy9yZdyuq1ex/dshX6zkiglQ
         GTcNmIXpeN7aQjeMzAyCh2u9phSyI0rAf/F/sNLV4wNzVwEHJvZ6Z5iqsVe1qBFtmUTE
         UJzGoJ0zGJ+PnAPLIe9zIPeyhyIuurXPdQZgiWYCtCGDPQ8SfRzP4NcUCWFKqi9WCVqU
         CnQpJUGICxLMGid1tFkEu9C1kwwJBzc6kbgAo5Nn60AT+U2JzuKVCjBp5MfqoCiTNgIx
         REiQ==
X-Forwarded-Encrypted: i=1; AL+hErGMDTfSFcwWcClfJpVPxpbMyY4V7uLzcenO7KSJowSfG/2o+wXk8a9nGKxG6DhawTTPTqXI@vger.kernel.org
X-Gm-Message-State: AB4q+uE3giSjkxuR1C2mzCcsLEdr+h6fj4lKE4ny/sVuSAwpTb9DJGz+
	xSO1p4MQFLzsrTh5Tn187+sMH/3OKDZO28o9xlqvGnG6t2IfMmk1Yt7d
X-Gm-Gg: AZFdTZcQ+Fl/pKJb7Gb4lMtuJsY2AAVBe4DG2ehgbd0L4z60JgaFvdZF5hKhT2skRyo
	KV8OrEzq2E6ckwnUUTkMC787b400Z53O5BcJCjPjsVxVDpLK6MPmaCG0FE+/Q1HE+hpoG5oEBYs
	vCJ3/B/B6ROmR2vRtrqH9DKsMAIWJ4ZIqpkekYhYUAiZlGkM/pER1vRm7qRnkQIdlVU4iZlESmW
	R3sLxWwjrxImVLeOhBsaj+hg5Wnlf+y6AfY1lGPjseo/CMzSetfCgH7C3+YXsVD5NHRF38/x9CL
	ZKCYWAe+87lC1oO9n/asr2hGeMAdI3aFEjxHRLRArjRHijoq9luu0knjp4ZSTxzxvCoeNqiVdTt
	WioVb84kOeZJz814SY6BG86d+PH0vblhIoBe1MFp0FuGwEeLcJa0RR6jmyF+l4qFezT0chMIi89
	TBlM5rNFE2Q+MLa5nN8HTE6pPZg/1ONd7e8yezS3uJ9X5KwS12BiCgml8njfLSEnHn6ahsNmHz/
	qcadDRQ0ZS0Moh33slZ1Cgbfyi4PAprN6D29q5lqADyQIeNz8/HTa3Rw6vAwLBw1DdoPgIebEoy
	ILe4NQc2Z7yY1RG6pII=
X-Received: by 2002:a05:6a00:3d0f:b0:8f1:e52:2266 with SMTP id d2e1a72fcca58-8f274db06a0mr12110669b3a.14.1798295015058;
        Sat, 26 Dec 2026 06:23:35 -0800 (PST)
Received: from dash-upstream-email.txt ([91.106.44.59])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm16587148b3a.18.2026.12.26.06.23.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:23:34 -0800 (PST)
Message-ID: <6b2fcde6.1b1bd6c3.1a1f36.97ae@mx.google.com>
Date: Sat, 26 Dec 2026 06:23:34 -0800 (PST)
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
 
