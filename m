Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713419;
	b=gJWcvH2gztFEkCwjvmzA2X2Cavcniks5wgY5t9votrZtBVgSQ2jUZrJyWUF2XO2H44J9
	 1rHvGsBuKscMCZetbCWqhvLI1rH6moTpZ8YzSOtp8xzTzBjajkOReAlktcTAuhjXhjvw8
	 l/tvPSRdHAQsn3wqQT/bef5wnOA5dYSdx2q7yN4rBu6qrogom9nIWRmnIRL5JNRqQWul3
	 5C/QoXpg8cf4aLqnO3jpeJCRtsx0Cf5v5wFXe3EqPv9lL89YNSTL48S6uJhxz9ynR8uaE
	 dA9DlpeICGuB6ZIOwTJldiDJcw8jhdqtumPikeA+J2iplayZIUFN6xW9pjTtZXVGuAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=wILW3bzurbuCdk5s1ISIfC7Amjfn1nVuz5EUTn4gEEXLr7GBYy4Sad73gUCXjB8EbSgC
	 muTS/fR1XPCpQaJNtFqwH+L/DKbg2CdHifdCPCUFZC/Xi5CDLSYNfItgmN0MuBfDe+znK
	 eAJHdkcIDn+Se+oI7uxOBxh24YsEsx0cvMH4Y6qaWS6ZWdr1dXamttOepRP6OdLpW3bP8
	 CeabwJeUGBuc+bSIM92AQIreOepO6A21fQpuzqGB3MRO58zQz+kJtbWu1ujzTwg0r37UO
	 6nBK0aZHy17HRofgjnPiJNACaHsw5KqfnjirsLktkpXesgvayUUIcnDpXHZOhXLU7Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcVouo+J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8567606A335
	for <oe-linux-nfc@lists.linux.dev>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8567606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcVouo+J
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-74ab99038afso2876109137.3
        for <oe-linux-nfc@lists.linux.dev>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=je33xECzd75WvX7Tsh7NdgSsFxxYSom8lEyYn8EDL6Svop3CIJiloKP6s5VEBJ+hkE
         ujwFYIemVX2DdHOEB6ccHZ5Ah1o8Ec7A2nD/g9kVjnaVAWi9GrNyAYpobwr1fV1CmquE
         bhygGWUYrqNhssr4rwV4F2/OkYa5tyoChEefUBgIeGlaOhy9yM4KmL7ldQRxxpA3dBo0
         UxM5bM6PPfMwV8ES7bZ9frU3hVE9EPoGtaGtX2w+9dh9+msI7e0idSrH3XTPbx3/yqFM
         sgNxTUtu2WPkkElAAIGFQDovGV50WLKFvipb/2exmqD6aS63qT/w9C9SknkUDnxnOI38
         kDNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=s3+nuDz2R2xjbxDel6noin9rKWRUFvWHHW86EZ0zw40=;
        b=A35535bL6vgjVm6R/CthHJhJpChqdsLtUY48gJrjkw/dzhQpn2SRWIQ6gRDRb2EhAl
         mi4Wr+l9IF8ezmCONlIaCkBIHDq/Lx8DzIrkVLZnte0ymXqZ5GjvLhezRcZXzksYBFJu
         owDPeutLGDssSHiMZcRlANKV8qEX6n4q/zXQEPRhuHL98gLY4LeHzfKgxaKbl3oYseXQ
         mkUwibvyN3ShhE8uZs89Lx5NrZDm1nFQHJd8B5rJbZE0ID3vT98H/JfHnHtag0KvwjuS
         3cepXYlmSbezUlIl+vuP48w6XK0Yc/Stvef0p5eBJl1CehrLiO5hcaij8OHcE+Z59FzA
         gC1Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=JcVouo+JtJRUzgXeHs+idn2/wuRlsuu92Q2zpCkgN2dC+v2rzpJH6IF79RnJYQg2Eh
         h0F76/jpAIWFPCiJt7Isgaz47iWlbr+gV/z8w/Ki8XanNtQjKgon3Txb5BGd31ywE4SQ
         7xW9k6FHer7TqZtoDpB50PJv3KHz6BPabEkPgwOOJpqng6Zx85pAiPS4R6eFPjpA5nbI
         HJhi/1lYcOwUrTY1mRXYFYUqPvMr1Vy9YGMOoXtb93BLNArDE6IoTvntMYy3B2Sb18gq
         ysucnt7JB0ZIALTzoO9ir3z6OoqrkFHp209J4Y5cAvT7xa6EYk9SKO3KrX+dhAMirtbO
         JgtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=PlDp4YRrMJjGG9TXf1UDP4ymYFu1+SK9nWqnGsB9REw9BIzS71h3AlfKaltWd4i4KH
         OWliDGrckvzqhIBRfEQhs8TIntcQoAiUUnZ9TscRJk0jHehEtemSyVXIvP+BEq9M01Hy
         l+A1fVTs3YbNMIFSUB93taOuFdKrMIH8plJvZe1UCdmxHfo/cg1F413t0gnuCvXaAgp2
         ShY98BxLLVK5+Q/TbcfrEztdt8ew8h44+mBc8rRnlTfXZ36li3nN2BxITyCFMEIH+AYs
         K8l8yhg/3TqdO5BclC8saS+GBesZrolewPcmWUUloP1WRIwvTl6+NOOJp6nNKxqVSbj8
         7Wsw==
X-Forwarded-Encrypted: i=1; AL+hErF8drDV3C+ubrQUxHU+ltzjtzV9TAst5lvV+u57cp8VIeTG48NdfOtQLyhJoQaC+PsrDYOujT/FXB3AGIs=@lists.linux.dev
X-Gm-Message-State: AB4q+uF2V0JJJcQ8lQpgOAvtVb8EfbnIbiUCa1+mQA6WVLV670HBpj4G
	jmG9Jw5CDJDl3yxOUWs3Q2ZP+dR8YTo0mW8yjQOVyPCJ6ZjbZchAXHaP4sNC7k8Y1Dl3/Aynxu+
	dNJjtOW4J93UKDWtyx7bb71clgv5Kjug=
X-Gm-Gg: AZFdTZcgqlhmCcB+W5t6FvyY/6I2EAOw0TNDZJzSdRpTB3knoTtw01r8Qiy1/YoNdKZ
	QfJ+/6IugL0aGOHOQ6w94UQPskvd24qTpaPhia8ZTn6zBd2D50DZrjbjagIN0bfskdgmZ+qgGdI
	7SWyPRExzSgHd5k8Ldd3GlclP+D6X9THyaIWkAM4KaJ2T1tLxXMQZJJWm3Ey/eeX18BFyeKXbzD
	4RzOZF3RHH43Nk3fyyw4+TJB3RHHyXhqzKynwk7NuF5RYb2PhSY0nmVDeQGsFcqUodfSeFx4L7W
	/WPLGjS+kiUpA8TMpVKebvwfkSGg5eVo3/vbAueybvRP7aeOvdmZgIab0LFVX76RrPjwYT4bWbl
	8AUUrO0MZJtlwN2fKaM1Sdi9JZa1EH61+88q/ieX0Wis8apBWQFELoNt4njfLTv6FPkHzcuTA+y
	NEsF3FSoIPCerE3kCn0KHFEMILiPQlyJ4sRN5iVwf4jHviAemBm18MIwKM0aLf5zIPaQy5ji20M
	DSIdU96ONr7/tx7hRNV8KBSSXVzU5A=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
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
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
