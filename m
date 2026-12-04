Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376296;
	b=IFrHVT9LRgKAywyI/So2OezAkASAj/3i+SsXhS8w8B0LJB2PEnjJhcwVtrZJKMtjKO1f
	 cbbfjDOLc4U8nFukXjFXVIfP8yQAhP1GcC08hwQvjVRzF/IS0rSRdtmxWEPYNzdIjHItq
	 8SZoq3vrQsyErEx2Z7bci4Q7Wg6mYR3064UVY2tPo2V4sAKDOVv6TXTfq//q4pz2CILoE
	 m4gUrozoCMeM4aolc/i5nzwhysfONuGPs8AZasN3rjEAeHa+0d9daPF3p1YKUGFnNzSMG
	 HrFovnSWpE8PxxvhI7WndzIv7Z8wz4qrR7qgQc2iZ3wRaNJSvMjBSvhuSswn4L4Dl+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376296;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CEOX0YGIzfw4/LT6adw9Mr5n58QxWi+j0iLVLIYQW14=;
	b=kK4tcav3+Qlo2MJ5uVh6Jnmd2l3I+4xNB4zU94r/nN/MLEuset1NeUSnSa8hzyvgxqfo
	 v0790QvKwRtr2w3S5StH98WtUwYohNY+usCc7FtGE7Cy0MzD3gOs99JlLvJXOpfv/GUgC
	 5QNINOaXiAp2dTOg+ik7k5PVB0gUA7nUZGqtQgpBLPiXdccomc5vfFGGHZkQjSqWXnZoV
	 gSpcbPJaOI5rReC8izibscctUIjWA0n+keQu/agA8n14Likf3+A8ni1Kacs+Q8KVxa4ks
	 UeidTC0BwYqEWx8YZMHBSLkwxEnCsUN6HwAE5/SIdVM5UU5QGjiYdCp3siunz1DuZAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=qm5DgrL7;
	arc=none smtp.remote-ip=51.250.60.162
Received: from forward102d.mail.yandex.net (forward102d.mail.yandex.net [51.250.60.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549D606A32D
	for <oe-linux-nfc@lists.linux.dev>; Fri,  4 Dec 2026 09:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C549D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=qm5DgrL7
Received: from mail-nwsmtp-smtp-production-main-27 (mail-nwsmtp-smtp-production-main-27.yp-c.yandex.net)
	by forward102d.mail.yandex.net (postfix) with ESMTPS id A274CC017D;
	Fri, 04 Dec 2026 12:24:49 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-27 with ESMTPSA id hOJUPPNZUKo0-i9kwiNGh;
	Fri, 04 Dec 2026 12:24:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796376289; bh=CEOX0YGIzfw4/LT6adw9Mr5n58QxWi+j0iLVLIYQW14=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=qm5DgrL7cbA/WSW6VCeJ8NmwLyuIO+rGiZiDQ5T2UuSPSUZwfnUOR3dEM2iEXIUFR
	 mmlXBbGh8/eNs675a2cz4E+IWA5oCs5e3R4/0fl1EZ/myIGvk1hKK4LefNr2VMg9Dk
	 9DHtywsKE7RIU9wlwKg5w3tBdt3ryJJFjIuhC5ho=
Authentication-Results: mail-nwsmtp-smtp-production-main-27; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: David Heidelberg <david@ixit.cz>
Cc: Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	oe-linux-nfc@lists.linux.dev,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Subject: [PATCH v2] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
Date: Fri,  4 Dec 2026 12:23:44 +0300
Message-ID: <20261204092344.1284322-1-dmantipov@yandex.ru>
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

