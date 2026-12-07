Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679162;
	b=sNqiSmkj/hl4BAw9wxg7ySrZvrz7JadImo9I3FsYgq/pMZsuJ/f/oQIRHMuYCWKQEAJq
	 0u+UB4CDbnbwbLyMs5mDMlGZ4PdBbNP4UZGv0XEpnk4pKXUe/FK693KT38vn3v4RmXAMU
	 q/mkByKc2IlNERiRz2ArY8nG0FzW75s3z/imtI0NGGNV/vzPR/9Kb42NTF5sfbhclqfmO
	 kVbzSnymrLKYH1EDMXUDeqTGrDsamDRGX8Eqv2shWHXCF2/jp+qZFfXZUzWVzI/2vqcpV
	 Jbcn9Pid61wu55fmRL1cgKHWDDEY/wnpHWzaRCUr0kyFw2e9QPH+HG4yTKEPgbUgP6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
	b=a3xflDKKPjLQq+XnPUUjBn6kwdSxHqPpvEJAZ4/A4lcaWsAo18XDly0sYoaGwet3c4xD
	 ixZFMmCER90cSiHc4qr6mF1foh+TN5MgHCcvJtpK/uMDjzGk7uWz5Pwn2o++OYMDZR2MO
	 qqduU1lNr3Lai/eAtE3FdK9T8c8WtjX/15thjS8h03oTTGOu4QyiV/3/1pqYLjLU9FoRv
	 GPCUgrzkV3mOz7l8TzLnXb1YY4gdx06ynT5uzEEp4tMonD0D7cvhew2rHjFWrS+TtOixe
	 b6tnnMmbXgpWxKyR4OIuQpLVD+yex9CqPA/Sf4xqLMCYvfBsgdbc/cjCUF3eRqx5zSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IOi+UJBN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01D7606A32D
	for <oe-linux-nfc@lists.linux.dev>; Mon,  7 Dec 2026 21:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A01D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IOi+UJBN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389abda70cbso363129eec.0
        for <oe-linux-nfc@lists.linux.dev>; Mon, 07 Dec 2026 13:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679161; x=1797283961; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=IOi+UJBNjfNqFCJgAVciZWLubd1eoncHOimeDlwmjyIpwMDZ15cW+8Kx/xU2myvkfB
         LQ764k5tnS+esRsn48w6k35pa8WFio/JD+sq1KaL3FFgDmZVBEnwRL81jqHWBnN05Kpp
         rxIf2QfnHPXGQtkp1TQAk9jkE19aldZvEGOxPlRNjFoV3Fipc88JqOBQA1TtIWY+RK7i
         jJhAQYBcf8CjCM6qe+MvrPEoTYygi7C+PeKiDDxOYQvuwQvKEhVVS/xhLXdA6zyaxjzA
         yS8/KnWgeR3GqUZzPAJIj185umncj9V9uW1MPFRma2WCzPZlo3tMeZTvmm5IS0+Ju3Nz
         TiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679161; x=1797283961;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=eqOZWlg302MtKh2pBLQl77uCiJgM/sJwxkni/JcHKtd1UarC3kvgkA56RhAR3hP/FR
         P9n6eomBpyEWNVht9Nd+3yinlSy1udXAbEAT3QQBK06/okeIK3lKCjATNPNaQjwrFd7t
         7IRRf4INADw6L/hGsqsJFtJXJ3dzi6t+naoHa0lCWvLw//L7gn/bKNOUpOPsENUPUG9e
         tIbw2ZDKKTPqtn4zAcH/e0MN4pHjey0nh/hr4pCUm/FljCTALnmV/VCQYjMjz0VzKU6O
         LOIdYfYluldT/xIlilnQppvsqDrTsCGnR3ONfs9TqqHdF8H5Gc0sSDZlTwZ4Iv2iuWA8
         Tbsg==
X-Forwarded-Encrypted: i=1; AL+hErEwW5QCnV55Wy+vJZPRyXh+fOIt1lODeFAHhFMh4GVo/aanfeEs2UvCLgc0iaq7fqugn8yoPinxM/eEi48=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLSSJbMhcaOsazlFAeiYExqS/hMnBt7AFWN6UUP45LiYvz6OjO
	KnRVVLL3pxDEe1LRNS4/NqsFjSuRvfw8mNu6pZwpw0s7uyP1NehvfqNKC5FgM/7kAbs=
X-Gm-Gg: AZFdTZcKcNk/dROSOmOeMTAenGCwvE+aDWTFfRSd6V6WtMygNL642HBtJWbDeLpURLh
	vGzZz/5OS+ufg2UCKU74W7ndUyYw097O31e2gCpn1YCSb5eZ6I4faRZP2cl83czY3PKA6RF0Mxk
	nKKAhty8/UbhYvBztQ6zIt6yGw6SEIutYLOUBTFDEFwpEofLvgt+HR1+HU9PPwLob418ukcCTlo
	MWHKQ6Dx6mbjRHN3FZLbHZq1SfsHaTEUdTEP1aMHK7ku6loI+q2+y0VkiQgurkDjc8fFo/09RNI
	Q4MM4oFzQp6zyREkXtAxds0IO/zLw7OVVVI3yiDHiJh93pqXubEe3S3t2fgcopQPu+OjQn50Ya7
	Pf8+UKXeDsXHKunv1oWTeE26ZYp7KtAn1t3ptH3mPTDaS0RiIXSE2bY6LwHKvPJRPGWb5Zhmx1g
	7xEHNsjlrhzojEwEiAHH3mu090JNcebFDAsjoMYVoZnNgeJcZacLOyitQh13mNLtMULOcSASLVX
	ParUQYjG2XB53TEFFaWtLnutv2+BoFw/Kk7PGmVKdRTzI9M8ZxmvzToJUHBtn0Oa0yBdqihDp2T
	hmCv+6ceivA9xWz1fe1Ro81nGMVTF2opEOKXB/MPqEdyIk7sTrEBJ2xAzurKhgqkMwVwoJa/Vol
	kDbvq4p9qhBsN+tFROr6nCm3XFfruMZmX3d44/ZqsgBLLb9y16Q==
X-Received: by 2002:a05:7300:d10a:b0:386:b896:319c with SMTP id 5a478bee46e88-387522101a7mr12443900eec.35.1796679160841;
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Mon, 07 Dec 2026 14:32:38 -0700
Message-Id: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw6AIBAA0auYrSUBCki8irEAXHUt0AD+Qry7q
 OUrZjJEDIQRmipDwJ0iLb5A1BW4yfgRGfXFILlUQnLN/HIYSiyli9nBKW2V0MZxKMEacKDzm7X
 d77jZGV16D3DfD7norsduAAAA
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
 drivers/tty/n_hdlc.c                            |  60 ++----
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 195 ++++++++++--------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 ++++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   2 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 258 ++++++++++++++++++++++++
 17 files changed, 466 insertions(+), 244 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

