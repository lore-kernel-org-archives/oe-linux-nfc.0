Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754699;
	b=VT+vLOGjT0+j4vCU5vroAQnYycMRjYHKpHHZk+6Qkqs7hcGPxommFJCVrKVkJMrEbaDq
	 2LpNEl8UBMQWD2AVh2sdzduuTGsC6TjPB0Cb6HKWCNB34eWZ5qQrkVGPXqDpJUjPJa3rL
	 5HX652VDmksEwTCiPOgwxBPWKmvnPE1GKLxIWph8t9PobgIMJs7z34mZoMhEUAHD6Sxvb
	 L8753iZhcyWL8G7gu52+zSqPY1xzJCmBKQOuB3j6VRBWKg8/13NatMgo+hhzvlHfqKAl9
	 NLlHT/CuShCFcYXXcjxWKgGRH4PFaw/upCgmYyNNDmztUf1tUBCR47fuRmNG+y35phQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=PkdOTQyoUAwpEJBh35o0VrpfB6zezRCq+vK2Vmz7PpFGE4wHC9w2l8ifzVraAWP7N+Co
	 v647CtJOV7hm21Xy5JHlxKE0xSdbcdt09Y6noUnMpj491JoFatfnX4vFXR5GbSO7bC7O/
	 /XFqZuwnt8KBCt8/K7D00pmHjPuqVjjDbH7pQeGLGfSzl5H+KfZlmSQo/LsdgihwqGOrA
	 Rh0J5nLeWa0EnbwSK2H9xSBisA7kawjETKfrsCMg4Cfhydubs+JgK8K0sD9DUp/dtCoD2
	 eXefHZgEx5FOdcL4p/9peIBSDPUQrW0Bivp1y5ILAx8NAuPXmvwCxcm76IaXa5IVo7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M42EFxZO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D663606A330
	for <oe-linux-nfc@lists.linux.dev>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D663606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M42EFxZO
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc53938a8fso35296137.2
        for <oe-linux-nfc@lists.linux.dev>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=mdf6J8VrKFRCb+NoHnsNTwoQ9dt9QZrfUg/wUqjXjIS4LFG6OnkKFQTwd0et6fd2rV
         pmn+P3ZfbJn5jDE3p28Ru1DcO6Tx4FrPncT2eV6SP1SxEPtnNBF4sx+Hvp8fIGSto5FF
         JMW86FPkFaGB6zhVuZBKIHDw+gqs9Rme425F3W2/WmpOb5foYQOCzI7d4kB+kDEn2z/P
         aHPSk8MxCTHTQo4RxvljzU33whU6dMRftB1gvbF0KjXcwkaDGpR0K7c0EnLdhOfbtbXA
         byccj0GIFDvo+JW9xEtqga2ScAbYGsceZjDE6OfwqWeyx4wb8e4OgtZ62w+Ka9IeTjyV
         Lixw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=PpFLVsWyFjh/qhRCIndx2PVqcNWYTi8ImDH+Mcf0RPY=;
        b=KVg1hrLcahEYCkcF4RVCAKwtDIk9WynxQIWHFCs52WK8XLLzQdKtU10X/VEASBKc6A
         IkgIjnIXWJctQUd0ky8ok/kNPvXlhzaGtWQS3MxV8CB+ThGy5WWtHPrgSha/3ppM9I/h
         ZUVpLsW+I7t50DnDRYiXOk7wpjZ3u4KCb5zSIqwi5AOPzCXgWzfohmTwrphEZnlfI6Mx
         Ly/wxIkAaL1GZTKIBrZsWZTLPBS9JDZnNgX6ooLRYGk26eFN9Gdvxs1GAxPq26VxxMHy
         BWFI2NvWYzrTzfIoGnwipHnj/I0h7CZbSoV2EeqJUJb9VVHHwPOkT3+2GsNStwKaVsqx
         oh8w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=M42EFxZOvdzieSHabKkvlbsh2qmbZsuCg7TXdKNDJxt9iyqipeyRMHsEznMCa5zAnb
         19KhAqvKMUryD8OyxBA8OpJPpLtBIYzRHuWlvyy8ybi/kXIcUcQFsliuimhC/nOVmYHc
         Pm2BWpVG12sUIsXPnKTpM4zasZ5KslgJB/Wg9D/vAeyTHW+IVS6c6M294Mh6Ter7ZsmL
         PSMfCTZFYS1uSm5xy1T2YF9vDDbufbifnA/Jjd5rjH77oEzbgx6vhooVO2T7C1kZ/Ogj
         hGQAbSnxR936StOBYUD0VkRMBDccYj2qH2/KARSsejSW948PC+9NFzvGd8nBKaU5ApIl
         wZbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=YgqrMnDwJ/Fxrx9F+UVDklMbM5NCe/H97F4yfb8kRbljy6GxvcThm9bHWm7BRPSMoG
         UX44kzZDpsT0mAeR6fL2+WQ3Y/7pbv+Frwjb7TcQSYXCXs5m2BMGKhy2Wx5SB4Z6KzCI
         E/Iornm00l6K/fIXg8g8kCScqdifAlODJAi5rjBI/HCaxvcixqHQfpzqCgl/i2f5nrsU
         /iWGxJ8eUTb2q2qk2WBoA9iKATT5PHD6g9EWP4mlYlauWF7UxpYuskPyJ+60tkCWJze1
         RaWg8vovWOWPOz4BYfrslNAUDSoBhinUeudBIeW7sohNYy/ViAK7WybqIo5QCnepssmc
         FeeA==
X-Forwarded-Encrypted: i=1; AL+hErFGsQqjF9Wj0aiUn/ZWQneEXbKYt6HRpuifKi3mKAi6OEAAs9lf9RUva74Xur0XViJHclwUjUx06zU/iH0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHe2/3hG2YyfrQF5l6MCVf1OopPECXuaz8bSvHmwg4P5pMa342j
	sYuLqtjEzDzDsKTEriHSYQdZsEU8kSBQBrYBixJplwIeNdM8vOsEGghsSMyn0QLU1KyeZ4/Oyh4
	eTwxS09mc5CsFxR7i3XDFbgzHlGuNbgY=
X-Gm-Gg: AZFdTZfwgt+e6cdmzodLwzJxWX2zxDtXQyFoyN7dnLPpfzuEEi8ruokVy+rDLPaTnnn
	BEkis98iuz3zt/ZW4/UW1GEhaAbdAwKAjFZ2LMiCibRQWfvkpSw3ZOEcsEWtSf2HzXU1jb0Pfi8
	uWb8WqV08dD87JtLOBmZomYOLxA1sWMgnkQSBDDM3MhySalLsTCpSPG88jThWWU5dIOAKNbmjts
	p65ZqYG2raj/BQBGq36NLJTnWqR3q8B9dd/lx1TAtu4Q2xBIG3yWa4pj2Sdyj1QxRlG+og04XZp
	GydUr7obyvWTKPdAU4eG6c7aExOrS+HgqEnfU8eMRARxs4bMWeYMvwf7txTQY0W3J1txIjqqQgU
	2gA+PDRhD2Lm+ySXpxooi7dUIrDq2MwfAzCbgeg8OhcwS4qGLXrnFb2JldZ+ZVk/Im6D1wbuaIJ
	pWVpCEQpLDiBqRnUrz8miGXCttGS//Jv1UMlTwsjIRGAYT9JEOY321W9uxzYKlZMaJZeg9eRAYb
	gJz4pPSTB/xkseCFUUYKI03Oi3MhA4=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
> > that they care about the overhead of a normal read/write?
> >
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
>
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
