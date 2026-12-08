Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711448;
	b=Tdxv4tz1wy9RSuxXCUwqeeD5epXbvSO404z94kuJwlBelXxzCDozHET/Z45QMYLL+kR0
	 0ku5iGv9qA1pq39aRZHc4BCwRt89SqPp8bq15wGiPkovBbQKUHKljEpDYnZQY6e9tGWHi
	 KLDQSzu+RcF1xoPiS/5ru5nv8luD8hkAT5kR4rtcN8+mxy3NplINZbcymNSeJMQYruF1T
	 596+QsSkej3nXIeOs/5/sh/+z3h3X+AjKSwVjS6X4MDugP7+nhFIMlQfXIR4gqNPIzWsh
	 znqwOvUfUMWGh6tONX4eHhz1k+s/NlNt+4M0GYSp5nuT/DWUmXYBTK/F2ERMxLTZ4Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=1alYFwcEMEdEdbW9MrwN1fQB62pVjDkfyI19t42WJ3tBFeOMTBHn50W2bCiocSH1hrBX
	 BC8s5qhfOp6pzBrSV7LZRz+ksAe4iITqvrwouiigitHEdnDDaRHfPbaW6zdeGQV0npFhY
	 MfxYqjqggMgjlO/3hiA4xE/I1xCXcsnhqd4YExpMLEdeg0G3guAuRedONqyAof0G+sHBk
	 twzpzvDBQqyU0qAKQUeiscV+GW+J9LOvuvrsVCEyMhI+2JKU+nxCfGfUVNA09X7wp+q0E
	 Jb/qukCp0M3HOcrJTvRkFNBmWhMFbwF6uh2nVdFYyIPUTrU1D+SZjIFA8ORDIuu9CNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F9ng/5hD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799B8606A333
	for <oe-linux-nfc@lists.linux.dev>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799B8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9ng/5hD
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so1234567e0c.0
        for <oe-linux-nfc@lists.linux.dev>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711447; cv=none;
        d=google.com; s=arc-20260327;
        b=VY5keZMXheICk5pP59Ffa2BGCHOQZG9AFDG5V35oEmL9SYy1dW05463hs2WR/FoLLE
         CI/k5oUyw24q3VkFVjYiiGYMctc7kHTWLZT8I0WWJq4cq633/Zi8ClU90EVTg9HUQVzc
         wMBHN1f6in72FOQFNTwgFw2DHZzM6wy8hh3KAzdh/470HDehR1svmBnNCEmHIXJKW7Zo
         NnN0WALXPLHYTczzNhADpP/M+hNPp9Tse+f2N+Qrq5R5SSQIhRqLcecBidUS6fWwQLvs
         +HADxADX7CIm2LgFd0Wlv7qsSYNaSMwA9M5wBXc4pTydC4XJXbZy7y4ZhkaSF5aPQcX0
         KU7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=rwwxloiCX3IhsMI0QY96OPsaoArdJ6rCgFPYkhwem5A=;
        b=HEu+LGB9ekffH6rsig11iZtn9QHOmjMoD/ItKbdnJhBqSxpn8d9I7BVoT5/VKZsI1Q
         ZybDm5sAGWBGuhRgciwSU1nYCjQds6coOSrd7+YUOOPV5yFL4pnj4MhAY8vqTmiQmdu4
         BXMc7EUzIyrUqMksbHuIb7c3NVcflwbDmOJj0HSXTTNo8LVIytXKjV4yajr2uMLzAzxZ
         Ui16wAdOAr6bEKqYiryVNmirwGI77Bcnufiz4Xi4j0rigd9JTtlE1SJkDfweEeyHiAYS
         1p77lOBueBW9pN0Y9lwrZ1NchAU1HQef3LQAdZILqnCCfwamVHdpScBOul2dpSpbU/Gt
         smwQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711447; x=1797316247; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=F9ng/5hDxJZvDNHdxnR6141F9XoGr+iNdjzmeityU12Lb05bEQQL1GQIg5T0LqGxpa
         UrGpjRBuVn3PbKU4sXoAUzyj6qARrwD5dhB9niTFWUuizNB7jZMYIwd0/H7ARgEY1hdn
         vrohOI9FNb/yP9xAWkVHRTSL12XiGa6lIuYe4k68XVsDSgsd7ViFUoFekYtnvEKsi8rd
         WHMrrugs2NP7NyDz+QRfTDdknAvGUAbrf+kiDomPCvX66f+KAbvmEKgjoGCpuBV7QD0W
         SVbJdkTz4kn6+lKelu+NmD313ztHHEVTJZQbp6LCRpNE/2wkYglpzZGOgaSYD+AfMar7
         u/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711447; x=1797316247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=tT+lSkmvneVnD5puTU7lu1eorGm1wKVeF/kdFaLeTlRvTeZFtp/NInSR42OOWUihNb
         3tKhoVhwz/qbl6FyUuxFXyz9V9Ij4AjvF4iUuWMMG4i5BoT5gG64+aMsSRVQpcvt+q6x
         6zuk/7BPTjmQxUt8PmYW1yho+2os0IBmyKLgtqTXpYCdn5fRXufoGO3monxpqh2/+iZR
         Ef5LsplMDwzezzvMpmlTYJly2ed1gWV059+HmaHJ06ZdKostr1BlXB+dEAQBl3d4t4CT
         ZIcmQWkSg/8S1avSG54CuWF397u+4ASdTjVix2Fk21gX7TVkPGuxWk6V5xNU/KPb3XuD
         XjQg==
X-Forwarded-Encrypted: i=1; AL+hErHqIC/zbXwlyQAC+aZPFvJYk4SyJTsVM++h3pVI5Eu+EnKw4qdh1Kf7qpFUwktRW59mwjEtkPIgnnjITEs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfIols5UL5yvAq5/qE1Uv1qmWKaHmPbLZR2ShXHpr9eYfssLUs
	64XBKci6zGsXCEdIFsaqnkhhcwsbXTxX4gfKQOd2ZZuURjQUrX8beQ8XeM8ruKXxEAfFnzQDjn7
	VVR5By7tgIX1EcwF4mLfM3xcIBeQo9zA=
X-Gm-Gg: AZFdTZcdWKpnwSXu/Em+CBpoBIO0CFTLNB3VLHMYtpBowUTuX5R8PrHSnrzyJhWdiPs
	iKRyOWAXNL0HGjkgAcBbLVV9O5H7HfhhQBlhSPhnVo8ndb6mDAdriIpUUUTSGNZPxFTeYbGcjh8
	8kUcppTkzTU1GtuQNhEXr5pdaco1wOYzWJFEWzsF9w9CyDV6iEeQ3PCQlyqaPQR1+OTWkGV1a9R
	6P4dqzdga9WM72SLfxTMrhmjeS4s12KHMG8Bj0orESQgFFKXlK/5DgIib9BxOwCHraAmNCMM8e5
	D9e7LP5acPE5vu/1L7AZsi3FrmauM2G2gmtNpYNy5xHNPSOg3Mq+5Uu1IcVT3eYmWclSNi93aJl
	ph9yRccNK7SJbR0YKIdWsNR0jWbSWrI/XUghDzOePxBnpYQOazznlfMQsjke0KQIG6lI8FWF08a
	lyBSBzFqxhmtrvVzlill3U/6kU6W0RrBxaOxRgw9XZFN5GLwM53j0S9O1GCf4qzzigTEHu6WmHS
	6s3hCqHuz99VbgR4HY38gD7rKVmqQo=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
