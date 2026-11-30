Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011268;
	b=NP8qAdyQFFGBy88xLUg3n5tlsNAV3dg3a9YsGfqr5LwBFE3RGssEWbRixU4SMcxre0sh
	 wCwKSUjrASmYir4KHIH6Zvr/qhzce2AN/2e1TLvCYBXxJTygQ4dngOqluuu9TNI61HULB
	 jNiIYeggwyzXS+xSKjosW/ivTVCesz+iensBVhzAYzAo/Fy3FxijZsY9wRtfoNGb0D3qX
	 WiLifVUkRmRuQwIYENfmROvkSXvguu5pPDq9yCgB2+HlFIQ2tNQNVeDg/tkbcHRf2k93g
	 FliCjwnGXYzUxFNWBsVUj7rAKPpW1dv4s5/i+xKjHCtvOyMCyCTuxdqeswkQwFrmQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kQxK2z13vtY4bRvUJBzvTSHjlurpq38b8Q9rXeHWeZI=;
	b=MASYmENPY4gy155KW18u9OMvCbFRowGJBrHqbI93chr76IRW4zZE4Fq4zlJuOTClG7rf
	 FHN4932D77JCyBz2705BoEwVbPMC3709oJ8b6dxw3qGiTJeurLbXjOb+2wJyAN38f9Hsx
	 DtxsMQStqOrwz4s7mmN8kwnglaZ/1MOgXqWbrUDEw4YJiSPJWfTrOyZEhoccG+MSdPXeb
	 1Ax5OJmuHtIRLLxSOQvXHwiXmDne1ECKVRbV1wY+vbFWwXlmUNLv79kSzoZyoaQ0/R2M1
	 5vKz3SJFnZZzF6QDHF/WAVa2BbZXzxmjSwg7ZuamSrxTs7oNzzEd2r+vZwVIBcFzoZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=oy1nbh18;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2C3606A325
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 04:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2C3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=oy1nbh18
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04b676219so53311785ad.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 20:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011268; x=1796616068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQxK2z13vtY4bRvUJBzvTSHjlurpq38b8Q9rXeHWeZI=;
        b=oy1nbh18Iczp5I6yb9GjxY5mhD3FaFoQhJ1DBUIPQHFBfFrVWAmYAlAuh97dcCsa3c
         OfrniGTi0uZk80i+h3+q8VtnldRaZCEx0b8khaDFCHA4fcTKtdx4YJ6iNh2w+5t/LdhD
         rnymUVsI++btPaKhOK1I85RM3s1a3aZ84CPRQ1jwrZqI/22mArqyJ84XP5V+YIZPXoMD
         1ZrUJDYXGD6f5uMxCu0bZrvWx//yqKp1PrpmpFjRsdohyqQj6C1ZA0Qks8yNlkX/jhen
         Sd3SesW/5RziliFxb8/VCPQ0HrfIJ5w6e4axiNwvGQFiuUDvFkTKP2TTIaNHciP8urJI
         Gh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011268; x=1796616068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQxK2z13vtY4bRvUJBzvTSHjlurpq38b8Q9rXeHWeZI=;
        b=r3K/GZenNCd3M7p0IN0MyTaobgT1iQWqzJ+KbtQVJOTkZ1gT7EKveXEeFb1hCq6zOn
         V9GgYpbN6Jin7uwLQa5mAjtHevyI2n5Zd4zO5nHL8+wfCO0D72M0+2L8Bpw61Ts0EdYn
         ZKt6D7rO9PQm5eY+uVtqTo+4ifNgwIK50CT8pmoH94b8kLuuNR6NBejR8yQOHxD7kHpJ
         ucx9Rvy6Icnpi9nKu4rmAQelMrgnm+HKwE8zMUSUJvbuoEjMN8f9+4WLGcyNUK0uw3sL
         cNgVvXL3A0M6EUZKi/s9P86HfsfUZXX/lKfyMJHfIr07TAlG2yJNzGuiWOTZyHI19Ora
         lOOQ==
X-Forwarded-Encrypted: i=1; AL+hErFbd79/TszdU24ZPI8X+W9oBgtJqxk9lU76WDaitMQdJNEbhaBX/grxvhEnLonQ28kKawR836Fv5Uebu50=@lists.linux.dev
X-Gm-Message-State: APuU4Z8WXy9ynVrB6ARuuygxn0ffFuGL1PYN7jQ0FM7XuuCvdd/lmRs9
	KEjEUhHfgIFH7YAnf2Cakwr6ywfij/6HYIuHD2OCMDTo8cku898jhZNN2KcAi4/JGU8r28yHOXK
	9UGN+
X-Gm-Gg: AZFdTZerRaWA3WPzKPZv35RqvlCFthFboKqa4lOB3QR7L+YsgAZbKGo+wlNFlQPlFLP
	Y3XwImSViHkDqa11UQpVO3VxA2FkDCO9sp0GcI2qOZX2FtdJj2mUaQx5m0hXoegW8j0nHW2VCgy
	Ma535Ui003BxFxzt0/O4UiFij9St0xPmGmwGkffvtCDjWcYknOkhMIq/bOwLMivW4ys6Ro+IcmZ
	oiXrxes4bMnVi2Ww+t+NE3LLO+NxFecyiMZe5dyesjIJv1oTKclZ1QmpTgggMPwxsdH2ioVV8LU
	LAHQevVh4WuT0eI3MB6vsB28H43LHfaxranX5Nhe9+GquWdjDW92165vX+CR0NOB8gEM/xn18h1
	hGudYkZGcgci8iShns2vv6dJd95ii7DHC0/4UBrqUPMIMB4opJIwjEsBJq+LCtrJGtfD77qHN9/
	LOnQtnes93IKU2iKhJR+IOrlAcu7SwajB5WH2JHHOBsfic11IU6pBqjpPJcGJ+OP+vPdM2SA51D
	F0MeJnTw1jJufLS7JAnz5vmRsLQBjK8jkmRvfmJ8GXqyb8w4JYg235xVSbl1fiaqExBpA39Rn5Q
	QKTrRdV6bJzwh1Bf2LGaqgngF2jQtHLQQ3z3csLOHtsCdhY/IrhF/B9qcvsehdLduIcm/EP/tPJ
	CghfdI2vomyu0iA2UVAwDH4EQwyVOIdsQjuB/kjzpvsoBN14GNq1glj0doDbG+aObjUiySkM=
X-Received: by 2002:a17:903:19cb:b0:2ed:2afa:9221 with SMTP id d9443c01a7336-2f03f1707f5mr336130875ad.27.1796011267808;
        Sun, 29 Nov 2026 20:01:07 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm99763615ad.31.2026.11.29.20.01.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:01:07 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Shubham Antil <shubham@octane.security>
Subject: [PATCH net v9 2/2] nfc: nci: uart: serialize driver selection
Date: Mon, 30 Nov 2026 09:30:45 +0530
Message-ID: <20261130040045.41928-3-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130040045.41928-1-shubham@octane.security>
References: <20261130040045.41928-1-shubham@octane.security>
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

NCIUARTSETDRIVER assumes that tty->disc_data remains NULL until a
transport has been selected. Two concurrent callers can therefore both
allocate and register an NCI device for the same line discipline.

Serialize the allocate, open, and publish sequence with a sleepable mutex.
Recheck tty->disc_data while holding the mutex and keep publication after
transport open succeeds, so a failed selection remains retryable without
exposing a partially initialized context.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. Patch development and test planning used the same assistant.
Confirmed with a pty-backed user-space NCI controller and concurrent
NCIUARTSETDRIVER ioctls.

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/nci/uart.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index ee3d26ee6..bc2016e62 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -37,6 +37,7 @@
 
 static struct nci_uart *nci_uart_drivers[NCI_UART_DRIVER_MAX];
 static DEFINE_MUTEX(nci_uart_drivers_lock);
+static DEFINE_MUTEX(nci_uart_selection_lock);
 
 static inline struct sk_buff *nci_uart_dequeue(struct nci_uart *nu)
 {
@@ -331,16 +332,17 @@ static void nci_uart_tty_receive(struct tty_struct *tty, const u8 *data,
 static int nci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
 			      unsigned long arg)
 {
-	struct nci_uart *nu = tty->disc_data;
 	int err = 0;
 
 	switch (cmd) {
 	case NCIUARTSETDRIVER:
-		if (!nu)
-			return nci_uart_set_driver(tty, (unsigned int)arg);
+		mutex_lock(&nci_uart_selection_lock);
+		if (tty->disc_data)
+			err = -EBUSY;
 		else
-			return -EBUSY;
-		break;
+			err = nci_uart_set_driver(tty, (unsigned int)arg);
+		mutex_unlock(&nci_uart_selection_lock);
+		return err;
 	default:
 		err = n_tty_ioctl_helper(tty, cmd, arg);
 		break;
-- 
2.54.0

