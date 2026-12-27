Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384250;
	b=g+4Uv4H94otn4VTcnN5ZxcsSdImL66Bye17IpneJKlBeXIlwHWB1c8aCm9nnDPMRTY+P
	 ElE5YMIe0H/ta2yj722KYi4U8icgyFJqM5THN7l9HbTayZtutS0waLuBQOaYt6LDFbqH8
	 YVy/o79cE8L+YNeM6EOfIgu3hOMTqv5l5bxBrGaTr8CHv6p1mh2tRTPV+5evdGp0RIX32
	 CQIMWYfp2P2GhpZCi3tcB78ytNiolILZMxQf5yixIjqievn/IF1v8nMevx00KVoltjvCm
	 30eNRx6LL++6DQh15LZAI1wEMxcdSh7tlZciMrzAYP2VGDya8wfHezzu84YDE4/+KRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
	b=ZdtFPDR1dm2n6gM+Xj2r25TeprXGas+H8P1bADwMgju9RMUr2FOotg014iZIPhrFXXpL
	 nGOrVjADw4y3Y94MbGoTHMdsQGUVdD2pm/Qmq8FzG3m1fScdKPff3HkgYf4+/HYgtnmdf
	 KqJYl1QyOqbuP7P3hB1lCQGLTlcvqSvZHJUxPWCbBrAOAjyWSSa48OBOMJKKtrPsM3Pcq
	 2BRjAn4DXYaubh8sVVxdSwyrQ2DBc7hkJp566adzINKdiU4phwOjz6dW3g5x6/swg3X/m
	 9PfUvZB9IfKEEW7lQQ2+QpFBVMljoX8qIcJAZDjqjFRNHUGtInfXCaB6ZhrY4aW1mRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEbXGMCY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0D4606A31F
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 15:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEbXGMCY
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8fcc245baso40425187b3.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 07:10:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798384249; cv=none;
        d=google.com; s=arc-20260327;
        b=RFwJXO2kfeiVUA3egZlhdXSTal5U2luzexa/L6jNcZ7NLEeAf9SJZLjQhzR3zRO8kx
         XiQ2+1ZO+pEoZL7zl5XYjSrg3P63+4QZmKVbcb98b7ItCdpVSerSNMSz5z4YWMsuLYgz
         DEG23jxUE93BCnEvzIJPTZ6vvPw1WLSlpougkcTfJ1m8+tdMBHBhXJGP0+gmQgN4rkSo
         YaPjm/BNWTxgJZaxF2FF1L4SJD/I/kjosDI9dzYwQgV68vXZSDVYG/BOuFon34cJrl+z
         vYr5uwAHE1kRWKg8CGN7TyiiQz4bKqvhghQCLUAoMlmbKBhvKtmNLEOPT/Es8/zLQjFL
         QkHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        fh=0ziAuFOqSPitqwr93ysxPxiQ4hgzLB2uf5WfAKEQtgI=;
        b=dopH3XxOxeRi3oS4fdCGRjTmI0nzWcOR75lvpHPejcsXDh0vUpzLXTDzcM3SAoxajZ
         hq1hb8bIU1dwim9YmoSvNE4Cb4mTtql9lhlDeG68IL1Qu0gqrE01UzBIftrwpEGwv/zF
         ppnDkPsyXM1B67VawRdXUpz3QBZY7PM1OuVNOK+ilDWlE4gE3yO96yQsF/DQPzGqZCLO
         JEoRaGQkUuZWNL+i9M0MHu8THu9KCvKmKH9dBEAHtGJ31s6lG1OPV3iqL88Da8SrwsMH
         /pIIdcJ4cxqiJUn6XhmSRCHBBW+Gm92uvUUNMD9v8Gfo8HCOgBFPDBX/M5rsKN/xNHXM
         rJdw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384249; x=1798989049; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        b=GEbXGMCYECxd6YYdA7W/JH2R1IaIHJmZu7/gZ+sNroSTGBXp+js5YFFXzMNZOWYFLS
         8elYDPvfZsOqmWhNviYwsxOsIYU8PYtZZc0sOcH2cS8/JHcVs8+OnGBZvQwuwq96XOpZ
         GGnlG+j+DNGSXsQpYsuzDqVbQ8NcQ6jgk1ukXzalWdIjL1znL1gn05Am3WCs7mcUNtJ+
         i0CELX0KsVKXMAJ6rHfz1uYrMlH+LbUevwe8ba2+avWMQHdpeKufnYHizvQXGENwKWO4
         FbCF01zyr+aImlpHrtF11HD5uyXh9VptlIdyOwYRblF0aJhoG+UOToTl8w21F8C+MxwA
         V/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384249; x=1798989049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        b=VMm19aFcF17jY0neMQ+iZ/stI5YuCW54cwp0MibWxqP5GI1cpSM2rz7WF5JoF/iiRb
         imEa1ey80Y4FhSW6v3m6r4SOrNapcVmOf8T0RLdtlMgUCvyDFdPQDJ64MrDRMkNM9tvu
         0ca5GvdUvwRgKJYnICqVRQOx5L98isz+mHz7Y7mLquHadN7LTUYScDpfKsIU4kNvmNbv
         9C7bNcmvY0bvDgXKqijQG0yykerLX0dUWInma9COykIounRqQHxTmQ4+zDkdjWtisAhh
         W8Y1b35QgNTL+k7QEgMGIx11qcWVe1DXE835Qiz8OtSwKgy3XqJoEi9UqPDYtuimu2BY
         nDuw==
X-Forwarded-Encrypted: i=1; AL+hErGkYj4xCdZtsob/mmkOuyr7T9wdKShMzdGsCTDYRVmrFZy1ZbdGLUol0nZOCNrQfHPk3N0swaT2TfCPrII=@lists.linux.dev
X-Gm-Message-State: AB4q+uH10nI1L6s+me+ScGpT/urjBkvB1/AajrXsqX825imIsUmIFfR3
	qHkoxRqtWqEnXKMdvCgSQcbWuGS8/9JUUcTCjl5PyvWJDtLh7j5zgIYzoVEu0IuhkO9OUuNU0Ax
	cKUPjOi313Gi2FJPKnzcqoc/YfJhzMT8=
X-Gm-Gg: AZFdTZe0x9MDk5MJSWfDL/ADRc0dwKSo6u8HYP+HM0KPnAqCijf2Zdj+VAVTrUSZQ28
	oHUxGu9uoxAyhAD/Kj+pYp8jpIx+x4s7fsYKaQllH2MDH8uGfrW4RCeAosavoMZBYt0eQ9ldpBm
	eEulMRPvZFgTeaW2AVgiokOTWWV0evezjDvlAmA3OQG3yHUUSDC2CYIqdpDiaril095r98SRxeY
	tT0QF78t0oM4QJc9U6BbcvJg9DuGvKJijAxgntJWGilDDcflItEXQ88cB7kTRlnOujkE3TiDuQi
	D/gSQZntRJ64n/d/hNr+xfPgFMQJl5jXdvH9dWDmPQfz/5PdlK/7kvbHqJPDGDQwYPrkiE1xAFY
	cRrOWb6eyN4wkiGfhNdFwrv2dtHewfLi8eR8gACjw0OG/6qOhkvaXOssBe/HG
X-Received: by 2002:a05:690c:103:b0:8b3:8d8:e985 with SMTP id
 00721157ae682-8b9192cf73amr54297297b3.57.1798384248808; Sun, 27 Dec 2026
 07:10:48 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227134418.612271-1-congnt264@gmail.com> <179837946084.3287.4778937420723909026@kernel.org>
In-Reply-To: <179837946084.3287.4778937420723909026@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Sun, 27 Dec 2026 22:10:36 +0700
X-Gm-Features: Aa3M54orOJbpqelZr5y044UEzWLzQI4ZlUXdF1SbPFOsNLdgCXUl61vJYGuX_cA
Message-ID: <CAJpJ=Gv3Q6jG5o05eB0kHxZnnto9K5BMupG7Pz5ZkZ9wpOg70g@mail.gmail.com>
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on
 HCI teardown
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:51=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

All three issues in this series were found by manual/LLM-assisted code
inspection of net/nfc/nci/{core,hci,uart}.c and compile-tested with W=3D1.

None of the three were triggered at runtime (nci_hci_dev_session_init()
is only called by drivers/nfc/st-nci, and Patch 3/3 requires a TTY
driver whose write() returns a negative error code).

Thanks,
Cong
