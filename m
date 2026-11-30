Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796011095;
	b=oOCCGd+L2H6HlHAG5caUdiUJyYLPxN0p2l8k5SzDLW+MWy6mwN6+A2wseZDa3GAufEIs
	 /ir2+dDAl9LxNsYgHxa4uJXCNjm/vQKMG+TI/e83QVOYEo6VflWtFlN1zluDDsCq3s1/9
	 YYhhKuwivY/s0TYKJNuN5lb8Dz/TBeAxFNMvZClGm21ccSSe+JlGA+r7DO0sv3M+Nprew
	 Jvd+PzLZH4LmNIVIKIctsA/i2wcmUeubibTLmEEidIqbvxaPE0m6KAEVJ9LcvyLHmDpEA
	 rMY0H3zz/oQS1ILINDyNybBdoSDbtZAa9FMqBeswlC8gXm7uA9WY+jDuVCGZPsUMYQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
	b=Uz2NGOUUYhtQR/CkwB5ALdr5pQXXXzbOP55nhP3Yud3gWubDOJtxIVMF3q+slEQR7r0M
	 owsYgdyKzw1AbtKsvjNuR9nFtSNwWzCaLN4BqNtGOifuVx+SC+SEMHmQKNDKKvnSj/+hF
	 EynzTbrcLgscnGABYTU/zPmI82IsYseU0bPldUSnvP3oj3JUouyJ83BYFMO+qeTEMfRLe
	 5o3DnWxSV0U3WYPpsttsnitP4tWhEm7aHUNIP+/+9mEDjlLlZKv8eiZ2quKBxBKVztuQN
	 qxQd/JgEq/teBU5NUHt6maep6RMirFppK/kXDLwOeFta9yLVsYo9+HjnWa3fNkIVaOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=BE6Cnq0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1510606A33C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 03:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1510606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=BE6Cnq0u
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so40837785e9.2
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 19:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796011093; cv=none;
        d=google.com; s=arc-20260327;
        b=jiZxDJHKESp+KulVJqIxwfLpLV/ZYlqRYe97tGNmWTcXwS6j8Ka7d+7HsxOwA/Lp1l
         8bq/UfDXkNOT7T9eoYArpf979nNRq52lbycg2h1bOJ9bp7hp1VWPGpjzHKXw2982s9RS
         KBVcOnnj8sCbhihEfh3tmCZhX2b2H1F4XH7qxUXq+EALkrAnnu8Q/Qzs8ariEOWd2C48
         VbayJlScO602E5SyXHsGmusTuQvvO7YQGdGXbdWRjPYLFRrjnsu3+zB+qkiE3tX58Ofg
         ovBchl+CqNJs1D+O5hKoLbByxWkzRmJJbJLdiSFZ4hg48xCryPfs+fvbBcrXS4k4RVy/
         gPRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
        fh=ztAeWvfLrGscrCB0UpuR2gWDYWhn9LuAwI9R8BCf8bg=;
        b=cMbqXMrufniQS/66JJAoDRy08T/L2bxZ4uXj7MUad4ESGTYLlconPut5Pb7m8puNcN
         d6kc8jMhMYSfw9mVZDUA3sj5sDPm6R8woC1AcDxqX6P9e8+EGmTS9myQqkQE+Q1cOze3
         u9lSyuOiajHiE2sqV0nTGvQn1+yKRdSWooSH/qyIO5lnRwmeSmGnkqtz5Dmwb7akPIub
         Q5Md+QvIIpNXKRUmGCZvAJbC4WXiqaGP4dVRJQyRLalxetr7ESZdv0q3vrd59N145TDG
         JMcG9Wgrv1yTeX13fllL7Z+I0PaWjl+K8lnyZRYQWJ0dlYu4o4Q48eycStlG1CMvxbRI
         i+og==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011093; x=1796615893; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
        b=BE6Cnq0uaFE1ad8XwFtw97WAwyxlHrGeozyRaIlqYcCyivIDOXM6azL+BKJ5e0A7E/
         X3+PHV4QNLWAyIUuE8vjob+EOaixjkgHLTyFdG/sx264meON6FN7P/Hg5qBegnYap4bo
         KdaivGTlHRyeeAAH6qBcyBW2yhngKaYCSxgfRZ+MouoAHXb3qwspMxjfmeKuxBuICN3q
         uX/UEeHIvA9GsZsE2/MRbYg8PqyDgHKneZQCsz/1E5MPdPKb7j8YwlzUO7ECXj9dxkbM
         WlzJw+2DElirFr1Y0YbGBBEC5divHoQYnRSprxwHd1o3QEMMZghvBEPVBx/wBP/Xpmzz
         i+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011093; x=1796615893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vmWawePf6QDcOBtRhkSLmV1xKEAVP51DyDF+85c96Y8=;
        b=eMSTjl7OKPpwbzpn8DyzdusvJ+lbi66VH1Sg70NsG0DNpNQPalH1JMMRL7TzFuss5k
         4Wygeq3jSPLeGuHXEgM/rpkhrEkUSsgcV36Vs3wcAM+tuCya00o0EGCG4LKyKTuUnahJ
         zeslOMCAhFpbPXNxu9JSnTUcwYgojfZp2ysd5B5JpKAv2xDEQ6KU8TNWnFID8K/ufyF7
         hM3tXztehP6Z4UuwPigY5iaKM8uQkuh29OTqGNC076dHRsqw1WOOCEBwRIZ2xFqF/1Ge
         ulXq3Jhu5UBzSsg2CXVQa4R5m3orjhbhkik0Qe3BFoV4kLd2XgvHofSa7OsZS8BlTkS9
         Iz2Q==
X-Forwarded-Encrypted: i=1; AL+hErGaa5NVnaocqoxvejPb5i3YZajpgSjstDDS3fmH7Hz2Ugqc27oimCfNSLEkNRAJQzExVVUIUQnIY01ddmA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/BO0US6xhUOB1+w3zuLtPkZz2IFDBvnM4i6FynTC3a3DREmq/s
	FXCzqukAG2zT8OKMMVem/4I2LAwTwq1MlqWSoWwn+mMM88n2P2qe3C1Jv8sCqHJZJYqYoFplWnC
	bet1wPSl+h53CnGlmMa6FVj3k19Ea4aiTSRMaO9Qly8Ggfmu6Eymf1hk=
X-Gm-Gg: AZFdTZd3i7fQX/N966JbUEfV+ko301jTf2eU8bVEms752sSV7UgSOnyjlHk6WmPT7bD
	WhpcncZZ5Ts0QrHL32gWkj3PvaN0XidvOTpj+MYoEUz/c46QNZ8r/e0JTCo2o6woYE3mQOdxJaU
	56MbawKrmdE+4rDnFlOZl7nkWF+3AKOZr5/iKC53Ng3CN5h+Xa8nl67rA8YZVybME5rGwFnbmJO
	L5nTG59GVIVWAwkucm7QgxTlxjTG3BWa5cDegh/ZiP0KY8aXSizG1uQFu4mfhZWhxQHDEhaDUin
	bUfL8bCJUcz5gG9RznNGM5SSEy1WVeeQvrDMO9BwRW6cF/Y5XWlgbvqskt8vzP2Cs71Nwxs/VN+
	jLCRKzQNZxRmr6DOBaO3/Y98AYIYzidmByKGHmGLIjXuIFSxwUTVAySaAyz1WK47rGz5wFcbasV
	PPpA9FF6ComzuXoWatXs2LJOc=
X-Received: by 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id
 5b1f17b1804b1-4bba5e18d83mr245963785e9.32.1796011092905; Sun, 29 Nov 2026
 19:58:12 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261119040253.15986-1-shubham@octane.security>
 <20261119040253.15986-4-shubham@octane.security> <20261126124026.GZ31322@horms.kernel.org>
In-Reply-To: <20261126124026.GZ31322@horms.kernel.org>
From: Shubham Antil <shubham@octane.security>
Date: Mon, 30 Nov 2026 09:28:01 +0530
X-Gm-Features: Aa3M54oXaGjMjjbnAy1x8yYP9-FQAEFwOtvaA1oXDgWzlifxoElcrp9VGELHFWY
Message-ID: <CAEBzjKH0mR+eP-RQ0NnO8jE6_qzjFWUuLnNTZocfSvjf18536Q@mail.gmail.com>
Subject: Re: [PATCH net v8 3/4] nfc: nci: uart: quiesce callbacks during teardown
To: Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev, david@ixit.cz, 
	gio@octane.security
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

Thanks for the review.

I have reworked the changes into four smaller, independent patch sets,
separating the core, UART lifecycle, firmware admission, and firmware
teardown changes. I will submit them as separate v9 threads and note
the dependencies in the cover letters.

Regards,
Shubham Antil

On Thu, Nov 26, 2026 at 6:10=E2=80=AFPM Simon Horman <horms@kernel.org> wro=
te:
>
> On Thu, Nov 19, 2026 at 09:32:52AM +0530, Shubham Antil wrote:
> > The UART write worker can miss a wakeup while handing SENDING back to a
> > producer.  Teardown also has no state which prevents a new wakeup from
> > queuing work after the close path starts cancelling it.
> >
> > The Marvell open path has a related publication window.  It registers t=
he
> > NCI device before publishing the UART back-pointers, so an early open c=
an
> > use unset transport state or lose the controller response.
> >
> > Serialize transmit scheduling and the worker's final state transition.
> > When a transmit burst is active, record a wakeup before consulting the
> > shared queue.  A partial skb can temporarily be owned only by the worke=
r,
> > and an empty-queue test in that window would otherwise discard the sole=
 tty
> > wakeup.  Once quiescing starts, block new work and cancel the worker
> > synchronously.  Track an active transmit burst across partial writes an=
d
> > worker restarts so each tx_start() has exactly one tx_done(), including
> > when close interrupts the burst.  Protect tx_skb with the same lock as =
the
> > transmit state.
> >
> > Publish the Marvell UART back-pointers before NCI registration, but kee=
p
> > UART callbacks gated until nci_register_device() has initialized the co=
re
> > queues.  Add a core ready callback immediately before public registrati=
on
> > so transport state is visible before an early device-open can submit it=
s
> > first reset.  Keep the generic ready publication after transport open a=
s an
> > idempotent fallback.  Gate receive parsing on an active firmware downlo=
ad,
> > NCI_UP, or NCI_INIT.  Bytes rejected outside those states discard any
> > partial parser state and still unthrottle the tty, so a later reset
> > response cannot be spliced into an old frame and a throttled peer canno=
t
> > remain asleep.
> >
> > Before the close-time reset, close command admission and drain a respon=
se
> > already owned by the NCI receive worker before cancelling command work.
> > Make the response and command workers honor that closing gate, then reo=
pen
> > it only for the reset exchange and a driver's final close command.  Can=
cel
> > commands after both synchronous stages so a signal cannot leave its skb=
 for
> > the next open.  This also preserves close callbacks which legitimately
> > submit a final proprietary command.  A late response therefore cannot m=
ake
> > an old command runnable after cancellation.
> >
> > Ask the transport to finish complete queued frames and wait for both th=
e
> > UART queue and tty driver buffer with a bounded timeout.  Keep a partia=
l
> > frame intact while a reset exchange remains possible.  If framing canno=
t
> > be preserved, skip the reset, stop the writer, flush the tty driver's
> > output, and release the unsent data.  Leave that line-discipline instan=
ce
> > poisoned so a later NCI open cannot append bytes; recovery requires clo=
sing
> > and selecting the line discipline again.  Clear receive parser state af=
ter
> > the transport flush and immediately before reset admission opens.  Retr=
y a
> > partial write from the bounded flush itself, so line-discipline close d=
oes
> > not depend on a write-wakeup callback which its write lock prevents.
> >
> > Keep tty->disc_data and receive admission valid while the transport clo=
se
> > performs its reset exchange.  Stop generic callbacks afterward, halt th=
e
> > controller while its device-managed reset GPIO is still valid, and with=
draw
> > the UART back-pointers before releasing private state.  Apply the same
> > barriers to the failed-open path and document the sleep, lifetime, and
> > queue-ownership contracts of the lifecycle helpers.
> >
> > Discovered during an AI-assisted source audit using OpenAI Codex,
> > gpt-5.6-sol.  Patch development and test planning used the same assista=
nt.
> > Confirmed with repeated NCI UART registration, device-open, and hangup
> > cycles using an unmodified kernel and a pty-backed user-space controlle=
r;
> > no error injection was used.
> >
> > With the fix applied, the final v8 registration/publication reproducer
> > passed 5 cycles under KASAN, UBSAN, and lockdep, and 5 cycles under
> > strict-mode KCSAN.  Lifecycle testing observed all four expected CORE_R=
ESET
> > commands in each of 5 cycles under both configurations.  No physical
> > Marvell controller was available, and no in-tree selftest covers this U=
ART
> > path.
> >
> > Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
> > Fixes: e097dc624f78 ("NFC: nfcmrvl: add UART driver")
> > Signed-off-by: Shubham Antil <shubham@octane.security>
> > ---
> >  drivers/nfc/nfcmrvl/main.c    |  40 +++-
> >  drivers/nfc/nfcmrvl/nfcmrvl.h |   4 +
> >  drivers/nfc/nfcmrvl/uart.c    |  60 +++++-
> >  include/net/nfc/nci_core.h    |  20 ++
> >  net/nfc/core.c                |   7 +-
> >  net/nfc/nci/core.c            |  73 +++++--
> >  net/nfc/nci/rsp.c             |   3 +
> >  net/nfc/nci/uart.c            | 347 +++++++++++++++++++++++++++++++---
> >  8 files changed, 496 insertions(+), 58 deletions(-)
>
> Hi Shubham,
>
> This patch is large and complex.
> It adds both core changes and a driver implementation of them.
> Please consider splitting this up into smaller steps.
>
> I have similar concerns about the complexity of patches 1/4 and 4/4.
>
> And, less critically, patch 2/4 could be split into a patch
> that adds READ/WRITE_ONCE annotations, followed by one that fixes
> the bug described there.
>
> Given the overall complexity here, you may wish to consider multiple
> patch-sets; the bugs described seem independent of each other.
>
> I suggest splitting things up because smaller patch-sets are easier to
> advance than larger ones. And the current series seems too large to me,
> even if split into smaller patches.
>
