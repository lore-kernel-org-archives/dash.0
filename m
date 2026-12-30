Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671099;
	b=VH7TMzGjYY4Jvf97WpAPSFb5fIM3n+2JOC3tzaI+KGbB5rbpeCoXx9iFtnSqdjnPSI/A
	 fiIAFURLMW2NPNaaUQuWz4lp+u1Mr9z+jiX0Zg6sbDcohkrR/BGC7eN9qzFucSCgFs5UK
	 0nJFwqJ+59QtxEYStAnnsRzVzJ85Jw67OOXJLE+S/kfWZHphBcNjS6EXvhbJSCciEsLAL
	 TR8A/CSa2cQIaGtiD0XoJaKTnXkRX6cmGQzLPD8TF+X9I2mpn7uy9h3XQ+bC9pxs3R1Zk
	 FxrWhxBi7+l+HhhL0rBfk327fJ/Wv2F2hsWxtK+EzFuq4Ot48IKUKtLWPmn/mYhMPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:From:To:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject;
	bh=VmxuZXH+bFN4JUTO4mnFEXRGG1hTK0cpDV9sJsd5078=;
	b=uD6YBJhvQy3QuOQJdpyWHJEa/FIhbIaf6eMU6A2PSDw8K+Wd+jdVLF00Yfb6Ccx9MRv2
	 q9qnGfwB8Chd4yExP0Mte3GH/U9cxj/h1soJOmd97VeaEcaeUaFi77+lMNaoS1Smlu18/
	 hQ4Z7RgJ13vzmQVo1j6B/TAUrAiV/7A0Y3FCJecM5LAY1mpJa6m1+eL0eqCSeJ9GR34MV
	 O9YTlD5LJ8IDJT715SxNUNEuFPnN4Zpn4+8IuKm61U9KWVIa4SV9Dqpy4ig2JLmIvXpAL
	 kDcs3rgDeMq4vjvLShoo4pLkLX71QRnvoCfs8vKmdOjFllBJwcOI0XGhpGvicqaeRxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZR/vuy5q";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141E1606A31F
	for <dash@vger.kernel.org>; Wed, 30 Dec 2026 22:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR/vuy5q
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so54177525e9.0
        for <dash@vger.kernel.org>; Wed, 30 Dec 2026 14:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798671097; x=1799275897; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmxuZXH+bFN4JUTO4mnFEXRGG1hTK0cpDV9sJsd5078=;
        b=ZR/vuy5qIglkLAzy4tX3i7gZD1c7v7do3mvTIojeIgKgpqq3A50mSsJvmwcQtYuqlA
         E2BZESt+2Lg3E5ypE3i8oOQUzcijmlOqgMrVhXwP39s0P2SuTWNbOYJO9NCyKboQvbMv
         hrOxb1zXt6vZD+DfVsi6EChrU/ub1pZaB5VoID0eKCwlpyoYmHqSjk4bNFhPjCQI2HWx
         8Iy5kEUbKTSUgWL17htfEr4mbPvUy2fRJoczJuaZf4xu1Ue0SmczmqoCobxdhYwasH0j
         coespaWMmn43kzZTM0oAmSnLy+wClMZB73IDnrg7DsXZM1NbknZFo0Hgz4Z4q9CMcP20
         zuTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798671097; x=1799275897;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmxuZXH+bFN4JUTO4mnFEXRGG1hTK0cpDV9sJsd5078=;
        b=zRtdoRryvPwRuPOXzqpAF+Kf95YelA7D8eUc1Q8IzZhy4O/8ntz8SN5RPUd576UORu
         0efztY6eoBNWh5GunZC6d2tcGBkvX8w8ZL9T7BADRGFOHodh3+hCKLFgDGBCEl9BnAyH
         N7xKQjuoCl8g208aREv1X+VJA7b1fubUFHh+TWLLhI7YTbWF3D0KKGtCftAlVM6dNaRG
         hMENUxfAxLTs2y9zJoknTRpRiye+fSCiPM+sP5oy1fNcINEQbIaGVA3f0rX4zfvmDVhR
         3+YOr70yk1Rn8BEM4P+m9u6N/vcF4GO5c/1ACUMIQ7EGtZczB38lXUst3gjW92N7l2LC
         DWXQ==
X-Gm-Message-State: AB4q+uF2PfPikJoxBMI3LN0QNcqAsEuEQ2/Pe4DJ3YPu+j0XPGyRh3EB
	VfZqeIHj0jLQG2vBzfVSTC1PPUeDfKN32uQS9q6kUPzYfdgaeHNVYUruLs572Q==
X-Gm-Gg: AZFdTZdTJJ9LNatCEtxNehelMqEMzFpX6YrmbiRPCHPCVsdVMF4P00XxIZZDEwotBNu
	QtzSbJ0UwTPpMs61O0VSlwkGY0OnwD1w/2WZLqdlMzpo4FA/wk3O52h3J/pzvQAGo1O3Tul7vCU
	+czftpZTM2N8qry0T9r7b52CiDmp+EZ983xxT9XGJc8oR4LG6Ap9047fO/7hEgFZTLDeejlMPPV
	FnpvaJ4sh4fuWG22PPoPgWKYGS6Iy0n1NXU8uCG5vv64MBTlIzroXlboW0cLbifYGoNInLexTci
	t7JOqcXSuDZpTAIzw7oUZtD79/4eiAI21QJWxkky2utUukY8MqliWNjzZ+5QvEhRqPOElhebngb
	EuDNOdiquHTv1RhSneg5uVhOtCOdbwr4iydIxio34VIVAcFq7A0GhyI14WSZy8cms3COEu0MWl1
	Sg6JhkVcsW4O6aTk5ItUEFwOd/ZX56ntRcGW/QEH+b2Nme2zotaPySEGDINqdP7ct7ma0VKO8HX
	oiP1sLP3lPIGKbMSt9QMO3au+oZozoNDEV9slbjUEHdUMTBE/Uewz5KFIPFuqQcDYUnJ4fEaYWp
	dEgbmxbJdr/2D3OdJ/tFp7m3GLlcDUVmZS98jg99cB/eYoyfQw==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr375091615e9.33.1798671097227;
        Wed, 30 Dec 2026 14:51:37 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm850865825e9.15.2026.12.30.14.51.36
        for <dash@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:51:36 -0800 (PST)
Message-ID: <6b358af8.3ca5d3b5.146084.0670@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: dash@vger.kernel.org
Date: Thu, 31 Dec 2026 00:51:36 +0200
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
Subject: [PATCH] input: Fix an endless loop in flush_tee

For a pipe on stdin, dash copies what is in it with tee(2), and
flush_tee() later reads as many bytes as were used. If another process
has read them by then, read(2) returns 0, pending stays as it is, and
the loop never ends:

	printf 'a\nb\n' | dash -c 'exec 3<&0
		cat <&3 >/dev/null &
		read x
		i=0; while test $i -lt 60000; do i=$((i+1)); done
		read y; read z; echo end'

dash uses all of the CPU here, where bash and ksh print "end". (The loop
only gives cat the time to empty the pipe. With a sleep in its place
nothing goes wrong, as dash flushes before it forks.)

Stop at the end of the file, and at any error but EINTR.

Fixes: 44b15ea09a9e ("input: Use tee(2) for stdin pipe")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio <caffeinelobby@gmail.com>
---
 src/input.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/src/input.c b/src/input.c
index 7efbd5d..a299852 100644
--- a/src/input.c
+++ b/src/input.c
@@ -163,6 +163,9 @@ static void flush_tee(void *buf, int nr, int pending)
 		err = read(0, buf, nr > pending ? pending : nr);
 		if (err > 0)
 			pending -= err;
+		/* another reader of the pipe has had them */
+		else if (!err || errno != EINTR)
+			break;
 	}
 }
 
