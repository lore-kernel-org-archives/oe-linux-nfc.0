Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523509;
	b=hKVn0raqgCKfuMJoYVTGjhaQp51W1dbEdtQM/7GId34acwwyVHzdI/POSpL2fk7ZXgYI
	 Enw4P2oFLJ+A4NmZB1YrnXfv4bASdjwHT+f/52yaneKhsD2WDJBV/mmVaub89jVewyMhP
	 bdU1WwLWjIz3O0tmN1r+JFdE9I8Cv3oGJLb0LEUfH4Q3tH9qGV8QT4aS8cP6K++p51hCe
	 Z3/K/ITaiOkByVkSfiXouc0wd8Sd/Eywr6tOnasYWMMDA186kjmJBlPm5lJkR26Q7TnjU
	 J8WBJbkOWuwPWm+fMsUuWwB0HxLu4kDXnePN/UopN06i8YPuhbTSJViNdpKY18bPOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
	b=5Y9eW03OTaH4cyTp07GUHBNzipD9F9dekP/J7pBy+75mu2DW9yeMlb8VOyj+cYFFkbTx
	 BiHvFgqQ/UdSlQwKwfDBqajOCD6qTD3BQXdCU50Aq0sdrLiE0ZAn0qrlaxE7GJshSEiQa
	 IbDIkuJWn0tiN1Zrf/0DoT7X1Mm9X/PE9ZUZN6jLUmCVaXbv2rJsKlS/CptqxULbZfwJY
	 wzVMU1EJgJsKIf1E8Jm2Il8BfXcImRn9FUSwXpANFZKuZw6rMqTWllonlMo3+hhJ2b4zg
	 c0MSUvQZJL9tYaOZvHu4xY1m4U8xY9t5KWpNDmijOYqDGIEqmMV56b7YvYWIyUhdjmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIJBmjw7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD6E606B7C1
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD6E606B7C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dIJBmjw7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4e8d74d9b51so103219f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 08:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523507; x=1798128307; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
        b=dIJBmjw7XEBNkc3OzIjWTNzQWQ9A6QsPqOhON9sUtiScYw+q25rxjAoFr3wewAfkv+
         Ut+3InXoBqMbFBXn0XohZ+tDLiNB1uvUhp1TP2Q6pIRsHmYIJyDZC4HAvEn9n0gf4vZ5
         8bZo9DpzJm0vIWQ/rFgFEjXBsefowmE5+vKXRHr0u1JwvOhyHqiwlITKWivl/qv7mhGX
         6NTCx/R/iFezbBtSaIE/6wTpZaD26cMKlaVmHP39C2k5KaA1yblNNOZ5b3EseGT1cKbT
         qfEXlTiGBxM7a2K8yAIvTSWhDRmMvKltvEBYGLzGmTSJDTfwWYPwdfo2kK54iCXmNLYH
         Ovew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523507; x=1798128307;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
        b=q+KQuzhSLOH3+8shJNg3hE8A7wIKXOiiwzxT9ObTDgkp6qxwediGenlqtpTDXxD2pd
         c0t1JbUM+LliIfZgl8hmzZ4oE75PwmDSto1bPaQ8vJ1BUWbAYgmqPISphElIoL11/+dY
         /uyQOMF7P+j2Q+7snnMVq2Pp1A7Bcy8POfOFBFgKRQ21g5ixGt2Fs+9NRCVsZQSDbAAr
         +KzhEfBp9K1FZOVc29oL3Giel4Fr/eWuhsPoCSO61MXHsNy0dn4DQHIZeYMCRulEbttD
         VsAwIMfnOjGAE1qqsOBwSvpRNDfLBXcXo1Lrt8xhxJXbj7quk83qH5nVZgIaWVoBGGK8
         qLxw==
X-Forwarded-Encrypted: i=1; AL+hErEtrSV3L74T9V/ViYhzSPlwVjyRCEuvyJiAgpioJjajZVgvU3WKc1eUXUD9GOhHQsQBZUTrZQnd5APzRjw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGm9tiHeeJ5gbpS8a4anwOMOhKEiSqUHW/JWGsttZ9+IdFXL5fr
	46fLxBKUQt3SE6w8fL0qp4C0qVD/zX5RSxvFEwh7YRzobL/kVVuqYBUvYeaYTYEiM+c=
X-Gm-Gg: AZFdTZdR7TktCX+w0exmRkWMtlwxouwD02XarCYYfA+sKisA438P9ZZ5qCCVirbFfvr
	ImyK5+rRAk7icdusd8aNGSPdSOBB5l6W6MsVjD+DgO0CnhbtfTzAVMfU9tZm2CfwQ5PGJKzJ8OE
	nOdRFLtBt900iOCyrWc2/D1V1uudJ05kVKlhVn/3KOZmGK4VcGJ8ULI9nJRAanrr4ATiQQdcExv
	8X/Kh19+4tGFseA12WIpD1MC2xBq2KcW5X69LOxqjxxAbas5LUWaV2plr+PFHq0cyoBUSrQ7MIY
	hyM3Gh4WpDPQL5gOb1e9t5m/6fenrxPKvgMW3Jg7KtOcKvyGtYL+2P3vEY1+WQ0QS1y3aQaMGZm
	WezziECGdmKA5TMidq1TOZQsTVd0TEUD20uC8ZnY4Ls3LP+CWxuOMrIdk5xP5ey/4R4hYxqWaWi
	0pRr/WE55jeKtZw+PGl/cyTPiMcNFFxURP60RrsJo0Q/J73oz69TDuih9DLm4WgVqzVIwJ5jFYs
	Vp1BdrFmJnfhsrKvXnnqaIS+S+ve6XdBHBHLjB1WjC2igWNt0YQXkHXaJgu4BoKZIc3jyMsbFsJ
	8+hPDMap7UfoUEBuNSfuIzKkpFv1enyVW9k1syeLa01co3rXfPUbkzPVe2NcNRy3WCA5dTcUrOx
	K99DjSzAmrA==
X-Received: by 2002:a05:6000:2410:b0:4eb:f2c0:1d49 with SMTP id ffacd0b85a97d-4ec1b02ec9bmr4379104f8f.2.1797523506511;
        Thu, 17 Dec 2026 08:05:06 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:06 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net-next v2 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
Date: Thu, 17 Dec 2026 19:04:59 +0300
Message-ID: <20261217160500.27476-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
References: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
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

The NCI core hands the skb to the driver's send callback and does not
touch it again, also when the callback fails. nfcmrvl_i2c_nci_send()
frees the skb on its error paths for this reason.

nfcmrvl_usb_nci_send() returns an error without freeing the skb in
three places: when there is no bulk TX endpoint, when usb_alloc_urb()
fails, and when usb_submit_urb() fails. In the last case the URB never
completes, so nfcmrvl_tx_complete(), which normally frees the skb,
does not run either. The skb is leaked in all three cases.

Free the skb with kfree_skb() on these paths. The function is only
called from the NCI TX and command work and from the firmware download
work, so it runs in process context.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..3a1aba39c592 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
-		return -ENODEV;
+	if (!drv_data->bulk_tx_ep) {
+		err = -ENODEV;
+		goto err_kfree_skb;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
-		return -ENOMEM;
+	if (!urb) {
+		err = -ENOMEM;
+		goto err_kfree_skb;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -241,7 +245,6 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	if (err) {
 		usb_anchor_urb(urb, &drv_data->deferred);
 		schedule_work(&drv_data->waker);
-		err = 0;
 		goto done;
 	}
 
@@ -254,12 +257,19 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
-	} else {
-		usb_mark_last_busy(drv_data->udev);
+		goto err_usb_free_urb;
 	}
 
+	usb_mark_last_busy(drv_data->udev);
+
 done:
 	usb_free_urb(urb);
+	return 0;
+
+err_usb_free_urb:
+	usb_free_urb(urb);
+err_kfree_skb:
+	kfree_skb(skb);
 	return err;
 }
 
-- 
2.56.0

