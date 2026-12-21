Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861519;
	b=I/X4tbTTzp246ag0qsgfiptZDBvXcY0ZuGBRAJEROcQu+J6X+lzUtadMCDjLqgGAvBv8
	 lRRf/I8lAuK+6FJb4XhJfZx6AEQmPIvbhMK+fiW9My2mOOk1DSKZl7zHywcQZXsuaYeRS
	 Mkv1ZcowDnsW0XgVMgmHQ3Ibsa1kle9IS7MJ+R3uTX7zJoAPIDMpONADvXsVr7azku+wB
	 o+499Friw7th6ccPRRBMb4igFwW9vkRuGK8FLXU3dJpTiigsh0mIhUo6R9NBXvq75Fp+V
	 0zYZMSXMdqLfhH802SmJ8DDsqF9rog392VjCcDMcf39v2CKwVspiCttGOF4Q+Oq1RcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861519;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CEOX0YGIzfw4/LT6adw9Mr5n58QxWi+j0iLVLIYQW14=;
	b=k2aphpHbl0/Wqdr6SlfHyckUBPL8WncMSdtA0AjJqS5L/MSaZPbS9schbDMbtfohtNse
	 Q7m4nuyWq8gDkINwZcZjN8R//IFBjezFUWv9x6fxF8Yr+/WC9oM048KbvwTsZy4yZdIuO
	 7GC58ESAWD5s/kpRitzJn0WOdFfw1lyBHmKa8p538z8utr6vuFf44qHcpCDUjXWpI+Y9g
	 BYjGRcpLVmcxbFjEeaD2X581+4v7uj9xvxdT/R+ynlJzuSbuqjmJiwhz7FLdnP431DTwp
	 mQXD93eWVEaMXtNiYxSDhpT/pj7CSwSXu5ESUVTNWNt4DbFN51DbuzQaV/uldbc3/gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=VsbYLD0q;
	arc=none smtp.remote-ip=93.77.172.65
Received: from forward101e.mail.yandex.net (forward101e.mail.yandex.net [93.77.172.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B60D606A686
	for <oe-linux-nfc@lists.linux.dev>; Mon, 21 Dec 2026 13:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B60D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=VsbYLD0q
Received: from mail-nwsmtp-smtp-production-main-85 (unknown)
	by forward101e.mail.yandex.net (postfix) with ESMTPS id F286510116B;
	Mon, 21 Dec 2026 16:58:26 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-85 with ESMTPSA id KweUFEmeTiE0-cWJ32wZ4;
	Mon, 21 Dec 2026 16:58:25 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797861505; bh=CEOX0YGIzfw4/LT6adw9Mr5n58QxWi+j0iLVLIYQW14=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=VsbYLD0qy7AdX5NcdiDhXTKfaYJFtD/P+IgoQhiYN5wttqjA5w/fcVN9nnJi8w+eh
	 AseQgwqRBb+8BXcU1GBhl66rE9e6mt29t0BAxuUlvsPdutpWJsgr2XfCOPxKYWc1V8
	 aTUNfgRWN1E38rY2d0faa9+4293ceLOKZoIzIlCI=
Authentication-Results: mail-nwsmtp-smtp-production-main-85; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: David Heidelberg <david@ixit.cz>
Cc: Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	oe-linux-nfc@lists.linux.dev,
	lvc-project@linuxtesting.org,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Subject: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
Date: Mon, 21 Dec 2026 16:57:56 +0300
Message-ID: <20261221135756.427301-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

In nfcmrvl_usb_nci_send(), an absence of bulk endpoint or urb
allocation/submission failure means that nfcmrvl_tx_complete()
completion handler is never called and so context skb is never
freed. Fix this leak by using kfree_skb() on error, and adjust
nfcmrvl_tx_complete() to use the convenient consume_skb() to
denote successful completion as well. To simplify the whole
thing, drop nfcmrvl_inc_tx() and embed critical section in
nfcmrvl_usb_nci_send() itself, thus making sure that in-flight
counter is incremented only if usb_submit_urb() has succeeded.

Reported-by: syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6ff33f5523299c56d363
Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v2: drop nfcmrvl_inc_tx() and handle all errors in nfcmrvl_usb_nci_send()
---
 drivers/nfc/nfcmrvl/usb.c | 44 ++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..383b6d1385d0 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -39,20 +39,6 @@ struct nfcmrvl_usb_drv_data {
 	struct nfcmrvl_private *priv;
 };
 
-static int nfcmrvl_inc_tx(struct nfcmrvl_usb_drv_data *drv_data)
-{
-	unsigned long flags;
-	int rv;
-
-	spin_lock_irqsave(&drv_data->txlock, flags);
-	rv = test_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags);
-	if (!rv)
-		drv_data->tx_in_flight++;
-	spin_unlock_irqrestore(&drv_data->txlock, flags);
-
-	return rv;
-}
-
 static void nfcmrvl_bulk_complete(struct urb *urb)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = urb->context;
@@ -159,7 +145,7 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	spin_unlock_irqrestore(&drv_data->txlock, flags);
 
 	kfree(urb->setup_packet);
-	kfree_skb(skb);
+	consume_skb(skb);
 }
 
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
@@ -220,16 +206,21 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				struct sk_buff *skb)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
-	struct urb *urb;
+	struct urb *urb = NULL;
+	unsigned long flags;
 	unsigned int pipe;
-	int err;
+	int err = 0;
 
-	if (!drv_data->bulk_tx_ep)
-		return -ENODEV;
+	if (!drv_data->bulk_tx_ep) {
+		err = -ENODEV;
+		goto done;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
-		return -ENOMEM;
+	if (!urb) {
+		err = -ENOMEM;
+		goto done;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -237,11 +228,12 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	usb_fill_bulk_urb(urb, drv_data->udev, pipe, skb->data, skb->len,
 			  nfcmrvl_tx_complete, skb);
 
-	err = nfcmrvl_inc_tx(drv_data);
-	if (err) {
+	spin_lock_irqsave(&drv_data->txlock, flags);
+
+	if (test_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags)) {
 		usb_anchor_urb(urb, &drv_data->deferred);
 		schedule_work(&drv_data->waker);
-		err = 0;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		goto done;
 	}
 
@@ -255,10 +247,14 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
 	} else {
+		drv_data->tx_in_flight++;
 		usb_mark_last_busy(drv_data->udev);
 	}
 
+	spin_unlock_irqrestore(&drv_data->txlock, flags);
 done:
+	if (err)
+		kfree_skb(skb);
 	usb_free_urb(urb);
 	return err;
 }
-- 
2.56.1

