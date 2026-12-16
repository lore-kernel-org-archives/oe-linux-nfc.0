Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435101;
	b=2EqrvFSXaKgmaX0VBptsrBXoG0LRIwJbsvGoi4aqHV4e0UclDCEoVuFKLCN4FJEKpH7B
	 Lm1+LoUOoK01of60SObf4V73+J1t5t6df554rd/RhTou46lNZLkvg9ySYj53nne1Qn+F5
	 KskzOnpeSMLJ1sA3dgt+CbXmAm8Nm7irK9mxZvJXcyYOhMKDCG0ltIAmZJkG+GEg7YN1z
	 I1ejFa8mzjgMw8b6tE8qgpXlWA88Fppsy+hMRIhdHocIVGRt2VmBrooWp731U+QbcE1En
	 iVY/o41RcXs0KN4VJgXoBWquNtn50OjtPFUZmzCxWXjC/0Oj/4IIVpIpE19WATZRhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
	b=QKn9+bCLNNxilctj+aQzwPb7TRooFqSJx4G4ZlakGO17j80JmWuEHGt4R6cWuJfra+bh
	 3fUG2BMGOe5bEnqdOdLRWkm0k0CWvber+y1m7JLwRxZec57+GmQH6rtCw2XiWVVcifdui
	 RUCvpG3xBerpCJ8yjqQwa/y919maanXcLn3MdhhTD3wOnALKws6ciFBliLzlcoWMmJty5
	 12UvjpGaadLoyP/CX7Ok0zAoGIhKH89UJIu4BQ7z361B3DcKuwOFcmBqu37v4vJ8LbFfu
	 4I6YNa2h7eXHOwDJEmktNfSEh0MpR8ST0NFfAgia4WyfF7wV+QLZN07soKAGrNdYLXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSGHD1ev;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EB3606A339
	for <oe-linux-nfc@lists.linux.dev>; Wed, 16 Dec 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EB3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSGHD1ev
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so218666f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 16 Dec 2026 07:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435099; x=1798039899; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
        b=vSGHD1evcPWHgfOHKTlHgIsQF0DGjuAguT1Ze/3bG0GaedecRKsCZ+yjn8Li7wziB2
         ptetvyDXR5uJuRhQfwumHHU0aXanM1sjDOx5dxyd+5E6WpevmATfH3Xz5/SVtaS01Euo
         /YhjVtWpa9SVaLdcUT6OncqJJTIqtFeVydbxIDbLqMLY+ROYbMppZwqhdmrSio47RdPu
         zDpIqR8lQEuJw3o50IFECg9G0UISRDmPCHOmYeznu8KzjBNKLJASVU58FInRy/hlR7/D
         uEX6L504QgLMR6uT0l13VsuDppue3N5n+rNkukEqLHe0sSmdX7sXb5ScNWLy2TIqirbP
         wh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435099; x=1798039899;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
        b=dAoACZMsdTrGPoqMIAq+GkekPj9zyOf15aU5i2Nxn8cHKDQRPz7bVHu7oJYxswe84Y
         dIFvAdKk4Ak0W+RFVzeuoFb9graGs3n7LWgAAdBAwZyrUd2aQJ6oCIioqgMBDiR/dPoP
         1Cnm2yFHhDGUSugHTZhmEnjPfbx7RGejGCBgEHNEkuDIF4sRwtIYnQEh6uwjidN7SRUg
         38o7s+MlAquJ+WdfhSEs6aXD4+8UT1Zbv8YFHGlcNXOa5/5R4v56gtG/m3OEdgh1Jz4F
         6xv0RSxo7TtwgjwFa3eKsLgzvX768fqhypE8XBymNjO7iHyMRsvaGEnzQRE39Ma5TIxx
         SclQ==
X-Forwarded-Encrypted: i=1; AL+hErEnQp7n2XUMJ6snI4Oe+LfuXhpo7srNV3y783S1FsDUn3VrtSRU4wlUgeRgPP+e2HfFQaT5Aqto4VYPoJM=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9V7ALECBSiW0oFun6B8o4Wh3hAVdNvHw6kLnwyBcEgZDX7vgq
	2RyjALN1+6KOzOqYpQkn+ioevcSHl16kRpbEp6sxSyqHtbEAL4kdMgEk
X-Gm-Gg: AZFdTZdldx5apyVpaaKMzTZBQSzdRj/RWZFd/klUPzm4S/2lidKDtMwuEE82XyfWt39
	AJbHBjzXGpok7hAK1TYqJiDhyAp/i5ITsH8/LaST0uYqaOyPKC8kYk84Fp80vN3zCDBnKPVB4fO
	HEoUePhzfF0dm7DYp9BedIqZ1I7KNmj/kg1Aow3L1CBbPNiM+VFkUBI0DzN/7nd0ErhtPwTRg2b
	wgo14hl/CpiuZ0OfmTXJ5nLKUOOon2mFlxCazOZMEyYgoE628szpndUbhJVZTIbYR7P/oOGKZ8L
	Ob9DsOMyv9xkBDljJMhevOEkvLFV4H7/yyulLgPu76CkuqAAY2x3/iIx6jQ3e52UWuh/BXfK4MK
	vRoip43F4h+eCgxtXMUrAHUwkaYSYoImEU4mspj2nb7wRCD6oqqMzBWHhA+mbx4TN4Y0gzZqzp4
	BadPnwxkPUNCZlsHERxF5P9gMVOqH/MasxqD4BspkV2vhHSojLiTegRB/BpbxS/w2GbrFLPd0jV
	amWx8Dk/9GcyPM5ZjwN+zCTH5x8dYeRMU4jefZMwo8AUEBbihyfWwCoDCefq4pMB1Q0xNiMMytz
	WbncPE9/ZWK310qjkmUajhxLAAz80iuFyFrs/vE+8jao+479HEkQ5G/sEutDXc38E8XbNvSwIS7
	rpNsQDt4VJwPvGnOpOWSZ4hHM
X-Received: by 2002:a05:600c:4f0e:b0:4bd:857f:c20e with SMTP id 5b1f17b1804b1-4bd92cffd46mr55020535e9.2.1797435099249;
        Wed, 16 Dec 2026 07:31:39 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:39 -0800 (PST)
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
Subject: [PATCH net v3 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Wed, 16 Dec 2026 18:31:26 +0300
Message-ID: <20261216153126.53277-3-ahmetbilalyazicioglu@gmail.com>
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

Both nfcmrvl_bulk_complete() and nfcmrvl_resume() check
NFCMRVL_NCI_RUNNING in drv_data->flags instead of priv->flags.
Since bit 1 in drv_data->flags is NFCMRVL_USB_BULK_RUNNING,
these checks currently test the bulk URB state rather than
the NCI device state.

Check NFCMRVL_NCI_RUNNING in drv_data->priv->flags, similar to
how btusb checks HCI_RUNNING in hdev->flags. The previous patch
initializes drv_data->priv before submitting any bulk URBs,
and probe sets it before usb_set_intfdata().

If bulk URB submission fails during resume, RX remains stopped
until the device is reopened. This is a separate issue that
also exists in btusb and is not addressed by this patch.

Sashiko pointed out the incorrect flags checks while reviewing
one of my earlier nfcmrvl patches.

Compile-tested with W=1 and sparse. No hardware testing was done.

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

