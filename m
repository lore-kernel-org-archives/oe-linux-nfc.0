Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476088;
	b=zhgYr4PXF1Lz3N0Hr2M68qE2V9J36HK3QXrMecpaopuUEmAe3+GZXSy/a5eLUinKyMwT
	 KZQlFUMppeo5eVROZpocnK5H9WjVH24MqE2E4+VKWvNyYYu7/EodxQ72X8toAZS0yAsAn
	 ykdbxpbKtjwuUmSmaPANMMTXBpUnWfZ/wQe475FKwmCCd0tsk8yxIBSSrVHTSTyRaW7IS
	 k3NGCU4RQgYgEY54FXCbg5c2pn/JTWOWP24nAsy9hukf1qBtjX4OZLnhKUeuXw91rciDo
	 hU4VSNmfY9FJLoTjFHUiiZ27PxFwy06uZtXqqDG8kXmbh8f4EzTStnqoLTK1jefDtAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476088;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/W5wEhHr3K1+kOp5niwOpO6A/8JSYGFnxnZXxohyRyY=;
	b=bzgCy5IDo6XHcca1BaCIyK2vP1QIjR2a1Td8CObAo+m47kug9hGMGMxHwDiXVBUjJesl
	 S8OWvabBEcJX0pilnw5ReOaZaveox28WyCKgcrBjGZnEospuPY65xkxndhJJezEBv46q6
	 fEmQyH2L+x8dZ2ENg4lYUnxSLGlKreV5wH6BhJ0nqN6KPIriMLHfgsT3A4DlFGVDqv4lP
	 MkiC528m+Qy4cx3BYFlOftZvTGwZ02BNeHgwo6gC4dRHWlpn8DgDwwh7nOc3N6PmMkT0j
	 bwmEZI87yBhRS+eAiSzMioSOtOY9ooElA4h1l77EjzBXl4mXlSmX09TsUgfiQTkqpFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfs52Ah7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED6B606A31F
	for <oe-linux-nfc@lists.linux.dev>; Mon, 28 Dec 2026 16:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfs52Ah7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798476087;
	b=gxQ0UgBt4Gyzi5K8GMk26qWY7eQQVrmfAEGicZ2wQ5YgnfJc/CpqxNsGiLSAZbw2QbS5
	 ACjARGO0Xou0qa0Dkc8PcvSKP74zfOED9gaa5RDoEyht8zSDXusMVs6jo5s/ohDEm9b0D
	 R+XqJAITjnRYoEFyzXfBUvN5749oxj1fGC82Sk9VzUANosBRXs8PVNneaYT1pLeUDdC9l
	 iYStXYTxLAxQqAtTEckXOSCxTBKWiSWF5q7crk8nxfzb6bn0raQf+PkOSwIgvLRswRa0S
	 cacGHxtNcqqV+7dmS+l4cBCH+/429QSSdE7cjChW/BnWZ9dOvPb+cRfWuwoicoLQkog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798476087;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/W5wEhHr3K1+kOp5niwOpO6A/8JSYGFnxnZXxohyRyY=;
	b=u7RqUol4S/WHSAT+ain+Qpnd+ntrErMpu6XEQY3H2uFmqE1geYLYNopF6filKeTKWRM2
	 ddlADK1pasdUvHm9egrV1E++Iu7vhJGQlHmsY7EWtVT79FjC4XsJcwq1vKotaOF9IHZU9
	 33Lf4h/uAbwL7YQECO+bKtXxbS7LQi/5Nt8G5YrJ/P0QaJff4Y68V4GKqX3iZZ1VqN2yN
	 1PwG8acOsavtRKXnflWB5LF8MJAW9rbuyMokkzoSAftp09+MeVZLasrDWVEj0iQBDh27y
	 3TyFmaf3K5YiGTY9eNDehmLp+KOi91jftDELeeyFxBJyL684DqyW5kVHx6yiO67l0WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 58B331F000D9;
	Mon, 28 Dec 2026 16:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476087;
	bh=/W5wEhHr3K1+kOp5niwOpO6A/8JSYGFnxnZXxohyRyY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Vfs52Ah710L1VfFL+LVVXR6Mp9Sh/PNc9TMKwhqMHrggYs7Z8LfGjMCayYbdr7ytA
	 EOiGd/ppjFOdi5Uwb4vRHpIGqO4IBdJDPKtZtjN7o4UATQ8iCLI7cvg5nVvrBxsGoG
	 ZLIWI3B86Gzg5oKLJgYiNopbpPBB0j42mUTpbQfkqw9JNCEtC1D3feWGxHtqZV8NmV
	 jTSwtl39v2ccq4UVJLu4HiHZ3E9u2Ii/HE6Gxpd/48wGo5PzfGAWjPDlqdd7XmzJHN
	 w9jYw/d4/LJvr1ZWFwssmG/QgPwgVqGHZZNdD5edvwKGKAtSb7z8oanh2q8ca8iWFd
	 39/oOxG+ZDdMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB91B583E6;
	Mon, 28 Dec 2026 16:41:26 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Mon, 28 Dec 2026 17:41:19 +0100
Subject: [PATCH] nfc: nxp-nci: do not latch a hard fault on an interrupt in
 COLD mode
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-nxp-nci-clear-fault-v1-1-9ade9951dab8@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB2IMXXRq4iLZJy0UySVREWQ3
 N2oy7f4/4DEUTjBuzog8iZJ/qGgqSugrw0fRhmLQSvdNVq36AyGfcZAgjSxjejtOi2oOlZklfH
 0clDiObKX/R73w+O0uh/Tct0g5xO9GCczegAAAA==
X-Change-ID: 20261223-b4-nxp-nci-clear-fault-06e0ca04fc5b
To: David Heidelberg <david@ixit.cz>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Samuel Ortiz <sameo@linux.intel.com>, 
 =?utf-8?q?Cl=C3=A9ment_Perrochaud?= <clement.perrochaud@nxp.com>
Cc: oe-linux-nfc@lists.linux.dev, Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798476086; l=2061;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Zk0BE5sxEndxPu0/1oeax6DBCrzKVK+D8j3iDvAN/tE=;
 b=p+iUNEPx4mqlE/tQjUWAQtTF9COohnOoUqy5yH4HGxfW2HMRMpI9PDsxF66Htl1sFAGjeqSr3
 CNRSEsus4TCBoaIZ23nXOreWAP7oz0Wz8nzUb7tDoQMl5ReQ6ESqDk5
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Reply-To: petr.hodina@protonmail.com
Content-Transfer-Encoding: 7bit

From: Petr Hodina <petr.hodina@protonmail.com>

nxp_nci_close() powers the controller down and sets the mode to COLD
under info_lock. An interrupt that was already pending when the
controller was powered down is then handled in COLD mode. The handler
treats it as a failed read, returns -EREMOTEIO and stores it in
phy->hard_fault.

There is nothing to read from a powered down controller, so an interrupt
in COLD mode is not a hardware fault. Ignore it instead of latching an
error.

Fixes: 6be88670fc59 ("NFC: nxp-nci_i2c: Add I2C support to NXP NCI driver")
Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
On the OnePlus 6 (NXP PN553) switching the NFC adapter off and on again
from userspace fails on the second power up and only unbinding and
binding the driver recovers it.

The cause is an interrupt that is still pending when nxp_nci_close()
powers the controller down. It is handled in COLD mode where the
handler pretends the read failed with -EREMOTEIO and latches it in
phy->hard_fault.

Ignore interrupts in COLD mode instead which avoids the stale fault
in the first place and does not rely on the ordering
between the stale interrupt and the next open().
---
 drivers/nfc/nxp-nci/i2c.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nxp-nci/i2c.c b/drivers/nfc/nxp-nci/i2c.c
index 9eec67c10934..e119f4497ab2 100644
--- a/drivers/nfc/nxp-nci/i2c.c
+++ b/drivers/nfc/nxp-nci/i2c.c
@@ -222,8 +222,12 @@ static irqreturn_t nxp_nci_i2c_irq_thread_fn(int irq, void *phy_id)
 		r = nxp_nci_i2c_fw_read(phy, &skb);
 		break;
 	case NXP_NCI_MODE_COLD:
-		r = -EREMOTEIO;
-		break;
+		/*
+		 * The controller is powered down, so there is nothing to
+		 * read. An interrupt that was already pending when it was
+		 * powered down is not a hardware fault.
+		 */
+		goto exit_irq_handled;
 	}
 
 	if (r == -EREMOTEIO) {

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261223-b4-nxp-nci-clear-fault-06e0ca04fc5b

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


