Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236954;
	b=IMpiqMD082E6RaCt2nUOWlZcoHspe7JYOg6nhOtJLVgsetb8vu9P1p/QHi72t2pzNYR9
	 WptNYWT+cAj0R9F9JZZBQ/Gt4Vo8c2IQl3XXpJTyVjQdygPcL1DZC/dX7hDsmMtGhMaDu
	 peVObgQ9WGrcqpeygtXHaRLOuv+rPiaeb5fFtoBevE+QNpOiVtFLOFtgVX2bFeG7MNw5E
	 qH/nBc5AvHM3Ps37jKo/URSZPt3OW2RKtZmslkV2V5cSH+M+SJykOELJZ1fyQjtjIz/UI
	 n5HhJEhsjqZ4kEfUpZdfm0bb6ZqpKg2A3ZRC8apyLmCIbtzelCYy/OykyRJPP7uHxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236954;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=tIaqQ2AJryabeCigXSzpAMdXg09Axyoyc5Na0nBKn9A=;
	b=mxfrflIOXuodb4XsGbiv0y+iUzKiNjhcS58jsKEOF5gcreJZEj+NXLzEkAxzEDAs7p/U
	 OHTw5egQ1Lg3QqoE3JTJ0zsENjpZpeLyyO8QfaZvJM+SNniVPGTIO/ZTN7mYIyyPUCAZv
	 56cuMwWuOGqqDnL1clVodfWrbCyd1LF0FS5U79X2NC6N2mqB1Pq+/Fdwf0od0efwrfla6
	 BLt9bAdhQTc8wtXWVC1rJ2DRxv/OapIG4bsV39Nc44AB5kMj4DIIAvJ2JnJRuDaV+UgaA
	 hPs/scfoFLfa2z45agdoELkWbPLayJ7CJ2R8O8alJFboDjvdqgNxStEO1RVRPr/0dkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FG1bs0kP;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4E2606A336
	for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 08:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4E2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FG1bs0kP
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d38489e;
	Mon, 14 Dec 2026 16:29:10 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] nfc: st95hf: initialize the locks before requesting the IRQ
Date: Mon, 14 Dec 2026 16:29:09 +0800
Message-ID: <20261214082909.2497114-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273ab84d203a1kunm115c12e7190236
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTB1IVh1CGR8fTx0YSRodSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FG1bs0kPKWPCuMrmkgdZLaJmc8fK7w6l7BG0R1k1JDpG/L/2oO/iB+KqmsyyNo57fcopzPNhkt9YxY6Mib+t+v2VADifP26//jY3ZD5rDbKxP6UH0tUlvEJmSoxuQCv6H2AVWsaDPDMJbzAzkP5NjAaZobEpo/xPjbcmeDO3fUk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=tIaqQ2AJryabeCigXSzpAMdXg09Axyoyc5Na0nBKn9A=;
	h=date:mime-version:subject:message-id:from;

st95hf_probe() registers the threaded IRQ handler before it initializes
exchange_lock and rm_lock.  A falling edge on IRQ_OUT in that window
finds the zeroed semaphore with count 0, so down_trylock() returns 1
(already held) and bypasses the !down_trylock() guard; the thread
handler then locks the uninitialized rm_lock mutex and dereferences the
NULL skb_resp.  Initialize both before the IRQ request; a stray edge
then sees the semaphore initialized to 1 and takes the existing
"unknown context" exit.

Fixes: cab47333f0f7 ("NFC: Add STMicroelectronics ST95HF driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
W=1, before and after the change: no new warnings.  The patch applies
cleanly to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.
No runtime test was possible.

 drivers/nfc/st95hf/core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nfc/st95hf/core.c b/drivers/nfc/st95hf/core.c
index dcc9e53..1aa4af4 100644
--- a/drivers/nfc/st95hf/core.c
+++ b/drivers/nfc/st95hf/core.c
@@ -1117,6 +1117,9 @@ static int st95hf_probe(struct spi_device *nfc_spi_dev)
 	if (ret)
 		goto err_disable_regulator;
 
+	sema_init(&st95context->exchange_lock, 1);
+	mutex_init(&st95context->rm_lock);
+
 	if (nfc_spi_dev->irq > 0) {
 		if (devm_request_threaded_irq(&nfc_spi_dev->dev,
 					      nfc_spi_dev->irq,
@@ -1177,9 +1180,6 @@ static int st95hf_probe(struct spi_device *nfc_spi_dev)
 	/* store st95context in nfc device object */
 	nfc_digital_set_drvdata(st95context->ddev, st95context);
 
-	sema_init(&st95context->exchange_lock, 1);
-	mutex_init(&st95context->rm_lock);
-
 	return ret;
 
 err_free_digital_device:
-- 
2.43.0

