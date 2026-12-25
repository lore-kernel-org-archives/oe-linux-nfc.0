Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798180902;
	b=JPMX1theMF51n2oNPHmpbSh90LQXj3pkJIYyeUKm258e2Jl+OqhuiMeo8fPTlgyzmYrf
	 Z6iqocnfhNfdPLOQZg4tv6faa67HeLI6Z5mCDdmk6SaU3qEcPBWeAm6YFKsEl+1b+Zdzf
	 7P69BtC1lj9U1U9QGGJsDDJeFWwJmx2pWrusQzEUfj7Z1bLif6Zr+nW6qhPSN+itLNkXd
	 GDxqz7mxJPL8Qwl+bUFfkX1qr3Co5kgcLASbrRMGnmIw2iOUQpcYfoiRtivUFFj1sSDtM
	 2XaXIJGLk4cKcMxdESFls6ArlvItD7TAt0geH3HrvVU7ChVEqKun6BdsJRZ7Sn2hngw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
	b=LV+j7LP5sF+kHwg0E+p3/xUi+t2NUnwU+QEaMLoxvMZx919M7DQQ5NNnu65K/tZNBlcH
	 8VmNUfoomWTY7Q/OwC50LwUjNT908Z4qT8BwmpFV+T/+pYbsXQ41eYX+1ehKJ+ngqP3q6
	 GiGrzkdfD6sMKXiQH0wB+EwBAKG3M23voQdiXDoKVSFa4uiwMfxdikBbEliNbRum041aV
	 qt+KvwLAnmU9zscpu7udFqB+MELXLBqetXIsP/v0FZDbH5dhUdXHSnjt6FYliNgZrhpXE
	 jidSXs3dvyLIuAd0n3jH6WvpwLGSPMQC6BWG4vpEpxTywfFm7cWIuoa4BxnHhUOOvVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/7u1JR8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05013606A31A
	for <oe-linux-nfc@lists.linux.dev>; Fri, 25 Dec 2026 06:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05013606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/7u1JR8
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-6821b81b5f5so2383889d50.2
        for <oe-linux-nfc@lists.linux.dev>; Thu, 24 Dec 2026 22:41:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798180901; cv=none;
        d=google.com; s=arc-20260327;
        b=deL4agcu1UhEYRdLZaZY7lzE3gyIIT4snqaxa8e/vMbUWgLF73sk4rw1yg7ANuMsqb
         Ju/nnEJRfpQiAJiixl8//m5TvkA3yafBQVHtzyzw/za2aXulIyt+fBkH5cnQ+DTflOzL
         cD9wdc1U/7N8tyvfUTHuKaypqPbhZLdaBXlB2PKf8YHaq7+RJj/C4ccAvPboRlrOj5IB
         /JjTv0rl9z2YpjPQ0v/XKWOAl7Dv/ba8r/a6Exh2OUNnJCbARPFucMAmb7DmJg+YUlyB
         ITaaFNJGt847sPIOhWLc973OmWaLEZea+mDCbIeKRfZ57YJ+YlecjJFF+paKpV7XoJbf
         GP2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        fh=5z9V2eCyMtAMdZ2appE6X9O88b1Gg6m5jT/5IO01gDE=;
        b=R5aehrw4/6OaukCNjc/C+gKm8JFsMO3GDPn+YUfvzbW0MAHP6RdWs2pJNTSLDxYvrj
         ATRyy7Um0AHA66JUpqskaOvQvIIHuiXo9kxIIHRvvsP9Cas+O3WOyaM8m173vBkFX2BF
         gNJUEbrM01xiADTssZnkMj91wi1fh/kk4ankBgwHS8nTG9bra3RHNP1NYMmH5v/r5eIb
         ii2HiRgVjUID38n6AltcgKcUgf6IiF3fOh97rB1IarFtqIHvR9yaCfAiuKHqRmI5iUlN
         kGP9JpR3tawPmvPyo3p3Beyd16o6ZhX9k+21WGSZpd1RFf3jG9TL6Z1ZRfPA+N/LsjPt
         6xUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180901; x=1798785701; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        b=O/7u1JR8qCnpLsmeo8PgyQ8jE4HNELsY9SzZVEekDFvO7r3H4/NyuzhiY61J2Ta+PN
         LyRkD+D5h2+3k4ABbkzuRroR6j30lRJK8lqMG0//OIR79VP9XpMNKDUwNB7LMdZV8M5Z
         dnw0qyBr6JN4NvakpwNN/oQvFxT9xixOuqXgwoKgbGmz0tZzs+h2PsjTh02G7wYZvA2M
         Gtu3iNE189kGpUXUz7AlHN9GQXaXhJ3P+AacfwHJN9xuw/c5RTMNLbsKlmghRcbMg5zT
         b9Q6EKzbZ8bB0YZPzxSvnyXOxtjOFSch/8bsSU5O2G+wLTuGcXroqO0qz5555/8Gydbr
         QVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180901; x=1798785701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfxT915EgOSySD4PAi8GoDraCXBQ05eAvhjWQjSr5hs=;
        b=LIVdFDCYcLLY4LWJ9MBXoqwaFD9Zsr82Oqml+pCXkf4qnsU0kP2iSauv/l+SIW6TBY
         OUJ9OTUYNz9oKXb1xy9A6enP6DOSuvLHgZ9Dxm52BaFKi1+ci++Fz9+Sko3i9HaUNjoF
         IXSeXzJv9JB9hHC/125T0Kb+/IWL5TbGAYbxPn/BuNnpM243na7K21+eEmlp8rg0+1yN
         kZI+kFhgsGhFRUK6Yg0SvRK0RaTYIkImjFfUMHtsdmQHj7K8ExCZmQlfBfvo7TBIkXCe
         k96zZraRjqQbgizynxPKs0gOEYdq/GkT/D99+WYdQoQLrgYoGtLH8KNmHRQkDlw9C7IG
         HaUA==
X-Forwarded-Encrypted: i=1; AL+hErH/cFHueP6kNcbLQ/gyPSSvIyjlMLQF4jkjRdeglmVQAdXzlfxkozPBpCBb40giUYfPT4QYeYgHLNwOUoI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFEcWUMuK5eAfrqZa+gVn7Qjlent3GRtyojg2ptfnmvxcYz+8mP
	etr5Q7/Z9mbLiC6a4ZwAJvWboleqPlx0vIxbELseyPW6gv0dsLTea/JUeAuHhaQKqlQjdatfHb+
	v693rESg08mL8gC+CUUXr1CywB70Uphc=
X-Gm-Gg: AZFdTZeXG71Mk6m7mEBcOmdfiVHN1r/ReOVZQkUbC8T6ZS5aZD24e0C8DzBrJuaKJeh
	9O8JsjM91oXffG0ZKvkr1EQnbf7+re6hjJ9/Rk/wMWK6mqRDr7KB1BqlYomgqqsT0uecs6NqpGi
	m2dsX4CamRwYduNUOwaXHSEXta2yu+2frnk3PLEvVagH9n1MtKQS5IDmrf9+JR/x89uL1lN8kk7
	7ATz2HVIxfAzZ0k5bhL6R9C/7vK1iPr9o3DKo/YOCCGoYJl21QH7xV0kUYFyqubLhwoHMpGqyWo
	oP3nTEFW8PHtvad/vyugcekYBJDhDw3hEZVRGsrrkpW05FUTIVrO0ldrf4ChaFLqUrmRIH2SkbE
	uQM7TUGQGUOlRiaWvsqylDslCAfb3bQKKtia4iSGOpxfqvoBkaf1GVTZW2hPU
X-Received: by 2002:a05:690e:1201:b0:67a:5ed4:9507 with SMTP id
 956f58d0204a3-6820ebdf14dmr3681639d50.93.1798180900989; Thu, 24 Dec 2026
 22:41:40 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224140550.1456835-1-congnt264@gmail.com> <179812133260.3287.123287774755421506@kernel.org>
In-Reply-To: <179812133260.3287.123287774755421506@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Fri, 25 Dec 2026 13:41:30 +0700
X-Gm-Features: Aa3M54p7gelVmGZKHCMGknfDr_RWx7T5XOQODhEpr_iL1qdu6GefHxkDFxnCU6g
Message-ID: <CAJpJ=Gs85vU0d891dWnG7wv9cnsN4d5yq8n09j-F5Fo-jx1bRw@mail.gmail.com>
Subject: Re: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink
 message allocation fails
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 9:08=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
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

Both issues were found by code inspection of the error paths in
net/nfc/netlink.c and net/nfc/llcp_commands.c (assisted by an LLM
during an audit of net/nfc/). They were not triggered at runtime;
both patches are compile-tested only.

Thanks,
Cong
