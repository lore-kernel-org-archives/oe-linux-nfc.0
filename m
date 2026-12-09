Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841327;
	b=WlC/GonVQM9+C4bbZD1PZwbNduVD5Dz0o5H149KpTvTuKPfKTwI2pWIztCG4tiGd5aBB
	 rV5nA+UhogXo8UuJSnmAF3RlRvXcNlN+cRdXXODuMt0V3M1r9qFtVq2BQ6BtIy03k7p0L
	 NOLvsXvhpuKvqHujTxD4mKPLW+BeF7v2Q+QZA3NqAoZKPxLUFYJby1Z5WCdpRSw6p4zX4
	 qTbf2N/Oh8DfBc09c7MFz05U+kn06algk6C8ER46WSWPiyiZZl5Uv6N125KhMD2NLQcJk
	 loUtIm5Zb35otA0UvNIqmZAD8eiyWy+ArY6KeFV4FxZaPIjwUIaeTI9j3fK2duBIr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
	b=e7HcU0/MbVvamlkpE6qsJ1HvejZiXQLW1s35N9GA6ndIfEw4VkZGokOyznm7s6eJeRPh
	 V94qV1Jg1TBzdzQd3irXAK30a133brvNBoOQX2zHOoCqjb9w4vLXm3MIafe0jiR1fX+Jc
	 SMnZAfZmsPU6WGNEfOhDNBcp5zWZUHQHVfSihYCCbUMSv6Qu55uMW1/U9ah9YNySGCi44
	 Yh52COxzjnsM+7lW6DgiZ5cUgReROY4PS49XGjcUJEywirJiYBIM64frt/aSdE/HknFgz
	 pGnfdtZkWsW4lYqZB/VJWuaYBlctP6HjmQ4UUPFd+B41Pg5qeAHcwc/tQTxhY9rG/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nIST6wNl;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C9C606A682
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 18:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C9C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nIST6wNl
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6ddef424972so1071527eaf.3
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 10:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841325; x=1797446125; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
        b=nIST6wNlXoNC6F7TOFd0+A2m6ns1iMdV7EmD+PBFiMRbfbD1/bQoGAVJqxckJH/EGS
         1ON1fycqgVSa/D+VfAnfOYqSe6PM0E0sAyGr4Rpl6YGvzAOOHKI+Kl36sR04yjvGx2GN
         NO8Q8haqCoE9kocRZjm01V06Kfo7bboABZcytFA2WHEKpR/x93AEMNfhYSucWhSQCErn
         /4ZZuYaw6hAUkyyr8ssdLZ4ulcBKggUhlA4cb3mGRpOmkvqJG9QV4aEPRLO078jrvyXP
         hZ0KdTAJM9Wn1BWZQuhpojhUFp9e6TJw39aHaRBv4a4Kqkud2tFeOoDu9Q59IFich2nU
         FSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841325; x=1797446125;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4zSYoeFqyBFiPlp4RxiQHgzwn3JO/9fuzUtyULO0eY=;
        b=jeXW5LdC0u/4qgjW9nRM1Z4cioWRXOzOfypU/X9Hz/CeVyBI2pNpy8MTi1zJTUNTmv
         hxlbqySbbAqv5pRrs4KOfUauucK+rzQOvdYH/1nAoOaFywVmbDvDRh3mOXQCrC4J5QYH
         zv8c79Ub1AKFFM4gr58pP12g6cObEChDBIMQsnqDFTR22ziJrAIQtvPXQOvAndgk8r7/
         C1JOur8lkvEaXYpJDzhjrkCgtXh2BKCg1tOmcLJ/pOmOBThFU/HgW5nBzid4D1Krpc0O
         eUuTz0iY+XaEZYPVYu8951d4oXAFvtSznpuhX/97tNRFjGafFH9SkyijYzaBmRBHIBoJ
         Gmqg==
X-Forwarded-Encrypted: i=1; AL+hErGKKjIXgpbhwA2KSLW3fon4q56GKeJ8//L68qgeqb61SRMqnWYwWni0bnqlZcevE2465expbe2SalPhq+s=@lists.linux.dev
X-Gm-Message-State: APuU4Z9dKS6i+Zy32BkQAm1CTngL1t34AmrY9oVJfYPYQN/DvIKXqbP7
	xKvWUJfpKW7PN1WKTiiI5nSAHQM3RuvqaZKBQ8eOdajh452k5XDwb+HPdLOy9UtTm0A=
X-Gm-Gg: AZFdTZcGGPClDqclzYU/Bcq2/TvGaR+ztVOBPelya/zxuNXGA3bfFiJkNh9djBDTLOV
	X1LztaG1G0VPmNkQ6xXJZ+SL3Iy1ephptmvl+T3wH9K1/6NHwPWC1oHorAANPH2qzb+L3ThsJ/f
	b5uZQ/E9a/MDg3vElu3qWFT7exeVetDA45Isn0PwuhjdO0T3Q4g1/MAAA1wUNPWl0K4jbqsMCY9
	pLE3u/0cnxhtJne44s4h6ll3qx62Xv3oplzJMPQ9PJAAdgb83gdseFLO+IaFxlzTh2eHni6qAFM
	U6VMKGtNUE2iMFSaANf9Nrm5kCDz63qlMapf4qZY/6l62wrPtzwKmh/VQlc+ah9Pf4UyYllAgwR
	g+IOkoxVz06G64YhCGxALAGWhg5YhT+KGEavQ/645QD2gtLZy1ClM2OGPrGxxbvwHzOH6yeb08L
	RBiN7osJ2dgMAI0qH7mnxjWLEkkHGfXbQNLreQunEkQAzdX/wW3H4NvJoRr7bIZozpMyKTjg8HM
	2uPxlxTCmMmUHfkaanYHsRbx83/xgvJQIfBVPHdjfOf2iXYxQHxCsZCOtkcSgXCd5goRo7fo8bl
	CWGmQsoOqd7UaWKodLkv/doLLa0E5wB07D5XyUqP79Y+C7ZpFvjDHx2/AvK7pBN6ouC1WBJ8/Zf
	2JZaHwNU0FS9geZQhoOYv3jtIXa9NH0AfA2iWggYubxL35/0=
X-Received: by 2002:a05:6820:3398:20b0:71a:e6e4:553d with SMTP id 006d021491bc7-71c29b84c9dmr1992558eaf.69.1796841325224;
        Wed, 09 Dec 2026 10:35:25 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Wed, 09 Dec 2026 11:35:22 -0700
Message-Id: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6DIBAFf8XsuTRADMae+h+NB8Clbm2wAaQ1h
 n+v2muPk8ybt0LEQBjhUq0QMFOkyW8gTxXYQfs7Muo3BsmlEpI3zE9vTYmltDDjrGqMEo22HLb
 BK6CjzxG7dT+Os3mgTXthNwaKaQrL8ZbF7v0NZ8E4Q2ucErWoW9deRwwen+d+hK6U8gUHLJm2t
 gAAAA==
X-Change-ID: 20261207-nowait-tty-bfc67b617ac0
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

ttys have no way of being told that a single read or write shouldn't
block. IOCB_NOWAIT is never looked at, and the files don't set
FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
io-wq or issues it inline once poll says the tty is ready, where it can
then sleep in io_uring_enter().

Patches 1-2 are prep. The line discipline read and write ops get the
kiocb rather than the file, and the read op becomes an iov_iter based
one, which gets rid of the 64 byte bounce loop and the cookie
continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
failing a nowait write with -EINTR because io_uring task work is
pending, and patch 6 adds a selftest for the io_uring case.

One behavior change to note from patch 2: with VMIN above 64, a
non-canonical read no longer returns after the first 64 bytes.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- n_tty: call n_tty_check_unthrottle() when the read is done, the loop
  doesn't get there if the read filled up (Sashiko)
- n_tty: return what was read if the input is flushed while
  termios_rwsem is dropped for a copy, rather than wait (Sashiko)
- n_tty: don't skip the pending input flush for IOCB_NOWAIT. poll does
  it anyway, and skipping it could return 0 with VMIN and VTIME both 0
  or lose the last pty output on close (Sashiko)
- n_tty: IOCB_NOWAIT on a file that isn't O_NONBLOCK doesn't return
  less than VMIN when VTIME is 0 (Sashiko)
- n_tty: wake waiters if input is left when atomic_read_lock is
  dropped (Sashiko)
- Reword the FMODE_NOWAIT commit message (Sashiko)
- selftest: add read_with_vmin, don't rely on a sleep in
  write_without_room, skip on -EACCES, use KHDR_INCLUDES (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk

---
Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

 drivers/bluetooth/hci_ldisc.c                   |   7 +-
 drivers/input/serio/serport.c                   |  10 +-
 drivers/net/ppp/ppp_async.c                     |   6 +-
 drivers/net/ppp/ppp_synctty.c                   |   5 +-
 drivers/tty/n_gsm.c                             |  15 +-
 drivers/tty/n_hdlc.c                            |  60 ++---
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 226 +++++++++++-------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 +++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   4 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 296 ++++++++++++++++++++++++
 17 files changed, 538 insertions(+), 243 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

