Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110173;
	b=gMRCVIglkPPjcCVGNv65un17L86p0dfY84Fc/AxZsQ7fJp05Y7eIbiwdFPICvu+jLUo7
	 lVfuATCe9YzRvJSdO+VoSgNn2ObNTWfEsQ9K66ENCTRBNtoo8jtm5Cf2tVYjmVdA37gx2
	 aTGMcXHLCP0Z6K8J8uWKJOfjVvsQTXvLZaCQ612uY/d0Keur+S2RRUAOXkmGtmDJ/rqWK
	 tkQk/hnAXPoQ2ff90EkkaIajO+BMz4yYXjXA63PLmiwkZOdYvCOJ+Jjc8vbcOOgUGe/g9
	 1lMcmZ/Wt2HczFb2goSnaHPJCIRq2OBlff7sTwQXtipVnbJGOzaXznplttT6n4ckaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
	b=3qhnVYkeNIQFGunx1N1nk0idc0FWBCgXMGCMOwkVpsdrYdiE8tlDgha3bY04JF1IrCiK
	 JBB/Bmq8BK+E5SVPvazWGDLzi8crNQi6J2SLAkUCwOjmgBiKMjj7zN1D9cDuf3o5g7GJX
	 B/xkYZawwL6ZU+qo3zNudyZDEiDuYqkGb88bl+FNJ6PYefif07vdCehvfCqgiJl/0H0+/
	 x8ViYrbv7Q2v/R6GR/IQt7Dlss/bKolwCsioGCA895oWju7trnqnzVLOzajti5I3zJjRI
	 YLt62/6lt6oJPWO6qb3Uyvuzo4F6P9sAUNwEwCzTQCnYXoKPvUClSZMXz2m4wMjrQBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzXamse3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59168606A33B
	for <oe-linux-nfc@lists.linux.dev>; Tue,  1 Dec 2026 07:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59168606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzXamse3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso1025033f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 23:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110167; x=1796714967; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
        b=AzXamse3x3ycmZ848CNB80PDQzmhCgqeWUocrs/qYEqa6DjeYs1zXbwSLYT6wjXc6B
         RbrTVwBYa+aB26X+ZogWzUVXuDJoSvjfs+8uuvBDyIDYoRzEWfh2uNxsJhauNK4gsM4d
         rJwxRsJW1/A7wcTEnXqHIZQlgJfyZBSxnEjkrI6uuhivkn49NYAsD9gmKpGSdD5d+gUe
         7ZdFaNYhrEWWFU9q4n4Ysked5qbBp5wcO/ViGL4vEs4ivPZNpIfOzf+R4jpokGkIYn2I
         7X857t22XlMMKabhV/z7jiiJl9sbL1xYWle/MjjhxwMrYCHpISVokPLotVioUyhGAiDv
         OmWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110167; x=1796714967;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
        b=LzfvP/IG/l0R1G4d25BF/MaGJSMwmLwMaVCSV85NGI5N8onf0FgUOLNPwuJxT+qvdP
         EBXMQOckwn4aLVC6NnPvgmJzWxPkaOhSRYGrkGZuRTubkgCNcvCHsdhaxDmX3xAQVVMS
         uHw/i/yU70SbslDYpKwqcJiwX6D5/SiXqs8mF+MlDyyh/fto6pQU5xP7FG0yANZl4DKy
         BDwspyFWoEYjCubkput15PfunesKFj51re6izIkutKSgRZln5XmmlHmXMTt2LkbB4S2b
         Gye8FsqzqLAYjk73HTzPEvAKKuYc502AQhnFIoPhftjRO9uaurq0ZozI9BHNpPIr3sBx
         0OzQ==
X-Forwarded-Encrypted: i=1; AL+hErFQmqKVb6dQUiMuw2PZTQTpw8+72tIiDFNvU9aEwJ42vtWRYqYBomJsIPQDP3/6bM2pnJ3+KOwxuEcbpQI=@lists.linux.dev
X-Gm-Message-State: APuU4Z87oahBKkJVJ9InCqNBZp5u59sH3QJqiCDJJVIaWMknu7GMsdBf
	Gws0KV2usE0CR6gAtEL//FIfJd74MopWMTRkstBk5TFOq+v6P6+VsC9t
X-Gm-Gg: AZFdTZczNBfMa1lAFfPQKBNUwJKlfOannyytFXbQfa+c8bKa2XAb/LVNfwsk6A2WgXt
	G0aablUuLyxYvZwqtDQ0Z8KD6w4QsQv43c+IE2C/0Tba+3nrHByze15ptgsruak2nYWPl2b/DYL
	Bfi5mskIBn0TsfC1yOSEHEKoSJl/wW1DDEG9QZio3GdKWSIVCacRsYtdYGLkwxAis+xWywaFsD7
	WvcEjFB4/WURDp0vteIf15MYYFZrJjsbh9s4GoOvHr//8VGEnp4c2QR+MmyMB+BQy3SVJveK2yG
	YU0iMbTKZLCnzly7EbejJW26SQjlstsL+GYjtudKjOD9BQY2pfNT/4fF1FvTRmhVjOOxNIpoPIl
	4kWFB8Piw/vyzRvis2uUQNynRm8j2ynWwdrILqWCq4H38TEoZZXbgVl+NJNrSd+/os+JSvl9MKG
	C5lU8qBHtj1wj9xzqUPcJR5Wfah3U1Wb/UGbxgX/oL/F+VWMF6W8YFTmr1SjusdjYdGjd5Vl3cz
	IyZ/uZuDLch4b41A/rohZ2a62TD4Pz6dODRWTCKwHQ8xoCoKWI8Lwntf7xlD5GaMc95bI8SinZ0
	iyxqZ8X1+vmDTRNh33lwkSuxJu0WsbF2plasszseXd5Esz5WSyJovybRjlGSQwsJgKQ=
X-Received: by 2002:a05:6000:2f87:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4abaae41e22mr71023730f8f.1.1796110166637;
        Mon, 30 Nov 2026 23:29:26 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm58213438f8f.46.2026.11.30.23.29.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:29:26 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Tue,  1 Dec 2026 10:29:22 +0300
Message-ID: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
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
nfcmrvl_play_deferred().

Compile tested only, with W=1 and sparse; I do not have the hardware.
The same fix in btusb was verified on a ThinkPad T480 with kmemleak.

Claude Code pointed out that this driver shares the btusb leak. I wrote
the fix.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Fixes: 8a4d480702b7 ("nfc: nfcmrvl: Fix memory leak in nfcmrvl_play_deferred")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c7f2afe00..3944f0307 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -162,6 +162,18 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	kfree_skb(skb);
 }
 
+static void nfcmrvl_free_deferred(struct nfcmrvl_usb_drv_data *drv_data)
+{
+	struct urb *urb;
+
+	/* Deferred URBs were never submitted, so their completion won't run. */
+	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
+		kfree(urb->setup_packet);
+		kfree_skb(urb->context);
+		usb_free_urb(urb);
+	}
+}
+
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
@@ -212,7 +224,7 @@ static int nfcmrvl_usb_nci_close(struct nfcmrvl_private *priv)
 	usb_autopm_put_interface(drv_data->intf);
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 	return 0;
 }
 
@@ -380,6 +392,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 		err = usb_submit_urb(urb, GFP_ATOMIC);
 		if (err) {
 			kfree(urb->setup_packet);
+			kfree_skb(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
@@ -390,10 +403,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 	}
 
 	/* Cleanup the rest deferred urbs. */
-	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
-		kfree(urb->setup_packet);
-		usb_free_urb(urb);
-	}
+	nfcmrvl_free_deferred(drv_data);
 }
 
 static int nfcmrvl_resume(struct usb_interface *intf)
@@ -427,7 +437,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	return 0;
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 done:
 	spin_lock_irq(&drv_data->txlock);
 	clear_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags);
-- 
2.56.0

