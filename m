Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632147;
	b=RcZynK+135jvS40H3OSmkSvKxziFH7PRFYdwZ2UXnqoBiamxFW4Bh3cqcIV5Q8K7kNRG
	 UcqlGUDLYGjnJdi0k6QAij/wbrzRCRp4/n41y7zFuGSl8b+iGgZC+U817c1LrfLu+klHV
	 JNKif6w+huvM4IA8QO3XwIKXezqNLoIwlNQ5SyxdxYdLlEeExE8T5sFub45mtXCDQXtv7
	 kuhoSyaeVAFPHj954tr/uStle+fRa5oJF7Ygzmuh4k3w9M5JsRmZS4ANVd7oqmpdwy728
	 PEJERwKyB3AHWRbptLaq+FbU6PtoCH9/QwUmYnAN8N3JoHRHShAfy2RM4n/KGJBSPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Sud7zSIWZNeXto6CQf7SD4ifa8QpKIO2xz24m3x8qE=;
	b=s51ZHfS5S654d9z5DUr6x2L23vIP9ffdc9fcLVU81aseU6QT4evOPI2ljCeR341B/IYO
	 Ir8cWAXvBxkK0yf/gXdKFfjmz+mIMp9FRfAGn4nWUves05F20dbf3FF32HwP7m/pqLxY6
	 dspKLT0bBBdmQwIjYiIRkd/2yX0fojncD0TtMMcHbsb8vowvgHRP+ZkkN5IO1t2cQ2fp1
	 w7rEL+6muG7RyUa3zJ9KBKh4Q5LTHPKfTNW6JNV4pcUDTbgV4XsCaGY0S+caCBvkKtgjV
	 Lzxnnef88znjAPlu10A7QiFfpeM8FmNifL4ZX08WPV0xCTQ3wLLc6xrbu+BIcHlzizA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sc6KqwTm;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108EB606A31F
	for <oe-linux-nfc@lists.linux.dev>; Mon,  7 Dec 2026 08:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sc6KqwTm
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48ff6bd58b8so238003f8f.2
        for <oe-linux-nfc@lists.linux.dev>; Mon, 07 Dec 2026 00:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632145; x=1797236945; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Sud7zSIWZNeXto6CQf7SD4ifa8QpKIO2xz24m3x8qE=;
        b=sc6KqwTmt4x18ZwNwlgOnYRhbJAPSjd01CIPPU9jrVtLAUNsGUfzeSXaXfpCnzmqOm
         9n4LHNMches6gnx/mPefgThGpAzUccK9V+CYlXN1qVGFs3zQpJfjPQJCvIiSdRQxa5mq
         ny7rav8hyPQ7me5YOStreUftCKV9N/t/JShe/1DiVEmT/sCfRiMjEeROX1PiNqTRZ5db
         jgtqBw9xxYB/s3WI93TaHgMqBTgyE2fp/1xSx84stQk3JdzroLYhwFVLk+g1O7Bt5P+d
         rIOooO39uLL+Ay5vrnKcJRLu9wc3qn4NqGd9AawGP9uxDqvm9VTPKW54LG0JP1rI8hlx
         pYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632145; x=1797236945;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Sud7zSIWZNeXto6CQf7SD4ifa8QpKIO2xz24m3x8qE=;
        b=dG7U+Au8tYdBSLb0P6RLsjoZG/8sz1Zg2qSPPHyzBXrGH3GFcffO2x6rPjqAcTHJ1f
         KqN//CePeepcqVrDu4WaEIagm7K8yg1S3oQDFMgw0rC+dLQlx7DgLWCcPDImopZySNPn
         3Ipsm3UCzS6iERCElV1Y5iLxx3OS5njAma/UNAaav89SKICwPS7YjWMqox8h6bnt48g6
         3grrQgpEXbGRxe5/lY36ExHrtdeJ1y1Yji1z8+qT1RNrF6xYSAaNM3dqX+KVx6eX0sTU
         b1DfjTn58ruhRDM5Zjkyxq77sJOPz0jwjlJpzc9cS+GeEGJ7H0XuGnA5rUuEMbBSc4aL
         gw+g==
X-Forwarded-Encrypted: i=1; AL+hErE9S1bTnzcsSQrY+BKOFld6BuiKeHSy1naE6qrF04xFNh5PNMInAwmqHrZiV39LMQkdsFhN3CuKxfCUmNo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+u4AG8zwzxit5zY0wnq7f0713pSLswEy93r1NoYIBW6ywW0HcR
	08G56UdUqP29Qfuk3NvRj2ONuUFXYEjRSHVe0dpPGlG0lOTS1QFSEuSlpDnV5Vi4
X-Gm-Gg: AZFdTZeQ7XQ1BKm2w+ya+7/paMmOScXfo4gTeDmgbtKYDFQsuRQp1UUPLi3lC55yq8t
	krLyV53gXeL4B8hTRQ7UehHE4LoAU3pvR/4nXEKU38fQ3sLa2FGzhiGRPH0UdJLaC01HZpcMcNT
	hZO+fowq+uiRzWM/DQDRlu+1h1wnbjtFWKZeZGZGB4hEwGAsPmbaFyYZaP/9Be1GdtcadUme2SE
	mSuGczYw0qvzfVbc3Jsn3+Z44zFmQoWOzP6IRAyx3p9L/f2IfwtN1Rg7EQOAE58hMEDZ8c2KMDl
	R+SBzF6Brlh4XFlfF93JbW/6DjM5846nA0moSPFF+SCs+PFwBU+tgbX6X9UUE8IbVk3JZ4330b3
	sdhQUqUDK0NkhrZ4o0WafTNeWbrCx8u+s4NQZTjrNCwQQ/rLCW0EQ/yimeAE2JVTd16KjPK3nKR
	At6J28UopSvAYbx2Bzk4ty94LsoKQIlG76j9INlhFzwogUoEltK1H2Sqi1pwrO8O3iBdNlW2nA4
	oaZArRRF8hr1bWDfbgjanQdoIia5fhsEB91rVG4U6JPws7I7c1k4FsYy8K6oLgE8Rj7IW9WKn/6
	XGjNcU3ob73dr2STra3fNulspZ0Abvm2BMUpX/Vr6Zi+1BuPEPC9th3C+QXlQ3Ar+1aPqrtt75y
	E7ngSb+KMdAwUuFACaA==
X-Received: by 2002:a7b:ce82:0:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bbf101fabamr93250145e9.0.1796632145496;
        Mon, 07 Dec 2026 00:29:05 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm278104335e9.11.2026.12.07.00.29.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:29:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net v2] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Mon,  7 Dec 2026 11:29:01 +0300
Message-ID: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

While the device is suspended, nfcmrvl_usb_nci_send() does not submit
TX URBs but anchors them on drv_data->deferred, so that
nfcmrvl_play_deferred() submits them on resume. Until then the driver
owns the skb in urb->context, which is normally freed by
nfcmrvl_tx_complete().

When these URBs are dropped instead of submitted, only the URB itself
is freed:

 - nfcmrvl_usb_nci_close() and the failed path of nfcmrvl_resume()
   discard them with usb_scuttle_anchored_urbs(), leaking the skb.
 - nfcmrvl_play_deferred() frees the setup packet but not the skb,
   both when usb_submit_urb() fails and for the URBs left on the
   anchor after that.

This driver was based on btusb and has the same leak that was fixed
there by "Bluetooth: btusb: free skb and setup packet of deferred TX
URBs" (in bluetooth-next). Commit 8a4d480702b7 ("nfc: nfcmrvl: Fix
memory leak in nfcmrvl_play_deferred") already ported the earlier btusb
play_deferred() fix to this driver, without the skb.

Add nfcmrvl_free_deferred(), which frees the setup packet, the skb and
the URB of every URB on the deferred anchor, and use it in
nfcmrvl_usb_nci_close(), nfcmrvl_resume() and nfcmrvl_play_deferred().
Also free the skb when usb_submit_urb() fails in
nfcmrvl_play_deferred(). nfcmrvl_resume() calls nfcmrvl_play_deferred()
with interrupts disabled, so free the skbs with dev_kfree_skb_any().

Compile tested only, with W=1 and sparse; I do not have the hardware.
The same fix in btusb was verified on a ThinkPad T480 with kmemleak.

Claude Code pointed out that this driver shares the btusb leak. I wrote
the fix.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Fixes: 8a4d480702b7 ("nfc: nfcmrvl: Fix memory leak in nfcmrvl_play_deferred")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
v2:
- Use dev_kfree_skb_any() instead of kfree_skb(), as nfcmrvl_resume()
  calls nfcmrvl_play_deferred() with interrupts disabled (Sashiko review).
- v1: https://lore.kernel.org/netdev/20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com/

 drivers/nfc/nfcmrvl/usb.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c7f2afe00..279601c66 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/module.h>
+#include <linux/netdevice.h>
 #include <linux/usb.h>
 #include <linux/nfc.h>
 #include <net/nfc/nci.h>
@@ -162,6 +163,18 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	kfree_skb(skb);
 }
 
+static void nfcmrvl_free_deferred(struct nfcmrvl_usb_drv_data *drv_data)
+{
+	struct urb *urb;
+
+	/* Deferred URBs were never submitted, so their completion won't run. */
+	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
+		kfree(urb->setup_packet);
+		dev_kfree_skb_any(urb->context);
+		usb_free_urb(urb);
+	}
+}
+
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
@@ -212,7 +225,7 @@ static int nfcmrvl_usb_nci_close(struct nfcmrvl_private *priv)
 	usb_autopm_put_interface(drv_data->intf);
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 	return 0;
 }
 
@@ -380,6 +393,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 		err = usb_submit_urb(urb, GFP_ATOMIC);
 		if (err) {
 			kfree(urb->setup_packet);
+			dev_kfree_skb_any(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
@@ -390,10 +404,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 	}
 
 	/* Cleanup the rest deferred urbs. */
-	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
-		kfree(urb->setup_packet);
-		usb_free_urb(urb);
-	}
+	nfcmrvl_free_deferred(drv_data);
 }
 
 static int nfcmrvl_resume(struct usb_interface *intf)
@@ -427,7 +438,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	return 0;
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 done:
 	spin_lock_irq(&drv_data->txlock);
 	clear_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags);
-- 
2.56.0

