Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795641747;
	b=1gVdNDc8SBk+ZEbmONx5/J8gcycYvpslh4h5MklrMjNxmIZD/WK6xetlsazJcrKgpF3y
	 4ii5CrCfC3mF0/T//FAQu24Bv7j1m4cenutXuqKnzT6tkPYMI6+fns2th2XUJ7tvmytd1
	 pA70xVqj+89wz4JHgXO+rDP1oMRgGQWNFh+5p+rJxbF6lsDhgOTUWnzUqAGGXmkTnDnC+
	 sz3AJMDb5jQZY2bEOlI/pLLUVvJ+48AsjHT6l2qcKqbWWYn6E3jReV77G8LDQKXEY0+rd
	 RJx58kC6Mk9lviXhoQtDJhdL6n8VH+U8wN9t1W+Ls8G+ZgKeNhPLvEME1q/LyDZaZTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795641747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PLlUwl67PAth50BX0HCOVU79aSjHr9TrDgpcvnxDWV0=;
	b=3Hb3JQXIzw9vQu0R9bLA4YrNEJ9FvoCMoSV5XfAE6iDYfeA4AbARsc4SVgwAPNT+dL6d
	 tkTQikcPd1IkuV1dHtuJiNCRujjLYOOdcnR1mPThVVcn4krJy70AuloPqEV5KC61GSge2
	 se6Hlv1bYFFOw6lYMqvNY2UKJhxHx2cb1duBd8B8PBKpYVA01vb10BWfAIzitGnLSFWfk
	 8NpGU3aIHf55vT2tGb3I3QeRfhoL059fXe+Ab5f+IqCAwRdy+4uQfYoXFEhEtupC10Vu4
	 1zDA1hKrbIVoawqi+4r3YtKLLHdLQDTGA9fHLOgnQv2xPnVjHO0ZibHI3A1ZankUyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkLpXaqY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AE7606A323
	for <dash@vger.kernel.org>; Wed, 25 Nov 2026 21:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0AE7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkLpXaqY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso78030265e9.1
        for <dash@vger.kernel.org>; Wed, 25 Nov 2026 13:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795641745; x=1796246545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PLlUwl67PAth50BX0HCOVU79aSjHr9TrDgpcvnxDWV0=;
        b=DkLpXaqYs/R+Z6k2Gio5osx4Uk1/m90WFk1mDxpLiLL760wISiKB0PY6yDNvTgvNqb
         2nF+j8kVMFsm9vR/MVAQozVjj1dRSDxCD3+/w4udwWAff5vHknW/0D7rIkvX9lJESyLh
         RYE1MfxH4VTL4jXbikUPwXJ0O1TEfMdD0uFDkr2JC9nThrCMqLgQxd1eV/oSq0LlHKI5
         5OT93fF+3zGbBWUt8qCkaVF48QevJEmO08koBwZX3RB3nLD0NVemXQXVBNWTO36MNKVS
         fsUBo1I6fNB9WUzANhYS4tBLHNumuMoBgLH/FMuqI9faGu9NhhuLjR2ZG4SEjgsDVLJV
         xR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795641745; x=1796246545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PLlUwl67PAth50BX0HCOVU79aSjHr9TrDgpcvnxDWV0=;
        b=IHNeYlWLAKQl2yxnI4fl0Rf9gf/NVKKdwc9i8GERVfI/VRux7Fq+ZTcB4K7GMoJoxd
         l/CWNKfET0Z3kH/impggAr2NcO853fLlPivTsCo2HGPdUHm0optlsMb3OQBhtoX5qy/1
         KCFP48bL38n7IWosScO0Db/PELhW3wSbBixmdeTGGcGiWBsSp7HG5em8adiqmhRgTJ1f
         8TBT2ML/Hv6JxXxt6xkcG9nbvvGXNJRD0+70SGgPUsR53DgKC8vPTT6NMOdD4E6MwgG9
         C0//fD3TINotgrl35CljqEUfyunFkFWjn80K4qElnChAsMJh10t37IwZQCNcfT3TIqIv
         VmVg==
X-Gm-Message-State: APuU4Z9J4W7ZaidkU0kWo50zsnFIvTWtNiXL3+JBNWypux0PZYYtYnPe
	bWi6rTysmojQdhvGegoTTXEi4TVO26tYNJtny+sQxxznQNpvWd6NenEqiWcTF6K5
X-Gm-Gg: AZFdTZepnWolv4X9gMdJL1svZEOzzkR/aCN9yJUQljOPxCJvbPFviL9d5S5evVUT9Aw
	M/QYwyfTeccuKKmA7fuz8P0RZne+kO/v1YtKLaxqvVQHURgy0kWLnWMMsXwLHBEzwxBDkYcO4RH
	it+ftcl7xyOM3GlEFkWyKPubgpMkjLEjeuDs5ojRlwoe9JVpENBkNxEE2/14A5DLrLZ/Sj/Sstx
	vz02EKkEJWbv/qQfWrggqw/P7I3LtAY+rR6t4JirSmft2uIKy5YeQoPPdktzrw876E99W00U2to
	sjiz3Al8Ml4MFomTRI3P1CKOhqJ1c9oj58I/07plqpU5w9ZOjwSF+TYQVkuLyGcLpjXcB6zWqix
	0hWrOVZDtHqMYHik43IdT6ypykIcjvPd63yizFnAzZ8Z6h5EkOJ+HVDTfoLWtwNZ+ujsrP5ADGV
	qt8SH6uUjSGPAJVfRO/cauLXz651EsNjLXxk1vQlQBHwEg4nD2+g6PU0TdxaZczi9eC48Hifvts
	blkK3w1rxDLydxkGwNBONX2VAphgLu2hkUoghhZPDpxSOdnUgJnglq3bMJ/QDSnIOKp4c355Qu5
	cWbmtyhwyBrthhspNbAQksMMO65x0KxHlPqPbXDaqw2GhDiVis91CNecN5RmAJqHdNoZmE+yA7G
	Ytpzdv08heQuE
X-Received: by 2002:a05:600c:4e0b:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bb8881ae90mr397318615e9.32.1795641745060;
        Wed, 25 Nov 2026 13:22:25 -0800 (PST)
Received: from comp ([2a02:2f01:720f:a000:f464:9cff:fe5e:f342])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm781150325e9.11.2026.11.25.13.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 25 Nov 2026 13:22:24 -0800 (PST)
From: petrisor875mario@gmail.com
To: dash@vger.kernel.org
Cc: Mario Ionescu <petrisor875mario@gmail.com>
Subject: [PATCH] cd: Fail on an empty directory operand
Date: Wed, 25 Nov 2026 23:21:50 +0200
Message-ID: <20261125212150.568169-1-petrisor875mario@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Mario Ionescu <petrisor875mario@gmail.com>

POSIX.1-2024 says of the directory operand:
"If directory is an empty string, cd shall write a diagnostic message
to standard error and exit with non-zero status." This was added by
Austin Group Defect 1047.

dash treats an empty operand as the current directory and succeeds.
Fail with "can't cd to empty string" instead, which follows the form of
the existing "can't cd to %s" error and exits with the same status.

For comparison, bash and yash already fail on "cd ''", with and without
-L and -P, while busybox ash succeeds like dash, and mksh succeeds
except with -P.

Only an empty operand is affected. "cd" alone with HOME set but empty,
and "cd -" with OLDPWD empty, are not covered by that sentence and
behave as before.

Signed-off-by: Mario Ionescu <petrisor875mario@gmail.com>
---
 src/cd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/src/cd.c b/src/cd.c
index bcd1484..72299d9 100644
--- a/src/cd.c
+++ b/src/cd.c
@@ -108,6 +108,8 @@ cdcmd(int argc, char **argv)
 		dest = bltinlookup("OLDPWD");
 		flags |= CD_PRINT;
 	}
+	else if (!*dest)
+		sh_error("can't cd to empty string");
 	if (!dest)
 		dest = nullstr;
 	if (*dest == '/')
-- 
2.56.1

