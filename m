Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795644574;
	b=RhaxxtcdepJmDLtYWphr/zEkk2Svo0x36MyAJt5M307KK3k/GJ26h2oWic1rGDZMVsXa
	 Vd1bl+abJbYLAyDbJqHH7eV0Ft3iFrS7Sz8TSsBZaclmGBmDGz48bi5Q+LGV98cZRyCKO
	 hABaxirXr5bmqKgy6ngvMlcQlWu+kmJRgrqU5i8KvdmGn+wCnFZ46VgkGza1Tav4EE8Ea
	 ky37y+BZKgq+ESCpuiIVkGwchNiMnnqjCTylpjXxki3OGTtj9geLTwZoP97AE3r1xCrZk
	 FI0E1jGRIb9ArbJLGnQYET6IoGAEsEqP4GXIYctPvB5wTTvMl659zOEpuEIJvahbTCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795644574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bQi9V8DrVZsuQSWHOybesIPtPiSh2Bu3aznWcTg7PME=;
	b=Q4j6H3Au7Fw1y5DqnVpRN9pvDJbt17YOWIztj7cVvn5OwMjiyeUKfPVUiW7E0p+Q/TdN
	 D0EDodWlhektXnBzCrpVe3U2Oq3zes0PI16cqwO/Jzy8qk+lmlow11R/LNfGUGSnRh7XV
	 OPhHLpwRIfIRO6x5K7tW/wuYlewmpNE6JcLC0nt2vjJQrnABNLSu8gE1a8rJSDsKJ4Ub5
	 8ejdeKdW2JkIw2XGKDl74kgV1t8IHfLe/FPhm7bJZ9C85K3cpyO2wUTJcEuezfbl79z+w
	 cwkXvnutUeyyu+0SS/MIxHoeiurdibUJ/fcC6/wxxAz9pp+Upu4i4vYjpUkzTczcmgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkN2K17a;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CF4606A321
	for <dash@vger.kernel.org>; Wed, 25 Nov 2026 22:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CF4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pkN2K17a
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b335eeb340so55893637b3.0
        for <dash@vger.kernel.org>; Wed, 25 Nov 2026 14:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795644573; x=1796249373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQi9V8DrVZsuQSWHOybesIPtPiSh2Bu3aznWcTg7PME=;
        b=pkN2K17amZxm6YELIpphl0XrsHuzEOI5aNqewaJQ00DwB/g37RbxC1Bap8ncc1gsil
         Wopu1kv8/sVowhW1DTnINPszVuQyXRhUpHRJk9MFtdK4Adr1e4Y8YZKAX9rr7CCcNmMS
         jGPbl3AXnHlYpH154h3TsJhCBqXw9Tup0Bcl430li9nqsyPMCHETmTwAg2eH8xorRrfc
         9XqrxbObH6Gy+ROdqZCZUM4/wEkFDQZafSemw0XftcK46uShugAQ/a3GDh7gwSv+IWCw
         bDSdcr6rpKXeUuuFUaz1qslOf01JC4iBycVpNwZuuL/guMRcTfwlUoQNvfN5opTIyT5w
         HF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795644573; x=1796249373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQi9V8DrVZsuQSWHOybesIPtPiSh2Bu3aznWcTg7PME=;
        b=Oi4QO2oW6Jb89Hz/C2rVa4k6+nHQUeoK9vy67ekuYXGyMd13Z70mtxPDe6pzcmrHuo
         pXGpusDxGVgEg4gSNC0XiBrTi47aQf6lUmXzLHfNOk0bYCxXQRvoZchZxACLLClOLR00
         OI3VBSdkSRYpDLGKud2MHXyn6E8QMzvlASLEBFC5grTOA2M77ZKzVKCgXpRHS3Deb0iP
         hg+LTf3dFfZvDZDVcfGy7EF9HIELGcUJAvUWw4MOfmVo2Wu3oGFhyY54wf+1pXRRY5OP
         HrHEZQZVgLGGYv6b3RWeqKfiVJ5c13hdPSqMD+2LfqRD4DhVnEJrOEeuc73woQ0+h3ow
         WM5A==
X-Gm-Message-State: APuU4Z+fvUoMXuseBzNbukpDifEEVqnEKRZXYur22Vo2MCW1izn9ROIi
	IwAvxJRbLoCTY91wH0E0dvi6sqKlX0r1M8dLSfx15leUVeTQKP99HjNquWHoma8=
X-Gm-Gg: AZFdTZcffoLrQFGynB4aijgmOn22Z1OqS4o2Kyc8gGlvLh9uq3nMctYUlxg+kNbCtRT
	dDIo/qTS7kKmjFozqW8cgSK8ix7HZDrAWkM7SqewiYVpmHSnuqKN1Lh0QXW/xWO8QddjSOI1c1s
	ywQJVU2/UPYP7g1vWtFVSxHFUQ1gBeCon9dhzhw7g09eTjqHDIOP4SXZpW3Ohb9GtSyU7hGzOvj
	OuTcAeC7yQ+xSTo+rBTgIdsKnKgIe/k+ObLWhmHtMURI2Xrib9+QlPJuB2FNmkkcnYl7fw4bYtG
	/InDvsKfB/YPnlG0ZqfXAuuHO4lF/lAUJKwe9dv0WNo2YSlAzyvKLhyF4AkINYfTZyyWZYemJ/6
	tLCRmDsk1gQb7FtxUPP0i1sHig2Iur9L29K8wzec2m9OTXanpYKEEY1WZPNR2Xw5O7DWn8bwdJz
	wzy1DcTDUCAITYyiLIXDZ2+6iy/m4xHnRDGsr8qBXWfz1SrXvbYq5JBRBphJOb3y5Ip2K/rnoKz
	aE7QNTLERNuvlAk8oWpTniSn0vnG3dOyju2Xqs7Z5uqi+hcZFQ1O8dilFzZDtR9QYNnlLtdiS2P
	nXjHKDA8pYIQEg==
X-Received: by 2002:a05:690c:650b:b0:8b3:2d65:2c83 with SMTP id 00721157ae682-8b520435671mr71171577b3.17.1795644573233;
        Wed, 25 Nov 2026 14:09:33 -0800 (PST)
Received: from 3511.attlocal.net ([2600:1702:7a3e:17b0::c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm78945257b3.20.2026.11.25.14.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 25 Nov 2026 14:09:33 -0800 (PST)
From: Arav Verma <svav2021@gmail.com>
To: herbert@gondor.apana.org.au
Cc: dash@vger.kernel.org,
	Arav Verma <svav2021@gmail.com>
Subject: [PATCH 2/2] man: Document the case fallthrough (;&) operator
Date: Wed, 25 Nov 2026 16:09:31 -0600
Message-ID: <20261125220931.849457-2-svav2021@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125220931.849457-1-svav2021@gmail.com>
References: <20261125220931.849457-1-svav2021@gmail.com>
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the ;& case clause terminator added in the previous patch.

Signed-off-by: Arav Verma <svav2021@gmail.com>
---
 src/dash.1 | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/src/dash.1 b/src/dash.1
index e1031a5..c948309 100644
--- a/src/dash.1
+++ b/src/dash.1
@@ -682,6 +682,16 @@ The
 (
 .Dc
 character before the pattern is optional.
+If a list is terminated by
+.Dq ;&
+instead of
+.Dq ;; ,
+execution continues with the list of the next clause without testing
+its patterns, and so on until a clause terminated by
+.Dq ;;
+or the end of the
+.Ic case
+command is reached.
 .Ss Grouping Commands Together
 Commands may be grouped by writing either
 .Pp
-- 
2.47.3

