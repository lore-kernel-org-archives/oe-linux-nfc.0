Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554205;
	b=4Je/fI21ra1pZZ7fK53Ef+Oc250irvsHC7EARBhimubTz6Hq9kOb0jlKzGdf9Vtm9O7J
	 A/P8XuKaP3LqU8SCKPecnUDT0Yk9QHt5Q8KsV7kJ9lTYeCGKnS7q2OPyEu7ONtSxvrQ9Y
	 IOk13STCTl5eqxnJoYIojxGpe2m4ZBx0c3tdhQUqEvZQxy7XOv29jq3eyDIOL53H+AOw3
	 oJii6uUN93fk3iQPujBcVWHku/fdTKnroiAgReCqvChtrBE+wdpdJX08wob3fJZY8KfcA
	 ULiXpJLuk0RxOabcAZ+bhUuOutiXga2eH6O9HnFK6jUE1MRmEScOMyChH+eNzOPVI5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
	b=cW0ix6HY87COkXLe8yNpCZTtMRNq7LfBzt0adStQX8wfZOigxoiKD9NlKiizXKjWTtyd
	 ph9wJrxEafPSeaTXyQE35mS23TJ89PUSG3N2lr0LnfW8KEuEJQMkC8QbeH0LLnZ0mEAGZ
	 oYZjoXtpr/2kxqE0R3qtsQ//GGoZfIH0w2o874K+6wizoR9RfI443kD8DRZXRbDXSXe/u
	 IJIrs41WZrfO76vZCdqra/Rm18k1S3/y2Z6nna9WPhFf3wGvQBIuNvfcJXEm19i1Thzu+
	 DgD1vV5T/BSnf7X8zEPqdtzi/3BSHTkI9fFcI+imSWwxYUhwdtb+cMdr+yUPpSpSjIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+nIj0pk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C44606A330
	for <oe-linux-nfc@lists.linux.dev>; Sun,  6 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+nIj0pk
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2658929e87.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 06 Dec 2026 02:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554203; cv=none;
        d=google.com; s=arc-20260327;
        b=VbIJAS9FPQqegbBeASeY3ABIoKCsPEC3qx4EI2+GnP5MeGhfVK5LnKnqt3rZnNFnBs
         ++AczmnyOx2RFE4YEBHs3+X7QIaxecO0WdHkLKRRPhtA7qn1ixSBgPl8Ciu66ynvw1nd
         Axr2ZZF8vvBKI6o89jz9mjKi55DWo2NlUwv1QEIzceeqGO7OsYL58OBw+IBUqYe2U+hG
         YS9AIia8vLWxHMIbS5J1CWNGO3Tbwk8QGQ8o2SNXiCjglHre90mvR1JuBKNe1QI+VK/E
         jWuI39WMeOTvgSEuL/ukMlCHaBUhiLrgwkxC7raMNllAHgnFZct+4cCo3Zcei6k8UuCF
         3VQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        fh=uNW9+eejUmQKPNsWEj/ha/utaw5OP1fRLZ7cwXbgLXw=;
        b=dk82TNM2Ks1ByoQDbw4FAnkxgP8VIpDvZ7f/986p/zaYCTc/h0cJkkTH9eACWnag3/
         rmeZUMOzF0sFZXE93IfOGkXLK6FQlGqpD8pKV30lfKOksDRusgGGDwshjHEQk3G/ELMX
         O2ncMHFnH87xVb6hk24jnR3nC1LX0tqOJvME2Fw+RuqppaF0IVWc3QaroP8AIByEApfw
         37JpK34DwqjRpM5BacsgSR1XUVpW7ZYMrDqrw1Uk1jtnDKurM83Ze3UU3KiOgcw1/19x
         Uits+CUvNZTk4O6lbY8Xxgdv6mJWdhUU/INID08LQGMF2ZMR8u1FM1nA96XTiflAzxi/
         uBBw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554203; x=1797159003; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=A+nIj0pkRz0RzK3uSznUTHi7cp5CPVfaQTUwvRUjiYM835IhaiEwPZXoJx5fpQx0f4
         iZpr8udYXSweGEi3IvFPpTSk+06HuVrk/k1PIFTud37RuNoXZtPTpGAvFdOF/0+R/4j3
         C7VqKWMvHVXxQh79KNrPUJO7cKc9L6Z1K85E1ZwQ9zKdIDZES7JfKdkSvYcESPH/TVV6
         bnqblKwEYqSbyb2q7+/oLE6fMoyx7r236/MzD3ddnDaVA3I4eU25e/Xdas5swCDJ6rE5
         +Q3l5S/E9qSgANoiSCpzacMwShDGTSM6jwfN0DiOufqj6vkg8dXKct2TKt9oWwk9wskE
         9uUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554203; x=1797159003;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=tfBCBiJkoucIqs49If9dTYDrz5S1Lf/2MLgiTEUG2g/AtWrIXRRhZKFNodGQPmkgxq
         AbgWHXCNWT6dWN7r/Ee7gRWUhSTZI+05h59loCIXNN35Wc0k1uprLxd1GpA5ZDmCnpuL
         sSBdwyJRwCbKec2GCpFuZ/4QzedRmJlsf0hVMOTLbWvHMr+UIuEAAftsfXx0pTK+L6Ba
         uxPIds733m9Fbdn//K3rWqwOH7xCXen31lK8GLvKgm7m5pL1T4YfYRSMSy7pufRv8Ut1
         BQ0hX1mrE710xOgW2mk+XjOGdMzOHtU7OvA3fHH7Kh5RsMt4mK+bhQFYTn7WbbTt3Hqd
         VOfw==
X-Forwarded-Encrypted: i=1; AL+hErEI+Q5Wir7iQAcrYmpUUQFsOkadrbBxPySJ9b3A8FP5nvWFd7uwVRafSIPbe8KQ33nLT882koHllLZR8m4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHlq6FMBMrJaIGmKZe+7nbuTdnwQn2hnDWQoPhA4BOQRYC5WfZO
	/cxKdSEIA/XrT2HsWpEBLqRvntx80o6g8xX3q5Bhsfwmyv3D6ELx8iPv8LX2ZvaGoRAA5s78zPw
	V2mGW7pU9HSTSVVVdpDqkS7vFg6NXlE4=
X-Gm-Gg: AZFdTZcWrqUbzrbH1lb0xkfggNVwtBEjEMaD1FVlBJt2X1PjrP10bED0HRp/TLX193/
	qYKW8eug1ipBUMwSjyddbCMGufKB7nDn5t2KfDozyqsrxiAaB+BAlbodZPiC7mGLDWRyZyi0DI3
	JJ5+l2SzmbTJRjAhDHywP5Q7oxxPqlrgMVEevzv283kUIqX+kp+i5dbipP0CnofnaNYyhBPjepX
	NYBkH/BL/KwDoWCVwguQRw/D0BM+VBPJIVx1FwXpcIX7TuN3BVoubKLOMvuBXyfJQcxaJc3M6B6
	sKAjoIjnZqy/kRc1GyFvxtXSc5AmJ4jzeqLT9sgHTMJsxbtwS3bscHdNHPHNER2lfyPsXnxzG3Y
	y+e0rE2p7G8cB62aHme2EAXhRi8xjx6l7y0J9msb/qpz1TSp0eKKvazZeJMW7gtdw/pqN98PdgQ
	IEcKfAuSbVWkTL8b6UAPQ8hCi0ZMyS8i040njwae2q+xEY8wgQEgHbD0gy029P/IsKlrra468ue
	vgzNVkwm/VLth7tkaRtCg==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr254435e87.22.1796554203169; Sun, 06 Dec 2026
 02:50:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:02 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:37 -0500
In-Reply-To: <179645387999.3146.387259976163135946@kernel.org>
References: <20261204060656.503-4-luob87709@gmail.com> <179645387999.3146.387259976163135946@kernel.org>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:02 -0500
X-Gm-Features: Aa3M54o__H1WMiO2XkzLXnfL6S1np-VhuaHSsayJ7XH63e_6RH2YQhdh2_ORG2U
Message-ID: <CALa7h7G9BLqDiwqDrcs7P5QQKkXRxRSuPw04tYnCZ8sAVeSMCw@mail.gmail.com>
Subject: Re: [PATCH net v2 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, krzk@kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the detailed review.

The Medium issues in Patch 2/3 and Patch 3/3 are legitimate and I will
respin v3 to address them along with the Low-severity fixes:

1. In Patch 2/3 (nfcsim): I will keep dev->up = false after
   nfc_digital_unregister_device() so in-flight digital_wq_cmd() requests
   are not silently dropped without invoking cmd_cb(), and I will update
   nfcsim_link_recv_skb() to also wake on READ_ONCE(link->shutdown) so
   disable_work_sync(&dev->recv_work) cannot stall for a full receive
   timeout.

2. In Patch 3/3 (digital): I will update the drain loop in
   nfc_digital_unregister_device() to free cmd->req when !cmd->pending
   and cmd->resp when !IS_ERR_OR_NULL(cmd->resp), clarify the commit
   message regarding the in-flight cmd_complete_work UAF vs. defensive
   drain reordering, and fix the first Fixes tag to 59ee2361c924.

3. In Patch 1/3 (llcp) and across the series: I will update the first
   Fixes tag to d646960f7986 and fix the From:/Signed-off-by: author
   metadata.

4. The pre-existing issues noted in port100, pn533, and pending_sdreqs
   locking are valuable findings and will be investigated separately as
   follow-up fixes.

pw-bot: cr
