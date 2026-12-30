Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643766;
	b=cjSMFarDJFGSkINhrrIMUXxHV7UcEypZcfZS+jIIH7QBXOEQg2c3ciVkiEVEdz6uSIyB
	 DjjMqnM8TNn6IGSQ9RkJk4DfqrBcahX5RM3MY5LOWDRXB3xPLEW1cA33UX3xvuG+OZxKv
	 h6YtlzTVtALUeR130dBk4Kecr+7JFisR4Eo5Vg3XvGlekuasNUeKRB2tZmm8m1T3CnLWO
	 TBpqy2PPrBQ34gFG2fc1AKMatf2Geu0HY0ySUAyqve9f2HfY/JaduoZQynZ3tp/PWkuZk
	 v1Gh03FvAnwmi/aNyl9c7+rmeN5AgXufow4dlrX4s0eKXV65tPZoBpRDU3EaeSiymHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
	b=qGqM3nJP6d87R1vtx1xbsO7PmHMzuYFFkUrLUd16FJcX1ezNLK89spoWGDUfs8uaDOrz
	 EskfuMlE76m6VzZN2bBHEb4oqJJ3JCVW3imSQf994GbprGBXoMZh7s0F6ov6sd2HLydsj
	 SzjjKVJkcvMtQXVDLTWSuplgzCRDyqixG+pe1hAw5wEWtbUWimCWIVdQJ/WWefjJ/YB16
	 UQUSQD/dWjr4GAqqJqT/+iM4YYTrwWPmoyyL+k/Hbb6lVpyXNbQVPYbrUVmC6paMIlqCO
	 PzZnT7jtBXixIu2NgtWkymgccowhTo9LVRVvCquFnD9DA4mggWMCyG0N93FjFZD0zgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i2V47up/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D2A606A684
	for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 15:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D2A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2V47up/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so11091578eec.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 07:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643764; x=1799248564; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
        b=i2V47up/sBZD6fYDyr15r6q1DhsXI1x0XHEuLFak7LrZ7Hc9wLe3OY0eMVrbyJ/ViT
         mgtGPeMLDQT8RvBQDDkXpX7iBq9VgiF8rJ+oKUXqkNEfGTQruDLAQ8SFDauGT3QIJCQt
         J3i94+XaL8dM5hbr2dGPXfGKodUwVO4JgA2lmSzbBqBJHJoiBcS92ukKoWhc9EmCNQmJ
         ekxRwq46xQV+5oB1Gk4jkwc0wfvefEoWKb8Ot6sFbMyhUPXSu1LhKOTo2jpqRkz1I/4S
         BzB4grM+cQPoJMD3M4mbk8pJppWVCVW5kafP70WoT1tUhNdpdf8/dtlUO3tV9sbIP882
         DBSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643764; x=1799248564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96mFRU1Yan6RauEOYctbGj1C56q291n+ZngGZsGnmEc=;
        b=IQmwgkOWTABJnBWCFtWEehMOlE5HSYQjPUOybevdduawQmtEac/sr3Um/yTCEBlFaX
         50Wb2+6WVa+ix7gVj7GXRr++vWxp3np6uSfev+UoXNKUHt7HT9Uynq5cVK2lrudgBtuO
         b5mmGqH0V9GpHFPIM8DHjA4cIA+7H0DBofQ8QVNdhLoErKXy+luTbhY81p1jb35CePEY
         TgqiRiDI5svYgBEi/DWvyr0P41zc7IOUBApEknyosiE5RMPPc89tlhb9Imbx9Y8+jAn1
         sA6/n2eqeVU9OsrlChpRSgjI62UNU8War6JAbpeWilwwx+YhlT+rp7lfw1Dl4ch1UZD0
         0xUQ==
X-Forwarded-Encrypted: i=1; AL+hErF0zhH5vzTr4Z/Bu1KAmAIN7NhsfGhdWquCO8qiH1SixpekFAh47wZFrIcrUe+wBb0R7ySccF8qDOnS+WU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFn6HntIubjHIxsIglFuBL+yT2dRov6dCBPheqAcyRenqpDjJfo
	NmpZYsXB160Qv8A64idfSLQ7s5u+pPjAmlURMm2Gq63iFJx9UbWAuJJF
X-Gm-Gg: AZFdTZcSNv1Z99MoyXERcNO57RGmqCIOls2ko0mu97UTEFZcobhw+mX2+MmB1aiYjcL
	qL+CRpkCiz4k4hvDpFXKA3InZFgwO+SGkhFtDpQ76I7MfmvA3Y2GdrSeqZufMv5wGQAHU02cXaP
	LzUdWOwZ9BVScqewrGhNw5RopeDldXTxOf0ULzgSxjDQmEFkTObPqa1C0qbtk7vOmK+aIcG3t94
	xfjjZr3LOfUD3S56c8rqEqzRD/N0lbZ5MYpVFD0mKpjMxT+uLNrStMo0UAGDjDHRsKBzWKxMl09
	awaaiiziVT4flC2A5UrlKAPBhuF7NrFKBbjFk/K8f+9vc2U1pH+/jNxw96JG9v74O+5G2xrpJcn
	o6l5hkFmB9bb0fhnMEUtqo+f4NMlgXk7HIYLCmZjC04h6QRFzgZSey4xduwFMAV/IEuV5J4Yy4y
	6e4vptBZnTvd3tLu2wzAWTgrIu7EhVL5hA9XgjfOefJfh7iRqwlaegZLFtXOqoLw8OCwAMqz6M5
	gH8iXGnqCp+asSHvZD6ZXcAime2VY9bgQx6sFxPQeODz2dkhzVGv9sdnkGsjN34fO60eSOe2GZs
	HAvTGk6mvXIlWhLVhZSHK2Braj8gUNR66oI9b39KjHyEtA==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr32375359eec.24.1798643763953;
        Wed, 30 Dec 2026 07:16:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm85490200eec.3.2026.12.30.07.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:16:03 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: st-nci: shut down SE timers on remove
Date: Wed, 30 Dec 2026 22:15:56 +0700
Message-Id: <20261230151556.827283-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

st_nci_probe() initializes info->se_info.bwi_timer and
info->se_info.se_active_timer via st_nci_se_init(), but st_nci_remove()
never calls st_nci_se_deinit(). If either timer is still pending when
the device is removed, its callback can fire after nci_free_device() and
devm cleanup free ndev and info, causing a use-after-free.

In addition, st_nci_se_deinit() only cancels the timers when bwi_active
or se_active is true. That is insufficient because:
- ST_NCI_EVT_WTX_REQUEST re-arms bwi_timer without setting bwi_active.
- Both timer callbacks clear their active flag before finishing, so
  st_nci_se_deinit() could skip waiting for an in-flight callback.

Call st_nci_se_deinit() in st_nci_remove() after nci_unregister_device()
and before nci_free_device(), and unconditionally shut down both timers
with timer_shutdown_sync() in st_nci_se_deinit().

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: 8ae01f796771 ("NFC: st21nfcb: Add support for secure element")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nfc/st-nci/core.c | 1 +
 drivers/nfc/st-nci/se.c   | 6 ++----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/st-nci/core.c b/drivers/nfc/st-nci/core.c
index 1ad3275e6c14..f535c8ecc3ff 100644
--- a/drivers/nfc/st-nci/core.c
+++ b/drivers/nfc/st-nci/core.c
@@ -166,6 +166,7 @@ void st_nci_remove(struct nci_dev *ndev)
 	ndlc_close(info->ndlc);
 
 	nci_unregister_device(ndev);
+	st_nci_se_deinit(ndev);
 	nci_free_device(ndev);
 }
 EXPORT_SYMBOL_GPL(st_nci_remove);
diff --git a/drivers/nfc/st-nci/se.c b/drivers/nfc/st-nci/se.c
index 607ec768eb7b..8ab18cb23386 100644
--- a/drivers/nfc/st-nci/se.c
+++ b/drivers/nfc/st-nci/se.c
@@ -751,10 +751,8 @@ void st_nci_se_deinit(struct nci_dev *ndev)
 {
 	struct st_nci_info *info = nci_get_drvdata(ndev);
 
-	if (info->se_info.bwi_active)
-		timer_delete_sync(&info->se_info.bwi_timer);
-	if (info->se_info.se_active)
-		timer_delete_sync(&info->se_info.se_active_timer);
+	timer_shutdown_sync(&info->se_info.bwi_timer);
+	timer_shutdown_sync(&info->se_info.se_active_timer);
 
 	info->se_info.se_active = false;
 	info->se_info.bwi_active = false;
-- 
2.25.1

