Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671101;
	b=0Z5jc2r6T/2VpmPTpCPUfGcQDfBlfD9PiqZtUVadb/BM3uFNiccIkRPm8amc8dAtjSxL
	 ++R6KD+MqoXFfZTp4vRK79qXCRBq384IHjCPjEVNq2l+YMwBvqikNycIVZbx4l5yXBxqk
	 ZeUkMHZdyX86VU1GBEjd8kZKxt1rOBor61DB4vjNv5VGcqwakkYW0YdrRS1RlluDEDBIE
	 bk+W2BtzqsKECDAAHik1Of6tNYU5NiUX/PeXwmJFYHD0xvhOmCjI3kNpbCSZ5ecV7smg9
	 4dVlqxt/WEie+3RIiyH8f/PKt94a2rlrs+Byt3IGTe24HEGzkUEZbG+4Mk/IHqSCS8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:From:To:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject;
	bh=5h7UEXbazSIk4A25pKOZK9R6tkuPHYYuhjBarY6bxw0=;
	b=tY7vLk3NxbDya5UYnXrVUwQ4ElNwPpJIr3a+4S9hk5Q0taY9EmaD/RIAoTyYWoU+arKe
	 TIoBan6vw/izLr0jRpeoJrm4onzNRL5yJ+e2kagTsUPvY3ZwoS76PB5fgZi+4VxMFzG0R
	 LoFpEKYMVsWQifQ7unSidkj2yE2KIkd1oqqd3pOagboIR0q9sWSn5Krm/6cOlQZ8opgN/
	 SA8qDdW9tkv2aMcTtGtQtmVCy3LX/3BVgMVV42TB6XmfieKqb1hK5Rzz24wWxs0n1+m0j
	 qhGn6y+NcDQZz/IV94Ezd/EPttff3XXrGNNnBz61sxsSZHKRZYV95Z0x6VysF6eE9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja9nGBAz;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505C7606A684
	for <dash@vger.kernel.org>; Wed, 30 Dec 2026 22:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505C7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja9nGBAz
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f154008758so3841226f8f.0
        for <dash@vger.kernel.org>; Wed, 30 Dec 2026 14:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798671100; x=1799275900; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h7UEXbazSIk4A25pKOZK9R6tkuPHYYuhjBarY6bxw0=;
        b=ja9nGBAzwGANx4yKhxGW5PGDKPUOi1MbqP0bC0fhAxnTl2tsR/99B5hyw0yAG32cmv
         GUOE85sqlP4n52fb4+YxKowra2r8GuhmHnzUwYgc/a8QcWXMV+FIpN4zAH2wiWSD+gdF
         BXn8jsBhxQX+Rqrjdr9DMnGIwNiYEQ2DqnBm+SkRfLWZlcmEB+P6Y5GndPUJPaz/49nK
         0MtZ1Tl266iPKwD1gRZIh9SFzTaanmrmeyg+Na6hEvR5wWZb1uOMh+k+aXI7sQoVdSKk
         MOLLNUlW1TLDVigU701pydSCyDhTs7D9Wmic9fVBryA6+Cq9l0/m8WTzBo7GVeVViyO0
         ITCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798671100; x=1799275900;
        h=subject:content-transfer-encoding:content-type:mime-version:date:to
         :from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5h7UEXbazSIk4A25pKOZK9R6tkuPHYYuhjBarY6bxw0=;
        b=tTZ2e8PGzTLu0buox9lgPEQb+kuPiY5RqrQMGqKaRy8plpVq+Xb6+B850IvjyGLcID
         JT/hHNxcO8XO4eSxRdZrdKp2pSPqp47NOw5xoZOxK1UcZ7LVYRHvL6kYiB5BkdSAyBRl
         bUpyIgas2DRST9jmV5NltHIJz/exjGUaNA6sXQprrOK77pDgPwlTAgsZ8MwiqOlegOVO
         Ex3Kr0uINy+5f+Mrenhp4VXcXBCUlmhozhkvMcJuodvsF6MKbeKteUMnmIda8s/Xf26P
         IQ5MY13GW0Q1JAgbp9OvWH+pj1bQppmv/LHTkhtNE3TVnkycylx3BcbMlqCTHFcPcFD4
         hlMA==
X-Gm-Message-State: AB4q+uFwSOf3UZXCkodtILVT6ph/AdGZCGkY/TN6yRb72IJ7lkfMqpOs
	NCIvOeli7nKliPO5yhUYFkQcTItYUVgvolwVxB5i/dWJDRICS1Rqn25wSvV6QQ==
X-Gm-Gg: AZFdTZfVYRAdRITb3vdV0jfx2BXztkB59dhFnfwAdp06CbZw6sUqI10YXvy8wwqjMwX
	/B6zAyDlyL1iFpTUuiP+/KxPn8Hs5zGSVikRprDVv9qfoWdk9A6OVuTuieZrKrtL3YaiGdfd18g
	CqZ+aYIvF3TpkwxAKPz7Zdao4+6mztwKqLseUcNF2j7SIYBRWrb+o2NPH+tIyk0RNKxLIUaHbWB
	a9m3O4pPi9JsPibksxTNBim99EvSMMUwTVu+do/ckF/AHA5MNgKFW0fq9I14NjCSdsEiQuNUoZ8
	OHkFnrmFTfEQDe/rRkkmOvX3NoJhQIR4FG2v0TbfoZatFAwhOuakvOwQuiqunxZGQ4SLRU6/PN2
	bZITT3v1XAFwGv/qGyiRSraTDZEOmbDfx+HUsckwJsF+0wFrnwNCp712KN0JohoSXtC0Aqcr/GF
	eJBAD4p4h/PhDtbbh9SDuSMlx55m/0LT+hdCLp5JTI/s/4d9Jp7dBdYKTGtNjprgwmDHp2VS7IU
	63jPaojDPMrfsw5YxL16ZnjvNDhuy1tvg8n7nOnRbcarQicRA+tcDBFhwkA+VzIHLzev/0iyic/
	KjfsrGk7qJu/HZtXX0/C4ChUcJCDVXQZrUV1O+gxByNLxJII
X-Received: by 2002:a05:6000:144b:b0:4f1:53b3:7130 with SMTP id ffacd0b85a97d-4f153b373a8mr31410639f8f.41.1798671099709;
        Wed, 30 Dec 2026 14:51:39 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm50937794f8f.45.2026.12.30.14.51.37
        for <dash@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:51:38 -0800 (PST)
Message-ID: <6b358afa.7f9da93e.46336.1e99@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: dash@vger.kernel.org
Date: Thu, 31 Dec 2026 00:51:37 +0200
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
Subject: [PATCH] expand: Treat blanks after "$@" as IFS white space

	set -- x; a='a  b'
	printf '<%s>' "$@"$a

prints <xa><><b>, where bash and ksh print <xa><b>: two blanks in a row
are one separator.

ifsbreakup() passes afternul on to ifsbreakup_slow() for every character
that follows a "$@", so none of them is taken for white space. Only the
first one is special: if the last parameter is empty, a blank there ends
its field, and must not be skipped as one at the start of a word is.

Fixes: c0674f487c7a ("expand: Support multi-byte characters during field splitting")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio <caffeinelobby@gmail.com>
---
 src/expand.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/src/expand.c b/src/expand.c
index 7ebb841..60fbf5e 100644
--- a/src/expand.c
+++ b/src/expand.c
@@ -1206,7 +1206,7 @@ out:
 }
 
 static char *ifsbreakup_slow(struct ifs_state *ifst, struct arglist *arglist,
-			     int nulonly, char *p)
+			     int nulonly, int afternul, char *p)
 {
 	struct strlist *sp;
 	unsigned ifschar;
@@ -1266,15 +1266,12 @@ static char *ifsbreakup_slow(struct ifs_state *ifst, struct arglist *arglist,
 		if (isdefifs)
 			return p;
 	} else if (isifs) {
-		int ifsspc = ifst->ifsspc;
+		if (!nulonly)
+			ifst->ifsspc = isdefifs;
 
-		if (!nulonly) {
-			ifsspc = isdefifs;
-			ifst->ifsspc = ifsspc;
-		}
-
-		/* Ignore IFS whitespace at start */
-		if (q == ifst->start && ifsspc) {
+		/* Ignore IFS whitespace at start, unless "$@" ended there:
+		 * then its last field is empty, and this ends it */
+		if (q == ifst->start && ifst->ifsspc && !afternul) {
 			ifst->start = p;
 			goto out_zero_ifsspc;
 		}
@@ -1365,8 +1362,9 @@ ifsbreakup(char *string, int maxargs, struct arglist *arglist)
 				if (p >= string + ifsp->endoff)
 					break;
 
-				p = ifsbreakup_slow(&ifst, arglist,
-						    afternul | nulonly, p);
+				p = ifsbreakup_slow(&ifst, arglist, nulonly,
+						    afternul, p);
+				afternul = 0;
 			}
 		} while ((ifsp = ifsp->next) != NULL);
 		if (nulonly)
