Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305488;
	b=IFsYkPeDteL+QlYMCUe0Z80RhsLk/rLzuHsBZ8OcshqWEMByBEIOLd1adwnZq7xXHQRn
	 l9W4KGoO+0YQuWQtmjGzCw4MutQcQ5cwRRrFB/Z4gpaye3jx6Mnj98oG8wqGPbs3qfoHs
	 cHO8n3n5X98d/IrJO795crglNgMqCk3A1v37Zq2t+WvstvhWRj8nROkzrHxrdT5nHuEY1
	 j/7I6038AVHcpLqAzNrpGcQLswqe3ej1Qs2jxpRxeAjOwvp2UXCVbtHo4RGYRRMwjw9eb
	 UToa/aZkj5KZl8OBAtdbYfv585ywWjg0KrWP7LiLlAN6S64oqrr6WuEU6SwLURHxgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z2k35riTS9f/5EnsqFkuqzAP4We5LkvjxfeBblmKSJY=;
	b=m4DE3/OncB40qH2+PkWm8Gji2CRn1DY9np/0RqQhbf0en8mY15yL733Lo1FkeeVXnI8J
	 gpmXfzfv7ELFeVvallu9ejGCEyOBPsBh+o/wwpDNzvfHyh60J8c3g8QMc43txCVsvQy7Y
	 Pl4fD1qYuSDAAGL8NxtXd3S1TCWTaC1SAAGPqrWm5vnnmrvEeXtEod+2Wh1SEL2iBPyOC
	 sx/8/mKsFOHcJ8bouiErYbVJ/jq/UFfb+hOVGousIDCAopOcujUHxBCtsqKbRhoigJtcl
	 Kw4PbkO7RrGReJj+neyLPklKaEV7IdQPmvjgid6CT8SHTsfBqC/2dn2sndPO4Xty4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZsbOeMi;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FB3606A31F
	for <dash@vger.kernel.org>; Tue, 15 Dec 2026 03:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZsbOeMi
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921df18a675so1859226d6.1
        for <dash@vger.kernel.org>; Mon, 14 Dec 2026 19:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305487; x=1797910287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2k35riTS9f/5EnsqFkuqzAP4We5LkvjxfeBblmKSJY=;
        b=KZsbOeMi+HhgzWk1ipwkMP8LivSeklv0wxofYyFYnQayLsHciW067lVDAC2JiYZffg
         z3F14roWzya45rh6SF9As3XWi0v8xtCibA49yGu19SSVzoJdRYfiVbIJtAfFhVhFuory
         1pF/7mPPS5MpW8a4HrE0YBuv4hRhhBgpa/dpyXxIi6eJgPncLM7LhlAWlQm3wvdFSx7j
         W9G/wsWhJXU6aKn/V30MtwVmwB5x3cyo1Vr8kIVwKPAevxmYjVyl++WVH1JPAWjVuAt5
         smCz3ytx5UuHnFD+9iSWK60i9s3e2GhEJD9Bf856OP3DXGhYaRXzJJy2vbdM+rNJ00on
         h4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305487; x=1797910287;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z2k35riTS9f/5EnsqFkuqzAP4We5LkvjxfeBblmKSJY=;
        b=bN43w1nzBJLIqb9B+BOt6LdLCOJwdrIGfgIhAFNPE78uhsiPxfZ9LJDQfHp62l5EiM
         KHs+e3A3ruUgmRTmTJzJIMrghCaLTPoJ51xhbiSFh/s9oR5ODFE/zB/j40lsSbHE0q5+
         fQ7ccyawVW/tQdbsu3exCUWpeQLXbhM7pFyMGSTTFrbFyJxgEs/EifC5n7CXhXnupsJC
         9eA7NgcyHoB9Wm5SyNP8FysJmjqmoFznBOBcHdILhlBaCDZa2cBRPlL1dVaQOW2rhZ5+
         DsLR41rWIAWAwkzDMPITKkiRRPN/1clt3FY4YdFVimK/zthpW0Drjpaiibv/P2XhXDq7
         tRoA==
X-Gm-Message-State: APuU4Z8jICGjVFi648nik6/WbyFAvh7ztqY/yDHHp5sq1aOZ6kjLop6n
	feLjChd1q3svSenpLEd8E21u52Rd96rpeP3W87gxQr9qwsroGZogvOwfaAgMmV6N/SY=
X-Gm-Gg: AZFdTZd2HF16nwT+f5y4OGWf1lOW/FuWMensYADE8X2Sc45o1Xqib14go6sDPmjNOtU
	Mk9zTeKO9ypRlG2P2QLfCzQCQMLq0+9y4iF4Y+l/qzCWPfqnR8V5jSTNgaHMfn0BhcAZqpjeMwQ
	DioXqP+UpdglGXyrzoCXrNXCpaHyjGXekwcFc9/kFjXSs7uaFXDq9iILsz54g/XCUG5pifEHvcl
	EOH+6cD27dNFxgjNvjODld4SXSKA2+2V6dRyYT7mEeIQOl2vhupu8FiKm7vWfyT3yYAJeFjguOc
	fZiVU5MvU3a4ZWg8Shp+PXzC1jJORJwXVbbdkgZjfGPhYVZ+otNJnqf62BFnFy+uA5jvAv1pAWx
	a2KXyerrPJQBh5ZvvmWTHy5ufJr8Dg+RJmFFtE39uUnXig3oISmnlB2G3B+uTmI/HNxm2Ux6Hmt
	2wl0QQyBBAdJYFHB61V4BrulrgVjC2f3fm8lfH9T8qtkTWcYvCfG6UHLOgWgn2yEWo1SzIvR0nh
	aGRIi9qzZaK4/o0oDoQ3Mf2ilmu4y56fYqEDNonF+REqyfoBJccDtL95zyizvaidTpCI7CTDnks
	hta0ZhawEj5IdXcy0xRATIdTx7gN6NmjvsYB
X-Received: by 2002:a05:620a:aa02:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94caebfa647mr126536285a.46.1797305486657;
        Mon, 14 Dec 2026 19:31:26 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94cb2f23355sm18445985a.28.2026.12.14.19.31.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:31:26 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: <dash@vger.kernel.org>, "Steffen Nurpmeso" <steffen@sdaoden.eu>
Subject: [PATCH] alias: Do not treat assignment words as aliases
Date: Mon, 14 Dec 2026 22:26:41 -0500
Message-ID: <20261215032641.d927a30d376f2684@gmail.com>
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Peter Graham <petegeeg@gmail.com>

An unquoted assignment such as l=x can expand the alias l and leave
the variable unset. Since aliases are stored as name=value strings,
varequal treats l and l=x as the same name.

Reject lookup strings with an '=' after the first character. Keep
accepting a leading '=' for dash's existing alias name extension.

Reported-by: Steffen Nurpmeso <steffen@sdaoden.eu>
Link: https://lore.kernel.org/dash/20260810214025.uEv9z5qG@steffen%25sdaoden.eu/
Fixes: 43ffd41e7c82 ("alias: Simplify alias storage")
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on master 0a896bf: with alias l defined, l=x, k= l=y and
true && l=z set l, and l=w echo hi runs echo, as in 0.5.12.

 src/alias.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/src/alias.c b/src/alias.c
index 1b9b979..c1486f6 100644
--- a/src/alias.c
+++ b/src/alias.c
@@ -124,7 +124,13 @@ rmaliases(void)
 struct alias *
 lookupalias(const char *name, int check)
 {
-	struct alias *ap = *__lookupalias(name);
+	struct alias *ap;
+
+	/* Only a leading '=' can be part of an alias name. */
+	if (*name && strchr(name + 1, '='))
+		return NULL;
+
+	ap = *__lookupalias(name);
 
 	if (check && ap && (ap->flag & ALIASINUSE))
 		return (NULL);
-- 
2.53.0
