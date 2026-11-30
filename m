Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030113;
	b=Epm6Hd0eO+v8BDLuu/bQ3xXpOAtuUuiB48tVYDyqqCloKfTRomHBf/29NE5gRO7Rnb/D
	 09fMESwrMrGWEgn8X4jl77lmiRdQNqKB1uzYLv/diVJnPSBPvDYIklQNcmnwDKkK1BpB7
	 bStRrQ5EiYptUgWJQx1BNylaoDZQX79XGEjYmV+9nj8X61Jsg3XmqEoKlmNzQE9cxrhkD
	 czwEj1Sy/3oFpA5+3V8idMfPsMra+czjIi3jTapkE42rZUmcsZAmOkMh3FZ24oVwqCHyV
	 otkrCyWLidtDIfhyEtJvIrL39Jgo/pkmznStFBffS8jRcnP/5w6jB+ZWt9reR0KJqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kM2sn9ATh7w0wdaS7vxSX76oLWsyiiOS9UY/7eBfv/4=;
	b=cw9t3mvK9GTaepxAcdVaejbF2gZbwOFcLzpTpgXiPTZOQ/a2Z6JvCTWhL+KiH7ECHSIh
	 g4i/I4blEFGYe00KCE8jOr9w381TniQVbZOw9FJl4RDxHlazylTKIaA7/oU1MoiSgfVDn
	 YqbzJhLcgWKWcOwd8ObdRPTb6H/SZ/+faM8fV34Werl09+lp9898AodH2/v9Iu8Tl4DQs
	 A3UHhSnPV72IxRszs34wz+uC6MYmN5O/scp7ITJnkWWfhnyxAFmKofRKs+OqcVr4wtbJ6
	 dfN4dRN522eZfIqRGJ5HgAbUotBpSlWotafK9S5wgmaUfNvtl8PyJg3GoS0psK0nGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=VDEkPmBr;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0131606A329
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 09:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0131606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=VDEkPmBr
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso7139199eec.0
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796030112; x=1796634912; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kM2sn9ATh7w0wdaS7vxSX76oLWsyiiOS9UY/7eBfv/4=;
        b=VDEkPmBrh0cOhPoYcinVLtKa56SK91NifZMuk9c7cY2gNJtYWH4Nxf0wD7464PF+0w
         rFUo61Ua9QtTYKhft18wU4UAYa6xwnQNlVpGbgxPVDCtYqT1tyM1p1LDATEVjuMWG53v
         +1YPpewganRxZciRat1UFhcLdp6oOUMJ4b4CMT2BfBzsEAJN3BsTEN9beB34AbqL2mQ5
         Xr+iK0Yn/DBIPyaIFlbXrZvSRzvkTCnYKDQaj8JnPVRfmrbcZDcRBIV+ZTLQBIzh1TFX
         s7p2KpTryc7GykHga9sDTsxqga21WD6UN+6ZEcVruZWEYfTuLLtbnXABBGQ1S6AEp820
         bUYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030112; x=1796634912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kM2sn9ATh7w0wdaS7vxSX76oLWsyiiOS9UY/7eBfv/4=;
        b=Dl6p92tYf9ueC3XPXtnObtSnLM2r3J0cqUgNqVnWkldnpp/7S+zVczxmnPoYxi03+M
         wNOOYPlo2vqVch/5EFVYPNBQoApHuHtETc+2F0dvaT7LZd6i1yVQRJV6Quy7eAgxICJd
         oC23wqMGetVBs7h9Y0v30eW7lqEPH5l68phl8M/E4GW7GE+sYEkzv4iQWLE1XSBB/YHl
         ArvhyQ5tMTCAjYU/B6AYpkhdI3TzQnBgZjmZ7jYPbpEXqxCi8grNTHslQI5eHAD5lbY1
         AG9zs6JtsZ1CD7yGoeIIcd7K3FsDeYiSw0h8sI1p0gw9qb5UU1rP8eJeKp2gtUOobExv
         ymnA==
X-Forwarded-Encrypted: i=1; AL+hErHCS8ohNcjL9cEx5xI71J+YDG1afDAmRgq0poqmZAFvDSBSSfOdqfzZI9jWCaR4XqvVYjt2XIhmBIsUGSk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/MqDjU+i5RFAtp1S8yDDxH10kOJ+DC8u6uaRbzxFgXquetbIza
	e7MLcy/piYqLGsVyoQciGH9dMk2bTf6g6YAzy2R38K72h4iX1PisqWie/WmMoTMFRuw=
X-Gm-Gg: AZFdTZe47M8DTLTp7hhPKCLyDhzeSlJzlIRsNZ9v9wpDX9MeCZ+F4moB3WYfw/jAIc9
	W28tfsaKi/AasgESIoPvbXuzwgt+tY+aeoLSz2BI6frmyBBakwylu+iSKy7iFe27yQXcDUnkiFY
	rR5DZg4qujEYgTdrYu1HbGSQrxchgWLbmyxMRPFUbEI7IZWHzncaWfbhy34GDS7WHy0n6tFBSyF
	pqnMDi+aKtoI6DXPT7KozhYuLmsAW+R3g9PYbfToBKLBkiKkV49+FI7mqZ4Otyi9jA2zpjCjWKA
	NqCp00sOQT3U7ywW/pBL56OecRule7MemtsSPBP2Mt/hD5ODG2Hkl0u4Rof7/+VfFKPMyi4Lwg2
	svwD+4HmL0+TkKHGpXKMG4PpZbHU1HBqhTZ4B4L0lzygMZ8Jomu0mUcvt2ymqXIfdpRGM5CQpit
	SNBSonzyqr/HjxN0I6XPSuMy+FM0gbBypaJSDpSojc5VbwA05ipLhiJt/dWRh7hLKs0yb3vNCkS
	0tr0C7bzkIyrDL9fFr664dgvMY8ibrsgQRikzxRnCFJhpL9hnREdEhLThvLLmapqJfVPk1I1KVt
	52otLfGPtSYqBvyxVCfpypjKGSxJB/7T/EbAlXwtdZPl8m9mpzZc0MFIQJ9iyosfCQFLH/KwcvK
	l5+85sMdxDS+8Arj8b30DGy6w8izcZdgBdTLRbTxOAntZLa8pyA==
X-Received: by 2002:a05:693c:65c7:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-386cffdd34fmr14160007eec.5.1796030111668;
        Mon, 30 Nov 2026 01:15:11 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13869349eec.22.2026.11.30.01.15.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:15:11 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 3/4] nfc: nci: uart: quiesce callbacks during teardown
Date: Mon, 30 Nov 2026 14:44:55 +0530
Message-ID: <20261130091456.62379-4-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130091456.62379-1-shubham@octane.security>
References: <20261130091456.62379-1-shubham@octane.security>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The UART writer can lose a wakeup while handing ownership back to a
producer, and teardown has no state preventing new work after
cancellation begins. A partial skb can also be owned only by the worker
while another context observes the queue as empty.

Protect transmit state, the queue, and tx_skb with one lock, preserve
wakeups across partial writes, and balance each tx_start() with exactly
one tx_done(). Queue admission and wakeup now share one critical section
and use the unlocked skb queue helpers, avoiding repeated per-frame lock
round trips.

Add bounded flush, abort, receive-stop, and transmit-stop helpers so a
driver can preserve complete frames before reset and block callbacks
before releasing transport-private state. Wait until every byte of the
preceding frame has been accepted by the ordered tty queue before adding
the reset frame. Report a partial receive frame as a flush error so a
close-time exchange cannot reuse its suffix. Reject new frames after
quiescing starts and discard parser state outside active NCI states.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The teardown issue was reproduced on a clean stock v7.3-rc1
kernel with 318 KASAN slab-use-after-free reports in nci_uart_write_work()
after nci_uart_tty_close() freed tx_skb. Patch development and test
planning used the same assistant.
Confirmed with repeated pty-backed NCI UART open, transmit, reset, and
hangup cycles. No physical NFC controller was available.

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 include/net/nfc/nci_core.h |  11 ++
 net/nfc/nci/uart.c         | 366 ++++++++++++++++++++++++++++++++++---
 2 files changed, 350 insertions(+), 27 deletions(-)

diff --git a/include/net/nfc/nci_core.h b/include/net/nfc/nci_core.h
index 43b38aeab..6d6693042 100644
--- a/include/net/nfc/nci_core.h
+++ b/include/net/nfc/nci_core.h
@@ -20,6 +20,7 @@
 #include <linux/interrupt.h>
 #include <linux/skbuff.h>
 #include <linux/tty.h>
+#include <linux/wait.h>
 
 #include <net/nfc/nfc.h>
 #include <net/nfc/nci.h>
@@ -446,6 +447,7 @@ struct nci_uart;
 
 struct nci_uart_ops {
 	int (*open)(struct nci_uart *nci_uart);
+	/* Quiesce callbacks before releasing transport-private state. */
 	void (*close)(struct nci_uart *nci_uart);
 	int (*recv)(struct nci_uart *nci_uart, struct sk_buff *skb);
 	int (*send)(struct nci_uart *nci_uart, struct sk_buff *skb);
@@ -462,8 +464,11 @@ struct nci_uart {
 	/* Dynamic data */
 	struct nci_dev		*ndev;
 	spinlock_t		rx_lock;
+	spinlock_t		tx_lock; /* protects tx state, skb, and queue */
 	struct work_struct	write_work;
+	wait_queue_head_t	tx_wait;
 	struct tty_struct	*tty;
+	unsigned long		flags;
 	unsigned long		tx_state;
 	struct sk_buff_head	tx_q;
 	struct sk_buff		*tx_skb;
@@ -475,5 +480,11 @@ struct nci_uart {
 int nci_uart_register(struct nci_uart *nu);
 void nci_uart_unregister(struct nci_uart *nu);
 void nci_uart_set_config(struct nci_uart *nu, int baudrate, int flow_ctrl);
+void nci_uart_set_ready(struct nci_uart *nu);
+int nci_uart_rx_flush(struct nci_uart *nu);
+void nci_uart_rx_stop(struct nci_uart *nu);
+void nci_uart_tx_stop(struct nci_uart *nu);
+void nci_uart_tx_abort(struct nci_uart *nu);
+int nci_uart_tx_flush(struct nci_uart *nu);
 
 #endif /* __NCI_CORE_H */
diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index bc2016e62..2d9ee9484 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -34,76 +34,348 @@
 /* TX states  */
 #define NCI_UART_SENDING	1
 #define NCI_UART_TX_WAKEUP	2
+#define NCI_UART_CLOSING	3
+#define NCI_UART_TX_STARTED	4
+
+/* UART flags */
+#define NCI_UART_READY		0
 
 static struct nci_uart *nci_uart_drivers[NCI_UART_DRIVER_MAX];
 static DEFINE_MUTEX(nci_uart_drivers_lock);
 static DEFINE_MUTEX(nci_uart_selection_lock);
 
-static inline struct sk_buff *nci_uart_dequeue(struct nci_uart *nu)
+static struct sk_buff *nci_uart_dequeue_locked(struct nci_uart *nu)
 {
 	struct sk_buff *skb = nu->tx_skb;
 
 	if (!skb)
-		skb = skb_dequeue(&nu->tx_q);
+		skb = __skb_dequeue(&nu->tx_q);
 	else
 		nu->tx_skb = NULL;
 
 	return skb;
 }
 
-static inline int nci_uart_queue_empty(struct nci_uart *nu)
+static bool nci_uart_queue_empty_locked(struct nci_uart *nu)
 {
 	if (nu->tx_skb)
-		return 0;
+		return false;
 
 	return skb_queue_empty(&nu->tx_q);
 }
 
-static int nci_uart_tx_wakeup(struct nci_uart *nu)
+static bool nci_uart_tx_idle(struct nci_uart *nu)
+{
+	unsigned long flags;
+	bool idle;
+
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	idle = nci_uart_queue_empty_locked(nu) &&
+	       !test_bit(NCI_UART_SENDING, &nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+
+	return idle;
+}
+
+static void nci_uart_tx_wakeup_locked(struct nci_uart *nu)
 {
-	if (test_and_set_bit(NCI_UART_SENDING, &nu->tx_state)) {
+	if (test_bit(NCI_UART_CLOSING, &nu->tx_state) ||
+	    !test_bit_acquire(NCI_UART_READY, &nu->flags))
+		return;
+
+	if (test_bit(NCI_UART_SENDING, &nu->tx_state)) {
 		set_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
-		return 0;
+		return;
 	}
+	if (nci_uart_queue_empty_locked(nu))
+		return;
 
+	set_bit(NCI_UART_SENDING, &nu->tx_state);
 	schedule_work(&nu->write_work);
+}
+
+static int nci_uart_tx_wakeup(struct nci_uart *nu)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	nci_uart_tx_wakeup_locked(nu);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+
+	return 0;
+}
+
+/**
+ * nci_uart_tx_stop - stop UART transmit callbacks
+ * @nu: NCI UART transport
+ *
+ * Prevent new transmit work, wait for an active worker, and balance an
+ * outstanding tx_start() callback.  This function may sleep and the caller
+ * must keep @nu->tty and transport-private state valid until it returns.
+ * Queued skbs are left for the caller to release and the closing state stays
+ * set until the transport instance is either freed or explicitly unwound.
+ */
+void nci_uart_tx_stop(struct nci_uart *nu)
+{
+	unsigned long flags;
+	bool tx_started;
+
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	set_bit(NCI_UART_CLOSING, &nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+
+	cancel_work_sync(&nu->write_work);
+	clear_bit(TTY_DO_WRITE_WAKEUP, &nu->tty->flags);
+
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	tx_started = test_and_clear_bit(NCI_UART_TX_STARTED,
+					&nu->tx_state);
+	clear_bit(NCI_UART_SENDING, &nu->tx_state);
+	clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+
+	if (tx_started && nu->ops.tx_done)
+		nu->ops.tx_done(nu);
+	wake_up_all(&nu->tx_wait);
+}
+EXPORT_SYMBOL_GPL(nci_uart_tx_stop);
+
+/**
+ * nci_uart_tx_flush - finish queued UART frames before a controller reset
+ * @nu: NCI UART transport
+ *
+ * Wait until the transport has handed every byte of each complete frame to
+ * the tty driver.  Tty writes preserve byte ordering, so the reset frame can
+ * then be queued behind those bytes without waiting for the hardware FIFO to
+ * empty.  The caller must first prevent producers from submitting new frames
+ * and must keep the tty valid.
+ *
+ * Return: 0 when every frame was accepted, or a negative error on timeout or
+ * after transport shutdown.
+ */
+int nci_uart_tx_flush(struct nci_uart *nu)
+{
+	long timeout = msecs_to_jiffies(NCI_RESET_TIMEOUT);
+	long retry = max_t(long, 1, msecs_to_jiffies(20));
+	unsigned long deadline = jiffies + timeout;
+	unsigned long flags;
+	bool closing;
+
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	closing = test_bit(NCI_UART_CLOSING, &nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+	if (closing)
+		return -ESHUTDOWN;
+
+	for (;;) {
+		long remaining;
+
+		nci_uart_tx_wakeup(nu);
+		if (nci_uart_tx_idle(nu))
+			break;
+		remaining = deadline - jiffies;
+		if (remaining <= 0)
+			return -ETIMEDOUT;
+
+		/*
+		 * Line-discipline close holds ldisc_sem write-locked, so the tty
+		 * cannot deliver write_wakeup.  Retry a partial write here rather
+		 * than depending on that callback to reschedule write_work.
+		 */
+		wait_event_timeout(nu->tx_wait, nci_uart_tx_idle(nu),
+				   min(retry, remaining));
+	}
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(nci_uart_tx_flush);
+
+/**
+ * nci_uart_tx_abort - discard a transport which cannot preserve framing
+ * @nu: NCI UART transport
+ *
+ * Stop the writer, flush the tty driver's output buffer, and release the
+ * unsent suffix and queued frames.  Transmit remains stopped so a later NCI
+ * open cannot append bytes to the incomplete frame.  Recovery requires the
+ * line discipline to be closed and selected again.
+ */
+void nci_uart_tx_abort(struct nci_uart *nu)
+{
+	struct sk_buff *skb;
+	unsigned long flags;
+
+	nci_uart_tx_stop(nu);
+	tty_driver_flush_buffer(nu->tty);
+
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	skb = nu->tx_skb;
+	nu->tx_skb = NULL;
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+	kfree_skb(skb);
+	skb_queue_purge(&nu->tx_q);
+	wake_up_all(&nu->tx_wait);
+}
+EXPORT_SYMBOL_GPL(nci_uart_tx_abort);
 
 static void nci_uart_write_work(struct work_struct *work)
 {
 	struct nci_uart *nu = container_of(work, struct nci_uart, write_work);
 	struct tty_struct *tty = nu->tty;
 	struct sk_buff *skb;
+	unsigned long flags;
+	bool tx_started;
 
 restart:
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	if (test_bit(NCI_UART_CLOSING, &nu->tx_state)) {
+		tx_started = test_and_clear_bit(NCI_UART_TX_STARTED,
+						&nu->tx_state);
+		clear_bit(NCI_UART_SENDING, &nu->tx_state);
+		clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
+		if (tx_started && nu->ops.tx_done)
+			nu->ops.tx_done(nu);
+		wake_up_all(&nu->tx_wait);
+		return;
+	}
 	clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
+	tx_started = !test_and_set_bit(NCI_UART_TX_STARTED,
+					&nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
 
-	if (nu->ops.tx_start)
+	if (tx_started && nu->ops.tx_start)
 		nu->ops.tx_start(nu);
 
-	while ((skb = nci_uart_dequeue(nu))) {
+	for (;;) {
 		int len;
 
+		spin_lock_irqsave(&nu->tx_lock, flags);
+		skb = nci_uart_dequeue_locked(nu);
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
+		if (!skb)
+			break;
+
 		set_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
 		len = tty->ops->write(tty, skb->data, skb->len);
 		skb_pull(skb, len);
 		if (skb->len) {
+			spin_lock_irqsave(&nu->tx_lock, flags);
 			nu->tx_skb = skb;
+			spin_unlock_irqrestore(&nu->tx_lock, flags);
 			break;
 		}
 		kfree_skb(skb);
 	}
 
-	if (test_bit(NCI_UART_TX_WAKEUP, &nu->tx_state))
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	if (test_bit(NCI_UART_CLOSING, &nu->tx_state)) {
+		tx_started = test_and_clear_bit(NCI_UART_TX_STARTED,
+						&nu->tx_state);
+		clear_bit(NCI_UART_SENDING, &nu->tx_state);
+		clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
+		if (tx_started && nu->ops.tx_done)
+			nu->ops.tx_done(nu);
+		wake_up_all(&nu->tx_wait);
+		return;
+	}
+	if (test_and_clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state)) {
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
 		goto restart;
+	}
+	if (!nci_uart_queue_empty_locked(nu)) {
+		clear_bit(NCI_UART_SENDING, &nu->tx_state);
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
+		wake_up_all(&nu->tx_wait);
+		return;
+	}
+	tx_started = test_and_clear_bit(NCI_UART_TX_STARTED,
+					&nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
 
-	if (nu->ops.tx_done && nci_uart_queue_empty(nu))
+	if (tx_started && nu->ops.tx_done)
 		nu->ops.tx_done(nu);
 
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	if (test_bit(NCI_UART_CLOSING, &nu->tx_state)) {
+		clear_bit(NCI_UART_SENDING, &nu->tx_state);
+		clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
+		wake_up_all(&nu->tx_wait);
+		return;
+	}
+	if (test_and_clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state) ||
+	    !nci_uart_queue_empty_locked(nu)) {
+		spin_unlock_irqrestore(&nu->tx_lock, flags);
+		goto restart;
+	}
 	clear_bit(NCI_UART_SENDING, &nu->tx_state);
+	clear_bit(NCI_UART_TX_WAKEUP, &nu->tx_state);
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+	wake_up_all(&nu->tx_wait);
+}
+
+/**
+ * nci_uart_set_ready - admit UART callbacks after transport setup
+ * @nu: NCI UART transport
+ *
+ * Publish fully initialized transport state and schedule any frame queued
+ * while the transport was opening.  The line discipline and transmit locks
+ * must already be initialized.
+ */
+void nci_uart_set_ready(struct nci_uart *nu)
+{
+	/* Publish transport fields before callbacks observe READY. */
+	smp_mb__before_atomic();
+	set_bit(NCI_UART_READY, &nu->flags);
+	nci_uart_tx_wakeup(nu);
+}
+EXPORT_SYMBOL_GPL(nci_uart_set_ready);
+
+/**
+ * nci_uart_rx_flush - discard an incomplete UART receive frame
+ * @nu: NCI UART transport
+ *
+ * Clear parser state without changing callback admission.  Return an error
+ * if a frame was incomplete, so the caller can skip any close-time exchange
+ * which would otherwise be parsed after the discarded prefix.
+ *
+ * Return: 0 if the parser was idle, or -EBADMSG if a partial frame was lost.
+ */
+int nci_uart_rx_flush(struct nci_uart *nu)
+{
+	int ret = 0;
+
+	spin_lock(&nu->rx_lock);
+	if (nu->rx_skb)
+		ret = -EBADMSG;
+	kfree_skb(nu->rx_skb);
+	nu->rx_skb = NULL;
+	nu->rx_packet_len = -1;
+	spin_unlock(&nu->rx_lock);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nci_uart_rx_flush);
+
+/**
+ * nci_uart_rx_stop - stop UART receive callbacks
+ * @nu: NCI UART transport
+ *
+ * Withdraw receive callback admission and discard an incomplete frame before
+ * transport-private state is released.  The caller must keep @nu valid until
+ * any line-discipline callback already holding rx_lock has completed.
+ */
+void nci_uart_rx_stop(struct nci_uart *nu)
+{
+	spin_lock(&nu->rx_lock);
+	clear_bit(NCI_UART_READY, &nu->flags);
+	kfree_skb(nu->rx_skb);
+	nu->rx_skb = NULL;
+	nu->rx_packet_len = -1;
+	spin_unlock(&nu->rx_lock);
 }
+EXPORT_SYMBOL_GPL(nci_uart_rx_stop);
 
 static int nci_uart_set_driver(struct tty_struct *tty, unsigned int driver)
 {
@@ -131,14 +403,22 @@ static int nci_uart_set_driver(struct tty_struct *tty, unsigned int driver)
 	nu->tty = tty;
 	skb_queue_head_init(&nu->tx_q);
 	INIT_WORK(&nu->write_work, nci_uart_write_work);
+	init_waitqueue_head(&nu->tx_wait);
+	spin_lock_init(&nu->tx_lock);
 	spin_lock_init(&nu->rx_lock);
 
 	ret = nu->ops.open(nu);
 	if (ret) {
+		nci_uart_rx_stop(nu);
+		nci_uart_tx_stop(nu);
+		kfree_skb(nu->tx_skb);
+		nu->tx_skb = NULL;
+		skb_queue_purge(&nu->tx_q);
 		module_put(nu->owner);
 		kfree(nu);
 		return ret;
 	}
+	nci_uart_set_ready(nu);
 	tty->disc_data = nu;
 
 	return 0;
@@ -181,22 +461,20 @@ static void nci_uart_tty_close(struct tty_struct *tty)
 {
 	struct nci_uart *nu = tty->disc_data;
 
-	/* Detach from the tty */
-	tty->disc_data = NULL;
-
 	if (!nu)
 		return;
 
-	kfree_skb(nu->tx_skb);
-	kfree_skb(nu->rx_skb);
+	nu->ops.close(nu);
+	nci_uart_rx_stop(nu);
+	nci_uart_tx_stop(nu);
 
+	kfree_skb(nu->tx_skb);
+	nu->tx_skb = NULL;
 	skb_queue_purge(&nu->tx_q);
 
-	nu->ops.close(nu);
-	nu->tty = NULL;
 	module_put(nu->owner);
-
-	cancel_work_sync(&nu->write_work);
+	tty->disc_data = NULL;
+	nu->tty = NULL;
 
 	kfree(nu);
 }
@@ -218,7 +496,8 @@ static void nci_uart_tty_wakeup(struct tty_struct *tty)
 
 	clear_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
 
-	if (tty != nu->tty)
+	if (tty != nu->tty ||
+	    !test_bit_acquire(NCI_UART_READY, &nu->flags))
 		return;
 
 	nci_uart_tx_wakeup(nu);
@@ -290,6 +569,17 @@ static int nci_uart_default_recv_buf(struct nci_uart *nu, const u8 *data,
 	return 0;
 }
 
+static bool nci_uart_rx_active(struct nci_uart *nu)
+{
+	if (!nu->ndev)
+		return false;
+
+	/* Firmware and close-time reset responses bypass the normal UP gate. */
+	return READ_ONCE(nu->ndev->nfc_dev->fw_download_in_progress) ||
+	       test_bit(NCI_UP, &nu->ndev->flags) ||
+	       test_bit(NCI_INIT, &nu->ndev->flags);
+}
+
 /* nci_uart_tty_receive()
  *
  *     Called by tty low level driver when receive data is
@@ -307,13 +597,23 @@ static void nci_uart_tty_receive(struct tty_struct *tty, const u8 *data,
 {
 	struct nci_uart *nu = tty->disc_data;
 
-	if (!nu || tty != nu->tty)
-		return;
+	if (!nu || tty != nu->tty ||
+	    !test_bit_acquire(NCI_UART_READY, &nu->flags))
+		goto unthrottle;
 
 	spin_lock(&nu->rx_lock);
+	if (!test_bit(NCI_UART_READY, &nu->flags) ||
+	    !nci_uart_rx_active(nu)) {
+		kfree_skb(nu->rx_skb);
+		nu->rx_skb = NULL;
+		nu->rx_packet_len = -1;
+		spin_unlock(&nu->rx_lock);
+		goto unthrottle;
+	}
 	nci_uart_default_recv_buf(nu, data, count);
 	spin_unlock(&nu->rx_lock);
 
+unthrottle:
 	tty_unthrottle(tty);
 }
 
@@ -367,11 +667,23 @@ static ssize_t nci_uart_tty_write(struct tty_struct *tty, struct file *file,
 
 static int nci_uart_send(struct nci_uart *nu, struct sk_buff *skb)
 {
-	/* Queue TX packet */
-	skb_queue_tail(&nu->tx_q, skb);
+	unsigned long flags;
+	int ret = 0;
 
-	/* Try to start TX (if possible) */
-	nci_uart_tx_wakeup(nu);
+	/* Queue TX packet */
+	spin_lock_irqsave(&nu->tx_lock, flags);
+	if (test_bit(NCI_UART_CLOSING, &nu->tx_state) ||
+	    !test_bit(NCI_UART_READY, &nu->flags)) {
+		ret = -ESHUTDOWN;
+	} else {
+		__skb_queue_tail(&nu->tx_q, skb);
+		nci_uart_tx_wakeup_locked(nu);
+	}
+	spin_unlock_irqrestore(&nu->tx_lock, flags);
+	if (ret) {
+		kfree_skb(skb);
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.54.0

