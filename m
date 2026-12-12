Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110721;
	b=tyttdZ5Hf3Z6hmE5iJHbKSKUZDC/v5GNAiMIJJ7QN2PUTDriOLYHUEekxMZQ/r5jfCc/
	 T3yJ/8g2KV50XxeIj2AKJdBeYOfASMbnz7x3xEGakowOVdN6w0ek0zQu1D1yUx7Bgppkm
	 +Rjrj7eEkZbL9/hzyEpBhBYq9kLsLVchIFRsF5RqU6Qv9ZM+xS0kLyv7qDBn7lAzNNV/1
	 56b5btCCJ79uZx8JyH34vYx9+cz6swVY927uYqk++YuCO/MpF9W/LRyfsy4a33LLKer2L
	 y6Ba6evhS5kTCRdZDIgVAJnQq3z47RRGj9XVVzsZ37vhgQatlLrkykqc77oDm0nkysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
	b=PioPlUaWuByx3t8E7fH5YvAUg/wUR4ZJPcTY75EHzmTn8sp/31Hi8+0PSWeSE1IL+7vP
	 NY/8bBH7CtkT5mik2r7tOTCwwlwKC+hVApMhTPaK2PB7vi9M+CCHIv/3UlR1Ck+/LiSCV
	 6RNh8V5sUg5bctWxkJs6mUmM0yUPTKy4ENCKfKJgkV3ySSZv99wXtVhUboODWhVlENrMS
	 zTWcTdCrsaopIITDQP3YfPq/1xYwJ49OlB9vbnwEE1v7zaLZ2NpenPuILH8Xk6RhlGt3H
	 L5EwtI1Us4XsgoSLXi8Chhr35rOMmK8YhNztxtc62DukRbV1NQDV0KNLvt3WIB5HO2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhFjVJtT;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87B8606A31A
	for <oe-linux-nfc@lists.linux.dev>; Sat, 12 Dec 2026 21:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhFjVJtT
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so1011105e9.2
        for <oe-linux-nfc@lists.linux.dev>; Sat, 12 Dec 2026 13:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110719; x=1797715519; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
        b=QhFjVJtT5fVFlCi4uRNIcc9rfmAr5yba/cRhqGiea9/4qRRhhOP3uqSyYVn+nhj200
         XMl62fVJibnXmFARLUPGIdPWlcmet+9huTIcnId8bi7xKjrR2cNebjXNO6gc5PACNSAZ
         aiRF5P37wDCAne/atbX2CtnFN+qK4btKuvCnUJPldsjnhmLalYHQnv8RdXWXaArlI6LW
         JqxJufqAk16OxroR9iW9BzT5kwZEsB6wY3q4g0bUF4z3ttvjPB96goxYKMs7aJiOU3Wq
         rlA+qqZBIPcKa/KFYy7Ue9QBPe54qGecMZWfXYHvP+wzGiVvYYNCMUH+UWfndxL/bloi
         EINA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110719; x=1797715519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
        b=kPgxPqXUYAdLD0LOvNM5R3pZhho1wvt/Jd54QgoHCxvxGh2st/hZl24yZEYbmuG5kq
         XLQvaGt0AXlRRJS4fSyFVTQ2ZmHVm3eXK3DNdYZW9zdU39mOgGuwFzfr+PGk/oE9lQ//
         Y5dGtvZ5fWliSQQof4p+mmQhQbm51grmixpYv4dLK16iEfr5TEBEuaNHyxeLeqUsaWld
         7WRVzvvW0+qtIjJylOdwwFAd3IWZj+cdWEEJ9jFxyzU//hkhRxTJW1bGJbi4VY9M0q5v
         IgxyHHfjk2FRzD4A1HiX9TwLT5yR6Vf+z4E06vOqQ8rfiPJwijQ8NSZBz8AQR2EY2bnW
         YaRg==
X-Forwarded-Encrypted: i=1; AL+hErGn8LJALGi9S+9oRD1lPnKRrb/VU99nQaa19FM3ucu+LzfGsyY/c2Vt8nIhjvX0hLaTT+r8rVOimmqaAws=@lists.linux.dev
X-Gm-Message-State: APuU4Z8jdjrHzrJn1NK+H6Smi2bwDK6uTCh5CiFFplGBCuv6kKrIhvs1
	sytaDuOH1nJ5RH2bZ96nQBNqtanvUmUyF2ZL3GcXtbysxYq+A04owJnU
X-Gm-Gg: AZFdTZdVbiTO4sgrMq17CfZ2gd0bqcO27CBSHR6bBof/ZZBK61do4N/sqjBI07nDMex
	PFpIMCuNJTeas8Z1FqUBjhrUtNyt0hI2yeGjyzerz61P/lbArhj41s+u+jlK2d7hXfAnpZEckDf
	5h5cg5vCQvHfW9gXOVGVqoqDFc6YNgcgrlPtg4YQVNgSubhFdOTshVfnunYZblvjtkriZNJnp+w
	2wyc0W1RkCUR2HBCnGhnUY0DK0loHgHS97EhmMVOBvtCBgDrP9V1FX/26I+aSaOzdsv4Y3fNK9f
	a276TRc6nPKLkUyKbTsQOjifrGRZ/M6O4xLa6+U4gxS+Ho3I75hfHQkbAjDIC9hWuUpZwF2hv5u
	wDPxvYX2xwtBpNe+WHwwqMF35/9a6UbYWLP25FcZH7J5YMaiHDAvS3c6v2EksvU5PZQpHassJ03
	MqN80COcID2V+UkkkfGNcIU+FgMQRD0vxlrqNDvNrjzO40CtQz9rIAjVwoWtUvYFz10yxrybGyg
	fSpdXrjQZFEcKduoxFJJ1znhOMUPI7s2KaICEGgklbZuHXDfBWsd/rVnlnTY04I8AQo8UT+Xlmx
	GF6l0Ne2LcccoAadH72gGuiSGgtAgJhnvWyiIrBlMeD3HhRxSOo2q0YBJZjyXgL3F4Ofv83nuxM
	r3oE=
X-Received: by 2002:a05:600d:8641:20b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bc3a46fa13mr8736825e9.1.1797110719302;
        Sat, 12 Dec 2026 13:25:19 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:18 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Sun, 13 Dec 2026 00:25:14 +0300
Message-ID: <20261212212514.38464-3-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
References: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in drv_data->flags. NFCMRVL_NCI_RUNNING is a priv->flags bit, set and
cleared by nfcmrvl_nci_open() and nfcmrvl_nci_close(). In
drv_data->flags, bit 1 is NFCMRVL_USB_BULK_RUNNING, so both checks
really test whether the bulk URBs are running.

The two bits differ when nfcmrvl_submit_bulk_urb() fails in
nfcmrvl_resume(): BULK_RUNNING is cleared, but the NCI device stays
open. On the next resume, the check jumps to done and skips
nfcmrvl_play_deferred(), so TX URBs deferred during suspend stay on the
anchor until the device is closed.

Test the bit in drv_data->priv->flags, as btusb does with HCI_RUNNING
in hdev->flags. nfcmrvl_bulk_complete() now dereferences
drv_data->priv on every completion. This is safe after the previous
patch, which sets drv_data->priv before any bulk URB is submitted.
Probe sets drv_data->priv before usb_set_intfdata(), so
nfcmrvl_resume() always sees it set.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 42e878df0c1d..f847c9943fd9 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -408,7 +408,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0

