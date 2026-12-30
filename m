Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671098;
	b=15i67OA1ooR7s7k8JVxilcAD6qIlqWEoAkptz+kQpsV8rlJ1UKxgESP+PBxYJvudv1bt
	 bKwG52+FR617jXBmrTM2h0RV7fAP7kniSRcFgv2axNInN/fBRwmiTGDMItnvbB6BQueAh
	 CwZEd19KGi+bywmjDmmpIHkXW0Xb3kHedc1xz44V/anmqPzqgcKZb2SkGy3IZyL8AhjwP
	 UsiWiKBOR+ZHB+xynn0WMtXjqnWmoc/LTYDiehOmf4DFo1ftpYxAUl3Js2YJSIvxVPHoT
	 beLr6ksVKiG4+HuthUAHPYPkNlaJ9dlO/ObxheABkZH17KOORiSMtKJvoYEB43qtCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:From:To:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject;
	bh=24jk9UJA0XmnMDhU6q0V47SXte+bKb7uktjOlXeevP0=;
	b=uG0iG9srMH8suSU2jUoCcQ7V+GeoVtQgOeCa4D8V5ZZKm1NY3Q5AFWo1cnWbu/qYb72n
	 MVu1R1pLLcrL+WzGsJQVoI9f078lSIdCjsRqpJ7obr7CNCKk/p3lVhRmbIKTRiuFfLkPG
	 YZHzM7pcjmkcJ2iu615cseyK8ZmBZsaVP62ti+iK9opTGzOF+suycSL3tjDe8TiqeFAiB
	 Z3BH1EW9gVV5gmgBEckmpX0jQc8pk4BKL2UC3Whzbo/j1rAbI/uNn8tEVh4goX/bRJqoJ
	 MfUgpizrf5bqIbeC74Bq+N87kSqnCybB+8rzU7bKkiwJ2EIH7sHLOsxtvqiMj7idYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnFUBpyv;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C01606A31F
	for <dash@vger.kernel.org>; Wed, 30 Dec 2026 22:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnFUBpyv
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3788972f8f.1
        for <dash@vger.kernel.org>; Wed, 30 Dec 2026 14:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798671096; x=1799275896; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24jk9UJA0XmnMDhU6q0V47SXte+bKb7uktjOlXeevP0=;
        b=AnFUBpyvqfPkgMo0J5auFrUYNGJA2fCN4XCl9ggS+wUCtJ74qs2TlL6SXpyjJ2uJQK
         Io56kAFEydvLhSuMIsfe3MBGT+b7AK9bKtAlQOG/RNPk7+f4ymh3j2sro+EVW7onpdpp
         nhpOo1ksiYQlN87BXwGyqFF17nyn9kJRCSNH6p2xxJJEN2womhVDuFF4eIaukCS3BqKM
         /lDBCOSl5wKvyMLyBwldRTP6r2Pnev7V0Q/Fr9CmEuWzaeXuee78TPkLuJl+KxtAwX1I
         L/m2dCOK8BuYdMA9NAlgiAA9uEig2pfBCWY0alCLsSul93DGjOCvHgDooalWWlm7c9io
         Jtqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798671096; x=1799275896;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24jk9UJA0XmnMDhU6q0V47SXte+bKb7uktjOlXeevP0=;
        b=PHtbcyhjasXe0gClm4PM8zQ9lKRvRC1Eu8XJ01pqgx5o2WFhOleGLXpnCoYWoedwkx
         jfdnhhaHJQmrSPecRtCUEuHJcG81qdHkHiTi/aMT5LMWXoURkdGfcEmR51m+5r2CJx3A
         eH6Ia+8zt0/G72+21mtfZNtueTGAk1teQBkmZXyUFUYyBwyCreKO2+WDXTz+buE1cX0z
         EcXpGNMkBywv4zMr/F+5mb5syJEe3AHNdE5O5gcfc+zYgMWPd9oHBErUCwTMc1LzHoGp
         wGQtDpDYobbgxFwUxuBB7ITpl2bag3vQgoGsWmP2TuzUxCf+VyX64zkZzJtWf1l/pbT6
         E+7g==
X-Gm-Message-State: AB4q+uFw0KKY6D7uVCdl+ccq92GIsCivYgIHF4lmaG17iB1+euqnQAER
	/OofC012OidztKtFyQ5Ft5NvlB1jIOPJQFr4ROScopvT96OWa1AmUeigF38KQA==
X-Gm-Gg: AZFdTZdUPDshBer6je+LivAsUzRt1BiKAT8QK5plRr5QMUIn4mHsPeH+P5EnAWr1VWY
	LAJDeumBsRp/OVv00lJvEZ+88oKlQBsWaEI9iasEXBSlmY/FGG0bJJbvoZpYtuJpQb4s5cx96gw
	5ea0QgWLf/yPwh3Oxd+qIZqpf1nMlU0d2o6VcmjXD3C/cu+59+kPztGfA7GR2hDk/5LESD0Z/AC
	3gyU+fwdXtFCTMd+iXqiqDxwT2cTk0yup2fmCgNHUrc9fD5/R2UsAU7mU7XR9xYJiJDfyx0kKNo
	GM3IKJfaffBmH3vMzL0CmP1cZhFjmA6LZ7jacMNoYjvcHRJtH00VvG0HGVAbXFNPEvKwUdD0aSJ
	fHg3MUE1pidk9ICw6GOIgMxRiX777TUYSakVL4dtikMvz2kiv6v7vvPTyYvo14tN3V1KGQxRNfG
	18yTYVvAa3s6utBZ0RrV+NLIZ09Lp0srRmnMZ2HycY700YuPAt4fqiNH3Wm7AUEQ2ceG73nfE81
	Zlt0Pc436T3Qu+UzSYRdDTaFNFErkUaMRgOAANeyYIkQmzWfChz8g6np1iGcnbuqCyjNThkgOik
	6wrsh+81hKzqcwbzxzTdo3r4d9PwJs81XP6MIZB3HV7wgCieBisyspQnFlPkLYrzgrwxyw==
X-Received: by 2002:a05:600c:a00e:b0:4bd:ba56:1019 with SMTP id 5b1f17b1804b1-4bdcf8b47a3mr460498845e9.19.1798671096265;
        Wed, 30 Dec 2026 14:51:36 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm903266195e9.5.2026.12.30.14.51.35
        for <dash@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:51:35 -0800 (PST)
Message-ID: <6b358af7.587aec64.66bf5.c044@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: dash@vger.kernel.org
Date: Thu, 31 Dec 2026 00:51:35 +0200
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH] input: Read on after an end-of-file or a signal

basepf.eof stays set once read has met the end of the file, so every
later read fails at once and never looks at the input again. A read
that a signal interrupted counts as the end, too. A script that traps
SIGINT at its prompt can't ask again:

	dash -c 'trap : 2; until read x; do echo again; done'

After one ^C this prints "again" for ever. And after one ^D, the second
read here doesn't wait for a line:

	dash -c 'read x; read y; echo "$y"'

bash, ksh and dash 0.5.12 read on. Clear the flag once read is done.

Fixes: 69786bc79f9b ("input: Fix pungetc on PEOF")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio <caffeinelobby@gmail.com>
---
 src/input.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/src/input.c b/src/input.c
index e9b9d33..7efbd5d 100644
--- a/src/input.c
+++ b/src/input.c
@@ -644,8 +644,11 @@ popfile(void)
 	INTOFF;
 	parsefile = pf->prev;
 	pf->prev = NULL;
-	if (pf == &basepf)
+	if (pf == &basepf) {
+		/* a terminal goes on after ^D, and after a signal */
+		pf->eof = 0;
 		goto out;
+	}
 
 	if (pf->fd >= 0)
 		close(pf->fd);
