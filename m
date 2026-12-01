Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152439;
	b=BW5ECNU8ShcIJ/YMztUchIaGkQZpyeb6Nq9knu7f9gvJfqQndSo4V3g0nNBHB6sseWgK
	 bWgcyTY8QCkz2yThoTm36hvWThxdlsBe9nAVERbFKTpZwxBszIXBzzxH7A194y0LEn2nM
	 t7LMfsgIL97+ntP12ux8bp3/Ed2yy3DhnUc8WT1m/pNONrtsvqui7S9NX9vp4m0XZzx+0
	 JGy6Lb8vLKbLaZpU2VE1/ocDFXwaWJ+eHDOz6dE9NUbxpzRZdPC18XuRyQKTngjN2bWEe
	 e34p+gKotnogr35O5wkuB0PpOkhx6Xv/Riycas08QwYHk5EF/1G5pJaajLY8B3/s/sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152439;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kssX9y58vZ3G/eGKRP/mucRkTg69HHUltEtL8vIqJm4=;
	b=HMD5DVeG4tKlYNycYgnwyh9bfL61WB5H3Khd0jFxmRF07z9AdbqcDETNpmDZTTN/iJ+V
	 zjoUINDkpm2vvBR3mlQ/A6yEibEPW/YF01plI8WqfvWAeoOljLxYP4RaA9VUmfLs5Beip
	 8IEC8G8jMB3u8Dh+xCzRt2aIf71EdxXHRk7T+oiq26OgYseZiHkend7ErEr7RHSPD/p0N
	 ggJcEN7MMEnb9rLFMq0VjzrWEnN0moRPwqgc9e/FdtG1JSIRofG+ipmuLfnr0e7J60Muk
	 QWUI+adPsp2ced8fQX8hD17e05R7m8GDnZTNJV0WHHH7egHN8Wd903vb4CthM2PElpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlYCORCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF28606A325;
	Tue,  1 Dec 2026 19:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlYCORCs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152438;
	b=nwBHC16/Bb21RGg6sJTtyYqYFpKdcIwh8grTLLPhfKLF0URGDLarF67anFMW5OwDyM7p
	 Fpd52BNEIqSpHcvcoS+mz/npzdQt/INASxnajRfiflbt0xUB6NKqEuSeY2vi2d16sSjoq
	 1I6Eb1yU0xWOTvSAYXxRcKooAu2H3D4CA9yy8l0wFPlFoJR4ENnBlci63HZKEi9Erhj9K
	 hq4TSYNQKx07cf4eH7Gn2GnI1E/9xc3Wk/GWzLVwthEteLPdJxcTKwB0Qi3PJtfbR/mpN
	 1a2oALSoVrvYOLSQIdKkMl3sim0rvy1FzZiIn0LuXGHqoHaQ7TG9ZZQ4CKV+iZMF4XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152438;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kssX9y58vZ3G/eGKRP/mucRkTg69HHUltEtL8vIqJm4=;
	b=glKeaEeTaVl1GXMvdAt4+xX+KU+e38Shhmt6JOLl5qU3Bd/jZCOBQ3OZ8wvRzAXtERRq
	 CUrWkso+TuQTx4cJT6S4l9530lPV43ldyhkjsogPSDUn1Gp2VkL5nNVOmZkPwnMHJD+mU
	 x0pqbmC3AyQ3KLG4A9sF7pqwroByt41WQYHMWmj8x4QBQJIbHA6+pcWN5DLLW7iyVPBsV
	 Cj90m9J2Us/wpbLo81zUupVR4wEfDx/Xm4ZPtqQ2AA4T/jchesrYmcG/0goGasSfOJwmD
	 wUrgVb98Q0dMANZco7x0TBy1YKAETAutvt/JAXLKx+bktJWGwHnn1+c/E5DhcMgYa/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EDBE1F000C1;
	Tue,  1 Dec 2026 19:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152438;
	bh=kssX9y58vZ3G/eGKRP/mucRkTg69HHUltEtL8vIqJm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OlYCORCsEYB9wyGixU7eMGTSiWheMq88vucWT1iz7LlTEGKoz+aHDqok8uZHTO9Dg
	 jEgfZF210prj7AKoo2v5HuF54caAOndRTliBERdGSVJaYUajFdu38s3ag5phLk4tbO
	 1VUZuxFIiFeLItuMpcwkaBICR3Ru/vNXtP+x/47ZzCAUELK2d60ZZeexRYIQK+LcpN
	 I4Ok7xUgRawrmr+iyLElM5jOQaL0O0/sr4ylTWR+0UDmkph3NZIZnpF7ypezoGBGBb
	 uZp442rWDEh3wuAibWXeZyYRdXPI4jlh+3Viii/U3PXGUIsXLGWhMgsuIwYd3WaIzB
	 MkcROTNYSlbfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EEE84EFA8;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:41 +0400
Subject: [PATCH net 5/5] nfc: nfcmrvl: do not use devres for the reset GPIO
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
Message-Id: <20261201-s2p-lpr-net-v1-5-6d9279b0f3f1@mbzuai.ac.ae>
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
 David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, 
 Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Byungho An <bh74.an@samsung.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, 
 Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 oe-linux-nfc@lists.linux.dev, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=3969;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=JH5b1sfldHtFRK0sPds8PPSA29vbY9imPYfw8QN+g0w=;
 b=tTV6MaKrBLxVEHN8IwHdO3SooQVYuac1lFgMzzlkTXuPXU2iHJwkP4TlQJhn8w36bQxHlh7TU
 TC4rUaYXgFQBYlQL9oo50xv/JsZF85yO/K9JsXb4qhEX3LAphJM9Jwp
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

nfcmrvl_nci_uart_open() runs every time the N_NCI line discipline is
set and passes the tty device to the code that requests the reset GPIO
with devm helpers. The tty device outlives the line discipline, and
nfcmrvl_nci_uart_close() does not release the GPIO. The next open gets
-EBUSY and falls back to the module parameters, without the reset line
and without the DT settings.
This needs a marvell,nfc-uart child node under the UART and a kernel
without serdev ttyport (SERIAL_DEV_CTRL_TTYPORT=n).

Commit 0cbe40112f42 ("NFC: nfcmrvl: do not use device-managed
resources") removed devres from this driver for this reason, and the
conversion to GPIO descriptors brought it back.

Request the GPIO with the unmanaged helpers and put it in
nfcmrvl_nci_unregister_dev() and in the error paths of
nfcmrvl_nci_register_dev().

Fixes: 253350dbf3e7 ("nfc: nfcmrvl: convert to gpio descriptors")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/nfc/nfcmrvl/main.c |  9 +++++++--
 drivers/nfc/nfcmrvl/uart.c | 15 +++++++--------
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/main.c b/drivers/nfc/nfcmrvl/main.c
index 6efa83219117..0e2a7f8353b2 100644
--- a/drivers/nfc/nfcmrvl/main.c
+++ b/drivers/nfc/nfcmrvl/main.c
@@ -102,8 +102,10 @@ struct nfcmrvl_private *nfcmrvl_nci_register_dev(enum nfcmrvl_phy phy,
 	u32 protocols;
 
 	priv = kzalloc_obj(*priv);
-	if (!priv)
+	if (!priv) {
+		gpiod_put(pdata->reset_gpio);
 		return ERR_PTR(-ENOMEM);
+	}
 
 	priv->drv_data = drv_data;
 	priv->if_ops = ops;
@@ -114,7 +116,7 @@ struct nfcmrvl_private *nfcmrvl_nci_register_dev(enum nfcmrvl_phy phy,
 
 	if (!priv->config.reset_gpio) {
 		priv->config.reset_gpio =
-			devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+			gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 		if (IS_ERR(priv->config.reset_gpio)) {
 			priv->config.reset_gpio = NULL;
 			nfc_err(dev, "failed to get reset gpio\n");
@@ -171,6 +173,7 @@ error_fw_dnld_deinit:
 error_free_dev:
 	nci_free_device(priv->ndev);
 error_free:
+	gpiod_put(priv->config.reset_gpio);
 	kfree(priv);
 	return ERR_PTR(rc);
 }
@@ -186,6 +189,8 @@ void nfcmrvl_nci_unregister_dev(struct nfcmrvl_private *priv)
 
 	nfcmrvl_fw_dnld_deinit(priv);
 
+	gpiod_put(priv->config.reset_gpio);
+
 	nci_free_device(ndev);
 	kfree(priv);
 }
diff --git a/drivers/nfc/nfcmrvl/uart.c b/drivers/nfc/nfcmrvl/uart.c
index 9aedd168759c..3023757ab976 100644
--- a/drivers/nfc/nfcmrvl/uart.c
+++ b/drivers/nfc/nfcmrvl/uart.c
@@ -62,8 +62,7 @@ static const struct nfcmrvl_if_ops uart_ops = {
 };
 
 static int nfcmrvl_uart_parse_dt(struct device_node *node,
-				 struct nfcmrvl_platform_data *pdata,
-				 struct device *dev)
+				 struct nfcmrvl_platform_data *pdata)
 {
 	struct device_node *matched_node;
 	struct gpio_desc *reset_gpio;
@@ -86,11 +85,11 @@ static int nfcmrvl_uart_parse_dt(struct device_node *node,
 	pdata->flow_control = of_property_read_bool(matched_node, "flow-control");
 	pdata->break_control = of_property_read_bool(matched_node, "break-control");
 
-	reset_gpio = devm_fwnode_gpiod_get_optional(dev,
-						    of_fwnode_handle(matched_node),
-						    "reset", GPIOD_OUT_HIGH,
-						    "nfcmrvl_reset_n");
-	if (IS_ERR(reset_gpio)) {
+	reset_gpio = fwnode_gpiod_get(of_fwnode_handle(matched_node), "reset",
+				      GPIOD_OUT_HIGH, "nfcmrvl_reset_n");
+	if (reset_gpio == ERR_PTR(-ENOENT)) {
+		reset_gpio = NULL;
+	} else if (IS_ERR(reset_gpio)) {
 		of_node_put(matched_node);
 		return PTR_ERR(reset_gpio);
 	}
@@ -119,7 +118,7 @@ static int nfcmrvl_nci_uart_open(struct nci_uart *nu)
 	 */
 
 	if (dev && dev->parent && dev->parent->of_node)
-		if (nfcmrvl_uart_parse_dt(dev->parent->of_node, &config, dev) == 0)
+		if (nfcmrvl_uart_parse_dt(dev->parent->of_node, &config) == 0)
 			pdata = &config;
 
 	if (!pdata) {

-- 
Git-157)


