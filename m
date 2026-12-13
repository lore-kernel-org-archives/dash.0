Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.254.241.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175695;
	b=Ez4V1U2CQWjQFBSZvTlWX4h4UdmQJLmqvM7EWjBIJPcoa50nkzWirZOUXddQxNAaOG9v
	 sIFxbaybweiYCU8st0eJ9kfiE0h5R0Pb0N++0QPaL1SB7nmJyjKuxCfr44xEqMLT9Q4HI
	 XNUpB/NclWHde6d+rLro0arA9DOYNreKjlLpz3sMsKKQKP+pzdL9jGN/oFWKtyvx1jc70
	 slGNiLulOY0Ty/WUCWL4vlwEr22N+i8aln6qKUHdRYhkmjhCuGDkKvlOAzIHBbOGF084K
	 PIo210OEGNoq9eVr9Hv2k0NMWT8UzopowoPs1V6kuza0fylgpTdSL20b/LZhR2HiAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175695;
	h=DMARC-Filter:Received:Received:Received:DKIM-Filter:DKIM-Signature:
	 Received:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Virus-Scanned:X-Virus-Status:
	 Content-Transfer-Encoding;
	bh=xbvibW+BnEO2t0z3JM3fdwPfd1M6YAWKsR6JWdI1tlY=;
	b=yCUu8pgKLZdC3lB+myBK0PtxY8QNY5AG0ND3YOFb6yDK94WrqpXHkQOb9EePxED8r3o9
	 BQTeWEvLLgfXWfYIj8AyuJCu+I54/Ait+QIwAtmMxj2jTCwcYpRUk0mh4dCwiIimiKkGx
	 +ACZGRjeYkn3SDtm/h4bYrwrhw2Yx8SZy5HXlPjo9qtxbsAWu4X8Gn5UErEzrk5gi7Mmf
	 Jq0V8E39h6W+/7K4Yg9OC+d9EWB7bSD/wxVVuRm4eU61TsisSN4lemFOelfCJAVVhw8m1
	 S34TMzNwoTxooxyMlQuhk8F340aTHL7GJsUW76s/1qJHa9hNUYpEXOKa2gyglCkaaBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=unistra.fr;
	spf=pass smtp.mailfrom=unistra.fr;
	dkim=pass header.d=unistra.fr header.i=@unistra.fr header.a=rsa-sha256 header.s=CF279DD4-6F58-4C59-BB33-73FDC6DFC1E3 header.b=MAYe3X63;
	arc=none smtp.remote-ip=194.254.241.31
Received: from smtpout02-ext4.partage.renater.fr (smtpout02-ext4.partage.renater.fr [194.254.241.31])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EDE606A31D
	for <dash@vger.kernel.org>; Sun, 13 Dec 2026 15:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05EDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=unistra.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=unistra.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unistra.fr header.i=@unistra.fr header.a=rsa-sha256 header.s=CF279DD4-6F58-4C59-BB33-73FDC6DFC1E3 header.b=MAYe3X63
Received: from zmtaauth04.partage.renater.fr (zmtaauth04.partage.renater.fr [194.254.241.26])
	by smtpout20.partage.renater.fr (Postfix) with ESMTP id 7BB8FBFA46
	for <dash@vger.kernel.org>; Sun, 13 Dec 2026 16:28:03 +0100 (CET)
Received: from zmtaauth04.partage.renater.fr (localhost [127.0.0.1])
	by zmtaauth04.partage.renater.fr (Postfix) with ESMTPS id 6E6DE1C0EBE
	for <dash@vger.kernel.org>; Sun, 13 Dec 2026 16:28:03 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by zmtaauth04.partage.renater.fr (Postfix) with ESMTP id 5F2461C0ECD
	for <dash@vger.kernel.org>; Sun, 13 Dec 2026 16:28:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 zmtaauth04.partage.renater.fr 5F2461C0ECD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unistra.fr;
	s=CF279DD4-6F58-4C59-BB33-73FDC6DFC1E3; t=1797175683;
	bh=xbvibW+BnEO2t0z3JM3fdwPfd1M6YAWKsR6JWdI1tlY=;
	h=Date:From:To:Message-ID:MIME-Version;
	b=MAYe3X63JmnDOP2vmnTzqSFWAmGUy3BVQ1v01ya9Fl20GE6OiK4bPbx1TH+Sop7NK
	 a7UUzfJmpqk25foT/CAWbcMv10vUxeDR+jnLat06UswkOpOuosYGlWYqB4g0xhx87Z
	 IidEahcyad+NdeyBt8fsVGFHofnib0gVVbLs6Y5WKD1Kp3IwnJ1hdVeu9a17l19STq
	 m1+6rEpkxlF2DePAyfXuzqbC8xwnYUmGjqKTpoxBo08WmOspQ+gzqjqKiQBYi/GA2g
	 9dojrMKVNft/jQES694IIrRpDRvleAKDeyxPGlCllRjyQ7sOauENcQF/5yZLPkheyK
	 7Xgi1d/HYINRQ==
Received: from zmtaauth04.partage.renater.fr ([127.0.0.1])
 by localhost (zmtaauth04.partage.renater.fr [127.0.0.1]) (amavis, port 10026)
 with ESMTP id J3cTSNrgV3dL for <dash@vger.kernel.org>;
 Sun, 13 Dec 2026 16:28:03 +0100 (CET)
Received: from 82.64.190.187 (unknown [194.254.241.245])
	by zmtaauth04.partage.renater.fr (Postfix) with ESMTPA id 906371C0EBE
	for <dash@vger.kernel.org>; Sun, 13 Dec 2026 16:28:02 +0100 (CET)
Date: Sun, 13 Dec 2026 16:28:02 +0100
From: Marc Chantreux <mc@unistra.fr>
To: Dash <dash@vger.kernel.org>
Subject: capture on top of heredoc?
Message-ID: <ax65gshbFnaJs2YS@prometheus>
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
X-Virus-Scanned: clamav-milter 0.103.12 at clamav02
X-Virus-Status: Clean
Content-Transfer-Encoding: quoted-printable

hello people,

I don't know if there is a bug to chase or a
misunderstanding of the way the shell should work
( I tested with dash 0.5.12-12 and an up to date dash from the git repo)

Any feeback is very welcome.

I don't understand why the stdout of this example remains empty

	<<-% echo "$(rev)"
		Jusqu'ici tout va bien

given

A. heredocs are just pipes so this example works

	<<-% rev
		Jusqu'ici tout va bien

B. the lhs of the pipe share the stdout should share
  the same stdin

	hostname | echo "*** $(rev) ***"


Thanks in advance to any reply and kind regards.

--=20
Marc Chantreux
P=C3=B4le PRED (P=C3=A9dagogie, Recherche et Documentation)
Universit=C3=A9 de Strasbourg
=E2=98=8E  03.68.85.60.79
