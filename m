Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527108;
	b=4kbAV0TlCLGO1aNTZMNThTPG9DYXRvCGGfUgEaY678+OqfjIAy/KpAsWMws5g/TY8Lkk
	 fFtgPoqMxOwLrGkAqmTWV2J1V7lGOEZAfYM98acDxM9cg8ODcebNLbCnSjZYCxMdbbQ2X
	 zAln4XtiMqVy0zwMDzAHWMkPJUBGM4dUW02+EeKRIR+k6vyyhgEpGlFHLZd9OwxghMMMz
	 ck1vafWHO/UbhoAPgN5iM50/OrUMbu7QJyQlIG4SHXz50IcmATSw4BRpjwzqCLyanT+Bg
	 cBZcSbk3azwUeCeYNYLj50K5MzzampduDnycsNTXZXH2mJ0gf35hUHsenoWVLXCAmlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:X-Google-Original-Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CMu6XMO3G26Vqxm60OoMI22Nb+5itr8FX3URRYdeSWw=;
	b=WSOcGp+YEfeDT3qzhG2046x9nxNpkFmLa+CxWU3/LTeB1WS7UlDw6YZh60mhN4fzMrlV
	 0fZZ4oQ3vk0v9s6OhexyBoLglc7SeXLgXFKO28eBdmc8hVNjbkjSVqlwWMfhCeWCNwqQT
	 QSvqLodB+mjL1E9N5p3Aru+d2cImGoolRwLWaOLjGEZSnA0ShUJ+aHKEacnXgPLmwb1fv
	 MdiusYNSJPHUQF2vfSdyWtr89CSRRZZ47nry4YID8LGeQgogJ1Dv/SnTo4UlTVeklLBo0
	 IX8yDGEaMOkuctcYwbdHNAzx4GTLjQJmUAiEp+NubTXDWQ4ml8HJU9QKiC8FscDVHiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P1SOUs1/";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C45606A329
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 17:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C45606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SOUs1/
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so455855a12.0
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 09:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527107; x=1798131907; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CMu6XMO3G26Vqxm60OoMI22Nb+5itr8FX3URRYdeSWw=;
        b=P1SOUs1/ic9F8uiyMeXFgR0hh577KyNC10ziYFZ0cCRJqfY+LDEGmoJ89egWrWJCRA
         Wfd5mftyknesA68jr4uv+Xtrio9IIregE4V9An2X5O7P+VQsBIOJHrooSGhu/0cFLdE3
         y+W+H+feGpID5AC9KN57hlnHrDdSI0iuEaMVIqAgvZQEFyQIHSZTYQJGKpZCDxJSNqDn
         Y9rEBi3DtRPEkDrv1t5MtCyej47JNnxzHhJWhkdgNVyKN980UyRoYJW5q2fqkXWXAiRx
         TYxLGry5oZZU6L5t0VTaxjgltMOpVhf5XHpMSBg1hLHacnwK61jx8/RaPPUei4xDwHmp
         Gk/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527107; x=1798131907;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CMu6XMO3G26Vqxm60OoMI22Nb+5itr8FX3URRYdeSWw=;
        b=TZXD9UWLIDqZw775ZEA1R6rFrU7rAEdetnwre47yaEEnHNK+i8LYZWrR+807Vs+i6K
         /lEHvKZR5VWR5VRgJuYY0rs5n7jS/0c6zgzDW4Xk3elcxRysYK/Cr6133uxnOgNwyiLY
         +y5Hcp0jV+qVrLt10/JuVL7tptBT32b8Qc9NHHdvkRW3JILz/B0QCjc8COLStRVP1Qky
         KzD3/0P6cr014au3NjrwCUFnZA39sbw7WecdgabveYqfg6F1zjN3I9RZta528I2VyOP3
         QkG2zE10sQwCFTPuCFAmWW3W9ao7KIGwzc7WHiF4F34p+YOzx8F90G5nHGFSa0ujDGjP
         WCKA==
X-Forwarded-Encrypted: i=1; AL+hErHxR2Hm1+501Q8okwpGNjYIdw1xNlGsWqxKkYXyyCZTob0JsHcgqHpF3fWat7aAlNruZ9mahqwb9Wj1Mpc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFCHr8G2Md5GPCpw9pF+zKyVwu4bb3r/PNIaQW1giZdcNH3bHer
	IWsuGn/ZnrdoIzWXIdxcJeP2XEKc9ug9+Kqf7xiV/ms8HjIgQBzMNX0p
X-Gm-Gg: AZFdTZe2lfkjR6L0xHw2F0H2JOJlShf9yuJSWeoD0Fu1swYXh+Jaq711+S6E+HYJbY7
	Rq+RlkyMAkJzJWSKgn/N7QtK9digN/lf0oS1WQPwBdIcFV2FTfhT0gdh4o0ajfyF+jjK3ti4Q+b
	kwSMpAhvmTAaB/BHTzBBVlUbCmKosmH8+1L0NjoA3vT5c8Wt1iaUsoCOtnmfl4g2z6xcAKYvNlc
	Jxl8a2lAZfjvyO1Xnhv9jAqj0cQAeohibXlORvkE/JGhZk8IhubuhU4Z+d7w9oy2Z6e1CXEbgCI
	9mMXbr3qREF8qISC0GEHNRec2RjABXSx9C6JS57ZR6vU14OIELHhOnoiMFshUBbN2A/94rS5YYe
	2b2jJIGhgcHY8yvZ3QwQ/aLCQHqBVOHdtoZMPFjlnEZ3I9btAX7P4qCb6D77rYEEZquvrFKttX4
	INnoMNCVGg1e0b3Ziio3g8iYO+lTThD7JMG1axDdl5XqVNSPyihtbv6Ui1LepLCIH0w09hRSJZQ
	b4lQxr/LUQRxFH4FSAmpoaX71H/e72sL7OieSYTymyTS/JFow4+3MjduJ1kLkV1cTJ4CR3E6sfg
	CtTq1Q0vuWWVV9aOpAjd52BnU4kbjz9CRQSadPLHjwUgx7d1mXPGZMd+a/Xm6HECPOAjXJDSpEI
	QqcK9UU91upZOaWMkj5kTK7PMeacAog==
X-Received: by 2002:a17:90a:e18e:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b96fe6fcc7mr1677451a91.26.1797527106549;
        Thu, 17 Dec 2026 09:05:06 -0800 (PST)
Received: from patch.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm7131046b3a.9.2026.12.17.09.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:05:06 -0800 (PST)
Date: Thu, 17 Dec 2026 09:05:06 -0800 (PST)
X-Google-Original-Date: Mon, 5 Oct 2026 11:48:11 +0800
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org,
    oe-linux-nfc@lists.linux.dev
Cc: David Heidelberg <david@ixit.cz>,
    Mark Greer <mgreer@animalcreek.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    linux-wireless@vger.kernel.org,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Message-ID: <a2dd16a8b8bcf0d4890d87b80334bdaa865181a6.1797522582.git.xuyuqiabc@gmail.com>
In-Reply-To: <cover.1797522582.git.xuyuqiabc@gmail.com>
References: <cover.1797522582.git.xuyuqiabc@gmail.com>
Subject: [PATCH net v7 1/1] nfc: digital: fix use-after-free in unregister
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfc_digital_unregister_device() cancels its own workqueue items and
then frees every queued digital_cmd. A command already submitted to
the driver remains the argument of the async completion.
digital_send_cmd_complete() can still assign cmd->resp after that
object has been freed, which is a use-after-free.

Abort or quiesce the in-flight driver command before reclaiming the
queue, and drain the completion work the driver may schedule from it. Once
the nfc device is shutting down, do not queue or submit another
command: finishing the aborted one would otherwise hand the next
queued command to the driver while it is being freed.

Cancelling cmd_complete_work does not run it, so a response the driver
already reported can be left without a consumer. Free cmd->resp in the
cleanup loop, and free cmd->req for a command that is still queued and
was never handed to the driver, which is the only case where the stack
still owns it.

Port100 and nfcsim invoke the digital completion from a private work
item, so flush that work before abort returns. trf7970a completes from
a delayed timeout work and from its IRQ thread. Suppress the timeout
before invoking the callback, so a timeout handler that is already
running cannot complete the same command again. The
ignore_timeout store in trf7970a_send_upstream() is what protects the
abort path; trf7970a_shutdown() sets the flag itself. It also completes
a command that abort_cmd() left pending, including one abandoned in
RF_OFF/PWR_OFF after abort plus dev_down, and clears cb_arg after each
completion. That keeps the digital queue from staying blocked across
suspend and stops remove from leaking the command's skbs. Clear the
driver's command state when send_cmd() or tg_listen() submission fails,
free the rx_skb allocated by that failed submission, so a stale
cb_arg cannot be mistaken for an in-flight command at shutdown, and
return from the success path instead of falling into that cleanup.
RF_OFF/PWR_OFF do not take an extra runtime-PM put. Cancel the timeout
work synchronously after shutdown and before unregister, so a running
handler is drained while the command and device are still alive.
trf7970a_issue_eof() must return after completing the command on an
error: otherwise it issues the next command, re-arms the timeout, and
can complete the same digital_cmd twice. trf7970a_shutdown() must also
set ignore_timeout unconditionally, including when it is called in
RF_OFF or PWR_OFF: a timeout handler that is already running would
otherwise move the state back to IDLE and let a new command arm the
timeout again after remove has synchronized it. st95hf's IRQ thread can
observe that remove already ran and must not call back into the freed
command.

An MD listen is completed by the cb_arg handling in shutdown(), which
then switches the RF off before power_down(); otherwise power_down()
sees a state other than RF_OFF and returns -EBUSY.  No MD special case
is added to abort_cmd(): remove() calls shutdown() before unregister, so
abort_cmd() only sees PWR_OFF there, and the LISTENING branch only drops
the redundant cancel_delayed_work()/ignore_timeout store.  A stop-poll
during an MD listen still waits for the command timeout.  Suspend
behavior changes because shutdown() now completes the listen instead of
leaving the chip powered.

shutting_down is read under cmd_lock but written under the device lock,
so mark the accesses with READ_ONCE() and WRITE_ONCE(). Document that
abort_cmd() must leave no completion callback running after the command
is freed, either in abort_cmd() itself or through the driver's removal
serialization.

Fixes: 59ee2361c924 ("NFC Digital: Implement driver commands mechanism")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 drivers/nfc/nfcsim.c      |   8 ++-
 drivers/nfc/port100.c     |   7 +++
 drivers/nfc/st95hf/core.c |  13 +++--
 drivers/nfc/trf7970a.c    | 104 +++++++++++++++++++++++++++++++-------
 include/net/nfc/digital.h |  10 +++-
 net/nfc/core.c            |   4 +-
 net/nfc/digital_core.c    |  34 ++++++++++++-
 7 files changed, 153 insertions(+), 27 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4da3b13d..52d1fbf8e5325 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -239,9 +239,15 @@ static int nfcsim_send(struct nfc_digital_dev *ddev, struct sk_buff *skb,
 
 static void nfcsim_abort_cmd(struct nfc_digital_dev *ddev)
 {
-	const struct nfcsim *dev = nfc_digital_get_drvdata(ddev);
+	struct nfcsim *dev = nfc_digital_get_drvdata(ddev);
 
 	nfcsim_link_recv_cancel(dev->link_in);
+	/*
+	 * recv_work blocks in the link wait and then calls the digital
+	 * completion. Wake it and wait so the callback cannot run after
+	 * abort_cmd() returns.
+	 */
+	flush_work(&dev->recv_work);
 }
 
 static int nfcsim_switch_rf(struct nfc_digital_dev *ddev, bool on)
diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index d1873d7af3a8e..30933a80dbb6b 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -968,6 +968,13 @@ static void port100_abort_cmd(struct nfc_digital_dev *ddev)
 
 	/* cancel the urb request */
 	usb_kill_urb(dev->in_urb);
+
+	/*
+	 * The URB completion handler only queues cmd_complete_work, which
+	 * is what calls back into the digital stack. Run it before
+	 * returning so that callback cannot outlive abort_cmd().
+	 */
+	flush_work(&dev->cmd_complete_work);
 }
 
 static struct sk_buff *port100_alloc_skb(const struct port100 *dev, unsigned int size)
diff --git a/drivers/nfc/st95hf/core.c b/drivers/nfc/st95hf/core.c
index dcc9e53815cae..e9131d521d0c9 100644
--- a/drivers/nfc/st95hf/core.c
+++ b/drivers/nfc/st95hf/core.c
@@ -856,9 +856,16 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 	kfree_skb(skb_resp);
 	wtx = false;
 	cb_arg->rats = false;
-	skb_resp = ERR_PTR(result);
-	/* call of callback with error */
-	cb_arg->complete_cb(stcontext->ddev, cb_arg->cb_usrarg, skb_resp);
+	/*
+	 * remove() frees the digital command before dropping rm_lock.
+	 * The completion argument is then gone; do not write it.
+	 */
+	if (!stcontext->nfcdev_free) {
+		skb_resp = ERR_PTR(result);
+		/* call of callback with error */
+		cb_arg->complete_cb(stcontext->ddev, cb_arg->cb_usrarg,
+				    skb_resp);
+	}
 	/* up the semaphore before returning */
 	up(&stcontext->exchange_lock);
 	mutex_unlock(&stcontext->rm_lock);
diff --git a/drivers/nfc/trf7970a.c b/drivers/nfc/trf7970a.c
index 001748d91ec1c..5d6166284aac1 100644
--- a/drivers/nfc/trf7970a.c
+++ b/drivers/nfc/trf7970a.c
@@ -649,9 +649,18 @@ static int trf7970a_mode_detect(struct trf7970a *trf, u8 *rf_tech)
 
 static void trf7970a_send_upstream(struct trf7970a *trf)
 {
+	if (!trf->cb_arg)
+		return;
+
 	dev_kfree_skb_any(trf->tx_skb);
 	trf->tx_skb = NULL;
 
+	/*
+	 * A timeout handler may already be running and waiting for trf->lock.
+	 * It must not deliver another completion after this one.
+	 */
+	trf->ignore_timeout = true;
+
 	if (trf->rx_skb && !IS_ERR(trf->rx_skb) && !trf->aborting)
 		print_hex_dump_debug("trf7970a rx data: ", DUMP_PREFIX_NONE,
 				     16, 1, trf->rx_skb->data, trf->rx_skb->len,
@@ -673,10 +682,14 @@ static void trf7970a_send_upstream(struct trf7970a *trf)
 	trf->cb(trf->ddev, trf->cb_arg, trf->rx_skb);
 
 	trf->rx_skb = NULL;
+	trf->cb_arg = NULL;
 }
 
 static void trf7970a_send_err_upstream(struct trf7970a *trf, int errno)
 {
+	if (!trf->cb_arg)
+		return;
+
 	dev_dbg(trf->dev, "Error - state: %d, errno: %d\n", trf->state, errno);
 
 	cancel_delayed_work(&trf->timeout_work);
@@ -687,6 +700,16 @@ static void trf7970a_send_err_upstream(struct trf7970a *trf, int errno)
 	trf7970a_send_upstream(trf);
 }
 
+static void trf7970a_clear_pending_cmd(struct trf7970a *trf)
+{
+	kfree_skb(trf->rx_skb);
+	trf->rx_skb = NULL;
+	/* tx_skb is the core-owned req; the caller frees it on error. */
+	trf->tx_skb = NULL;
+	trf->cb = NULL;
+	trf->cb_arg = NULL;
+}
+
 static int trf7970a_transmit(struct trf7970a *trf, struct sk_buff *skb,
 			     unsigned int len, const u8 *prefix,
 			     unsigned int prefix_len)
@@ -1030,12 +1053,16 @@ static void trf7970a_issue_eof(struct trf7970a *trf)
 	dev_dbg(trf->dev, "Issuing EOF\n");
 
 	ret = trf7970a_cmd(trf, TRF7970A_CMD_FIFO_RESET);
-	if (ret)
+	if (ret) {
 		trf7970a_send_err_upstream(trf, ret);
+		return;
+	}
 
 	ret = trf7970a_cmd(trf, TRF7970A_CMD_EOF);
-	if (ret)
+	if (ret) {
 		trf7970a_send_err_upstream(trf, ret);
+		return;
+	}
 
 	trf->state = TRF7970A_ST_WAIT_FOR_RX_DATA;
 
@@ -1510,6 +1537,8 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 			     nfc_digital_cmd_complete_t cb, void *arg)
 {
 	struct trf7970a *trf = nfc_digital_get_drvdata(ddev);
+	bool rx_allocated = false;
+	bool cmd_started = false;
 	u8 prefix[5];
 	unsigned int len;
 	int ret;
@@ -1546,6 +1575,7 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 			ret = -ENOMEM;
 			goto out_err;
 		}
+		rx_allocated = true;
 	}
 
 	if (trf->state == TRF7970A_ST_IDLE_RX_BLOCKED) {
@@ -1568,6 +1598,7 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 	trf->cb_arg = arg;
 	trf->timeout = timeout;
 	trf->ignore_timeout = false;
+	cmd_started = true;
 
 	len = skb->len;
 
@@ -1599,12 +1630,19 @@ static int trf7970a_send_cmd(struct nfc_digital_dev *ddev,
 		goto out_err;
 
 	ret = trf7970a_transmit(trf, skb, len, prefix, sizeof(prefix));
-	if (ret) {
+	if (ret)
+		goto out_err;
+
+	mutex_unlock(&trf->lock);
+	return 0;
+
+out_err:
+	if (cmd_started) {
+		trf7970a_clear_pending_cmd(trf);
+	} else if (rx_allocated) {
 		kfree_skb(trf->rx_skb);
 		trf->rx_skb = NULL;
 	}
-
-out_err:
 	mutex_unlock(&trf->lock);
 	return ret;
 }
@@ -1767,6 +1805,8 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 			       bool mode_detect)
 {
 	struct trf7970a *trf = nfc_digital_get_drvdata(ddev);
+	bool rx_allocated = false;
+	bool cmd_started = false;
 	int ret;
 
 	mutex_lock(&trf->lock);
@@ -1793,6 +1833,7 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 		ret = -ENOMEM;
 		goto out_err;
 	}
+	rx_allocated = true;
 
 	ret = trf7970a_write(trf, TRF7970A_RX_SPECIAL_SETTINGS,
 			     TRF7970A_RX_SPECIAL_SETTINGS_HBT |
@@ -1826,6 +1867,7 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 	trf->cb_arg = arg;
 	trf->timeout = timeout;
 	trf->ignore_timeout = false;
+	cmd_started = true;
 
 	ret = trf7970a_cmd(trf, TRF7970A_CMD_ENABLE_RX);
 	if (ret)
@@ -1836,7 +1878,16 @@ static int _trf7970a_tg_listen(struct nfc_digital_dev *ddev, u16 timeout,
 
 	schedule_delayed_work(&trf->timeout_work, msecs_to_jiffies(timeout));
 
+	mutex_unlock(&trf->lock);
+	return 0;
+
 out_err:
+	if (cmd_started) {
+		trf7970a_clear_pending_cmd(trf);
+	} else if (rx_allocated) {
+		kfree_skb(trf->rx_skb);
+		trf->rx_skb = NULL;
+	}
 	mutex_unlock(&trf->lock);
 	return ret;
 }
@@ -1903,7 +1954,6 @@ static void trf7970a_abort_cmd(struct nfc_digital_dev *ddev)
 		trf->aborting = true;
 		break;
 	case TRF7970A_ST_LISTENING:
-		trf->ignore_timeout = !cancel_delayed_work(&trf->timeout_work);
 		trf7970a_send_err_upstream(trf, -ECANCELED);
 		dev_dbg(trf->dev, "Abort process complete\n");
 		break;
@@ -2011,21 +2061,30 @@ static int trf7970a_startup(struct trf7970a *trf)
 
 static void trf7970a_shutdown(struct trf7970a *trf)
 {
-	switch (trf->state) {
-	case TRF7970A_ST_WAIT_FOR_TX_FIFO:
-	case TRF7970A_ST_WAIT_FOR_RX_DATA:
-	case TRF7970A_ST_WAIT_FOR_RX_DATA_CONT:
-	case TRF7970A_ST_WAIT_TO_ISSUE_EOF:
-	case TRF7970A_ST_LISTENING:
+	enum trf7970a_state saved_state = trf->state;
+
+	/*
+	 * A timeout handler may already be running and waiting for trf->lock.
+	 * It must not resurrect the device after shutdown, for example by
+	 * moving PWR_OFF back to IDLE and letting another command arm the
+	 * timeout again.
+	 */
+	trf->ignore_timeout = true;
+
+	/*
+	 * Complete a command that abort_cmd() left pending, including one
+	 * abandoned in RF_OFF/PWR_OFF after abort plus dev_down.  Otherwise
+	 * the digital queue stays blocked across suspend, and remove leaks
+	 * the command's skbs.
+	 */
+	if (trf->cb_arg)
 		trf7970a_send_err_upstream(trf, -ECANCELED);
-		fallthrough;
-	case TRF7970A_ST_IDLE:
-	case TRF7970A_ST_IDLE_RX_BLOCKED:
+
+	if (saved_state == TRF7970A_ST_RF_OFF ||
+	    saved_state == TRF7970A_ST_PWR_OFF)
+		trf->state = saved_state;
+	else
 		trf7970a_switch_rf_off(trf);
-		break;
-	default:
-		break;
-	}
 
 	pm_runtime_disable(trf->dev);
 	pm_runtime_set_suspended(trf->dev);
@@ -2229,6 +2288,13 @@ static void trf7970a_remove(struct spi_device *spi)
 
 	mutex_unlock(&trf->lock);
 
+	/*
+	 * shutdown() leaves the chip powered off, so no IRQ or command path
+	 * can arm the timeout again.  Wait for a handler that was already
+	 * running before unregister frees the commands it may complete.
+	 */
+	cancel_delayed_work_sync(&trf->timeout_work);
+
 	nfc_digital_unregister_device(trf->ddev);
 	nfc_digital_free_device(trf->ddev);
 
diff --git a/include/net/nfc/digital.h b/include/net/nfc/digital.h
index bb3e8fdc06929..ca6b96571a514 100644
--- a/include/net/nfc/digital.h
+++ b/include/net/nfc/digital.h
@@ -131,7 +131,15 @@ typedef void (*nfc_digital_cmd_complete_t)(struct nfc_digital_dev *ddev,
  * @switch_rf: Turns device radio on or off. The stack does not call explicitly
  *	switch_rf to turn the radio on. A call to in|tg_configure_hw must turn
  *	the device radio on.
- * @abort_cmd: Discard the last sent command.
+ * @abort_cmd: Discard the last sent command. When called from
+ *	nfc_digital_unregister_device(), the command is freed after this
+ *	returns, so the driver must ensure that no completion callback for
+ *	that command can run afterwards. The driver may do this in
+ *	abort_cmd() itself, or by serializing removal before calling
+ *	nfc_digital_unregister_device() (for example, by shutting the
+ *	device down and flushing its completion paths). Any completion
+ *	path started before that point must have finished before the
+ *	command is freed.
  *
  * Notes: Asynchronous functions have a timeout parameter. It is the driver
  *	responsibility to call the digital stack back through the
diff --git a/net/nfc/core.c b/net/nfc/core.c
index f521669293f05..af2c9bd1fadb8 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -1133,7 +1133,7 @@ int nfc_register_device(struct nfc_dev *dev)
 			dev->rfkill = NULL;
 		}
 	}
-	dev->shutting_down = false;
+	WRITE_ONCE(dev->shutting_down, false);
 	device_unlock(&dev->dev);
 
 	rc = nfc_genl_device_added(dev);
@@ -1167,7 +1167,7 @@ void nfc_unregister_rfkill(struct nfc_dev *dev)
 		rfk = dev->rfkill;
 		dev->rfkill = NULL;
 	}
-	dev->shutting_down = true;
+	WRITE_ONCE(dev->shutting_down, true);
 	device_unlock(&dev->dev);
 
 	if (rfk) {
diff --git a/net/nfc/digital_core.c b/net/nfc/digital_core.c
index 18236221d8988..619823807f878 100644
--- a/net/nfc/digital_core.c
+++ b/net/nfc/digital_core.c
@@ -162,7 +162,11 @@ static void digital_wq_cmd(struct work_struct *work)
 
 	cmd = list_first_entry_or_null(&ddev->cmd_queue, struct digital_cmd,
 				       queue);
-	if (!cmd || cmd->pending) {
+	/*
+	 * Unregister has already handed an in-flight command to the driver
+	 * and will free whatever is still queued. Do not submit another one.
+	 */
+	if (READ_ONCE(ddev->nfc_dev->shutting_down) || !cmd || cmd->pending) {
 		mutex_unlock(&ddev->cmd_lock);
 		return;
 	}
@@ -244,6 +248,11 @@ int digital_send_cmd(struct nfc_digital_dev *ddev, u8 cmd_type,
 	INIT_LIST_HEAD(&cmd->queue);
 
 	mutex_lock(&ddev->cmd_lock);
+	if (READ_ONCE(ddev->nfc_dev->shutting_down)) {
+		mutex_unlock(&ddev->cmd_lock);
+		kfree(cmd);
+		return -ENODEV;
+	}
 	list_add_tail(&cmd->queue, &ddev->cmd_queue);
 	mutex_unlock(&ddev->cmd_lock);
 
@@ -846,9 +855,32 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 	cancel_work_sync(&ddev->cmd_work);
 	cancel_work_sync(&ddev->cmd_complete_work);
 
+	/*
+	 * A command with pending set has been given to the driver as the
+	 * completion argument, so freeing it here would let a late
+	 * digital_send_cmd_complete() write cmd->resp into freed memory.
+	 * abort_cmd() or the driver's removal serialization must stop that
+	 * completion; the driver may schedule cmd_complete_work before it
+	 * returns, so drain both works again.
+	 */
+	digital_abort_cmd(ddev);
+	cancel_work_sync(&ddev->cmd_complete_work);
+	cancel_work_sync(&ddev->cmd_work);
+
 	list_for_each_entry_safe(cmd, n, &ddev->cmd_queue, queue) {
 		list_del(&cmd->queue);
 
+		/*
+		 * A command that was never submitted still owns its request.
+		 * A command whose completion work was cancelled above may
+		 * have a response that nobody consumed.
+		 */
+		if (!cmd->pending)
+			kfree_skb(cmd->req);
+
+		if (!IS_ERR_OR_NULL(cmd->resp))
+			kfree_skb(cmd->resp);
+
 		/* Call the command callback if any and pass it a ENODEV error.
 		 * This gives a chance to the command issuer to free any
 		 * allocated buffer.
-- 
2.56.1

