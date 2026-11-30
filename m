Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796015457;
	b=eg995otw+Mqcco1+8G4b0GAwniHDxkVFlDZ/TOOSpz+RiyoNT2WiM1aptEHLCIOz0hI0
	 9hSikkwJf6Qf8HZkRYiyvt78JCSAr98C/tDOQoSod7vaMPTV7jZloAk1bR4rvf5Rr6bTO
	 yO06GlCW5NMgjv+tPpd3a9QxYQ5G8J3AHBU/I1xcFE+pjMf+jGOE03+hTJ5wjpEcvGatg
	 cKaa03J4hBn68ITlTvMDTh4kzKQplGPdXfwMw/OGKnwxQ1amCcIegLIAln/Sl0oocs2NO
	 PMlmTGQ8lxVrIKLn9Bk+HaYUoCNht2ATkpmwIJNsyJxnx3DSs+YOpqwj4ls70XONyvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
	b=5YSksgkY0IMgt/X7eQgZRlGXaZcz0hvWONLwUEV1YljWiQwSP3JEb4KigZJ6tadJEHWY
	 VcO9SguTTRmGME49sbjqASfrf69JRWzkM7vuJx418hhjoEyxSz40KDlPWrt8w4mEvdGhI
	 AUg0JpQJ55LT814GWSZ6u/dYykjksPBxO93JMU7Qrf8hWr0IFnL1p0wL/1+DEyzG4L4E1
	 q0igWyerwQ8kwm13dCHMCqY2WNUhP74smUAVMiwXqhWLK7Vb7WI/+yMYJ7i987LCTRsWU
	 au32T/+dax2U30A54PI2HgRg1trZzNujbp0id5spzW/AKjDmVU2NUXhEFo7g9qShYnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=POaXtuFl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56FB606A32C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 05:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56FB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=POaXtuFl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so101809015e9.3
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 21:10:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796015455; cv=none;
        d=google.com; s=arc-20260327;
        b=bdHSTcidNFPe3llEMOd2G8YiuUDY9IJ35tgtlWDoa9MX9hXNK9K/n8mkMBfb7lPUFL
         1sL0LK5u/DdSfcaWqeWOLXomz63jYnVBzS7xxp1Hr2NELZfi3oFvFOXIB/rtTsFp00iu
         th+eXRKdZEGKUyxhYmn1ZUq1Xy/9hM94LbltNNkzt+B/B0fmp8bpAw2/igHdamuVEpqA
         ZY+DdyfZrN60uQ6Rw0uhIqd1RMi8XNSn8j6bEo81F0Kya3GBmzBADtzPFRrAiE3gHCAH
         i805Wd3Yvpo/1fJZfqWpiPh2JhcmceXXHn/EJmIHlby6jqRYCBMPRRf6nC/89p+/iRno
         PWmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
        fh=ciGc/N3Ka9986bGQ0bK4TVITgDddhD5I+K4cDzsYdyg=;
        b=KbxiOniBPZfbFwwI/ojlAE0JPUO3VZ2zUZxDEuzMdtxpy0xiFdtyY/Fr7AlQ85urqn
         7ODHSL/0+94dMKjh5UPYVzql24Ya2fbieGrdJmPl/cMmltOnHCXpAbZsDXaYxxVVEJG9
         KvQny3yrhjvM2ib3Wqi0UlXp+dCdp9sptgKS2ZFfffDJhTolwlm4WNSlW6iC4rCkJXd6
         Xy9QiLsouML3AWbzVjR64F6IAcyUNCTjwJAKS/7dB2aO3nAlJksN4sixvVyoPwSe4hen
         N1Jiz5+e7uHhLbFpvl8pVC0vRn31mjSUvmYKiCMqOH3YUdNxESGpZgqixXUwWFM2lxgb
         kiyw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796015455; x=1796620255; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
        b=POaXtuFlMBhgAWcgMO7wo0rGx+Onj/jDnSCELurlVJA/xM9Woy8Ay/F6w0i2ORbcSS
         fJrb0DBqMJFSUKoUNXOzai3VDzV8VGZcXJ2rGm5EvZhMvXoMQLzN1hcgrSP64RdgEiaT
         LtM8Cp+pZduxxl95sz1MY10il8tQQjGdaLunIiXHXipfwUf39D/nTjKRjn3gpb/AtHJh
         DNTX9QNbmSePp7mDP+Q1ITw8k+oVAjMBeqQL2Kq2YKF0y/5UvqdnF5fhsgWeMr5Q3S1C
         7QSdAW988QDtzDKfS4UQK9n9CVI318R3NnZNHStJgXgdZTdC9ZafPCxIoAMZoAkVWPSO
         UI6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015455; x=1796620255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4of4CfcDV822gIr1eB8aHrWI/IexsiDP+n/cNV6Ydc=;
        b=1VYkbpRleZbbhsUDrSFyi+GnQ7pjWhyEVa0n4FHuZxOv7gMsoEU+0Ar0MxZLDB3375
         Xqis4kVSGekoA127Xmr2NEeTflEKgSKF7Rt0L83vEMnbiFrgKYUaswKV/efIxh4gi8rc
         VS52L5JeQdEoGyUd/Q7B/MqbUPBDpmzGVE8EzwZMpNilZw+ZBJCjTd3HOK8DctAywOYS
         17nOPGSdvQcIbTBvRQrRq4rxY70hxiWlu6MbZj5I4MwOrZfFf5wb4JmOkdPKpmlHSdaj
         rc5ariiMqh4nUvVKgBETJ74lzmCghcsZbZkgbtUNMr4nmslTCKCqHHLzGN5+cvgbhxnV
         qWhA==
X-Forwarded-Encrypted: i=1; AL+hErFkhLq6wDYIyW7sIwDYHMZxbCPGc2XXRa/0WVozaA1wHwZ8puU4nnq5UosO+NxQreZ9xATKdl75O90Dhmk=@lists.linux.dev
X-Gm-Message-State: APuU4Z9LlC3BDrPD2NrH/PMRzdenONA6gCtRlzX6dV+5exSIycN0Sba2
	lz1FS4iM0y3XFxX5S9or2il2rvPJSZX2U7MXpdbbUlFjadzZtiiK9CdLRWQIz5Ss1CLTpLFSTU3
	S5IUEJ3Si1Nhf1CbwzJrsX4tAlrk3xNWrHbyHlM5eBQ==
X-Gm-Gg: AZFdTZehoI7Kga+6ssJ0pDfneySeayplJoVsbwQNn2oKLPuqIdhtaMFzNdPnLJU4AVB
	mNsVsEhS5NryYBgltR52xt3Z8gUFWApe8gTTlaqcqqDI0mBUfa1357mgSntICNpNzD0NfsNy+Em
	elwXQP08VNui4XnatJBobFp8MpkGMsVoBwM1hdAYA1eH9hYEqMGUN9gYqhzi4ryY2fSRkuy7JK6
	0VdKdO7FE4bfF8MuRDqmEXEcWI1MobmWWeJgY+eUKDNLKraUkWPla9ag8Img6Fe0x1d2fQBrOZK
	rhfBcpuUgyuChRZufWBow099ZBceLMrsW5bCdX5crVIV9TIk26n8sJOg+ilFDM+/9Gauav+aUwk
	yoEcBvtqjkjnGAEyK/spmV+gWVKAJc4Sx05aTJ781tlHiBLZ9a/k7sW7K7oKS31CiTB8czU73rI
	wsjCGVrq/SzX9xI+4vrl2EiA==
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id
 5b1f17b1804b1-4bb8880988cmr666272315e9.6.1796015454873; Sun, 29 Nov 2026
 21:10:54 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130040045.41928-1-shubham@octane.security> <179601139230.3305.17038678641072106672@kernel.org>
In-Reply-To: <179601139230.3305.17038678641072106672@kernel.org>
From: Shubham Antil <shubham@octane.security>
Date: Mon, 30 Nov 2026 10:40:43 +0530
X-Gm-Features: Aa3M54om1Pxf0aOhhbhYo2T4AUXgB007KMYtwRr8h_IO3vOZCekj8Yc3_L0I1wA
Message-ID: <CAEBzjKG7sKtYJAsBM9pwfXnwvO7yQc3D_+VRg047zOHyLx_6OQ@mail.gmail.com>
Subject: Re: [PATCH net v9 0/2] nfc: nci: uart: split driver selection fixes
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, gio@octane.security, 
	David Heidelberg <david@ixit.cz>, oe-linux-nfc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The concurrent driver-selection issue was reproduced at runtime,
rather than only inferred from source inspection.

On an instrumented pre-fix v7.3-rc5 kernel, two simultaneous
`NCIUARTSETDRIVER` calls on the same N_NCI line both returned success
and registered two NFC devices. After closing the line discipline, one
device remained registered. The reproducer did not produce a KASAN
report; its observable symptoms were duplicate registration and a
leaked device.

The registry/module-lifetime race addressed by patch 1 was found
through source inspection and was not reproduced separately.

With this series applied, 20 repeated concurrent-selection tests each
produced one successful call and one `-EBUSY`, and the device count
returned to its baseline after detach. No KASAN, UBSAN, or lockdep
diagnostic was reported.

Regards,
Shubham Antil

On Mon, Nov 30, 2026 at 9:33=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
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
