Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939827;
	b=WvMLCmt5sptjd095raDKK0WUd6DfppTVnsllrzlpztpAxOc9kie1tsLBYL6K6z91Gy8f
	 pJF2A4XSr7LD6iZf+T7plNYEunBQKb255lh2xttDTmpT+KLjJ4eFNtnRtiXJp4l/5//ly
	 lVxki8PY6WkVXXXrDFWZAoNm+Bd8sYFCpbVVTC9Blbiww2M/IKpN7QWkXHTVwhh8WPz2g
	 yVCXQh5n2CzY3UhWuP/qbtNVXW2fPeSfBmrpR1Sngwq6n8rpSFWMxMWm3nP93x5e/pjoo
	 ABkuSfHiUEPEcMrkYfF2gPOELr/Nf+23FQp0GUlqw1P1yrLO1FF0CdWqq5Kn1cF03JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
	b=q5y8l6KTGGzRRFzkH1F8oGYwVhoVBkvvdxzk+QGBVvBh4UML0bVZi3r0h1ekEKbR3yIK
	 pc8lQrsEiqVmzW+JP46dDK5hH+4S4abY6L1j9Ch6hOlXVqm5Lwiktb4hsuVedp/t8JIcA
	 VMJuu4xPxFzWNUjfIkOS+81VwoyJ57Fj3fdQYQCRDRHgi9IxmB5umHy51E9hBBT/P7jey
	 lh+7Pry5/1KN8D9i/CjbnTrYZVxSHYE4Gqr7pc7UZrz2uGreAVeDDZVOdoS6vJFV37jQr
	 EM4viwEtfL2rj0iKGigvIXlx2ANRG2hltupT2dtqRB7kkSmJi20YtF5vIF0kgvtjI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dM4vPByE;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B558606A327
	for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 21:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B558606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dM4vPByE
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49355a50d11so17955f8f.2
        for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 13:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939826; x=1797544626; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
        b=dM4vPByETxF9mw9XonvLk4FZixh2fWhaeXDQ0rjU4LUVstLvkJ/s8Rqe0ZhMVoLIKm
         eYqADkxt55AcTiGPOp2GwpWDuNLLzgyOYRlZKt/kAShJ3xp1ZnegVMlcd7c1XhxEgp+O
         0CozXiPyyXyUPPNt1UhQPCSHuMC6R/MCMci4EKJfTDwb+AohKgNnoagOSl1WGY1UeQr6
         /9oPTEv4pyS1dHgwVJNog/YgRmEXcx7LZBuw6M7C0YY+87G95UqLnTlqoERuHOgbSHg6
         VZRuwlhzrUPQg79PuHnMIQ+rLBH8ISFbPgvyPkpHcJW5GFcWi/9odn40iiNAqZvhp5kX
         3C6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939826; x=1797544626;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
        b=XIBksV6GxfbZ+xtMKXsPWDLSifwi5wrmNYhWJN5o6N2ytUhfEVZoR6//9WVzz/Adcv
         +NtLk5tcxzxPDPaGbZzzse+SYI0y+610n4/Q0NzSXF0cR7VenPpS2T3O14vG0S/62Tt9
         3ld2PiOaDfTKswtCdcmdu9grd2dUmwXJShNeZ4K3mypOfj9DkpFIfGuw+fyv2qWLiq33
         uQPvSzL8j7HXGE4rc5sc/e9PyvQZCDNQdqF+CWRXO8XWr33Dz4HkzVeJ8ndXXG7WQyuR
         ljG1HIdaINQ77DtYj6ikEjZsUQ112zqmCsd1BZ6XubFLnSHsNMVnq9VGni1cMHDZIjWK
         nNdA==
X-Forwarded-Encrypted: i=1; AL+hErGvzh1OiEWaMen6qowIaI1QaK61JN+CUfdpZzUciJdbLylN8tOcsYy24kU3ubHB5cAY3fsd8qZwhI2AmDs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHwQWPpHSEkMKAV5waBoSwtZDgG1GqGXJDIzoECmB95W0rBryfh
	9TrvI0ISy+Ei+JbKdZ6F6s6jpiipJHGPTbaPARFWD1b3ze2IaRYGEayV
X-Gm-Gg: AZFdTZf6lRoFr8RgzXhSXwQffr5VNOU/cw4fbz1c71Qe4tMn4EG0LrabsDDK21HbxIS
	BTEuD3PSsTetg1gSCwuc05letM6cbKaqnrFFJKAN9+eZhGlQbl+2Hhw20m9TfNLvpZj5AVGLB4R
	cLWoWCNz26xPLXre2SXEDmGIEeS4LNJ65WvlB90cDjThp5HuDirGOQuKN9l+YvghbdAVEdyHebt
	8xv8LGb+WZVWWNt0OAP1RPuiOhTlJAM8QZKX8r+jYCq/7+EaFvBHDU8F1QzkhC+5r5DG0ajzcHX
	r9uIgRwxCzW0w8uzbQfuEfhc4wxO1PH4gjXHccCxXPH/O7aaln8mzHG9Osxa7ISryMMMcGdHOll
	OiSp39t1bp8c/Nwqzloy3Sx9fV8yS9rGqmlBhgKCOFlpajyPFgKFtUgoBoOsLI+NvNQCxq+hLNI
	K+wfU5A8EUUs/Hxm8LYor7w8OD3NOfXjcGP2+Hf/D82LTcklneqbjGqlvdPL0fh332Yxi/hudfJ
	ejNpEyFAS5pQvBtezZPK0F0Ak3XyLzyCBDP9jJmOB6HiLnyt2PPqTREAaEX6M/2HgNNw77972PX
	jGO/VxWhScNQWY++DwHZUrq500mdV8y/ORlVgy0VdNUxNnOOPmD4TGi6SeLx4B38ISdOpdOYNw=
	=
X-Received: by 2002:a05:6000:1a85:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e340474c84mr896751f8f.6.1796939825714;
        Thu, 10 Dec 2026 13:57:05 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
Date: Fri, 11 Dec 2026 00:57:01 +0300
Message-ID: <20261210215701.55858-3-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_usb_nci_send() increments tx_in_flight through
nfcmrvl_inc_tx() before submitting the URB. Only nfcmrvl_tx_complete()
decrements it, and it never runs when usb_submit_urb() fails.

The counter then stays above zero until the device is disconnected,
since nothing else resets it. nfcmrvl_suspend() returns -EBUSY for
runtime suspend while tx_in_flight is not zero, so the device can no
longer autosuspend.

Decrement tx_in_flight under txlock on the submission error path, as
nfcmrvl_tx_complete() does.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 6d4a3cb21d54..3d79507de2e8 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -220,6 +220,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				struct sk_buff *skb)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
+	unsigned long flags;
 	struct urb *urb;
 	unsigned int pipe;
 	int err;
@@ -258,6 +259,9 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
-- 
2.56.0

