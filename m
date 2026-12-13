Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146249;
	b=Cattwd19FI06z9AkbfP9uNMdI7x5pDY8KDY0bZwF4JNuGYKsex2U1bk32I2h7UePZimV
	 wRZqdKrNjt2Txt05cGwLElfFZplBhnIWqD5HBRTrKWKYutqzNSjQCiRm10wK7eDD/MOdA
	 6kZjw+fJqyCAm+4t3wMxoNA9XDEbuW57bpgEiCyZcb2hGvOXO0bA44dmcbGiNyD7usd7R
	 WFJwEIR+9IW9bdKbssDYdiBbipgvWBx8avZiBng+aZvLKvRpnLrl00U7gPD/gdmc/IdHE
	 PCOxqMQ2xk3k3yMpkuZ1bTZAzlOmGYdWLEr47K5MQm/ycZsxHXS5mXMjXkWQA6+0vVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146249;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NyYGzTMzEnRI6qf1lvkyo8WOlXYUu6YwSMv/cOtQfy8=;
	b=o4JU0uE5bNZPEx4V/piKCqXdu49f7p2/DI0augQ2/H97Iu+tokmsqNb0iybsAeNAUp6U
	 xGPerHgYJ6ZDBjlncPpY2dVhBo5HDnfzTgRx7gXyBY7ggOMnM45E1GLP20TUXx7T6u7fj
	 Wqs0OjmfQRVohl9N6J0M0alZDNPmV2Qx1bOTM2mGnWpfLOj2ze/7L9jQd4NQO7tmI9ojb
	 OtIzBHUeEwFfqbQ8jLPNU+SQHY088Dx/0ApnF2qlX1OBv7FhvmtZFMqXADp0+zwSuD9pX
	 fAFd8ycFYhMd2sw1+STF1viytiPl+Z+2/ITeg0kOrVZPcTCCBI3/6qJ/7ZnZRuw+AJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lefteros.com;
	spf=pass smtp.mailfrom=fe-bounces.lefteros.com;
	dkim=pass header.d=lefteros.com header.i=@lefteros.com header.a=rsa-sha256 header.s=fe-e48e289c54 header.b=R4pBzOjB;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=SwwVWUM3;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E3E606A327
	for <oe-linux-nfc@lists.linux.dev>; Sun, 13 Dec 2026 07:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E3E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lefteros.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lefteros.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lefteros.com header.i=@lefteros.com header.a=rsa-sha256 header.s=fe-e48e289c54 header.b=R4pBzOjB;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=SwwVWUM3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lefteros.com;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e48e289c54;
 t=1797146242; bh=NyYGzTMzEnRI6qf1lvkyo8WOlXYUu6YwSMv/cOtQfy8=;
 b=R4pBzOjBMmemXP5wybVg0VQ1lTuUPMcEXb3u7tQAGNhUQbBFt/WIPNQg723z4mSRiRE0HTnqs
 tttz3NOQeUa7TPV6xOKwwfNM6eZ/S4yCUfm4CSoc2zJt9twFHV1Cx+f96NMmcQfE2GP0dHnzFyD
 +E3xJy7+VgyQ6Chgr3ihMiY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1797146242; bh=NyYGzTMzEnRI6qf1lvkyo8WOlXYUu6YwSMv/cOtQfy8=;
 b=SwwVWUM3o+NHW9r2oKqCLmWg88lOhqQzbwS4NiCjTjQhu3KchA52qHM/znv3etuTHJfUnXaEm
 I9v6IvINQbUrX18/Vo3nynbs49O6SZ1X3xMFisuyfhpHxb3l4QFIvnQtYWv2ig/pezkRuKjhE/O
 DgDvgsHJQev/Nr9sV80pWDY=
CFBL-Feedback-ID: 6b1e467cacdf86e92e97d78a:8067529bd3725d78799ca7502c8fc3be
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1e467cacdf86e92e97d78a
X-Forward-Email-Sender: rfc822; me@lefteros.com, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.52
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lefteris Iliadis <me@lefteros.com>
To: David Heidelberg <david@ixit.cz>
Cc: oe-linux-nfc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nfc: nxp-nci: i2c: don't latch a fault for an IRQ in COLD mode
Date: Sun, 13 Dec 2026 09:17:14 +0200
Message-ID: <20261213071714.2125638-1-me@lefteros.com>
X-Mailer: git-send-email 2.56.1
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

When the controller is powered down (COLD mode) the IRQ thread treats
any interrupt as a read failure: it sets r = -EREMOTEIO, stores it in
phy->hard_fault and logs "Read failed with error -121". In COLD no
transfer was attempted, so there is no fault to record.

This matters at close(). nxp_nci_close() holds info_lock while
set_mode(COLD) clears hard_fault and the mode is set to COLD. An
interrupt that is handled after that, for example by an IRQ thread
that was waiting for info_lock, runs with the mode already COLD and
latches -EREMOTEIO. Nothing clears it before the next open(), so every
nxp_nci_i2c_write() returns -EREMOTEIO and the NCI core times out. The
failed open ends in close() again, and in my log the same -121
followed each time, so the fault was latched again. Three power-ups in
a row failed like this, and unbinding and binding the driver brought
the adapter back.

Treat an IRQ in COLD mode as handled without reading and without
latching a fault.

I saw this on a Pixel 8 Pro running an out-of-tree kernel. Its NFC
chip is an ST54L, bound there with "nxp,nxp-nci-i2c" as fallback
compatible, so it is driven by this driver, with some out-of-tree
ST54L setup added in core.c. The IRQ thread and close() are the same
as mainline.

Fixes: 6be88670fc59 ("NFC: nxp-nci_i2c: Add I2C support to NXP NCI driver")
Signed-off-by: Lefteris Iliadis <me@lefteros.com>
---
Tested on a 7.3-rc6 based kernel. On 12 December the unpatched driver
wedged after cycle 5 of 8 adapter power cycles with nfctool: a -121
right after the power-down, then every later power-up timed out with
another -121. Today I could not trigger the race again on the
unpatched driver (100 plain power cycles, 60 with RF polling running
at power-down, 15 through neard: no -121). With this patch: 100 plain
power cycles and 41 with polling (stopped there by a heat limit), no
failures and no -121. So the fix follows from the code; the A/B did
not reproduce the race.

 drivers/nfc/nxp-nci/i2c.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nxp-nci/i2c.c b/drivers/nfc/nxp-nci/i2c.c
index 9eec67c109..0b5c53a098 100644
--- a/drivers/nfc/nxp-nci/i2c.c
+++ b/drivers/nfc/nxp-nci/i2c.c
@@ -222,8 +222,8 @@ static irqreturn_t nxp_nci_i2c_irq_thread_fn(int irq, void *phy_id)
 		r = nxp_nci_i2c_fw_read(phy, &skb);
 		break;
 	case NXP_NCI_MODE_COLD:
-		r = -EREMOTEIO;
-		break;
+		/* Chip is powered down: nothing to read and no fault to latch */
+		goto exit_irq_handled;
 	}
 
 	if (r == -EREMOTEIO) {

base-commit: a6e8af805b19d6301cb633ac8921d127c27797b8
-- 
2.56.1

