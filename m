Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939826;
	b=t3eeOKYEbKWd61l0gMNOQOwEpHGMifRIYoJwBXlVHnoURGEZsnQtfV09rDwYDb1RPAeO
	 ZX87om4gRRJvRZlGUKqii73R34gfqDdP8n0P1qBY5HSOJpWdfQtBP2gmalcJ8nespyVFU
	 PCRpmSqhIi/0teE4u8hbE5ZLST3l+LvNl9lR2uLMMBxa7FWsSdYBcZd5MeiZTWyQ4ZFRG
	 j4WT/LzgxSh6IQ908gNet6LaJ71mTmNCzIblg9uP+uYx7CE+RG40SoG4gRWD7therFdcL
	 QunS8QyWJhEyfCVe0brSPbDg6c0x0Wu63dUjF19RT/o3D1WO7AY/Up6p3b3WVwmEOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
	b=kiGihmvKd5NYGFxstTAzEfd4W9Lm+ZZ7NqA+YC8GdPf2qtSmfGavm3LBJS7R4sFtI6T1
	 Cv3oPX5DPFcTjQTbY5U36CpruB48H4moHnNUSs/Xwk88OzRyRzjaRUSyTE1befYRvJ85i
	 dTOW3nupb22Cadr4DcQETgUMh0BHkwnjgJwTt1lgsNBXJ0AdA8cFUgr0nTYKKxqhKJu6t
	 +VVpp/6HoCwkPPSApsQ4CazI/mYBB8JoK1NySUdGkBGBE/xMB0IXYVYsjQrwOkTctU/pP
	 2VYhR62xGU2wbx053Yw5HyZBM7ZpoPXBoX9MQf2RySIE33ZwLzvjlMAzvOfQTpt/BMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4G9zJWM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B111606A338
	for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 21:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B111606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4G9zJWM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49d611f6938so12893f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 13:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939825; x=1797544625; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
        b=T4G9zJWMdO6xWahBmpEx+fzR2JRHNk7JoVJYOkPT0P9Hcyco2U81rQyumnmhQ9Yxy+
         /kBbpX8fUWRXIQ7IAewQhqMGBXfyaNMitBwC1Z1Hsxz10lW8NjrIpoVT1HRpAsXVRNEO
         hgSHPcXjqxEMqUrO+4Ug1zDazlFkZWfQgzSBsq70lQLW1Y8Xr0MqPi5oGvTGp9ElkU8i
         eF5EmhJ7xcRSyXHqu5S2rrePPNplUCLULdDqJ5PqCbm/ikT5vG4ezxOwj0uBwYes3r3/
         Twu6PCqv+PhX6lpolyt7TiOyuxkBvMOPYRpfy6dBnYD1fgjs05oxwy1+eGbmLvIVQuwb
         lFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939825; x=1797544625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
        b=N1VItuB9LT1/67P1gw855m9cMW3NTgp4+e/x8klRJDBqlQMsf7QqazAXCrPM9KP5xf
         kbpbIksuSjUjkzysvHHcNEQJBg7kUpgh+duGxai5ks4GVnXKkoLoqfJHFlvhsTpF3KxS
         bcn1ux18MBLDy4FBAcDvob3mHulrZMeDQjWIDiIHEifdMqgNoyQbDbDpnd4Hn+Uxgg9R
         B0EQ3kmzpfimPIdoNqrLYyU1kvf/l9XGqqs0tK2YjCCqEKmhHAQezTWrKEA1wenuc8qk
         uJoIo02QfW/V1SCtd1rHsetY+xfTUXHJqa0XPfWTkmRFGIAmLSl4XVEIlksRHnma/SGU
         597w==
X-Forwarded-Encrypted: i=1; AL+hErE4YERLx/69FhnxOQYHmrrEX+mukYjKEY9hTQGsD/IsbGNsH+fUY0q2o6fpLQvhZ1FfC8l1dkIsGqEjP9U=@lists.linux.dev
X-Gm-Message-State: AB4q+uEBQ2I25fPZw1f6idTk7b8dsmYrXypgQjsemKaUNbmCN3V++ylh
	kYl8htXH80/nPjNSAIBYaIKrbnuutc51sKoe5YTAm8lwJmIEMNugWVbx
X-Gm-Gg: AZFdTZcuHdMG/qasNGj4OUmuCcPkM1sm1RQNCZ8UPEasFsyx7UFdEdxPSffEAkNEW/m
	SC+7HlD7i1VhnT1DS9qHsA+zB6n4RuJ6nBMMExaAJE5t/75dhK4fIkaV9p0BUCWiEhKo5d2DQS3
	gAdIPlRqq6SJBak7nNH2XWKnhuz6Gf9y/fW1pdqiJVh21AKtPvQTba6kdmiLAJyYs8hyqcZYq1B
	F7G/VTlvFeMg48CF9SNeJOM5QwtE264trysY9wm+ZmZZ4UIwy2KTcpDQ97DzrqwfMzp4oVW0bAV
	c+5eOMmGLLPTHbtLyFTxFzGsB0gkDzxfMaZ0eXl41qZRjmt6kOIE29yhotJEljiwO245+BNB0ME
	YqSjKfpgxcw1VUcD0vmv3gEAcfmkCnjoJXiMV4MdUZZLn2ly03DJdXFiGqQvadJZTFD3lgODOJX
	Z/eepfwRZMol1E4s0ZpuxvXtdP0PI7kvFCZk6k0guQFVzaj2XsBpUbTUMaQhgsSoa5ck9SbGXry
	OLYPb+paPb/GnHHw3/OpDw/rg/AwiLoQYzkGwRVWXSYhEbxBtQ1LoWeF2UZLqGGGwVRUQtN/gF9
	UV6pNFx6+PRKnuIGV3uc/2FCcm5Xa47cOkyWa8sJ65fXq4bmeAvF6QmWyybt9M5ixLq3K8Mzww=
	=
X-Received: by 2002:a05:6000:490e:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4e33e0d17b5mr886165f8f.4.1796939824726;
        Thu, 10 Dec 2026 13:57:04 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:04 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
Date: Fri, 11 Dec 2026 00:57:00 +0300
Message-ID: <20261210215701.55858-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
References: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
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
 drivers/nfc/nfcmrvl/usb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..6d4a3cb21d54 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
+	if (!drv_data->bulk_tx_ep) {
+		kfree_skb(skb);
 		return -ENODEV;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
+	if (!urb) {
+		kfree_skb(skb);
 		return -ENOMEM;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -254,6 +258,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
 	}
-- 
2.56.0

