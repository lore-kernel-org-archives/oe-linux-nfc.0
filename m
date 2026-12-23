Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027734;
	b=I0zqTAFKIQdsLaeGviQuO3Xb37fZvcuy93DAflbhiU7c3W28VIRjvnS2fYaL14N3EhhX
	 brWZ2JKWL5OulpRLTsC03+QKxGd5mn2NF96ic/JlUTURUcMX54xVaOSMu+eD1m8N7OMAx
	 PbU50YkX/+OVk/lX2+eyfYuDESibQZ8SkDT1AeL3EVcBrgrBcA/0v/PIHVx71/zAL8PiD
	 VLocflXj/rWY6OVIeLw91UIxnqlKJWwaYhvYmLNByBUMW1Nz5ck1ddcT/01p5MNhUAz/N
	 uqhOyE4FkGWQAV0uoh0ubQEY8DmHCZn2YPe47aY5os43lAGR+w7Ue+sJJkZ0Fdnn91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027734;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=fpcCqkKQxQIS2RC/sH1OnGnn1TnQItbaYVa7or56wbU=;
	b=xvr4zJZBI384KA/qu5VlOGutffHt+jtf7NyZDtERdzozDGds09QYo4nC4jGK9iRSrTBd
	 RY/OMSwhqFkvT93WOU5O6KpObaz3rHESZt0/m3ufM3VjN34qlmlK+fm+ghfYxsgweVv6A
	 0CpikwdAvZ9MWXRQa5MpWDaEXZ1tdyZKcBWXgfSPoSDO19wdvvXsySnrs2BNZKcDXesGm
	 ZvZB1Lr1U9m6v7FtaL6UVf1K50d00Ekm3xFrcdNExMca4Cuf3oZLQAF2qPkb8DcPBMLVo
	 j5bpoWLA+fk6W+CpQSmu50Ndaf30vGr5THkWeVShaHhY7laZKYYA2fy4PFsdFCJIESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=B0fr0OQ4;
	arc=none smtp.remote-ip=198.54.127.132
Received: from out-2z4y-a132.jellyfish.systems (out-2z4y-a132.jellyfish.systems [198.54.127.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDCE606A31A
	for <oe-linux-nfc@lists.linux.dev>; Wed, 23 Dec 2026 12:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=B0fr0OQ4
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW483rTdz2x99;
	Wed, 23 Dec 2026 12:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027722;
	bh=fpcCqkKQxQIS2RC/sH1OnGnn1TnQItbaYVa7or56wbU=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=B0fr0OQ4aLKV4Y47mhVpYrEnTBUPdc4uzYknknDHY3+Rm/zjeH+BDHtFMl0yO5BIZ
	 8E1kWJJKEWysDQOF80hcj/uMOws2ia5cfxzbshI1Kvo6hghGETGqk4ji9MnrhlARUE
	 liEaLsIXZ0TYZnrgw3EztNowxb2Z5/ETYyNG7TOZtagX2n1usq8H63YzoF1iD5rizH
	 UGPIwUY+ACZ2pxt+71qT+GFVWTqneLs8hX1pgT4wTpS/yUQBAS1yhobEIojDBIALH2
	 irj/6VVULXz7JjKeQWcv54KKwNmzEZ97ITF1CVHBnjwpB1p88e8+VBdJYorbjeKviI
	 wrEtyRdYScpqQ==
From: Ilyas Mallah <github@ilyasm.dev>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH 3/5] nfc: port100: check the length of TgCommRF responses
Date: Wed, 23 Dec 2026 13:08:16 +0100
Message-ID: <20261223120820.41792-4-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261223120820.41792-1-github@ilyasm.dev>
References: <20261223120820.41792-1-github@ilyasm.dev>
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
X-Envelope-From: github@ilyasm.dev

port100_tg_comm_rf_complete() reads the status and the target_activated
byte from the response header without checking that the response holds
them. If the status bytes past the data happen to read as success,
skb_pull() will not remove a header longer than the data, and the short
response is passed to the digital layer as received data.

Complete the command with -EIO when the response is shorter than the
header.

Fixes: 7227c0216d2f ("NFC: port100: Add target mode support")
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/nfc/port100.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index d1873d7af3a..eba7cffbdb8 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -1347,6 +1347,12 @@ static void port100_tg_comm_rf_complete(struct port100 *dev, void *arg,
 	if (IS_ERR(resp))
 		goto exit;
 
+	if (resp->len < sizeof(*hdr)) {
+		kfree_skb(resp);
+		resp = ERR_PTR(-EIO);
+		goto exit;
+	}
+
 	hdr = (struct port100_tg_comm_rf_res *)resp->data;
 
 	status = le32_to_cpu(hdr->status);
-- 
2.53.0

