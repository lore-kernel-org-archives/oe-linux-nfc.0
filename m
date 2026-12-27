Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384093;
	b=AdnR5Iax2a3fW19Vc4CPWjtb3yS7J322BO2ewQCiVhZ0gJESuqsggGJ0iX+mV7MfL12f
	 P5HGy7TK7SzV/6Kfjbw7Nv/wHBJKUI2dyXxrBlXJk50fjlYHGhQsQcObCpUx0wD/2XJUq
	 pBwgUATO7o3sXXZdfLPdb7T+M+xyv18wGI38sOAy2PQOo6IziB72twB6qYaJRWuio3Rqp
	 1dVq3Fird+gHfuJ50+0elDd0KKIvokv1GlzNbpoP1l5iA/zYzmY63zsGX2SxIeyCNuubi
	 PLmBdxgrCsrN+gsjjXpP2hs3knBtQ4RQ420PeBjtoVyX4aTS6FJnJc+DDpGy10OJM5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
	b=fVEEkdBvVC2BFWCIxrF3675YdX7OYI4o+0r39IxkZVjD5U3521KWQc4ibrmoyGoco2F/
	 NdcwoOLKih8nZTHkrsNoV/cZzZ81eE8DMTnhuCKVgxNJkepaUj/Bpr5FsSz2m0VVNHElN
	 1VWp7u9ScV30nFZI47H0BAKaX4kfkh9JprdW36Qlr01TgLIBfumJieavhygFBo+HqPwxZ
	 uO7ky8iaJByyUe7iFeKWG+JKnBxpUrsUzZ+VW0P2ULG+5SnTZoZSlg0HPpQjJpcNYClc2
	 LahpQeZrTNQ24K/bgLT227NJA+lh+KyKpsP/zEZpd9VsTkplXeYkrnLOOJW7ivIMtAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9zXKJYq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8390D606A320
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 15:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8390D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9zXKJYq
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b90fc39805so41679967b3.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 07:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798384092; cv=none;
        d=google.com; s=arc-20260327;
        b=F2tJCztZ16Wz6110OjhzrbzNcacUUhKVtP6y/7xB0Mfq/UHkjGxxW746c1aAyluoQI
         re3P8u6RPCnQa/JLevFgeVzWQ6BA45zfrzFwwvpBVXc9OKyxIVrnbTQT2OZllSzJUkHD
         vUj0xzjVFzfZm1GvE6n6rH45YHlrRk6zi5MmOTvlCokI/x26fYlI28Np8OphkIxFxMYO
         EeW/ZOO3lCku6HSqb0JwCJJwSc9KUQMQSRcoAHjJhS/Ay80KUGjKCrZfgdrDLvBrWsvj
         OoT34EP8w0GqJh9jFMFFqRNl0ySSruAcjWAdDmIyaodci+VlfU/3kLElGaa226ZEPm0q
         NNiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        fh=Zwn7BxRwysJF77Jrl6gKpPGVHiZI9RJQgdifx8OUz7I=;
        b=XsRIddcCvN94UQaC1f3SiBWwZpxeKUBUB2luOUun90J9NM0mr+Y7+u/jO9Rp13c2EQ
         DmNjKSrue3fpu8molwiSNbkm4fD7KeqI3zzQk28azfg3iLy6HxHZ49+K4g7rG9C3iVRL
         JelH6MR8UQ59c6WuTjWbRwuYU/TV7rKcSTcN/IF14QED+S/IF1kRERLdtxrTh9yXY9/h
         5B3NDL68jru2XBLhdjZJjYOBNBR4laz3haLeK26kj9Nn4yVRPKAEpsXhmuUx7mcjO2ai
         90CxDvtMXkA1oJRZAzP7LD97EuHMlYhzIONHBqOqV1MGu5G4CPVOkaSm9ZRuUy3mBkzo
         +p4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384092; x=1798988892; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        b=e9zXKJYqXZc7EdBVRG3HkbOz2EPgozjgEuqclyoM4e4ovVMkErvtXMZKfzEWajcMBR
         QERocMJhe7kSAGcxgFoNEQ/9MniQKf3OZudUcY3SyvkcBXsWdWCzGNwcF34Xzr0vGm7T
         /gDT/zqfcHonYw9zm+enZ/Qc9H+6ZIPmBZFxoIF7mR2u2PaLiQNoYdvCyZRHsT6UssCZ
         FECgyFHUt+glaycOpXhWvyPnuFP17rxsC3Dm+RXywX6k6vKZC11EOj2a1PquBLOEx/1W
         OrYrr9ELfw7KDYOSswZ0EyzRGZJzWzTO4mQ9nFPtWNop2M4GAJIFLXSrp+c1PiJKhhus
         FT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384092; x=1798988892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9RlYA84oTUZoT6vOLJVdejYSFWlYg9ql/sERHb8sas=;
        b=BLL9tgmZXxeGb5jZa6JAR26jjL5na0aabhLKKlTTDwIZL7L5yFNjlWKkc2U14mdBdj
         er5S5xwNEQqDBpsaHDSC9MiwOPK4a9xze7lQmFWUZse8hFTvHdnWjT1wd7GlcP0uJvm+
         7lc5GveYU8b5hZqzUsE5N6Op/rm9pS9PjX7TmpWzcLmGGoFQDPc/V/2cMyv7GjXLcCye
         4L8kab8ZVaBuPrHEDon+Uem91imUDpTxUvvJ1Ns20A/1TGhNUp3invIjznpk5R2cTqRV
         V3d4leYSvLI6IdOZg/+AGei1sC56H35/oWZPSqjQBujTbFVv0DnOlmkhahv+Ff9EQtF4
         3cOA==
X-Forwarded-Encrypted: i=1; AL+hErFZSjpAPVR19n1syV9hKAQyti8BXUWy9uVrRsON9/b7iCI881WK4bm6irI/Oiz3jQHhlPdiC7Pv/W596lY=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2FoMbeogHhGa1MpI68HaBUhzSRmH+467nwU/RBEcX4yfp2A3s
	e00d0W6XVW0WBxKshRlmSnWyH9baXzsOX/vcKgvUMLHtV+T5ru4FtMx0q4wNwy4CZq6FQLhaNul
	v66KaBBVpAbmwvqG6sW4vYSNMhfrAHcc=
X-Gm-Gg: AZFdTZfX17gqf4YBd7HPyc+okEd/TCKvPuOediiZREsW4HXzVbnphjP5E2wdGQ6vXlF
	/MF1x2n4krJ1CdGF8UhLYGHMWJkRWK99K1tv/6wMnCphrHv+EuXKCTldQEZmI5yTAlUmtfdY+C2
	cMfqqLNR3TKvebhhrMw/wYTOWpk2bc7273COQzMUuhhpHOXM/Ut0AFZODyX4KN1ZCy76+VzCh/E
	7s//S2mAwhQ65phy4rYx/YLNjnAFiUgct2LcAH9FurPfzgaWE6+RfofgHIjfSJBnsnuu0b84uR1
	U9u9yDc0nawR/TLdqKHH8ajVyOIYAHXtg64LMNffOa1ItLJD0NNF2bKVnxNqPU7SFGM/o2+Hzru
	pQq4e5Mdha31AeiNdrDfStHyuNn+Py/8QNG/tAdJPB9B4OQ3g1fBgSMg06b9v
X-Received: by 2002:a05:690c:e147:20b0:8b9:318f:b0aa with SMTP id
 00721157ae682-8b9318fb84amr26863627b3.46.1798384092365; Sun, 27 Dec 2026
 07:08:12 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227082229.4072512-1-congnt264@gmail.com> <179835988453.3287.15715701097308518776@kernel.org>
In-Reply-To: <179835988453.3287.15715701097308518776@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Sun, 27 Dec 2026 22:08:00 +0700
X-Gm-Features: Aa3M54rmGqclefxYYccVQZOr99kEAbzOW9fYdspWVgMpCp1K_gJ8Cg4ZU43Rkgo
Message-ID: <CAJpJ=GsYH=6qY9W4AJm6fzZ4FQq_VbBreC+ScStP=qQF1DWgOQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core
 response handlers
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 3:24=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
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

Both issues were found by manual/LLM-assisted code inspection of
net/nfc/nci/rsp.c.

- Patch 1/2 was reproduced at runtime in QEMU with CONFIG_KMSAN=3Dy and
  CONFIG_NFC_VIRTUAL_NCI=3Dy by sending a truncated 2-byte CORE_RESET_RSP
  (40 00 02 00 10) over /dev/virtual_nci with dynamic debug enabled on
  net/nfc/nci/rsp.c:

  BUG: KMSAN: uninit-value in nci_rsp_packet+0x3d90/0x3ec0
   nci_rsp_packet+0x3d90/0x3ec0
   nci_rx_work+0x21f/0x540
   process_scheduled_works+0x8c8/0x13a0
   worker_thread+0xb92/0x10b0
   kthread+0x318/0x450
   ret_from_fork+0x19d/0x480
   ret_from_fork_asm+0x11/0x20

  Uninit was created at:
   kmem_cache_alloc_node_noprof+0x403/0x830
   kmalloc_reserve+0x1af/0x340
   __alloc_skb+0x445/0xb40
   virtual_ncidev_write+0x65/0x210
   vfs_write+0x2ee/0x8f0

  With Patch 1/2 applied, NFC_CMD_DEV_UP fails cleanly with -EPROTO and
  no KMSAN report is produced.

- Patch 2/2 was found by code inspection and compile-tested (W=3D1); it
  was not triggered at runtime.

Thanks,
Cong
