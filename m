Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110719;
	b=OZc3sEDi21fa4NnRN+iREHBxsjDux0/fdwQdCtd2CIq7ZJmujSwrZv7RTBZ64uH+c61G
	 MqdnKVAEQbbsJuhjUyVlCRe9APKhWdep+Z7vmKGr8acR2rS9JGqu9eJFuTpUiyaeGGyUG
	 EmrLoiJEny5cCsPwc2U9/TyGTLYSaIjDgliq/stfIwqM8P35VaO8WNO1msl3Qf9PXaoJX
	 4xPCVd/Jy0g/d3OCCbCJ830zclAJDbxDyql+UIcapu4i0Y45PSPycC7xHcD8zADdZGbm6
	 Ur8MG6MiePIS5FULOf0Z28G5b0KzjqEsqSKTyHQdAbkZvuNACza2WarOU+XYN+iad+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
	b=nL0RjAia9p2doObYp2W8gzDBvz9Wh+x43QjUPKjm8nxgigJBA0Or+507g4zzQD63sZks
	 QZae27QR7OtjDeMA+zjWMT2kRM61Nd+jC1zt/b5fVCbF1dQACgni7QDDmnn8n8jVOYsOb
	 ZuHukNFDYkJolzhu16Q75g+HEHs2F+9mreRyJ9/WCp2wc1JTAO3LJRTYEMFLM0vljGeYy
	 wdxe3Tn/yLoiUJReTk3AqDG+WVh/N0ODI+met8q+lEqBPHkFn7KUqr3MZD+JKfJQPoPfX
	 u0Z/ibDPry4JSA9Xk72tJuBpuYAhGLSq4ffeMK1Mx8W3bgNR574BP7co5xSDVuyfNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVbLwW9b;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633AD606A32F
	for <oe-linux-nfc@lists.linux.dev>; Sat, 12 Dec 2026 21:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVbLwW9b
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a8eed31158so171673f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Sat, 12 Dec 2026 13:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110718; x=1797715518; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=CVbLwW9bRJ2Ql3Ais5sZTH2YoWuuMwPf7kBslLUoqIzTY1PB02NQPj1pZVEISbAnBe
         fkldneD6gyoD4ytenCWM9NvR8+mhNAMOHP14oCohLEA53Kc9+stRPxyz3JL2tPB9c4zD
         6zX0XN8PJd71EtW48AKbGNsZXj8eiv84qrXmKSknOHTM5mfAJwJ9P+rCh+KV08RGzjQV
         /af7Y6UW2vkIPf0Ws1BhyJYVXJvZRpp0iyPklgRaKeHQ27r2EILUYnADu+WSJtp/Q74I
         GuXpA6+Sl22z8K6LXUUWWugjn98ZFwOdNTwCxvLYm1b67QfHppspGMSUqKnZ/SkeRZwr
         QcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110718; x=1797715518;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=hWs5GZeIl6Yv7YM5EzvNi223wOOO6j300MVjJs3y2IdOp9tz1xmndeNtNGanHx2xd3
         ebhLv8hKWZAdZBSghUxsOUVC73ax9OxkC6dkI3ePMu9LKys2TSUVG+19lFozhN685JZC
         KHQEbO2WQSLUXctfRmjPQA10AGg9cRGrWYwRRRXvnDegJL8g2bZpDVV37QgTASP5b1xU
         CNNREsQwhyoyQR9vxQ5cjbOP9LwOEsl0GMY3yH2AQijHd6Txladoxw1hsJ9aZvF4cw/y
         RyWdopf8UJCMMy6oBthPYLbVOvyC0l35nJ6DsEJ9yLwkA0WTZniuWf0tPTMsm9TugJEh
         sKFw==
X-Forwarded-Encrypted: i=1; AL+hErHQt2fBmzq9GTRfseoPmG8Xy/IZasm1gBu/8hyDiD3eJFpbPup7/Ius62YDdXvAHfI65iLvw9nCEdm2PrI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGEEGcZYj4TidE4w/KjIyBGQTwYO9WgxWDkvEAz/fFuyU6F/HEn
	FYMQ4H35Zg1oOiJeiLOc8aVkXVfvyOnUjKPe6Pbo3fDOKJto4+sTsvAh
X-Gm-Gg: AZFdTZcgOlIHrbfq3l67+xdufwiP3JwL8kx9oV2Idzlc9g/gFTT0qYf8iGj1hLvKH6w
	R924vqn+kshFUbsp7EPouAx2qjngZZR3aUP28+dF48Q7SFyJcUhKcf4sN+0HaVgHOhopBWqR9KX
	xYCb/zuYAxYXKp309QbGODu9IL3sCqq9tEwAll4HHPp1o3tp+FE+nH7vtbJuuTaCki0ZCsHv1NP
	NB89qsNvrjv+BeBfv8vo1Wz+/ADz70OutnBpBqDjb9JjW1EM1jwBBvIZLTtMkLEdVlbwsa5PBsf
	VQhwnN4MHJDh+g93xlknMNxMwBaVOyw0wfjdyw+fOYbbrRg2qU5i0fLq7mx9oR1IRmLFcyjhfwR
	6M6bjttwsWwL7he2l5eLVw7zYNJTD/orHf53J6CAf8Npy12aDkAyNpg5hHdeAWYst5iX6LOtLPf
	kvm4lUC+/Nnb/l9ifDkocSfUVVbtntlfUmW91YtPRVJOarBLQaZFYiTbxl+pqW3oJYSBln0xguX
	v1HbRXCsiE1gWaVsdZVs19RfJCBeR6yUM364MncXOfRNMBZPeJxEBsYB/8jMeZRPuCwFkjS0/gJ
	srAF0OXXXaOg9kqXX9zPHcHl3mYh2GNcijCbb9ki+1pW8JgBpMQ64KX1YNBOyAEyXluFieMsDw2
	5wGw=
X-Received: by 2002:a05:6000:4913:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4e4ada3487bmr5662623f8f.0.1797110717936;
        Sat, 12 Dec 2026 13:25:17 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:17 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
Date: Sun, 13 Dec 2026 00:25:13 +0300
Message-ID: <20261212212514.38464-2-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_probe() sets drv_data->priv only after
nfcmrvl_nci_register_dev() returns. By then nci_register_device() has
already registered the NFC device, so userspace can bring it up in
between. nfcmrvl_usb_nci_open() then submits the bulk URB, and
nfcmrvl_bulk_complete() dereferences drv_data->priv when the URB
completes successfully, while it may still be NULL.

nfcmrvl_usb_nci_open() gets priv as its argument, so set
drv_data->priv there, before any bulk URB is submitted. Bulk URBs are
only submitted from open and from resume. Resume gets drv_data through
usb_get_intfdata(), which probe sets after drv_data->priv, and it only
resubmits them after open. Keep the assignment in probe, since
nfcmrvl_disconnect() needs drv_data->priv also when the device was
never opened.

Compile tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..42e878df0c1d 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -167,6 +167,8 @@ static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
 	int err;
 
+	drv_data->priv = priv;
+
 	err = usb_autopm_get_interface(drv_data->intf);
 	if (err)
 		return err;
-- 
2.56.0

