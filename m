Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671102;
	b=4iaRFPjglC2vvzEuFvhRmgNi4uAxqi4SBQL/5p1igPBpFmSrKdbizhEoodznyEWRiJBW
	 SzfL9zRfQRTFdzmT3I9xHrzQYzq8SJeCTFZFmMD7uvhx0EuwHZkiQi29+6HrTNhdKoNUA
	 mq+JSsRzfsb5HNwtkP2btT4YG5/ClvPhn2ZWPSmJHCslryf+NSZPa9fEHLwk6+QRnVL8d
	 yWC2TTyjg+olChLMsbapZQN1qs7G3U6bzsd+XEKpv/g5O60r4eVk3mXRzJppocSiHSATj
	 W830qdw8lxMDwhaBEw5MQuCHSm4FKe7NJp+31T+2sw81E+I50E2C2isEp1hPjYE7lUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:From:To:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject;
	bh=4ClNBD9I6pDytg73Ud+wILj1YJj1RGzeKkS8oKdqdQ8=;
	b=aBmFk3RqPj1hU3xRuTrIFo/66JtHMB2vG+1LI1XzFxXYifPM9Ray13SJQbNK+UF1EeoJ
	 SGfh4SP3f9y2TewyoF9YjnbLAIQmgTSfsPgYDksrwx3oxPSE6lGu8HgxE/sDG5RejHPOd
	 kENTaCVyUFgawava5RbfqaRzdaOSxkxylggdAY6hWfeTy+OE86301s0h1X72IiRiULtgO
	 TFHYu32F5ths8OW6E70AhFDWpfG4MsYdYnMDOJkn4YU+dEN+x0YlaLK+bzRfcEC95AXSZ
	 3P9yGfcOUSfHkSXUNhnIJcG5fcZt9UmjgMEV9GY5Yx36sUFStZSqLjpYf7YVm7jzWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKOOCliz;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72151606A683
	for <dash@vger.kernel.org>; Wed, 30 Dec 2026 22:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72151606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKOOCliz
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16819c856so2596207f8f.1
        for <dash@vger.kernel.org>; Wed, 30 Dec 2026 14:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798671101; x=1799275901; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ClNBD9I6pDytg73Ud+wILj1YJj1RGzeKkS8oKdqdQ8=;
        b=hKOOClizRiUXwPEE7SXgo49V5WK5tDeVn2OBgNy8f4/6Ozr9DRF0MCa/JipzGn5ytG
         5buoLZlJKSooLpI+htRCGNhG2IkNvEP8Fhib3BQKQ+EFTOgB/AsuYx/znRuufQkUvdLu
         cq2a+5gTy4J0sEXg06hL6c6FeKgx7yoOblicAIvciIimM8KGDliNKTHQj6t7LGLFC9G9
         SotPqahZmpkEtHFpwmGviJIoYaKe29kCv4GEmmlsd1obGgkcMmxkp9KBILtoxyf2RHm/
         +dhKhxSKMX/ZrFfRl7SWmEOwB1f8p4VZMJ9VwOdDOXYacRnwt8opzaq1PNSVDcAoBHjm
         va/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798671101; x=1799275901;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ClNBD9I6pDytg73Ud+wILj1YJj1RGzeKkS8oKdqdQ8=;
        b=NZ2PwG2hY7GqTFFObLzCdrIzWYtoYen3Bk7KBgOYPk8vBOLgHHvja7rW3FatNfgsvU
         a31zzwlRhzTRfRwP6JqReh4nEHgaZA+OwWSG7F1bNtPuwtg3Y//fQ9QmleYC5WLoPjOv
         csmWw4EI74kjOwhnZfb4dvDvtDwiA8XP2Snbw5d/vO3EZJycDkQXrHyOVZrBFeIzReSJ
         edgo1qpTwFlP8VAiqmsNyYxhBIJ47iiwMTiGvowJA8yAeWVqaISv8F7g/fEu3P6T9soZ
         YDcSEamk/iw/Wo+7SX+UuVR6yloTEixsPAs5LnRR+Jr6sbkE/K1A0nu/E317J3C2al4N
         4ijA==
X-Gm-Message-State: AB4q+uFEuCJPwQ4z0ghnFhqKqr/G8tAv8pJyzCcSzfJhD2TVEIKAuZsm
	miHZyHNXRRbPXIB1v4FeQXT7yIscZbWx84gNp5++n6Zk22cg3OIEsMTuYdwXLg==
X-Gm-Gg: AZFdTZf4ppOPG/3hiC1M7zwkEQHb1wSJPQhg2aFSpDI8L53j1N0QgDMRX9Vzl7NyC0/
	CjB6H1qF/alb8Z/hkNXRQ+Bh9MsmUJup9+xYRKNSGbIEK6wxugy1PQYddrEsN/vdOfWFzYDjXbJ
	rExHcEcQNOnuk0d4WF/uq0R+Suo/fBl70p0BeaczUi2jJyNdiyQngoVLaZJnEL2ZVPrQMBviCHd
	2ssspSGUGy6NMhv7pCPPLiCxhvfiL1iZzAiqz2FTYYYUcK8XyuSIpU34ha4sVzsmCwM0GcCP5Jx
	nLTBjmnxNVtrZbrFicrRa+NepYL1P+KewDAOmUrBVthkOd85Bwm3ufDAOj4VX8V5sPojQt2arYE
	iYbNTiadwHCerSaiVxjqnSE8CJ7MfE+N/NnMOgoGneqpzFn6JRJY8xbLmTxQn4fPk23SBybVkrP
	Ct1R/+6OH+NoPo84JAiSpPeagb86pEQIAYXu6o4WpL/GLuf7edEQd9a3WEZsoFm898qhrV2zWzP
	woY2SevZy6eYN+Sl9rlqBG5Eqx4X0AJ9eDVqXcc8FTkqStm9sP61AU6BDXBuMwKAFYoWYe38bgD
	ZSEXRyCInVt40vBwQU3IqQ/vEV4FXcO+ShAcxZWme9Y5BGj3
X-Received: by 2002:a05:6000:1789:b0:4f1:377f:70a0 with SMTP id ffacd0b85a97d-4f1377f71f4mr46892860f8f.30.1798671100848;
        Wed, 30 Dec 2026 14:51:40 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm69164519f8f.21.2026.12.30.14.51.40
        for <dash@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:51:40 -0800 (PST)
Message-ID: <6b358afc.f68d7444.bd5c6.6b31@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: dash@vger.kernel.org
Date: Thu, 31 Dec 2026 00:51:39 +0200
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
Subject: [PATCH] builtin: Fix double negation in test

	test ! ! -f /etc/passwd

is false. With three or four arguments, testcmd() removes each leading
"!" and sets res to 0, so the second "!" changes nothing. Toggle it.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio <caffeinelobby@gmail.com>
---
 src/bltin/test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/bltin/test.c b/src/bltin/test.c
index ac479bd..07d35b7 100644
--- a/src/bltin/test.c
+++ b/src/bltin/test.c
@@ -216,7 +216,7 @@ recheck:
 			argv++;
 			argc--;
 		} else if (!strcmp(argv[0], "!")) {
-			res = 0;
+			res ^= 1;
 			goto recheck;
 		}
 	}
