Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292593;
	b=ikXlb1BVWKsr4PmSm+De/xKMHtWH691Pxrj4SiMAfZ5K/3W/fi9uiZt186Xb2cJJlW97
	 Gv7T7Yvrd5kJfb6PHJaEfpyqdAwXIYtx/geLm8uniaDXgxhndUw/YeMZ4JnDlJaaTwWP2
	 QPd++JLNIS78BXA7n20My7dM8q1hMlXAGyrCHsUbm/0wTu84aN1PJhToObRj0d5SppVDW
	 jhVVcOlaqBP4DI3vUtI/3oQZMWq6+uvrRk20Q36AQDI1seoVtbB8/u0eII6qATNTO6r2j
	 AqVkw/q6+DLXrHIzjjk1knyeaveNb4pvcZmbPkY8nWQsO5ttm/hksjDaFaIu3RInWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=b0xUGpu22lyjgUTn15HsW7+kycriE7UuYEFdmj4unI4=;
	b=Hf58lDHTJzFXaZMt4Y4XmG2B80DjaLD1ORU4Kb2kYwxs6hQBkl/XWOoHydlGXkJoO9FW
	 IwQZwmu9UWyoYqzxCgFQJvuaaLIq8azMtF6B2FaHKdcNE2qXDo9lb64tbf2cdz/P1Ejku
	 Hu4ldxXQbJ+b+zqklK7H62chpbtBYHvAcFqyQ358Td44eRadaFXBHj156bd9TYBh0sew+
	 CqjUQ756Px+7qBLvxZ0BQ5W5MEFW0+XcIuzpGVohW6/pPWUmLeQolkux0ge+Wf06P8PiK
	 8tatwXRF0UEQLuTgT6banorm1c11Pqo9CCxGqW3dsYNG91FafOxoOkKsMvhMlISgrHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=S0eBUZeQ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BDB606A68B
	for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 23:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BDB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=S0eBUZeQ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0464dd6b6so1024385ad.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 15:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292591; x=1797897391; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0xUGpu22lyjgUTn15HsW7+kycriE7UuYEFdmj4unI4=;
        b=S0eBUZeQ/9FSR3b/DFypUw1zaipoydDu1ZJrppNC12ajSX97zaOJzqCdVT2ieUhl68
         DSfnaKPVkFDTZX1MQOxGze0gcc3Rn96q/Q16En3sN/J2FCSrZk2fIQFKfgunJ/M5pQyD
         zlfdsT8sxtGlMVVxLRgr1Ow8qofsMNcfd1ts0pHHGHK6Dnl5Y8g7yFW/96KBxHtGIRm3
         uc68xlABBkQ41/CtWrqC/ghTy74lRZiti95k3i+3VDaRPhDYDVe4q+FHJJVUdpDU+blr
         /0JQdt4S0HBgXgIfWs1FM4y8GGlzWe5pkChLdam0Ne0HZr+HhZ36lNiJtO4ApDCNS96k
         tTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292591; x=1797897391;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0xUGpu22lyjgUTn15HsW7+kycriE7UuYEFdmj4unI4=;
        b=DhqihlDW3SHWPspusMYVM06lH7bkqoWwIQoGqyaRQNxgRb2/daLfU10ZJcPz/djtAh
         wZSvei1n9bSy3l7Z/RpPg+D9JsetBJXi2MTSVOedbENckyIL5GtRJKMbZ26j0u49uXp+
         +pY4UvPHxMj69KuHiZypfbDVbfv9JuErd9ZYcAhY0dyST3Ksru2V6LS7t9JlgLV5uy4V
         P4xtHTUrIo8DRBneWyfOPx7kLUqusSGbsLet6Ao+cpQcVb0cVtMzecFa29Pa6mJ6+HAM
         jgwR4zdRv82/0TQrABcN6NPZkrYNYieSi1rF+gurPd7OlVEMC7+eWIJKZLxV7TtNLP6o
         D9fA==
X-Forwarded-Encrypted: i=1; AL+hErHR+5LfS920B4k0iaDDbPTqqPUkLLm9j3KI/aaSSK32BZbbM8EyLfYUq+mFnuT6E/biwJCgvLLrcgZGeIg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHSISvytD33MPWawrtQMBP5pU619QxRAxh5z24WsIHUIQZoM54d
	VZkfDWqbkFp8QFGX6ALouA9uElLW2K08zgYAgnGKIK7Edw0bg4fOhbR/s/vmC1HNpjE=
X-Gm-Gg: AZFdTZerJpJuuv1TVRXB2npDaW7GC4CRrpVFWQtDuZUPV6NKILbgu/NZpvXoFIY+kmY
	W1P7j3CJRU/FQ+lWpVn4oPmwMg0RWHGNw2Hp76fV1iI+GcIYDU0HpQAIhLhU7FIsjT4YBVbww7t
	1uijMnvLrS/62hNWZOdt5+MmUvUM5tzvSDiN8UsI4Jx8nZnY6pigpDT5fyWD7XVcwFR3jEk/vGq
	fOZSXZHrKWWZ6vY77Az/9WLjvhd8ONKEvt3GhNRvS0JZm6fCTomgHNNretKngVehSVPtqLIp5GP
	QZ0fA2JCNAy/8JIvQ6YzYPy1a3/WzcUGcf5yunhORT5FW0k2X3R95DU5KA6vRrJgFR6KZwJS8He
	w6qZ5awjOS4up2e+h4fiSaQy82uKmyN9Alcmh4Wte4SUPC9RynRg2qwc4XfzVCh2LM/+9Y/sH6I
	VBtppjK0OS7b9gcmaCaZ7ZyQ0pJVBll71nwuySHHhK4Z4l1n5dsCHMMjcRaKN09NVA14c/gFdBN
	S8kJxre7hxOvP/YFCfZK2HWtDvApYm08Yur6AIYLWmCORpGlKsgrqe1B+mCUC0dAMbO6qAZDpzV
	4LZdu/ZACs7A4tdD59vtDk+cyT0y5l8FYbwSXRQ11/V2IUUiNZiKlb29x4EwKC1dO5epO4HW7z8
	Cwz+fS2Dc7gAOWTzyBkYYOyQBoupMg0mJs8U3uX0T47G+9j1r
X-Received: by 2002:a17:903:244f:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f4a91f5406mr67940795ad.8.1797292591238;
        Mon, 14 Dec 2026 15:56:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:56:26 -0700
Subject: [PATCH v3 2/6] tty: turn the line discipline read op into a
 read_iter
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
Message-Id: <20261214-nowait-tty-v3-2-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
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
 oe-linux-nfc@lists.linux.dev
X-Mailer: b4 0.15.2

The ldisc read op copies into a 64 byte kernel buffer, with a cookie and
offset so the ldisc can carry a bigger unit of data across the
repeated calls tty_read() makes to fill the user buffer. That was done
to make splice work without a user pointer. An iov_iter does the same
for splice and user reads alike, so pass that in instead. The bounce
loop and the cookie machinery go away from tty_read().

n_tty still needs a kernel buffer. The copy to the iterator can fault,
and it must not do that holding termios_rwsem, or atomic_read_lock for
a read that used to fit in one chunk. n_tty_read() fills a 64 byte
buffer from the read buffer under the locks. If the read wants more
once it's full, the buffer is copied out with termios_rwsem dropped,
and the last chunk is copied after dropping both locks. The cookie
continuation used to hold both locks over those intermediate copies.
The read buffer can now get flushed in between, in which case the read
returns what it has rather than wait for more.

The reader is only put on the wait queue when it has to wait for input,
so it's not on it for those copies.

With VMIN above 64, a non-canonical read no longer returns after the
first 64 bytes.

n_hdlc copies a whole frame into the iterator or fails with -EOVERFLOW,
as before.

Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: David Heidelberg <david@ixit.cz>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: linux-ppp@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/bluetooth/hci_ldisc.c |   3 +-
 drivers/input/serio/serport.c |   3 +-
 drivers/net/ppp/ppp_async.c   |   4 +-
 drivers/net/ppp/ppp_synctty.c |   3 +-
 drivers/tty/n_gsm.c           |   9 +--
 drivers/tty/n_hdlc.c          |  48 +++---------
 drivers/tty/n_null.c          |   4 +-
 drivers/tty/n_tty.c           | 166 +++++++++++++++++++++++-------------------
 drivers/tty/tty_io.c          |  67 +----------------
 include/linux/tty_ldisc.h     |  12 +--
 net/nfc/nci/uart.c            |   3 +-
 11 files changed, 120 insertions(+), 202 deletions(-)

diff --git a/drivers/bluetooth/hci_ldisc.c b/drivers/bluetooth/hci_ldisc.c
index f16650313b4a..63dd9baeff3d 100644
--- a/drivers/bluetooth/hci_ldisc.c
+++ b/drivers/bluetooth/hci_ldisc.c
@@ -860,8 +860,7 @@ static int hci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
  * We don't provide read/write/poll interface for user space.
  */
 static ssize_t hci_uart_tty_read(struct tty_struct *tty, struct kiocb *iocb,
-				 u8 *buf, size_t nr, void **cookie,
-				 unsigned long offset)
+				 struct iov_iter *to)
 {
 	return 0;
 }
diff --git a/drivers/input/serio/serport.c b/drivers/input/serio/serport.c
index 9ed445dec1e0..4a82dbc27444 100644
--- a/drivers/input/serio/serport.c
+++ b/drivers/input/serio/serport.c
@@ -150,8 +150,7 @@ static void serport_ldisc_receive(struct tty_struct *tty, const u8 *cp,
  */
 
 static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
-				  u8 *kbuf, size_t nr, void **cookie,
-				  unsigned long offset)
+				  struct iov_iter *to)
 {
 	struct serport *serport = tty->disc_data;
 	struct serio *serio;
diff --git a/drivers/net/ppp/ppp_async.c b/drivers/net/ppp/ppp_async.c
index 45a0aaeb3404..6619a4f31b7f 100644
--- a/drivers/net/ppp/ppp_async.c
+++ b/drivers/net/ppp/ppp_async.c
@@ -192,8 +192,8 @@ ppp_asynctty_close(struct tty_struct *tty)
  * Pppd reads and writes packets via /dev/ppp instead.
  */
 static ssize_t
-ppp_asynctty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-		  size_t count, void **cookie, unsigned long offset)
+ppp_asynctty_read(struct tty_struct *tty, struct kiocb *iocb,
+		  struct iov_iter *to)
 {
 	return -EAGAIN;
 }
diff --git a/drivers/net/ppp/ppp_synctty.c b/drivers/net/ppp/ppp_synctty.c
index 42088aae85cd..48d89df1016b 100644
--- a/drivers/net/ppp/ppp_synctty.c
+++ b/drivers/net/ppp/ppp_synctty.c
@@ -188,8 +188,7 @@ ppp_sync_close(struct tty_struct *tty)
  * Pppd reads and writes packets via /dev/ppp instead.
  */
 static ssize_t
-ppp_sync_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf, size_t count,
-	      void **cookie, unsigned long offset)
+ppp_sync_read(struct tty_struct *tty, struct kiocb *iocb, struct iov_iter *to)
 {
 	return -EAGAIN;
 }
diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index 45d10857c3d1..babd9dfb861b 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -3733,10 +3733,7 @@ static void gsmld_write_wakeup(struct tty_struct *tty)
  *	gsmld_read		-	read function for tty
  *	@tty: tty device
  *	@iocb: the read's kiocb
- *	@buf: userspace buffer pointer
- *	@nr: size of I/O
- *	@cookie: unused
- *	@offset: unused
+ *	@to: destination
  *
  *	Perform reads for the line discipline. We are guaranteed that the
  *	line discipline will not be closed under us but we may get multiple
@@ -3746,8 +3743,8 @@ static void gsmld_write_wakeup(struct tty_struct *tty)
  *	This code must be sure never to sleep through a hangup.
  */
 
-static ssize_t gsmld_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-			  size_t nr, void **cookie, unsigned long offset)
+static ssize_t gsmld_read(struct tty_struct *tty, struct kiocb *iocb,
+			  struct iov_iter *to)
 {
 	return -EOPNOTSUPP;
 }
diff --git a/drivers/tty/n_hdlc.c b/drivers/tty/n_hdlc.c
index ada7ce329929..ff146a121fdc 100644
--- a/drivers/tty/n_hdlc.c
+++ b/drivers/tty/n_hdlc.c
@@ -406,28 +406,19 @@ static void n_hdlc_tty_receive(struct tty_struct *tty, const u8 *data,
 /**
  * n_hdlc_tty_read - Called to retrieve one frame of data (if available)
  * @tty: pointer to tty instance data
- * @file: pointer to open file object
- * @kbuf: pointer to returned data buffer
- * @nr: size of returned data buffer
- * @cookie: stored rbuf from previous run
- * @offset: offset into the data buffer
+ * @iocb: the read's kiocb
+ * @to: destination
  *
  * Returns the number of bytes returned or error code.
  */
 static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct kiocb *iocb,
-			       u8 *kbuf, size_t nr, void **cookie,
-			       unsigned long offset)
+			       struct iov_iter *to)
 {
 	struct n_hdlc *n_hdlc = tty->disc_data;
 	int ret = 0;
-	struct n_hdlc_buf *rbuf;
+	struct n_hdlc_buf *rbuf = NULL;
 	DECLARE_WAITQUEUE(wait, current);
 
-	/* Is this a repeated call for an rbuf we already found earlier? */
-	rbuf = *cookie;
-	if (rbuf)
-		goto have_rbuf;
-
 	add_wait_queue(&tty->read_wait, &wait);
 
 	for (;;) {
@@ -463,31 +454,14 @@ static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 
 	if (!rbuf)
 		return ret;
-	*cookie = rbuf;
 
-have_rbuf:
-	/* Have we used it up entirely? */
-	if (offset >= rbuf->count)
-		goto done_with_rbuf;
-
-	/* More data to go, but can't copy any more? EOVERFLOW */
-	ret = -EOVERFLOW;
-	if (!nr)
-		goto done_with_rbuf;
-
-	/* Copy as much data as possible */
-	ret = rbuf->count - offset;
-	if (ret > nr)
-		ret = nr;
-	memcpy(kbuf, rbuf->buf+offset, ret);
-	offset += ret;
-
-	/* If we still have data left, we leave the rbuf in the cookie */
-	if (offset < rbuf->count)
-		return ret;
-
-done_with_rbuf:
-	*cookie = NULL;
+	/* A frame that doesn't fit is dropped, EOVERFLOW */
+	if (rbuf->count > iov_iter_count(to))
+		ret = -EOVERFLOW;
+	else if (copy_to_iter(rbuf->buf, rbuf->count, to) != rbuf->count)
+		ret = -EFAULT;
+	else
+		ret = rbuf->count;
 
 	if (n_hdlc->rx_free_buf_list.count > DEFAULT_RX_BUF_COUNT)
 		kfree(rbuf);
diff --git a/drivers/tty/n_null.c b/drivers/tty/n_null.c
index 887ad9e3ef6b..3bcab4056e86 100644
--- a/drivers/tty/n_null.c
+++ b/drivers/tty/n_null.c
@@ -10,8 +10,8 @@
  *  Copyright (C) Intel 2017
  */
 
-static ssize_t n_null_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-			   size_t nr, void **cookie, unsigned long offset)
+static ssize_t n_null_read(struct tty_struct *tty, struct kiocb *iocb,
+			   struct iov_iter *to)
 {
 	return -EOPNOTSUPP;
 }
diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index 0279ad5f0db9..e4b43a555fba 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -46,6 +46,7 @@
 #include <linux/tty.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 #include <linux/vmalloc.h>
 
 #include "tty.h"
@@ -2102,40 +2103,6 @@ static int job_control(struct tty_struct *tty, struct kiocb *iocb)
 	return __tty_check_change(tty, SIGTTIN);
 }
 
-/*
- * We still hold the atomic_read_lock and the termios_rwsem, and can just
- * continue to copy data.
- */
-static ssize_t n_tty_continue_cookie(struct tty_struct *tty, u8 *kbuf,
-				   size_t nr, void **cookie)
-{
-	struct n_tty_data *ldata = tty->disc_data;
-	u8 *kb = kbuf;
-
-	if (ldata->icanon && !L_EXTPROC(tty)) {
-		/*
-		 * If we have filled the user buffer, see if we should skip an
-		 * EOF character before releasing the lock and returning done.
-		 */
-		if (!nr)
-			canon_skip_eof(ldata);
-		else if (canon_copy_from_read_buf(tty, &kb, &nr))
-			return kb - kbuf;
-	} else {
-		if (copy_from_read_buf(tty, &kb, &nr))
-			return kb - kbuf;
-	}
-
-	/* No more data - release locks and stop retries */
-	n_tty_kick_worker(tty);
-	n_tty_check_unthrottle(tty);
-	up_read(&tty->termios_rwsem);
-	mutex_unlock(&ldata->atomic_read_lock);
-	*cookie = NULL;
-
-	return kb - kbuf;
-}
-
 static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
 				struct wait_queue_entry *wait, long *timeout)
 {
@@ -2166,11 +2133,8 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
 /**
  * n_tty_read		-	read function for tty
  * @tty: tty device
- * @file: file object
- * @kbuf: kernelspace buffer pointer
- * @nr: size of I/O
- * @cookie: if non-%NULL, this is a continuation read
- * @offset: where to continue reading from (unused in n_tty)
+ * @iocb: the read's kiocb
+ * @to: destination
  *
  * Perform reads for the line discipline. We are guaranteed that the line
  * discipline will not be closed under us but we may get multiple parallel
@@ -2179,25 +2143,29 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
  *
  * This code must be sure never to sleep through a hangup.
  *
+ * Data is taken out of the read buffer into a small kernel buffer. The copy
+ * to @to can fault, so it's never done with termios_rwsem held, and the last
+ * chunk is copied after dropping atomic_read_lock too.
+ *
  * Locking: n_tty_read()/consumer path:
  *	claims non-exclusive termios_rwsem;
  *	publishes read_tail
  */
-static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
-			  size_t nr, void **cookie, unsigned long offset)
+static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb,
+			  struct iov_iter *to)
 {
 	struct n_tty_data *ldata = tty->disc_data;
-	u8 *kb = kbuf;
+	size_t count = iov_iter_count(to);
+	u8 kbuf[64], *kb = kbuf;
+	size_t nr = min(count, sizeof(kbuf));
+	size_t copied = 0;
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	int minimum, time;
 	ssize_t retval;
 	long timeout;
 	bool packet;
-	size_t old_tail;
-
-	/* Is this a continuation of a read started earlier? */
-	if (*cookie)
-		return n_tty_continue_cookie(tty, kbuf, nr, cookie);
+	bool consumed = false, more;
+	size_t tail;
 
 	retval = job_control(tty, iocb);
 	if (retval < 0)
@@ -2229,14 +2197,34 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 	}
 
 	packet = tty->ctrl.packet;
-	old_tail = ldata->read_tail;
+	for (;;) {
+		if (!nr) {
+			size_t n = kb - kbuf, c;
+
+			if (copied + n == count)
+				break;
+
+			/*
+			 * The kernel buffer is full but the read isn't, hand
+			 * it over first. atomic_read_lock stays held, so the
+			 * read still returns contiguous data.
+			 */
+			up_read(&tty->termios_rwsem);
+			c = copy_to_iter(kbuf, n, to);
+			down_read(&tty->termios_rwsem);
+			copied += c;
+			kb = kbuf;
+			if (c != n) {
+				retval = -EFAULT;
+				break;
+			}
+			nr = min(count - copied, sizeof(kbuf));
+		}
 
-	add_wait_queue(&tty->read_wait, &wait);
-	while (nr) {
 		/* First test for status change. */
 		if (packet && tty->link->ctrl.pktstatus) {
 			u8 cs;
-			if (kb != kbuf)
+			if (copied || kb != kbuf)
 				break;
 			scoped_guard(spinlock_irq, &tty->link->ctrl.lock) {
 				cs = tty->link->ctrl.pktstatus;
@@ -2248,70 +2236,98 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 		}
 
 		if (!input_available_p(tty, 0)) {
+			/*
+			 * The input was flushed while termios_rwsem was
+			 * dropped for the copy above. Don't wait for more if
+			 * what was handed over already satisfies the read.
+			 */
+			if (copied && copied >= minimum)
+				break;
 			up_read(&tty->termios_rwsem);
 			tty_buffer_flush_work(tty->port);
 			down_read(&tty->termios_rwsem);
+			/*
+			 * Only be on the wait queue for the wait, and not
+			 * while copying to userspace.
+			 */
+			add_wait_queue(&tty->read_wait, &wait);
 			if (!input_available_p(tty, 0)) {
 				int ret = n_tty_wait_for_input(tty, iocb, &wait,
 							       &timeout);
+				remove_wait_queue(&tty->read_wait, &wait);
 				if (ret <= 0) {
 					retval = ret;
 					break;
 				}
 				continue;
 			}
+			remove_wait_queue(&tty->read_wait, &wait);
 		}
 
+		/* a flush can reset read_tail when termios_rwsem is dropped */
+		tail = ldata->read_tail;
+
 		if (ldata->icanon && !L_EXTPROC(tty)) {
-			if (canon_copy_from_read_buf(tty, &kb, &nr))
-				goto more_to_be_read;
+			more = canon_copy_from_read_buf(tty, &kb, &nr);
+			/*
+			 * The read filled up mid-line. If the line was pushed
+			 * with EOF, eat it here so the next read doesn't
+			 * return 0.
+			 */
+			if (more && copied + (kb - kbuf) == count)
+				canon_skip_eof(ldata);
 		} else {
 			/* Deal with packet mode. */
-			if (packet && kb == kbuf) {
+			if (packet && !copied && kb == kbuf) {
 				*kb++ = TIOCPKT_DATA;
 				nr--;
 			}
 
-			if (copy_from_read_buf(tty, &kb, &nr) && kb - kbuf >= minimum)
-				goto more_to_be_read;
+			more = copy_from_read_buf(tty, &kb, &nr) &&
+				copied + (kb - kbuf) >= minimum;
 		}
+		if (tail != ldata->read_tail)
+			consumed = true;
+		if (more)
+			continue;
 
-		n_tty_check_unthrottle(tty);
-
-		if (kb - kbuf >= minimum)
+		if (copied + (kb - kbuf) >= minimum)
 			break;
+		/* more is needed, make sure that it can get here */
+		n_tty_check_unthrottle(tty);
 		if (time)
 			timeout = time;
 	}
-	if (old_tail != ldata->read_tail) {
+
+	if (consumed) {
 		/*
 		 * Make sure no_room is not read in n_tty_kick_worker()
 		 * before setting ldata->read_tail in copy_from_read_buf().
 		 */
 		smp_mb();
 		n_tty_kick_worker(tty);
+		/* the loop is left without this if the read filled up */
+		n_tty_check_unthrottle(tty);
 	}
 	up_read(&tty->termios_rwsem);
 
-	remove_wait_queue(&tty->read_wait, &wait);
 	mutex_unlock(&ldata->atomic_read_lock);
 
-	if (kb - kbuf)
-		retval = kb - kbuf;
+	if (kb != kbuf) {
+		size_t n = kb - kbuf, c;
+
+		c = copy_to_iter(kbuf, n, to);
+		copied += c;
+		if (c != n)
+			retval = -EFAULT;
+	}
+	/* The kernel buffer may have held a password */
+	memzero_explicit(kbuf, sizeof(kbuf));
+
+	if (copied)
+		retval = copied;
 
 	return retval;
-more_to_be_read:
-	/*
-	 * There is more to be had and we have nothing more to wait for, so
-	 * let's mark us for retries.
-	 *
-	 * NOTE! We return here with both the termios_sem and atomic_read_lock
-	 * still held, the retries will release them when done.
-	 */
-	remove_wait_queue(&tty->read_wait, &wait);
-	*cookie = cookie;
-
-	return kb - kbuf;
 }
 
 /**
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 891402a0834c..68786aad537e 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -823,71 +823,6 @@ static void tty_update_time(struct tty_struct *tty, bool mtime)
 	}
 }
 
-/*
- * Iterate on the ldisc ->read() function until we've gotten all
- * the data the ldisc has for us.
- *
- * The "cookie" is something that the ldisc read function can fill
- * in to let us know that there is more data to be had.
- *
- * We promise to continue to call the ldisc until it stops returning
- * data or clears the cookie. The cookie may be something that the
- * ldisc maintains state for and needs to free.
- */
-static ssize_t iterate_tty_read(struct tty_ldisc *ld, struct tty_struct *tty,
-				struct kiocb *iocb, struct iov_iter *to)
-{
-	void *cookie = NULL;
-	unsigned long offset = 0;
-	ssize_t retval = 0;
-	size_t copied, count = iov_iter_count(to);
-	u8 kernel_buf[64];
-
-	do {
-		ssize_t size = min(count, sizeof(kernel_buf));
-
-		size = ld->ops->read(tty, iocb, kernel_buf, size, &cookie, offset);
-		if (!size)
-			break;
-
-		if (size < 0) {
-			/* Did we have an earlier error (ie -EFAULT)? */
-			if (retval)
-				break;
-			retval = size;
-
-			/*
-			 * -EOVERFLOW means we didn't have enough space
-			 * for a whole packet, and we shouldn't return
-			 * a partial result.
-			 */
-			if (retval == -EOVERFLOW)
-				offset = 0;
-			break;
-		}
-
-		copied = copy_to_iter(kernel_buf, size, to);
-		offset += copied;
-		count -= copied;
-
-		/*
-		 * If the user copy failed, we still need to do another ->read()
-		 * call if we had a cookie to let the ldisc clear up.
-		 *
-		 * But make sure size is zeroed.
-		 */
-		if (unlikely(copied != size)) {
-			count = 0;
-			retval = -EFAULT;
-		}
-	} while (cookie);
-
-	/* We always clear tty buffer in case they contained passwords */
-	memzero_explicit(kernel_buf, sizeof(kernel_buf));
-	return offset ? offset : retval;
-}
-
-
 /**
  * tty_read - read method for tty device files
  * @iocb: kernel I/O control block
@@ -921,7 +856,7 @@ static ssize_t tty_read(struct kiocb *iocb, struct iov_iter *to)
 		return hung_up_tty_read(iocb, to);
 	ret = -EIO;
 	if (ld->ops->read)
-		ret = iterate_tty_read(ld, tty, iocb, to);
+		ret = ld->ops->read(tty, iocb, to);
 	tty_ldisc_deref(ld);
 
 	if (ret > 0)
diff --git a/include/linux/tty_ldisc.h b/include/linux/tty_ldisc.h
index b037d2a4ed8e..d5ac320556d0 100644
--- a/include/linux/tty_ldisc.h
+++ b/include/linux/tty_ldisc.h
@@ -89,12 +89,12 @@ int ldsem_down_write_nested(struct ld_semaphore *sem, int subclass,
  *
  *	Optional.
  *
- * @read: [TTY] ``ssize_t ()(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
- *		size_t nr, void **cookie, unsigned long offset)``
+ * @read: [TTY] ``ssize_t ()(struct tty_struct *tty, struct kiocb *iocb,
+ *		struct iov_iter *to)``
  *
  *	This function is called when the user requests to read from the @tty.
- *	The line discipline will return whatever characters it has buffered up
- *	for the user. If this function is not defined, the user will receive
+ *	The line discipline copies whatever characters it has buffered up
+ *	into @to. If this function is not defined, the user will receive
  *	an %EIO error. Multiple read calls may occur in parallel and the ldisc
  *	must deal with serialization issues.
  *
@@ -237,8 +237,8 @@ struct tty_ldisc_ops {
 	int	(*open)(struct tty_struct *tty);
 	void	(*close)(struct tty_struct *tty);
 	void	(*flush_buffer)(struct tty_struct *tty);
-	ssize_t	(*read)(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
-			size_t nr, void **cookie, unsigned long offset);
+	ssize_t	(*read)(struct tty_struct *tty, struct kiocb *iocb,
+			struct iov_iter *to);
 	ssize_t	(*write)(struct tty_struct *tty, struct kiocb *iocb,
 			 const u8 *buf, size_t nr);
 	int	(*ioctl)(struct tty_struct *tty, unsigned int cmd,
diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index 1a74303522c5..1cbfc437fcdd 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -345,8 +345,7 @@ static int nci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
 
 /* We don't provide read/write/poll interface for user space. */
 static ssize_t nci_uart_tty_read(struct tty_struct *tty, struct kiocb *iocb,
-				 u8 *buf, size_t nr, void **cookie,
-				 unsigned long offset)
+				 struct iov_iter *to)
 {
 	return 0;
 }

-- 
2.55.0

