Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523510;
	b=FnrrLqUwl0b2kO/P0pHq+53xuLf92ZCvCA10NDOUNTEsd8shlCp9Owt3onkQAa1z9Ljl
	 Shx6jrRfPMYDOpRFT0+nJ9vDdZ1ysdTy7ZspUC1fQAd7+vanL9V5mGVVbzGkFrgB/vI/s
	 VAoTddAnkMbIiIjgU15srXHKLyWKNz2DtNf/4HHXPFOjYOSfNIaKokCUOBnRf9mOZk+5P
	 RZW+iT0xKZkwqYn6EoWB73y91wMEump9wS3Hb1VyPi8RPy5VMG9Gu/SK6kDYQYZoJC745
	 fwUjq3NtICp52pTcIM3PXcD7jykowOpDl+G/q4f2/OACYgjnGvXxJQ1ZDC+OHdvK12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
	b=yfqQSu7VdwhcU4v487HF5MzsMgZ7y9iBvbkLnPqrqJvOkknXym7VPXMirZSPLU6EoG8p
	 exok+H8n6ZQIOGnc+PqY4UqmvyaNCKRTf8kMm8EA5GyBTePkUbnQtijOu/kqcSFtjemOs
	 BleDu1gI5mY3cvey5p6b43/MupCB2p0eZADFxnNZ9vuFUsBi5JMmzy2zIXqSkWsmg8GwC
	 i4KxlnWoIERNflX+ATkUjA2DnmKGQyfivQ2SH5w1xc+lcif6VdG8J5kyWtjI4MWbcxn+q
	 vaDY1CFikUfAk/w38DHB59UfVgbGGMarpxElvonkFDloC8rLjl8bTpcB8DDcZU/YGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dygVJ7DW;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57717606B7F5
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 16:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57717606B7F5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dygVJ7DW
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso888305e9.2
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 08:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523509; x=1798128309; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
        b=dygVJ7DWnDp3f9WxdkiL9o1GcuMrMzd0ExS4N2Gg8mr9gmpehV9dDA9YDYzMBFhotC
         E1FZhELzARh5uuKGfpCfKT2EHo+yQ2v1K9QWjWhenGefuN/4n7JLK08LTxMZy5J8MhOY
         WJZGr9mL0xT+4YHQuScRlwijvN86xg0cbMgrlGhDJ5m5hZDq6o23GQQIDPNoefTrULJz
         XQ5ijAbb1i2GBehn+7NjZiwWsjNRXKJrUivaXq0U9csD1Kau9TRkGlUpRnVhqey7+zdO
         k0oQsuDq2kPv6kpr71LoUnYv/5inID6A74cuOaDVwL3/EoZmrx9pToRAWPCjoYqq1s3v
         Qt7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523509; x=1798128309;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
        b=MBJab+3Ln+mvOuf59LmXmCgyo1KPduktmj7NgfiiBrebK5eyrf2CzYek4pD3+q+7g7
         GCI573MePL3QrkHNFEpYVUmnf0jbonoX4AX+XCn83E7Rp9T88vnZybHCEyKY0UubpR7i
         X74Iz3hWOLutb5XC7fwyWL2L5O6xg7Ix5Mxm4SGLVcSEvReuLP6S2r73K67P9L0YWT58
         F7kyIgiN7DngOAOKdVcFLtMyq/IpxWWIgRJ4kf598IH1OObjc+/Mgu/HfFMZd3hbPVqY
         tS3DtIq8pTQq4EfbGUfX9BHjhxMj66TLkkXjFRL7nJUod2vgCZkqMP83MFsiho/HBZ95
         3lsw==
X-Forwarded-Encrypted: i=1; AL+hErFDWKQJcmTkBjWxvq8n3cQgi25uI7KDkaLYBNkJ2PXZHsLvOWne8WMhBXx74tZJ8gEoWniR6C5d3GXHYts=@lists.linux.dev
X-Gm-Message-State: AB4q+uGRYLPRFKrFD5UH3Uc17WiFrbbzT9RBp+J4BQcB7HTiHmm4YKN5
	X9hQxAXmvLy6FAwyg6e9Zm2D0btjkFVvyCI3Quk8GKbssHinl7oDwpdK
X-Gm-Gg: AZFdTZfs0Qyv19yn/erIolvrBqAq8l9/H8PflRmuULOFO/xO8ja5PRiLfzrTcLWTTNF
	HSXRN6hFyuk3bXttOTyX/0CDa0uJ04gCtBYNGikw4aBtwpqjups3v0TnbzbFEYWQa8kIYQGUCkO
	YMs6ap73ERGRJWzSpqy8d+aALeLNpbzwL/GQ5pK+SRNlvFo7RE55iGehpG1EykqlLwKbRWyyZd2
	hnpSQjI9/rvPh+WXp1dMAoM7nhnWEc2NUjfiPyQdMw7TDTbmMPS8oN0G9ICGN0WD5e+KX70mwio
	cV1OvJV0klIYZgRGAMefcI+1BDgiylXVCoJSj8NGrKzptPsxMtwmH04fZHsmJCRAJhRL4HMRQFp
	B9QdVNAef5lCWzxBCZ4ZuL3kuWyFbmGQZDc6w9y9A/NdbkX/PHCetGX0ktT4tXcXgOAwxWtZeJ9
	N6PpI9ldyoz1FJ79gOh3yN+ldAcGgiKhJPb+K4Npye3wQth9eAN2mkZJ6LokQiI5yrL7UCVoajK
	FXBull6l4uu0Ia/X7UW1GR8eUS41OJBqasiOnVoPd/j+WRNKO2tYhs6OIIxKmIuPSxy8bpekyrM
	BFCbjp9w6/507cjcH2Gs3ZiaD+boRt3BeGEFr/wiOO8i/QSTNKa6ud/j0R3H/RKoqygw6NkwesC
	kcUsahYUu3lp3sF0oL+aW3075
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr4494045f8f.4.1797523507862;
        Thu, 17 Dec 2026 08:05:07 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:07 -0800 (PST)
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
Subject: [PATCH net-next v2 2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
Date: Thu, 17 Dec 2026 19:05:00 +0300
Message-ID: <20261217160500.27476-3-ahmetbilalyazicioglu@gmail.com>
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
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 3a1aba39c592..ba63c6d0dfdb 100644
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
@@ -257,6 +258,9 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		goto err_usb_free_urb;
 	}
 
-- 
2.56.0

