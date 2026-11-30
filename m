Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030116;
	b=1CkMHmQnIXC+w+rkPzXX6YWHzgZQTybKcuW3eGk1wXhw04BGym327ytz2jH0KytEU/H2
	 w3cQHRFCy5ihMgX0YP/OwWrZ7j02Wvpm7mzYzjKVdr803CVLoy2AtK8OC0QEPMd2jcYuo
	 ihl8IVLegvch4Vq8ohlXew2nz5ZDYKdi8ACQAU8R5lZ6xuLPfxkiS48TE+XtYZfulek0H
	 OF0mOEyIRM3QtGxirLYLSnRtRadKleqGbH7GnhN8hWVUI3HVrJflT3yMvK5QQ1bAi6S5C
	 RyaxJAvZ1033K/IS+4ovNMz/fl02WTkg5PfmA/ye3m+GslSCCBE1Q1kqUxe36Fb1T7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inA/UjWi9kV7BG3yO7Gu17ATHe53BVbecBE5Nfqrv8w=;
	b=BlHhY+zoGhP4RcbK/Vf/96TmjGM7JHR2OBDn2DknRKUG3NN2VEaK0By1fYlF3E6lze+u
	 5qVROCbPHI+zBbKsl/4TDUCWNEEB13JAcAs6BeOxkjG5FaYsI5lAcVPlL/ELG5XfJ8xfV
	 wvn+gMpQQXd+Ku+rYlKA+GMBJmCTCGoxwUOCaSrPmwWIFL8ooErSLTPh7Et2OFB17sL+c
	 Jzpiw52dWAjKNeC975mdMKkEQiBW4N9AuJHtDCKhQLjjmWWSOKf5ylPWoIBLasit0Bt4V
	 Nw83EmfiGDR2jtazATmn57ZqmpKh8Ns8JPutKEkJvxYCadnHZM3LKFRpmXNWOlRim0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=hKdGMtfw;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A603606A333
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A603606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=hKdGMtfw
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so2040375c88.0
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796030115; x=1796634915; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inA/UjWi9kV7BG3yO7Gu17ATHe53BVbecBE5Nfqrv8w=;
        b=hKdGMtfwbPnSWL+1CWTc1yKmukkPb6pNo+X67ZiRwT7h5aqLnlrn81ww2gG2cQzP/e
         IHu9F2vVUqSQuBx6Ca6mRSfvARbWU2AlpqAjKj+XiNxfhUuzmoGfMs82Tv695ty8vSMT
         g3KCiEeoDTc4fWa/0Igp8qVT8vZe1wGMVAoVbtbNXBCKNVMMWGHldDReePFqvApBkoJG
         0g/WFECTgg5fJd6alfyXDxt0hhw3UbCxulEhFdZ9IBYTmQfxBjpoFMtHv6v6MInl64rt
         XejuZKWit4GfLlZKY1BuzSYLUXwElwz5UQX6Eb/meH2ZpZkJm4gN8IUx4HXx8v1DFags
         9EzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030115; x=1796634915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inA/UjWi9kV7BG3yO7Gu17ATHe53BVbecBE5Nfqrv8w=;
        b=SN3vsuLknqdjPVUiWPnIwEeqPxnHd+fDXGxEddtKW1uk+9ff53jag/tnZOqMDmBsP3
         RXXkMhv4tjLq6GhrMw0YjiiMVtMgO/5JpX48egfqiXF1NkSQyJTwPhtWXn3FO7AMVEGr
         6LPzvNroocHD2M5DvMcRGzhPzf4c1OYqcc8hNx4g0FyqxONGT/SH410aKF/P/UBY8hC6
         k+v3NPTAun/oE4P/oYHxS74z9+9cYwXAabPD2Fk90Mg28xKiE1GFjwo579jPpBf/GNDO
         j5Nf/TRo3M95RoTpvpZPrLtwiDyeKKqVepY8XPtK2RuzQK+UM9pB3uri5i+WRqye1QLz
         t1bQ==
X-Forwarded-Encrypted: i=1; AL+hErEMCHe224yAGfK8zzrJJPWkvXTKlTt3I/8UGBA5h2UGENIUnMOD5K48910WNhYbpfvdgWIcZojq+hccwOY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9r34A5GHVLO0BcBGOta3K+ZSSomEjrYTeaVXxjsZ3d8VeRVzqq
	RGS8eMngrLxjDYi0y/PwDjbJZLh9LBInvY5z5zi8FDJN7a12tgDDBEVHVmy+1RisL+w=
X-Gm-Gg: AZFdTZcfEhSxt+Cnr7EC/DDmyBH46vANwXWvNY8Y8PmW86CfHxq/7AXluakr4nSXyrU
	jyTEJxY+yxgnd06+zWTJs6ufk5UvwMXKnTnHQrG7UqwFLEyA1nYyYXAVIeprr+Wlr4xsC3doZkE
	TQezTrxoZQ/iAZYfuPyxeehHQOAjTzUHScVLnmxAnkRZ01kdgWw4o0Y5uSVPH6A/3NZ1inRAOX3
	XNub420u6VcYMiogZQog3lV5gqLOoWEqcsDfIclbDGfTMi2USa/8urcJv15PA5Vtg2sCHb3utAt
	ECPcjgIA3z3eYNRhHS/TluHWCu9IB2NVb1mzLX3ayre/vftk/9loFU3M/Z3Ci7NzrYAZQbpeRa8
	0Scg6cYcX7TBVa4VxkPWPc4ojBxUreo+zAQ0R6g5oz5SgYLV7qpX/fvKGQ7uRcipGFup78dNocr
	WociH2bDDvXHaZU47aLItf6XW2ocaKd5Ozbf69PRdhR2JluzvEhJUnX4s274G6tVfE0QcLXRCRH
	vb4LJnqgDqG+16oYfRqRL4R8KQWnVhmYors7NNLtip7cUblyIRS+Zbrj/NVW3Wqcx2ypQM4LslR
	EvQH9eBNv+HTfgrelCD5sQpGKsPN1bTgbMQy8679ffUvqLCHIg2HOARqyQVGOXoMVh9DKBYGaFL
	7gDxAFuZ9dhr86eZduVLbApFpQXfFp/H2YguX16C662Hqtfqv4zEqTXzifhYkrjVIwND19Q==
X-Received: by 2002:a05:7300:fe83:b0:386:2184:42a7 with SMTP id 5a478bee46e88-386218445bfmr32111353eec.10.1796030114560;
        Mon, 30 Nov 2026 01:15:14 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13869349eec.22.2026.11.30.01.15.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:15:14 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 4/4] nfc: nfcmrvl: adopt the NCI UART lifecycle helpers
Date: Mon, 30 Nov 2026 14:44:56 +0530
Message-ID: <20261130091456.62379-5-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130091456.62379-1-shubham@octane.security>
References: <20261130091456.62379-1-shubham@octane.security>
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

The Marvell UART open path registers its NCI device before publishing the
transport back-pointers, and its close path can release private state
while generic UART callbacks are still admitted.

Publish the back-pointers before NCI registration, make the NCI ready
hook open callback admission immediately before public registration, and
withdraw admission before releasing private state. Flush complete frames
before the close-time reset and treat a partial receive frame as lost
framing, so the reset is skipped rather than parsed after a delayed
suffix. Abort a transport whose framing cannot be preserved, halt the
controller while its reset GPIO is still valid, reject firmware download
on that poisoned UART, and clear the published pointers during unwind.

The generic ready call remains an idempotent fallback after a transport
ready hook. This keeps transports without an early-ready requirement
working without reopening admission after it has been withdrawn.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. A high-concurrency pre-fix run reproduced a
general-protection fault in nfcmrvl_nci_uart_tx_start() while
nu->drv_data was still NULL. Patch development and test planning used the
same assistant.
Confirmed with repeated NCI UART registration, device-open, reset, and
hangup cycles using a pty-backed user-space controller. No physical NFC
controller was available.

Fixes: e097dc624f78 ("NFC: nfcmrvl: add UART driver")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 drivers/nfc/nfcmrvl/main.c    | 46 +++++++++++++++++++++----
 drivers/nfc/nfcmrvl/nfcmrvl.h |  4 +++
 drivers/nfc/nfcmrvl/uart.c    | 63 +++++++++++++++++++++++++++++++----
 3 files changed, 101 insertions(+), 12 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/main.c b/drivers/nfc/nfcmrvl/main.c
index 6efa83219..bc0d80ab1 100644
--- a/drivers/nfc/nfcmrvl/main.c
+++ b/drivers/nfc/nfcmrvl/main.c
@@ -22,13 +22,12 @@ static int nfcmrvl_nci_open(struct nci_dev *ndev)
 	if (test_and_set_bit(NFCMRVL_NCI_RUNNING, &priv->flags))
 		return 0;
 
-	/* Reset possible fault of previous session */
-	clear_bit(NFCMRVL_PHY_ERROR, &priv->flags);
-
 	err = priv->if_ops->nci_open(priv);
 
 	if (err)
 		clear_bit(NFCMRVL_NCI_RUNNING, &priv->flags);
+	else
+		clear_bit(NFCMRVL_PHY_ERROR, &priv->flags);
 
 	return err;
 }
@@ -67,6 +66,24 @@ static int nfcmrvl_nci_send(struct nci_dev *ndev, struct sk_buff *skb)
 	return priv->if_ops->nci_send(priv, skb);
 }
 
+static void nfcmrvl_nci_ready(struct nci_dev *ndev)
+{
+	struct nfcmrvl_private *priv = nci_get_drvdata(ndev);
+
+	if (priv->if_ops->nci_ready)
+		priv->if_ops->nci_ready(priv);
+}
+
+static int nfcmrvl_nci_flush(struct nci_dev *ndev)
+{
+	struct nfcmrvl_private *priv = nci_get_drvdata(ndev);
+
+	if (priv->if_ops->nci_flush)
+		return priv->if_ops->nci_flush(priv);
+
+	return 0;
+}
+
 static int nfcmrvl_nci_setup(struct nci_dev *ndev)
 {
 	__u8 val = 1;
@@ -78,6 +95,12 @@ static int nfcmrvl_nci_setup(struct nci_dev *ndev)
 static int nfcmrvl_nci_fw_download(struct nci_dev *ndev,
 				   const char *firmware_name)
 {
+	struct nfcmrvl_private *priv = nci_get_drvdata(ndev);
+
+	if (priv->phy == NFCMRVL_PHY_UART &&
+	    test_bit(NFCMRVL_PHY_ERROR, &priv->flags))
+		return -EIO;
+
 	return nfcmrvl_fw_dnld_start(ndev, firmware_name);
 }
 
@@ -85,6 +108,8 @@ static const struct nci_ops nfcmrvl_nci_ops = {
 	.open = nfcmrvl_nci_open,
 	.close = nfcmrvl_nci_close,
 	.send = nfcmrvl_nci_send,
+	.ready = nfcmrvl_nci_ready,
+	.flush = nfcmrvl_nci_flush,
 	.setup = nfcmrvl_nci_setup,
 	.fw_download = nfcmrvl_nci_fw_download,
 };
@@ -154,19 +179,24 @@ struct nfcmrvl_private *nfcmrvl_nci_register_dev(enum nfcmrvl_phy phy,
 
 	nci_set_drvdata(priv->ndev, priv);
 
+	/* Ensure that the controller is powered off before exposing it. */
+	nfcmrvl_chip_halt(priv);
+
+	if (priv->if_ops->nci_prepare)
+		priv->if_ops->nci_prepare(priv);
+
 	rc = nci_register_device(priv->ndev);
 	if (rc) {
 		nfc_err(dev, "nci_register_device failed %d\n", rc);
 		goto error_fw_dnld_deinit;
 	}
 
-	/* Ensure that controller is powered off */
-	nfcmrvl_chip_halt(priv);
-
 	nfc_info(dev, "registered with nci successfully\n");
 	return priv;
 
 error_fw_dnld_deinit:
+	if (priv->if_ops->nci_quiesce)
+		priv->if_ops->nci_quiesce(priv);
 	nfcmrvl_fw_dnld_deinit(priv);
 error_free_dev:
 	nci_free_device(priv->ndev);
@@ -181,6 +211,9 @@ void nfcmrvl_nci_unregister_dev(struct nfcmrvl_private *priv)
 	struct nci_dev *ndev = priv->ndev;
 
 	nci_unregister_device(ndev);
+	if (priv->if_ops->nci_quiesce)
+		priv->if_ops->nci_quiesce(priv);
+
 	if (priv->ndev->nfc_dev->fw_download_in_progress)
 		nfcmrvl_fw_dnld_abort(priv);
 
@@ -241,6 +274,7 @@ void nfcmrvl_chip_halt(struct nfcmrvl_private *priv)
 	if (priv->config.reset_gpio)
 		gpiod_set_value(priv->config.reset_gpio, 1);
 }
+EXPORT_SYMBOL_GPL(nfcmrvl_chip_halt);
 
 int nfcmrvl_parse_dt(struct device_node *node,
 		     struct nfcmrvl_platform_data *pdata)
diff --git a/drivers/nfc/nfcmrvl/nfcmrvl.h b/drivers/nfc/nfcmrvl/nfcmrvl.h
index 62fa77d58..085ea4953 100644
--- a/drivers/nfc/nfcmrvl/nfcmrvl.h
+++ b/drivers/nfc/nfcmrvl/nfcmrvl.h
@@ -112,6 +112,10 @@ struct nfcmrvl_if_ops {
 	int (*nci_open) (struct nfcmrvl_private *priv);
 	int (*nci_close) (struct nfcmrvl_private *priv);
 	int (*nci_send) (struct nfcmrvl_private *priv, struct sk_buff *skb);
+	void (*nci_ready)(struct nfcmrvl_private *priv);
+	int (*nci_flush)(struct nfcmrvl_private *priv);
+	void (*nci_prepare)(struct nfcmrvl_private *priv);
+	void (*nci_quiesce)(struct nfcmrvl_private *priv);
 	void (*nci_update_config)(struct nfcmrvl_private *priv,
 				  const void *param);
 };
diff --git a/drivers/nfc/nfcmrvl/uart.c b/drivers/nfc/nfcmrvl/uart.c
index 9aedd1687..8cecb48e7 100644
--- a/drivers/nfc/nfcmrvl/uart.c
+++ b/drivers/nfc/nfcmrvl/uart.c
@@ -28,11 +28,17 @@ static unsigned int break_control;
 
 static int nfcmrvl_uart_nci_open(struct nfcmrvl_private *priv)
 {
-	return 0;
+	struct nci_uart *nu = priv->drv_data;
+
+	/* A failed close-time flush poisons this line-discipline instance. */
+	return nci_uart_tx_flush(nu);
 }
 
 static int nfcmrvl_uart_nci_close(struct nfcmrvl_private *priv)
 {
+	if (test_bit(NFCMRVL_PHY_ERROR, &priv->flags))
+		nfcmrvl_chip_halt(priv);
+
 	return 0;
 }
 
@@ -44,6 +50,51 @@ static int nfcmrvl_uart_nci_send(struct nfcmrvl_private *priv,
 	return nu->ops.send(nu, skb);
 }
 
+static void nfcmrvl_uart_nci_ready(struct nfcmrvl_private *priv)
+{
+	struct nci_uart *nu = priv->drv_data;
+
+	nci_uart_set_ready(nu);
+}
+
+static int nfcmrvl_uart_nci_flush(struct nfcmrvl_private *priv)
+{
+	struct nci_uart *nu = priv->drv_data;
+	int rx_ret;
+	int ret;
+
+	ret = nci_uart_tx_flush(nu);
+	rx_ret = nci_uart_rx_flush(nu);
+	if (!ret)
+		ret = rx_ret;
+	if (ret) {
+		set_bit(NFCMRVL_PHY_ERROR, &priv->flags);
+		nci_uart_tx_abort(nu);
+	}
+
+	return ret;
+}
+
+static void nfcmrvl_uart_nci_prepare(struct nfcmrvl_private *priv)
+{
+	struct nci_uart *nu = priv->drv_data;
+
+	priv->support_fw_dnld = true;
+	nu->drv_data = priv;
+	nu->ndev = priv->ndev;
+}
+
+static void nfcmrvl_uart_nci_quiesce(struct nfcmrvl_private *priv)
+{
+	struct nci_uart *nu = priv->drv_data;
+
+	nci_uart_rx_stop(nu);
+	nci_uart_tx_stop(nu);
+	nfcmrvl_chip_halt(priv);
+	nu->drv_data = NULL;
+	nu->ndev = NULL;
+}
+
 static void nfcmrvl_uart_nci_update_config(struct nfcmrvl_private *priv,
 					   const void *param)
 {
@@ -58,6 +109,10 @@ static const struct nfcmrvl_if_ops uart_ops = {
 	.nci_open = nfcmrvl_uart_nci_open,
 	.nci_close = nfcmrvl_uart_nci_close,
 	.nci_send = nfcmrvl_uart_nci_send,
+	.nci_ready = nfcmrvl_uart_nci_ready,
+	.nci_flush = nfcmrvl_uart_nci_flush,
+	.nci_prepare = nfcmrvl_uart_nci_prepare,
+	.nci_quiesce = nfcmrvl_uart_nci_quiesce,
 	.nci_update_config = nfcmrvl_uart_nci_update_config
 };
 
@@ -136,11 +191,6 @@ static int nfcmrvl_nci_uart_open(struct nci_uart *nu)
 	if (IS_ERR(priv))
 		return PTR_ERR(priv);
 
-	priv->support_fw_dnld = true;
-
-	nu->drv_data = priv;
-	nu->ndev = priv->ndev;
-
 	return 0;
 }
 
@@ -199,6 +249,7 @@ static struct nci_uart nfcmrvl_nci_uart = {
 		.tx_done	= nfcmrvl_nci_uart_tx_done,
 	}
 };
+
 module_driver(nfcmrvl_nci_uart, nci_uart_register, nci_uart_unregister);
 
 MODULE_AUTHOR("Marvell International Ltd.");
-- 
2.54.0

