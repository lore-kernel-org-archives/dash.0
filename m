Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795644574;
	b=QpUfc09gxxWxWt5KtyU/BO2ieZtg9aFG9nOp5wyYiYkdKh3U0Hr19dfMBGJ0o8d3njqQ
	 9TUXARpOrx9gc+HJc7kjmMKL0YuQIyaQXUKgROX4seKXNY+su34oxXA4dDhadwhvY+cMd
	 BQEzYIXAI89qkW+AvQEHBvNnoKuei0LI2b2duM0hAqRs9ErA+DE6BCuaJs6+uXI+vdMnt
	 2mkv1yccG2Ed41dJB/p32MTvY4UwDlZu2epZNLoxahgWiwAR/zV1ORSNF4hdnWuOg8AdR
	 ejfC8WAO8Bv6zLHMClyHPlqbixCODI6bNTh5DICkdruApEMhoQS9+gLSjNTE9p1dcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795644574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x5wPY4mvr7Z8+sAcCHyMaglQuqv7id6DCYoyZZvgLxE=;
	b=kgvkfmWsgPbQcI7+Ily1sSCQejQyEs2xfWzbs8OeGVl2ON+UXHufpUqkSgWmIAvUMFTX
	 wsZxPdM4KQTVYz/hXhlEH1R6iubBbJweUBKYQ+4NhDINTkFy7OzazVBHnmg61rb5rXKsB
	 y9iAPpmZtAGKqhwREhWnIOy/pwMKLaj8UAxdrZwN83Z+gS0kO/og3z18o0Oov9NkrEB4/
	 eHUekMLhpxNnx4dt8qSItcTVDaJyG903EF3AEs2MBKUpo1VpHuXlkg1RR7BAevyYvZL/1
	 nz1fFAKziURC7aC6HFc9GsIzWXv04tBrwF7xrPy5q6e1Qo1mC58l/XoL8vO40cSGATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKrLvqBW;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87FC606A31E
	for <dash@vger.kernel.org>; Wed, 25 Nov 2026 22:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87FC606A31E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKrLvqBW
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51871c5c4so46638607b3.1
        for <dash@vger.kernel.org>; Wed, 25 Nov 2026 14:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795644573; x=1796249373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5wPY4mvr7Z8+sAcCHyMaglQuqv7id6DCYoyZZvgLxE=;
        b=MKrLvqBWnrrshKFtXd/7jsx6vp+P3UtKwwWYW7hMuG7+a9lNbufqf+cmLYN/hAyZFw
         nI7mua3Ji6xEapM18ZoOnbdXFmZ1Ra8daUG/kolW6/E6+x3Re18siVUSxDf9PChPjQU9
         FRPBB4L6xuCriT8HzygGTPHx4wjtiNJHSiYLHcHDIeAteMMoEwRTJcsOLSOoLDlclsaB
         4sqGzzLzdKaP4doNmx0VYEHB9XcFZ1YeGhMSz4Ano49Nh9PNILIIubthSSEe6BamCila
         vPFZmgj7wJxefM9BrgkDMxoIKjaPG4rTS61U9SY63hAbd3tmO5s8kP6zuv1dbUSIlTmA
         WybQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795644573; x=1796249373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5wPY4mvr7Z8+sAcCHyMaglQuqv7id6DCYoyZZvgLxE=;
        b=Y3wndtegiKHAjYUm7fjpk9a0x6xHe/8+/dGIBHqFDYhh3z9phvAqJkqPciF+zYo3bt
         Sx0i18c+UjKuLbKm7WJTCFIrG7L8SByb2RLIQw7rtygQp5SmkfQyf8m7nxN5o8hJYVud
         5ppSbppnI3PYywF0d2M+NLcIhGtQTuuskYzXWWCjNt9rnrF3/V310h00p7iL+Ub9oS9w
         44+veFHWL9o0wCy5j8L8ijF788KQBIjigjF5J2/6tN5qQJ/7IlAyq/ZcVMvKIt1+XOlf
         Tbgrghb27sDsXi37NsyodxzTcAnP2TWOICR/xFzrN+l6TCA4fPUQ3mNx0IkelIhUNliM
         Yk1Q==
X-Gm-Message-State: APuU4Z/164NsC6+dSZ6sfmUicXMU5zH0NiHk+ek8+B0ThaTMkCqjMtic
	vA5YYoavwAXStMNwS4WTS9A8ZNEYayc0PPcBoLXUsQP5no9g4xrGnN16q50bNfE=
X-Gm-Gg: AZFdTZfZVkiOpOaGetXqY+bacYKT9WJNoRmR3JyaVa6qb7CB2pOF7CjXgksgy1d8Hq6
	RnGWRV46ES5bNxqNk71o0t9JRPWAwNDZmD++cEzoz/qMkkhjf8GKJCuz3vKFfddSB9L6YO5djAT
	UkG/hqK8QSDObHtwc+JljFar9SOp9UrFRgo/EyjA1LQovKZ4hC77y2ViSC5nqy0bYiIXwaRfASl
	lPyCRG6x11/Et5hQGQnP4QpzkCwPYbrcwC/+SQmYmEITXCU5BTGHG8erPKE6HVUwwvnzZyCqIzd
	Vh8pWj/Tv4FdLeE94l3mZBYzmO1BOBiA3cl+lBSnNTUHtLjIdEWptdYdWprkZcaVz2g4xIv8MP7
	aFA/i1TBLlJNy36we/EWch6xG0CWJUY0NCv90B2cNWTmAKCJl22GfeRrVnTJPcm5D6C4WCm+tUO
	cNF9L89MJpdfsO+udYuX8s5z6QDOf2kRXnVSKxeWAHvCCXOGJ/zYrrI6B6a/n0pKAWM+bcOAdvc
	WXJ7OiFO17xmQshNHG2ufFnKcs5APqrBTphpd72SUryyWxEytJA/RyWpWh8fA4PsX1dRjQUpdUS
	5DgLERL6TDaUxw==
X-Received: by 2002:a05:690c:e3cd:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b518f44b5bmr71284547b3.29.1795644572653;
        Wed, 25 Nov 2026 14:09:32 -0800 (PST)
Received: from 3511.attlocal.net ([2600:1702:7a3e:17b0::c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm78945257b3.20.2026.11.25.14.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 25 Nov 2026 14:09:32 -0800 (PST)
From: Arav Verma <svav2021@gmail.com>
To: herbert@gondor.apana.org.au
Cc: dash@vger.kernel.org,
	Arav Verma <svav2021@gmail.com>
Subject: [PATCH 1/2] case: Implement fallthrough (;&) operator
Date: Wed, 25 Nov 2026 16:09:30 -0600
Message-ID: <20261125220931.849457-1-svav2021@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Add support for the fallthrough operator, as specified
in POSIX.1-2024, (defect 449). The ;& operator allows
execution to continue to the next case pattern without
re-evaluating the switch expression

A new node type, NCLISTFT, marks a case that falls through.
EV_EXIT is cleared for every body except the last one.

Signed-off-by: Arav Verma <svav2021@gmail.com>
---
 src/eval.c    |  9 +++++++++
 src/jobs.c    |  2 +-
 src/mktokens  |  1 +
 src/nodetypes |  1 +
 src/parser.c  | 12 ++++++++----
 5 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/src/eval.c b/src/eval.c
index 0f2a7ba..5b44030 100644
--- a/src/eval.c
+++ b/src/eval.c
@@ -462,6 +462,15 @@ evalcase(union node *n, int flags)
 	for (cp = n->ncase.cases ; cp && evalskip == 0 ; cp = cp->nclist.next) {
 		for (patp = cp->nclist.pattern ; patp ; patp = patp->narg.next) {
 			if (casematch(patp, arglist.list->text)) {
+				while (cp->type == NCLISTFT && cp->nclist.next) {
+					if (cp->nclist.body)
+						status = evaltree(
+							cp->nclist.body,
+							flags & ~EV_EXIT);
+					if (evalskip)
+						goto out;
+					cp = cp->nclist.next;
+				}
 				/* Ensure body is non-empty as otherwise
 				 * EV_EXIT may prevent us from setting the
 				 * exit status.
diff --git a/src/jobs.c b/src/jobs.c
index 914b383..6c85461 100644
--- a/src/jobs.c
+++ b/src/jobs.c
@@ -1385,7 +1385,7 @@ dotail2:
 			cmdtxt(np->nclist.pattern);
 			cmdputs(") ");
 			cmdtxt(np->nclist.body);
-			cmdputs(";; ");
+			cmdputs(np->type == NCLISTFT ? ";& " : ";; ");
 		}
 		p = "esac";
 		goto dotail2;
diff --git a/src/mktokens b/src/mktokens
index dcef676..d5ec795 100644
--- a/src/mktokens
+++ b/src/mktokens
@@ -51,6 +51,7 @@ TPIPE	0	"|"
 TLP	0	"("
 TRP	1	")"
 TENDCASE 1	";;"
+TFALLTHRU 1	";&"
 TENDBQUOTE 1	"`"
 TREDIR	0	redirection
 TWORD	0	word
diff --git a/src/nodetypes b/src/nodetypes
index ceaf478..dcf9777 100644
--- a/src/nodetypes
+++ b/src/nodetypes
@@ -101,6 +101,7 @@ NCASE ncase			# a case statement
 	cases	  nodeptr		# the list of cases (NCLIST nodes)
 
 NCLIST nclist			# a case
+NCLISTFT nclist			# a case that falls through
 	type	  int
 	next	  nodeptr		# the next case in list
 	pattern	  nodeptr		# list of patterns for this case
diff --git a/src/parser.c b/src/parser.c
index e44b3c3..f55a5b5 100644
--- a/src/parser.c
+++ b/src/parser.c
@@ -463,10 +463,11 @@ next_case:
 
 			checkkwd = CHKNL | CHKKWD;
 			if ((t = readtoken()) != TESAC) {
-				if (t != TENDCASE)
+				if (t == TFALLTHRU)
+					cp->type = NCLISTFT;
+				else if (t != TENDCASE)
 					synexpect(TENDCASE);
-				else
-					goto next_case;
+				goto next_case;
 			}
 		}
 		*cpp = NULL;
@@ -834,8 +835,11 @@ xxreadtoken(void)
 			pungetc();
 			RETURN(TPIPE);
 		case ';':
-			if (pgetc_eatbnl() == ';')
+			c = pgetc_eatbnl();
+			if (c == ';')
 				RETURN(TENDCASE);
+			if (c == '&')
+				RETURN(TFALLTHRU);
 			pungetc();
 			RETURN(TSEMI);
 		case '(':
-- 
2.47.3

