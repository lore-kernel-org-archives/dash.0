Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359219;
	b=DUlQErwYQ2HjG/0DR/DI+w/BpWapEA5qfGgfYXsI4Z2S40N8/PMqvR+EMeBcHB7cazWF
	 +6RrAwAYGGtTDlWnizIAA5vTVH1QeXpJ3dAU4pq1sbK01kEhhMA4gNX5IgB8VOT9KF6eZ
	 sxGDutxHlnZuX6UdDSXpBwUkleoTjNBNMPV0hVVqG4Mv2FKhUK82cQ4RdSlenmH3g/aJl
	 QhGWItjz6MFPbhKjFWzPtgZ8wgWyXka/RBdFAic4Kv59iBp7/LAu5M8f3Mm1/yy1G2Aa3
	 aj7cQWzuLoZA80NDOOM4mkHPOc+FvBExyKsWlD7OUo53TpWpvf+wQ8q1ndI4p/4vqlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:MIME-Version:X-Received:Message-ID:Date:Subject:
	 From:To:Content-Type;
	bh=Fbog1nerHW4Yhkql7OfRwFhqzDY1X/ZvBATIjFRlIng=;
	b=GtdEOP80Y/wvEsXtbgghBFmh3g3i5bI1BuznU6Vz84QtpqxQA0Lm0LAfd7SBxlBn/WPo
	 p3edG0/dn91iBC7rFWpYRRbAfXvmtbhrUrdprlisyKZlOQBJwa4xDsYHljuM3aUHlt2/X
	 RF4UocxVvtQqi+B1wDLUCkkRTNWGPdZqVMBrnYw2MZA5axVbwwQqI4oK15rL5xyW83/GF
	 FUMSMkDFNhhmAtXi0DqAwxo/mMyLBgSvfeYOosy9+dkgS4P5CgYHp3NP+yCHniaOmzW+F
	 FtTy7Lybgh6BGkM0gAvukrFHNJ5fNQHfyE5fVFhHYMmdh3wGChjSGtLjHZILR/F3oxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=maestro.bounces.google.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeBFrKi+;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496B0606A33E
	for <dash@vger.kernel.org>; Fri,  4 Dec 2026 04:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496B0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maestro.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeBFrKi+
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso443749a91.1
        for <dash@vger.kernel.org>; Thu, 03 Dec 2026 20:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796359218; x=1796964018; darn=vger.kernel.org;
        h=content-type:to:from:subject:date:message-id:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fbog1nerHW4Yhkql7OfRwFhqzDY1X/ZvBATIjFRlIng=;
        b=LeBFrKi+4OVtT628++p3TgKc74HOFBxHS2eLqpkAOQZkNDFyOIO7K8CynhHlpV6+J4
         En7J6OCObnbX8uD2nX9KcZzKlk6S+502csfXrS8fpf5gUiFXlIcWG45bX8B9bi6ugLLl
         H2B66TRW94M/Ecc+3yP9ad6N0FCG8w72LJuj6jiapMQUWdpVynsq7yHZ9jaFTotfHgCA
         qOnvJqNMRr54+JG8IM+5fCalC0fom2OZkriDpEJgQHPfzZck1G6mMF3MaRtFjhT+Q8q1
         hFxYyvl5N1QL37KPqG0jt6IE9CjMvahq1x1wYkhlmIxmxcocnXdq5Rz4B7CRsyC6ZFAV
         Aezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359218; x=1796964018;
        h=content-type:to:from:subject:date:message-id:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fbog1nerHW4Yhkql7OfRwFhqzDY1X/ZvBATIjFRlIng=;
        b=aGcKspPAJjA4kcM7PUy6kv4QzofDIs33hSTzaEYrKHCZdrsHMbhv8qITaj5Ngfg9+3
         WzpKWVbsl9LH1R3+rX+lJLT+tKUUDs5NxiiDzbcktZlWCk9DCEqhDro6o7rXoRiJCYuL
         s7xQvbrR3/lubMY4WHItWFy8KFmqfM9SpESHIp5SVSu+cnmt9FPMEOYlXklkUWtDi0VX
         QjhipO4zDX5VXjknKcv4dOP1YXiyhtKiCpEnIAgbuQUri8W11nJso4bcmMElK3C0yWF9
         zgiv7WAAtddGW7DVZNEW8a+b6A5pyZ5PDoQsGlm4ubM4Q9D3568tcMwwHvU5DRAgDpog
         PyPw==
X-Gm-Message-State: APuU4Z/Lj+gu8IB5fBMh8G6E/0qEPdynrjLLK3pU/tu/5c5ouI8PzZph
	tiZNoEZuHpNpQwff9jJQ4zQiFl6u8qYf+5oiIzT4EaABQ8vK7qPVhIZmgAlifPOQvdjcmzLfbF2
	paDnwQw==
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id
 98e67ed59e1d1-3b5e0536d9bmr738654a91.5.1796359218522; Thu, 03 Dec 2026
 20:40:18 -0800 (PST)
Message-ID: <autogen-java-3ef8d3db-74aa-4cdb-bebf-fd732977fb6f@google.com>
Date: Fri, 04 Dec 2026 04:40:18 +0000
Subject: Acceptance of Manuscript
From: manuscriptpaperspublications@gmail.com
To: dash@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Dear Author,

We are pleased to inform you that the
Journal of Technology has accepted
your manuscript for publication.
For further details on the publication process,
please visit: https://journaloftechnology.org/
Best regards,
Editorial Team
