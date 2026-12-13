Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.165.170.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191790;
	b=hvJOKVmtMer+nPU4UtG971CP1GitSQ8caBKMtzvsn0YR/pVWSLHLwUQja8ym7rk8oLNo
	 86EAKmhPS6p2gM5+/otTwFvoKX7zGcpWzra5rIG5ZELhfYkSkZ3ID45Gs92rWfxW/Kdzh
	 iFVABLXFDis+ZJYyvT87CKeDKTz1lS4w+rZcGvZ4XABkMoX3sk8oBFoAkN0mqQMm9o+1+
	 ki6cVhb/0wQ0xwpFozV7nZ7jYr/ihHTgZarZrHUyWUVS70MP12+X5Jzwf7mRfH/wu6ldm
	 iAfwpZCENASJZJ0hONp4cH/BjhAZ1XWcmI5tA7ihUFHbT19OIzgDeb+Qqczykhp1BJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191790;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Cc:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=Wqqi7Hse0aMLNtOmriY8cG0RzRqZJJD4Fx+K6Ia8ZhI=;
	b=pJT3cE6T7V6xAOUndDepz88h57ou18B4n57uO6hFemjdbiuDQiOa67v4pQpHsFXiK5MU
	 mQK7GYEcMGiELqrcY/HOPhkLWMDSMDQamgKOuMiUFeMHwGppu5ExmXWDkzjSHj2JXWkIN
	 Ln/6cnAp/uQZoWMIgi0Pfy6zlzsI2Ww9Rzhnx70XSCsGKBUuqHLrwsguPLUJERocOSAy8
	 GsAwkfHeszks2ZHkdZPVsOOsBe+1XSNFLQj6YejgRpUB1vJiHoVi6/5nOLDZ/Rkh9i0zc
	 ylq5ghmO8/+kFG4VBQXcckvRY/QAw/wF1IOmPjp5w0X8YolZ1ATUp5P5M8zxV06d4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gigawatt.nl;
	spf=pass smtp.mailfrom=gigawatt.nl;
	dkim=pass header.d=gigawatt.nl header.i=@gigawatt.nl header.a=rsa-sha256 header.s=default header.b=WGPwSV4S;
	arc=none smtp.remote-ip=82.165.170.251
Received: from mail.gigawatt.nl (mail.gigawatt.nl [82.165.170.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C9F606A31D
	for <dash@vger.kernel.org>; Sun, 13 Dec 2026 19:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gigawatt.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gigawatt.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=gigawatt.nl header.i=@gigawatt.nl header.a=rsa-sha256 header.s=default header.b=WGPwSV4S
Authentication-Results: mail.gigawatt.nl; dmarc=fail (p=none dis=none) header.from=gigawatt.nl
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.gigawatt.nl 5EB81A45AA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gigawatt.nl;
	s=default; t=1797191782;
	bh=Wqqi7Hse0aMLNtOmriY8cG0RzRqZJJD4Fx+K6Ia8ZhI=; l=1648;
	h=Date:Subject:To:References:From:Cc:In-Reply-To:From;
	b=WGPwSV4SEXl+IqLWpHTzeiSbykF8Wlz1k63bWadLZ5oLY0AZ+1RgzIAHNH+D/+65Q
	 2A/HLWXW4GELAJqqDd8PIQh0WOPT1Hj6RM172jD2+ZgvNlGqCzr1Rt/VOWtASs9Nzz
	 QgINi7Q0VbNLKMgTuwZoOXkRNAK78p40SGRHisF0=
Received: by mail.gigawatt.nl (Postfix) id 5EB81A45AA;
	Sun, 13 Dec 2026 19:56:21 +0000 (UTC)
Message-ID: <a63f76e6-426c-444b-ba48-a2965f44b227@gigawatt.nl>
Date: Sun, 13 Dec 2026 19:56:18 +0000
X-Mailing-List: dash@vger.kernel.org
List-Id: <dash.vger.kernel.org>
List-Post: <mailto:dash@vger.kernel.org>
List-Help: <mailto:dash+help@vger.kernel.org>
List-Subscribe: <mailto:dash+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dash+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dash+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: capture on top of heredoc?
To: Marc Chantreux <mc@unistra.fr>
References: <ax65gshbFnaJs2YS@prometheus>
Content-Language: en-US
From: Harald van Dijk <harald@gigawatt.nl>
Cc: dash@vger.kernel.org
In-Reply-To: <ax65gshbFnaJs2YS@prometheus>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 15:28, Marc Chantreux wrote:
> hello people,
> 
> I don't know if there is a bug to chase or a
> misunderstanding of the way the shell should work
> ( I tested with dash 0.5.12-12 and an up to date dash from the git repo)
> 
> Any feeback is very welcome.
> 
> I don't understand why the stdout of this example remains empty
> 
> 	<<-% echo "$(rev)"
> 		Jusqu'ici tout va bien
> 
> given
> 
> A. heredocs are just pipes so this example works
> 
> 	<<-% rev
> 		Jusqu'ici tout va bien
> 
> B. the lhs of the pipe share the stdout should share
>    the same stdin
> 
> 	hostname | echo "*** $(rev) ***"
> 
> 
> Thanks in advance to any reply and kind regards.
Hi,

The stdin of a captured command is inherited from the environment before 
any redirections from the parent command take place. It has to work that 
way, or things like

   cat < $(cat fname)

could not possibly work.

In order to put a redirection in the environment such that it also gets 
applied to captures, you need to make sure that redirection is done 
first. One way is to do it using the 'exec' built-in command:

	exec <<-%
		Jusqu'ici tout va bien
	%
	echo "$(rev)"

Of course subsequent commands will also continue trying to read from the 
heredoc.

Another way is to put the command in a list and apply the redirection to 
the list:

	{ echo "$(rev)"; } <<-%
		Jusqu'ici tout va bien
	%

In this case though, a better way may be to put the redirection only for 
the captured command, since you are not trying to get 'echo' to read 
from it anyway:

	echo "$(rev <<-%
		Jusqu'ici tout va bien
	%
	)"

Cheers,
Harald van Dijk
