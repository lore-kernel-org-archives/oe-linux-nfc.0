Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435098;
	b=nZtLEbX5codH+I6lQoWlvJrptnx9OakUjlVG7WnaF8+egEP0Yk0zx9dZY3b+ANb+vtN7
	 jS3RXqmhsFDwphYBYYUUaNkWadI8Dj11vw1m9KZ6x7/Dm2GGdhSrYJMGW3nJ7Rh323Q46
	 7qAIfYWJ5PM9EU/zWG4uFsFOmB98nTUqXf1oH9MsMQNg5uRq8gS8sWLr47XNM7Pw8cAPq
	 2NCYivcSWcgBognULAIzSl1wvznp26Q4+m3UMCpPefiDJMlXElbhFVE4v6bw9scrndlGI
	 pOtKQXdi4lpYCcR+37xC/nLtDFdp2LxJqBebc2/yzq2UNa/WvFczVp+SYKlLNpyQaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
	b=DMexjcmD87IaPLJeCIxUZuXDmLmrDrkAFYx7xClzcu/o/qiaDv9PTWEv4X2mAMH+PuVC
	 bIc8BysT7l3KfaPgCnjT8J/LV2nTn1VAt0A7yAMPQJvWJBeSnuupexhhzrIWitty21Qxs
	 Cm7WNhzM1nZTzqnPXsRwMqnvfKyWklGQX+ABcR3QGvshmav03Mtk4V5AL2TCZ4YC9FuYl
	 J41UhfVtT+XUAajR88p0kuIUzexL24OMmqzJ1b3jDEVg3ELLIf71xcGUeVwmclo89NyWj
	 7vRvcBtuV/rjRvrzxlid/xgGI2AXEoZOkme+nvvBiLgEJ7IH+e+2aVOkRxdbd0hy0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEtpn3TW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1273E606A322
	for <oe-linux-nfc@lists.linux.dev>; Wed, 16 Dec 2026 15:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1273E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEtpn3TW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so218657f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 16 Dec 2026 07:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435096; x=1798039896; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=jEtpn3TWAHyHju23FElHaFXaPJz5Fnx59df3CljTKHwGPBQOv7vTGpEnts3xjp0qPY
         NzuzgN2q9srIUBM+ZHpPdGx5xDNFthgsLHuZjnFeJkVwZdgy8nNu/6QdEVUd95smRbnh
         BTs7O/3Q0LADBYJjjzvsDFDDwtfJdhOYS1Nhk6bmPBo6pXsEvJOuu77YmdJrYCCG78X4
         mnmNh0e9eyznYX4q2fM2rrYXfYOY08XUclHHwny7SfiZsXxAq5T2kUddIzsRih45jzaT
         JD+XsZbDmw7TvjyZv9HXXj+74rdb7wV059N681yX2/8J7yVA7fAyhD6AIetdo7VYlJmb
         hB6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435096; x=1798039896;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4y6oeukn50/6aBpwiazw8A1yYOgue1s/DFa2VfHbZxk=;
        b=H1H9zxZ2Jm3xtg28oVDuH1CXiBxbaku5bTwAmknzKAFrmyNnNcH72BOhsCUTCc0O3b
         vtc8N6fICR6WI4BVD6cy/Bo4oI4Gsz/xcrVkPf5AWZ13BcEbXp9as3J6oN8TyTmJN7S9
         zixxryhMLUOyKg0mpFV9/iah6wRaXKOELSieVM5Z8wmU2w1ekP502f1mpp4Q4AoRNzAF
         Pe+HYZcmhelpXr+XKSyBzVzCOB6IfvrAuf6sKvinCTnWt7rTneEz/lhn0UNVOmIM4Ccg
         WijQ6j1/3NebT217/eRQy9Ul9W6cSJNk7bQSftgje+ECJMO4AGQvTsdq9+D6agg2i7aK
         EY5g==
X-Forwarded-Encrypted: i=1; AL+hErGA4RDNISqyHvbMlbIENSxyGt04c+YHhYVYlerla3Fv5/Thosxwc2RZZDdpm9ddDFe3rvQJByqP8drIn1s=@lists.linux.dev
X-Gm-Message-State: AB4q+uEYi9X/0qcw6lEWDGnGmfVpK7moOn8odN+uWaU4rVeBt0IgAt39
	f7ua/PmBgdsFfHi0YfpFNlXVMraiJ/MfSC/TAJ983Gx/GwvvyqKcffV1
X-Gm-Gg: AZFdTZfF2F42KBLUf1O7wKn75yXsbVH6GY0A+q3x4hxgH/EA2+Z2I0CJuT/alAWgQnh
	/I0ItY/VnqEvXIf0KjuPhdKOZts3tKtJ+sd9KoTd4f9WYKxu0YPrkdIAs7fMUusYzhXCjLlYvhu
	Yr2TpLYjlPYJMyqUDsSbGrd6UJWdtt3ScxCs0fwIHlTzaUHur5SE3VX7UAuMh72R4Eug1sUfzA5
	j4QlJPTD4mOCfKEUKgK7sBD/1D7R/TkYhDrxd6Qs1/KG5OCMHrCsxj7xtNI8/A8ytfX2JAnjfaj
	S+7i29urnTKvjS1t/Pj98FtEQRmfm8fVJzfv3kuteuDpjvcPq6JZO5Zuj6WhvqpIe1O1zRcaQ90
	52hoOh7DlpB3x/lri/6I1EFxzK0R6N88t4Yx1UbVutjDeiOfvfleIr1XVht3O2qaIVYdv1NVaok
	QvVub45snVeJ0capVFcuI6FRyrViNlLI7f0lx1NZCnmzWwIDfroxkMliClR1vgSYz677/MCEP0g
	z2Po/qtqjX4Y5B7SJzFddgNiHZdEX2nnD1Y9ObTd05DW8UNo6P9QjVwItxihLfGSX0fvUWT5g38
	5tW1TJVmXKFet9BaJn95NaXU+BofL90OIVoS3kN4Kjsn96pvSxYoQPtC6mmYFXTvKv682s7+MgK
	MqClBBkbUf8VVLitw5BY7KbaBlAGlVMh/+5TpOa44woO85w==
X-Received: by 2002:a05:600c:8b71:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd92cf2626mr51136195e9.1.1797435096447;
        Wed, 16 Dec 2026 07:31:36 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:36 -0800 (PST)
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
Subject: [PATCH net v3 1/2] nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
Date: Wed, 16 Dec 2026 18:31:25 +0300
Message-ID: <20261216153126.53277-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
References: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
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

