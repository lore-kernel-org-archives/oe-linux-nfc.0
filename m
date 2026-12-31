Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749067;
	b=cP6f7AsSBl3gKUQ8FgtEsIUsOOPWPcdvxJRwXJBExFW1ddfaKswPMiwG04hCHBRwaacu
	 JHM3lrrxjOJkstcNeqyPn9JwKQL6yjlR/8AOkgHwzh13FQuJcGD4WwcvG2qhzAGFi9Vjv
	 o7rWPAGLMMv0JMQ3yqgHY7xr3TPd9VQqDtZ3rLqD/XMy45QA4g8jSSMM2FNEel3bOd3P7
	 0lMj9OMlwTRU3zZzwJu0wYDRmev7LMRA67EFvQkXSPNww9+1dYTTAu4ViklmwZcD1RgmW
	 0++lfJdV11sKejMAHV3XCJJWW2DlMmiJ3BJcz+NAnEOytyX+uFGzhw6DgQNv9aTEfNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FZRbrfpNEUNbBYA/jYu06zuV0m3wxjuozDYPYoPtUOI=;
	b=RjsJ4SrwqWzjpUDw/x+e2GuNNNF1brTbACKlX6WobDEm4qaLz4yV1nagfgL7sD5mMvrj
	 hPEXgVP/XJVJuZSZXoeah9xoUqVbtInbYGi0Sxed5XVWPHMz007HBUCGlSKQGDoE+WEzQ
	 BL9WhvdftVqql3smm6PonmI5ODgWhe9ebyOx9gZmSBVxlUIDQbPvjTXmUiekR10IfTrtA
	 ol8X9kMfY/Kty+VOSQ86YdN8qrF/M76JvZuI2aqW4wJHvukaXBQ+fP/jx/hASiGgc0qRQ
	 gmniiqfsufgPY7TOhJsvd2+FOoQlv/KIPH6nFthfxborQT1K8Kc00ukEPOABEPAWCsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGFh1Y7C;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1538C606A683
	for <oe-linux-nfc@lists.linux.dev>; Thu, 31 Dec 2026 20:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1538C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGFh1Y7C
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4528045b3a.0
        for <oe-linux-nfc@lists.linux.dev>; Thu, 31 Dec 2026 12:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749066; x=1799353866; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZRbrfpNEUNbBYA/jYu06zuV0m3wxjuozDYPYoPtUOI=;
        b=eGFh1Y7CaEOUsgfMOjRoLHd0GBAUBAwVApytV0qtbOHQ41h7WsmmiOAMaoqa7qJENU
         K0ECwuNnbbhGoKRC3tia1CCHXAKF5wgjlEkOoAfrUiJ4palB86ZEQ45+u0oMHRRMbrJK
         tWS7Qv1mS5/K8qPEgLy1bfHDg6vZ7zcYAsBzjuTXMkK9MhPcBbuuMe1FOdUwW4ZAfmmv
         USPrp/iopVbjPJI5z8RFCqXw/VWl9v1kZ7+NgRy+uy/svXsuqFgo+7ZbnfqY6Z3RTrxx
         DjiWZK40CSUZhX+VtSFS5PV8WEXDGMKza71G9amyrLs5xJFcRQ2R5X4FWCzTW0SAACCN
         3qWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749066; x=1799353866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZRbrfpNEUNbBYA/jYu06zuV0m3wxjuozDYPYoPtUOI=;
        b=eM6nu58QYwiZC84PKOaGUgkvwJf+OxZnMT6IK4wsD739TDf4gfy71+Rj8vpiuFW2xJ
         2AjuwJSnJPrBC0LOQ12UeI0OG8bF0wFcOW51213c6FmRjv+Gcz5heRciovluZ3ZtR4F/
         741RT7/Rooncxefffign93E4snZCBp6rfYS5j62xX4JQKlNtmS/E8/0s0vvSGIr4V+nY
         ZEEVlZWAYRS/YlSrt92TDnZ4rndMfTJoBDCy3uNPJ1BIUnO+6paVJil0EdYGodUpXFLO
         K5Plka61nuvTcoAuZUr8v1eE6nYBgoiyWQpZYpNivwnbzzKlj00U0dJ0450dCjHgwFY7
         xNbQ==
X-Gm-Message-State: AB4q+uGCDLiLOxg2RtgoLnW7Y1GJhxup2sbtrNqH92Be4qNcWKrNPe+5
	ds+lS3D+czVVKaJ7Ty9LA5uMnuz0QI+5Ic6t0fCL4QI+MMBm2uKzGmEe
X-Gm-Gg: AZFdTZcXCWyQ/KWk3rlDSzusaC2X4tsRP1DWPNfPUFDPUayc6aO5njRCMiteK969kOv
	lZ3W6dYWg6ot4Yc3q9ItdYkYMWgIDsSmBIjb7QnQsOi4wnTef+dnD18A2BekyQ+CeVtC+KL3MJv
	khIkJEBWL1Hp+ih6u3IY2AuuwJIihn7SI67sNqRVCDmwbcpDUke/2jzh74RXQ8j2qC0JUv0GhcK
	/2PvT3y79w1ieQE910g6BGJoIX1QEqB+VHRCxjlaF2LzoWitZ9DGSUN2HWlIf7NQ2yxilYKdQ0d
	bQbYcYrlWbWjGiO2ux4XDjZxNLOrER9VDvxB/rlwAS5PKu6el4GgN/ggVMuKYYHV+wIuFDqOjdn
	83S3tF2SiEUuPk8xBG43IVA3+3l9pipL1XiSmt5wqCa4wRN1olYdgaEDXZGm+7FARziQFA2YAB8
	F0EPQZsfmCUGhABmRQbRyFVxuGzxzzBT0miK3efasAtIlnrP6xeHvRWRN2QwzGZOVPB+CbFLPQ7
	3gWLNBDOb3EBWdTFU6uKi45nmXkY9fCKu+LROgjBtEuebTumxyst+0rB4K3BRa/F7jrbVZzYuz/
	zrbEnj6QRSq10Tq/1ej7L3VVKFfWmHneuiE=
X-Received: by 2002:a05:6a00:aa0b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8f26f675997mr18188930b3a.3.1798749066226;
        Thu, 31 Dec 2026 12:31:06 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm27321382b3a.32.2026.12.31.12.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:05 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] NFC: pn544: i2c: free the IRQ before cancelling fw_work
Date: Fri,  1 Jan 2027 04:31:02 +0800
Message-ID: <20261231203102.3228021-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

pn544_hci_i2c_remove() cancels fw_work but leaves the devm IRQ
registered until devres teardown.  The IRQ handler can schedule fw_work
again after the cancellation, so the work runs after the phy has been
freed.

Free the IRQ before cancelling fw_work.

Fixes: 06c660340f1e ("NFC: pn544: i2c: Add firmware download implementation for pn544")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/nfc/pn544/i2c.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nfc/pn544/i2c.c b/drivers/nfc/pn544/i2c.c
index fcb0c7e..617f859 100644
--- a/drivers/nfc/pn544/i2c.c
+++ b/drivers/nfc/pn544/i2c.c
@@ -926,6 +926,8 @@ static void pn544_hci_i2c_remove(struct i2c_client *client)
 {
 	struct pn544_i2c_phy *phy = i2c_get_clientdata(client);
 
+	if (client->irq)
+		devm_free_irq(&client->dev, client->irq, phy);
 	cancel_work_sync(&phy->fw_work);
 	if (phy->fw_work_state != FW_WORK_STATE_IDLE)
 		pn544_hci_i2c_fw_work_complete(phy, -ENODEV);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

