Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839412;
	b=XfqPYJOLkin5PocEnPgDKiPbzdtxUF42CLWxGhJ7QKOPqZU9ujMPuTa/xnkdN2xio/IS
	 Tnv80t+Iu3peRo8fF0spTjzW2o6F9xx1Z9HjxqHxYpGTrkdpZntSol4I75a1mj5JUct21
	 oM1K07DyMP6w5o6AE9iSMPa0PPB0wbeNNL3EjbjC/sNFsaRPFt7UTaDZg9VIOThXfxDiG
	 VH1qWssHEHHnhHBR/i2H+gG2F7nejTx6Myb8JATjIJAhsh+NHbGfgOWNMs3xnaDaL8aSO
	 gkk74QJmtfUjBPMNmPMe2ui+by6wYksL8Gas9hHGsebcMsrhETx2AMGyJmul6bWKv0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839412;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0PomlYCYSIsbY8FjkH8gzaOAu1v8Jo3gxzMDG8YKJt0=;
	b=3DTsn7IdlGuzytwufMXHvyeH1QdNJ5yeOsR4vA2WbPfDz+IAGYIshe5UCeEDbAbix8F9
	 YYnrmn0YG6rIeaxIqP9tsAO8NgXi2LNai4RbMtT3eosJUcCbNqnhuabKxFMXsQm1+v88h
	 BULrA/AUUtR1LPpIlmGF7YEU+LveHTmOpsEak+9jSp9wY8rcEQPUTRrrXFFiPw6MMU4p+
	 huucjog0419dHGWJ+fUHDILbF6HW8ryVtZ7KXvXf/4vQBYms4KFn1Huxm0gjZNu36EoM6
	 4VjQJAVnesFE1htn8gKp10F97rEBiGF+RbY4drj0G+PjAo5s7jGb4A/7eXyBHMdueiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVP2PklW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CF5606A336;
	Mon, 21 Dec 2026 07:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVP2PklW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839411;
	b=vOWn8x8lYM5V46HWzZbI9/yaRrfa9elzDfxJ/M+iQC8r+9g8SIWV3ceNbBgWctDRur4d
	 Uh5ryG7G9UYpmXVYGj/Pav4ngd5jsaUvTCctIY3MFl2Ago7y3MqjbQ7Y4LWdbS68sEcHH
	 r20oyXY22M4p8o45Y0FqwirDueo15JFm20NZlbMP993cpBHcq4K/6u8EZDDinPlaIk5q4
	 Yk2q9cjD4J8De8NE3Y7q2lOZfGhg6O2ra5HFBgMaNXTYx3LqZ4+qJEwzx5GAHCBG85nel
	 6kQ0lkLO4ukEOXOcYbbK2dan72k478loI2jiPEhigFfu1qEFJ+tlKRMiylQOn4S+64Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0PomlYCYSIsbY8FjkH8gzaOAu1v8Jo3gxzMDG8YKJt0=;
	b=iFZt7BdeEBeOvIAKJKvrtE7ZHZpWm3fcuLC6Q8n96wN7uYotbEfh/+HIc5FFZv0ff9PY
	 bmu8f4ASb5vWS2hCZU3teDVQ5ls70VZii6AajHNcXoJDQn+3NNg0NerzleiqEz/oDEHjX
	 NiRq7inbCz/kaXkFWBsWAw18ID/uBWn96Bb8AJKfr/I6zpQU1WSIW2dn4nYOSfvSORYx1
	 lIssoD+WZH6wVgiFE7ywzsdZHWOweIgJYdzYFtydJZrcOynFNPVc5IGxRtOivDZ3PLTbF
	 pmGbNauUSPMM7b3jqa6lgxJPACFtMoIFubjb3pKVQxo0mL4dHGW0q0jPnNeMjl+pptA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FEEF1F000D9;
	Mon, 21 Dec 2026 07:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839411;
	bh=0PomlYCYSIsbY8FjkH8gzaOAu1v8Jo3gxzMDG8YKJt0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oVP2PklWoQEtjIabt+/RwiwDySc7P+WisAEAr8R1LvB9Z0hdl56HnXD0JthrRxfe6
	 yT13vYGZ6HabawbQc1uvha2WvaEhpNjpG2SsFPYr3dTMVu+9HkGsLN0CfAtklgc9GV
	 xnVrkHatst7lYSzg97hSPynwX0FkdV6vGYQRsw0/edOp5IF4NHDwO79Lshbglu6u68
	 Py9FjQ+OUMnK4/j7RSZlF/dOwyNzKkjhduCfZl2wOBkDCA9c2LSFK9+QdyXECLQF2j
	 5DaVS43CUHUmoCuXzz0U1qGmNetcjuyF5DWJgZKPktBOum+z5SFZILU0rdBkU6OwUt
	 Cc5Q5NnJHERnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D96825602C;
	Mon, 21 Dec 2026 07:50:10 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:50:04 +0000
Subject: [PATCH v2] nfc: nxp-nci: i2c: Don't treat an interrupt in cold
 mode as a fault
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
Message-Id: <20261221-b4-nxp-nci-cold-fault-v2-1-017a4c58a2f1@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WPwQ6CMBBEf4X07KqthKIn/8NwaMtW1pCWtEAwh
 H+3Re/e9m1mZ2dWFjEQRnYrVhZwpkjeJRCHgplOuScCtYmZOIuKcyFAl+CWAZwhML5vwaqpH0H
 W1uJVSqlVxdLtENDSsvs+mi/HSb/QjNksK7SKCDooZ7q8ynhyuIzw+3TOoo7i6MN7TzfzbPYvy
 MyBp7GVdWnkxVi8o0sVj+RZs23bBzZzTGrwAAAA
X-Change-ID: 20261122-b4-nxp-nci-cold-fault-78ffe9777ba6
To: David Heidelberg <david@ixit.cz>
Cc: oe-linux-nfc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Cl=C3=A9ment_Perrochaud?= <clement.perrochaud@nxp.com>, 
 Samuel Ortiz <sameo@linux.intel.com>, Lefteris Iliadis <me@lefteros.com>, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839410; l=2865;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=9s6eV7K9mUBGYy3P00XyIvZ9ZB1C8ecIVKS/t6TPo3k=;
 b=kGQ1YJjwRAgBqt1zqcz/WqN/a9+OpfUkDsV75bqnLJMeH168bEKssUtcFxvAZw2Nx4LqbiLt+
 6hAQziQtavQD0Mx23Y1BGbjJhhERGCr3ZWgo6p0rAf+8jn5gPd133mZ
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

On a OnePlus 6T (PN553) the NFC controller powers up once after boot
and never again. Each power-down logs a read error, and every later
power-up times out:

  nxp-nci_i2c 3-0028: NFC: Read failed with error -121
  nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

nxp_nci_close() holds info_lock while it drops EN and sets the mode to
COLD, and the IRQ thread takes the same lock, so an interrupt raised as
the controller goes into reset is handled after close() returns, in
COLD mode. There the IRQ thread sets r = -EREMOTEIO and records it in
hard_fault. set_mode() clears hard_fault only on the way into COLD,
which has already happened, so the next power-up starts with the fault
set: nxp_nci_i2c_write() returns it for CORE_RESET without touching the
bus, and the request times out.

The controller has nothing to send while it is held in reset, so ignore
an interrupt taken in COLD mode instead of recording a fault.

Tested on the OnePlus 6T on v7.4-rc3: five NFC_CMD_DEV_UP and
DEV_DOWN cycles over netlink all succeed, with no read errors. Without
the patch, every power-up after the first times out.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Fixes: 6be88670fc59 ("NFC: nxp-nci_i2c: Add I2C support to NXP NCI driver")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Changes in v2:
- Drop the set_mode() hunk: entering COLD already clears hard_fault and every path into
  NCI or FW mode starts from COLD, so it changed nothing
- New subject
- Sent under my real name; v1 went out as EMCP333 (David)
- Link to v1: https://lore.kernel.org/r/20261122-b4-nxp-nci-cold-fault-v1-1-fad784c73cfe@enser.io

Lefteris Iliadis posted the same change on 2026-12-13, after v1 of this
patch: https://lore.kernel.org/r/20261213071714.2125638-1-me@lefteros.com
Either version fixes the latched fault; I am happy with whichever the
maintainers prefer.
---
 drivers/nfc/nxp-nci/i2c.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nxp-nci/i2c.c b/drivers/nfc/nxp-nci/i2c.c
index 9eec67c10934..2e6516004501 100644
--- a/drivers/nfc/nxp-nci/i2c.c
+++ b/drivers/nfc/nxp-nci/i2c.c
@@ -222,8 +222,11 @@ static irqreturn_t nxp_nci_i2c_irq_thread_fn(int irq, void *phy_id)
 		r = nxp_nci_i2c_fw_read(phy, &skb);
 		break;
 	case NXP_NCI_MODE_COLD:
-		r = -EREMOTEIO;
-		break;
+		/*
+		 * The controller is held in reset and has nothing to send.
+		 * Do not record the interrupt seen as EN drops as a fault.
+		 */
+		goto exit_irq_handled;
 	}
 
 	if (r == -EREMOTEIO) {

---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261122-b4-nxp-nci-cold-fault-78ffe9777ba6

Best regards,
--  
Erik Peterson <emcp@enser.io>


