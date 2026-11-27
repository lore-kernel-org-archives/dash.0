Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.32.213.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795749829;
	b=rXyuPl5TjH6rlFL+Tg5qbfoDGpb3VBIeJPvwMqzG3Tgimu0+M7dGmDMk3XroiVp8OCAi
	 m0An8M1pAl7AqIas+atbpLMnadAN+m0Tt1gLIttltFeRduIsB8IwZ2Rm85DcNofUbK2JD
	 6SejsImyB9H4nYy9EkNVQ67XhpssrQKjM8BuBdpXopPQmdT6FE6JShOdvnPyRH9bi+V5G
	 XrgirZLMRejKRqA6WEZc7+x+e6e+zjlJx+YLVi10rzhoYbVVkRhZ406sFRyMDIsMshhrN
	 C+W/SxGjvpFSs29Cy8jyvk4za0c1JGJgvj0XRwvZHl6C0nGkPdRstF3f2OxDukxajTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795749829;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=DUb25yX/XpeqvUkKY5h0J8LRTVBr+biDFpP0yqjBOMs=;
	b=E/sbf+xbtbVVpf+aXrck1nY4ibknp6Fk0taudSwS58R5zUj2cH6M4t6Nf/VIf6FdAhqD
	 YDaF0O+Vhn1I1Dn4iD5RmH8xFRlfwZ8/Ki+E7szit3Q2U56ePdewjxhj9GtjrPCsWG/eD
	 VoPnzi+rK8YAsunMqnOO2jS6hLMNC+k0u/L09Ljuv8o0Qpt1WDhJ9QzvAy4wj5kJDB3ok
	 8XTWN05NiN1T28q+IUm6Ns2Qtb7uzUNSwGVyxezIVcRHczUZjU4qrDcwgsdf5qHiotEv7
	 ZofYsgu6nhLc2cLc6UPLP7lcJ/9qoStRjtGkoDIBQX09xBLUWfVzZRY2fTLKIMDFYEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ilyaz.org;
	spf=pass smtp.mailfrom=math.berkeley.edu;
	arc=none smtp.remote-ip=128.32.213.166
Received: from login.math.berkeley.edu (login.math.berkeley.edu [128.32.213.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7077606A31E
	for <dash@vger.kernel.org>; Fri, 27 Nov 2026 03:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7077606A31E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ilyaz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=math.berkeley.edu
Received: by login.math.berkeley.edu (Postfix, from userid 5260)
	id E865C17A08; Thu, 26 Nov 2026 19:23:41 -0800 (PST)
Date: Thu, 26 Nov 2026 19:23:41 -0800
From: Ilya Zakharevich <nospam-abuse@ilyaz.org>
To: dash@vger.kernel.org, bug-bash@gnu.org
Subject: A few bash/dash bug candidates =?utf-8?Q?f?=
 =?utf-8?Q?ound_from_analysing_~41=2C000_=E2=80=9Cstandard_snippets?=
 =?utf-8?B?4oCd?= 
Message-ID: <awj3vbl49w-jpqNT@debian.attlocal.net>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Best regards to the teams.

I (and my agents) created a Bourne-interpreter in Perl:
	   https://metacpan.org/dist/Proc-Spawner
A part of the test suite is based on ~41,000 Bourne snippets from “standard locations”.  All were run in `bash`, `dash` and my
parser/executor, and the results were “deeply analysed”, resulting in a dozen(s?) of databases.  (Naive AI agents have run
over the “base” databases’ docs and show that the docs are a complete reference permitting the reconstruction of all the “secondary”
databases. — At least this morning, before a couple more databases were added.)  This allowed weeding out a few bugs.  

In addition, my agents analysed the results for possible bugs in `bash` and `dash`.  Their results are in
  https://github.com/ilyaz-ai/Proc-Spawner-results#possible-bugs-of-dash-and-bash

Best results,
Ilya
