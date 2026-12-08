Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747489;
	b=lk1pqdlPgkQdGPRSbTDS1mq9PInERweAHH9a6HGaa1859duJ/V+KRcrjMf/gtBnuuOlD
	 8EXdyq1a71vLlfqGVC88bxgYlChXSRsOGAy1LHAyc4RYUn7W5vSCGs63kfzAQkqZOCJY1
	 3sDl6sKHOUNzDuE6uuy6ejpXk2MSoze9O5qNQr6AqF8UgyXn79EMavYkuWpffW3mHqGUW
	 Bj1JOui4ppO0j/b23MXErlybxM3ynIvRIFsGNzCHX3Dd9vtA6R7kd41Z6whDfkxiaphBj
	 +ou7VM1OwYteYRAMeoOJ/uj4ASrfk1W2F02cD6B/IOrJ4dzRtLIkqlOnmsIllmVke9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747489;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:X-Debian-User;
	bh=+ovZtX9U++GKAByE19axLye+mdANqmiO/+FeMzMKyyA=;
	b=KK/YJQUmNGPoRaBDzqD20T/BA+lCLnYhrQUkA6Iz43VHeOVO5ZZYkIzpnOMF9VP2Jbnx
	 rKdPwmDiYgqqWpdC/+DDiFRAnvp9V2Vcj/5/nGzsUx/EJFRMhzSPLKb9jtaCXI7FZVwlW
	 tsOj+8xxO7b3HZjcy+BVF8s9CwCrCP0r8/qbRfZ7odlVfR/RayoNSgG8ORv0vatJ0Er4C
	 OfxpcqKnh4fUV5A/o0DKc18NVOPDnBn0hhcqQ8MSqQ/IL2C4Kx9r7cg95X9vS8gY1hFmp
	 plWBpItWhP/kVIseXGUCdBfqdtFYFJQGvoZE0ZD3oRKG0oV88TsFidRuONvxMvrWmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=hpNfRN5K;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3726C606A333
	for <dash@vger.kernel.org>; Tue,  8 Dec 2026 16:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3726C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=hpNfRN5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:To:Subject:Message-ID:
	Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=+ovZtX9U++GKAByE19axLye+mdANqmiO/+FeMzMKyyA=; b=hpNfRN5KkM++CAQrcVpOHBco3Z
	weMWpHrchDakPP35CrL88i9/+tHLTR425MjdiaWPoSOSW5r5J56iI9Frz9iEPmHz+c708h5Pz9Gxq
	z2JrLtxf+l3yfqWRXXs+EsKwma6KrpbCZS0AMbOSEVRDvKfoaZvSkCUsCRbsePubIATXM5a0h6uAz
	1CmdmYisJKWkS7clPE8cQVd/6nthHE0JqQBeqPWHTkYUzEcyYOa9nCo7YZiJ02qT6IMNKN3OTQyYL
	HgcOvHWMozthi28VtuENuYSA7QgCOmV5UBWY5VTv0GbiMnoq6cPRtPeeq87g+BPQy9vBomBjqAfFJ
	B4r/gHJw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128)
	(Exim 4.96)
	(envelope-from <otto@debian.org>)
	id 1xay67-006JuS-2t
	for dash@vger.kernel.org;
	Tue, 08 Dec 2026 16:31:25 +0000
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99071945aa7so506927241.3
        for <dash@vger.kernel.org>; Tue, 08 Dec 2026 08:31:23 -0800 (PST)
X-Gm-Message-State: AB4q+uEoa6ln2OwL59BHmGRFKaGioUHXs8WT9sco1cqsQhkLeMilUt4M
	cDXk358L32ua2/4pf389xM0l+V3KbXk8ZU3LQn3VzN5GEX9Ht8tpqpL9G/D4V+vWzazlQEFzRQG
	dCZYItCLbkln5GoF8iDigS9CKRzVxj2c=
X-Received: by 2002:a05:6122:80a1:b0:5c7:fbb5:6ea0 with SMTP id
 71dfb90a1353d-5f01ce996a8mr12885812e0c.4.1796747481995; Tue, 08 Dec 2026
 08:31:21 -0800 (PST)
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?T3R0byBLZWvDpGzDpGluZW4=?= <otto@debian.org>
Date: Wed, 9 Dec 2026 00:30:44 +0800
X-Gmail-Original-Message-ID: <CAOU6tAB8DNa2d_-F6QrJ1hLXxxmcyi67T7NgLOfLu+V1feO3Vw@mail.gmail.com>
X-Gm-Features: Aa3M54qo2xSFIHaG0VRbAXWTtGAOCd8pJ-LntDyBUfzoixb0cVau-w49nsoXGTY
Message-ID: <CAOU6tAB8DNa2d_-F6QrJ1hLXxxmcyi67T7NgLOfLu+V1feO3Vw@mail.gmail.com>
Subject: SMALL build: set -v no longer echoes script input 0.5.13.5+
To: dash@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Debian-User: otto

Hi,

(I do not subscribe to this list so please CC me on replies)

While building libzstd in Ubuntu I noticed a potential regression in
`set -v` behavior in Dash starting with 0.5.13.5: builds with `SMALL`
enabled (the default build without libedit), and thus `set -v` enabled
inside a script no longer echoes subsequent script input to stderr

Source inspection points to commit:

    8a602ac2d4f54d9025115d65af517355cf8416e5
    input: Fix overeager NUL deletion in SMALL mode

Commit URL:
https://git.kernel.org/pub/scm/utils/dash/dash.git/commit/?id=8a602ac2d4f54d9025115d65af517355cf8416e5

That commit added this early SMALL-mode path to preadbuffer() in src/input.c:

    if (IS_DEFINED_SMALL) {
            q += more;
            more = 0;
            goto done;
    }

Verbose input is printed later in preadbuffer() by:

    if (vflag) {
            out2str(parsefile->nextc);
            /* ... */
    }

For a short script, the SMALL path consumes the entire input buffer as
one unit before set -v is executed. Once vflag becomes true,
subsequent commands are already in that buffer, so reading them does
not call preadbuffer() again per line and they are never sent to
out2str().

The previous line-oriented behavior allowed preadbuffer() to observe
vflag for input read after set -v executed. A fix needs to restore
that verbose behavior while preserving the NUL-handling correction
made by commit 8a602ac.


Full bug report with repro at
https://bugs.launchpad.net/ubuntu/+source/dash/+bug/2191339
