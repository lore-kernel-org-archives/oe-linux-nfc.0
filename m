Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011266;
	b=dXuzw0l1gwt8JQIzxq3rK3DSmvKZ60dlsjD0Ep1UzHxoSp1vZfYmAqrnxU8Lyih+wHJG
	 LOtHsxbmZ2pje4ivVea1609VXhmU6twrHZPlajxUXX66MvhsjQbCKsC1lGC0jU/wV+lCU
	 bGp2r0Rc5PtSrWcmtWpHgyrdUvjkvBB7wJ/4SZlKCA6SxchXlPcjyRaUbH8n2elb3XXbh
	 07rxt9H4JnjtVsJNkI4m9gBh5AeBXrOMTmB1WhtWFHC0DVD7GQBUl7av04NzI+Kmm13ac
	 rKSpr2vVmyeGqpHgC+4NeFhkGiZkw4uzbydh/oSwbyq1Xc/kB3twrh5feIorht5pFbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VGSwQx/+UCusvm0fwDAhCqVKrL4OWBM50DphN5Zbb4s=;
	b=0bg7ss0DybHVZXPHqgD5sBFZUbPKE33McL1nzrrBEvpGaZ5C9wmeIzrIXUPKx43ZM8Da
	 qXOM/nEitqU4Bkt8qmqCEZ0UUC3i1UvcCZKfkDR2jjKT5r+wClNg1q7T2JSrw4yCVs65u
	 N2VQoWexz/pDxA9/0YtQnDWiE3Q0zN+DUUXty4vBy2K31GVcGEdIvL3wOtSRVJl1+QCBw
	 n5PoX+H1xfF+aQXCSdND1o/poinJwAhNCwlSw/VpnLXm1vcEIkJA2J9awmUxnLElJWTIY
	 4UGXVal7gGgaFKk3IJP3goZOmpDA+kVE+/eqwM5sfRav1GfAgl7UE88eISscvBBzbDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=M91ANmCQ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A04606A31C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 04:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A04606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=M91ANmCQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02ee04378so77892835ad.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 20:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011265; x=1796616065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGSwQx/+UCusvm0fwDAhCqVKrL4OWBM50DphN5Zbb4s=;
        b=M91ANmCQOPJTl0Dew/nsX4jtCydou2pmwpe6Y+Bft+pAmBfscrVuLq/y3gzuPqFz88
         AEn19nGjIiVekwByyjLxP4yEGPTcFgJGq9WhHzhIm4UulGkJK6n4Y3/rdJ3fUWwoAfjr
         33cIgdYyplG6zSD+giHKfijluqF3fYHmZVMb5dkoEii3JGwR6CNHEpXHmwJamCj/6ceu
         XKRYROJyTe+pllMzqyZXJWNceE2sPXxc/ZTYvvyvOjci4nhfSy4WzuHgzskMelkpGosl
         eMhOSik7kS/TJkOzA+fLQqeI6U55Jdk5pl3/YqbDCrtycDVSuK++M+UdPYHDQfKiGzM4
         AeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011265; x=1796616065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGSwQx/+UCusvm0fwDAhCqVKrL4OWBM50DphN5Zbb4s=;
        b=vEXNB6Fnz8ttn32Sfy/f578Y8//gAfKZnMx3/eJg24O20KjWog32FTqz1bKA6Uuyj0
         HoB/gUnONFOZkoV93Z0dLzkJtqRGAIMSGKek6//jJ33hRnp33uSRro0aS5lWPMC8Ar52
         zGFuJxOsYoHwa3qHyBc4EzTH/HZiKEiN1zb8JzA1SDt6cfnsYwL2D4hflk3miLardVwK
         V0J64VlRUAvShwgDfijLWLTH4JOMjW0Rpk/h2KavfYFX2/G1v0GfMs4bYlUpkoAOtnzP
         q1P3rqnhLZYIOu6voLypZ0iM8etDc7dxYOUmfb2gtoWSmaVyhPyZrfnCAMM4aS3loWx3
         UOaw==
X-Forwarded-Encrypted: i=1; AL+hErHS4gk4FIcHbMj7w3KkmbzJBrPwHxx+vYAOggoNOj2nozGFiiIjXF2Jh9V+zLOBm4rb7E3vz7FtXftiLhg=@lists.linux.dev
X-Gm-Message-State: APuU4Z8lB/VmGLgzHjsc+acsoIlZxg/XHSoLsq8p6hSf4voQH4cSs0UD
	T8LBkoE3Bq63aEuJG8YcK/rkQ7UWJZYOgqSKf+Mhya7NZG7szPyQDPPba0yE5msCzR0=
X-Gm-Gg: AZFdTZfcllRYfT6oeL/YiwPA+t67OX4VYWvJTGPpidCEXlwhYdHs9fp6CONpkLA8KfE
	egLOvjHokixfHjdrmjTo/FkVqHK+yw1EsoX4MFRhPsdgbdIFnXmFwfYgxom+MBvcFetF+oIC1mi
	S+ARV/cohL6H9idN3MnxtK+RZJyWZiJXykB/EPzRVORfoty6SZQO7ToOn3jzGD8mryBvm+0i8/v
	j1FkmsaIyRIWsCgT5EIOSVN1M+vC+ui+0zvsl+FIOqmu2IIvRxcHU+zSgrQEDe12d4sca6Di17a
	a3hCTrEd9Q10X6cyTxMv8WkX9OXUVKVug6FIw7RVOD1EJl/Yz4MljKSrqB7gNHxxaqGXQc9Ak9s
	G7ibrYijGCq/ch8whmeDvcmErs1cEERC3FrlzLPnVDecEOmp0Ku5ehVQBDuqifiuOfequA7A+8t
	e8wFn7ulC82cpcBzRuhOu++tMWokYC1xuWDqW6HLHVVmpcy+7gnB5jEDmwbql+q9j2bjWuKA/MZ
	3PKZxXgZMybDcBJvPl2mc0Bvway3uzYCHOX+hfq004bCVYiAVWOKA3TY/JbH2d0Jemma49kv09a
	8zbeftEZRqUCCJ3nx5OxIuT/KGGFBgvR7NTNzxf5qSjLfBzODylDkxk2ZphGYOBbOUPykSDvEfx
	h5U6a0ua7bBp+4UY5rCjzjs6UeiVmCtZahVr9MC0YUXr8q+lJ
X-Received: by 2002:a17:903:4b0c:b0:2e2:d77b:e586 with SMTP id d9443c01a7336-2f03f26bea1mr311851915ad.60.1796011264790;
        Sun, 29 Nov 2026 20:01:04 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm99763615ad.31.2026.11.29.20.01.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:01:04 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Shubham Antil <shubham@octane.security>
Subject: [PATCH net v9 1/2] nfc: nci: uart: protect the driver registry
Date: Mon, 30 Nov 2026 09:30:44 +0530
Message-ID: <20261130040045.41928-2-shubham@octane.security>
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

nci_uart_set_driver() reads a transport template before pinning its
module, while unregister can remove that template concurrently.
Registration also indexes the global table without validating a negative
enum value.

Serialize lookup, registration, and removal with a mutex. Pin the
transport module while the template is protected, copy it only after the
pin succeeds, and validate the driver index before accessing the table.
Drop the module reference if transport open fails.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. Patch development and test planning used the same assistant.

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/nci/uart.c | 49 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index aa20e8603..ee3d26ee6 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -13,6 +13,7 @@
 
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include <linux/fcntl.h>
 #include <linux/interrupt.h>
@@ -35,6 +36,7 @@
 #define NCI_UART_TX_WAKEUP	2
 
 static struct nci_uart *nci_uart_drivers[NCI_UART_DRIVER_MAX];
+static DEFINE_MUTEX(nci_uart_drivers_lock);
 
 static inline struct sk_buff *nci_uart_dequeue(struct nci_uart *nu)
 {
@@ -105,19 +107,26 @@ static void nci_uart_write_work(struct work_struct *work)
 static int nci_uart_set_driver(struct tty_struct *tty, unsigned int driver)
 {
 	struct nci_uart *nu = NULL;
+	struct nci_uart *template;
 	int ret;
 
 	if (driver >= NCI_UART_DRIVER_MAX)
 		return -EINVAL;
 
-	if (!nci_uart_drivers[driver])
-		return -ENOENT;
-
 	nu = kzalloc_obj(*nu);
 	if (!nu)
 		return -ENOMEM;
 
-	memcpy(nu, nci_uart_drivers[driver], sizeof(struct nci_uart));
+	mutex_lock(&nci_uart_drivers_lock);
+	template = nci_uart_drivers[driver];
+	if (!template || !try_module_get(template->owner)) {
+		mutex_unlock(&nci_uart_drivers_lock);
+		kfree(nu);
+		return -ENOENT;
+	}
+	memcpy(nu, template, sizeof(*nu));
+	mutex_unlock(&nci_uart_drivers_lock);
+
 	nu->tty = tty;
 	skb_queue_head_init(&nu->tx_q);
 	INIT_WORK(&nu->write_work, nci_uart_write_work);
@@ -125,12 +134,9 @@ static int nci_uart_set_driver(struct tty_struct *tty, unsigned int driver)
 
 	ret = nu->ops.open(nu);
 	if (ret) {
+		module_put(nu->owner);
 		kfree(nu);
 		return ret;
-	} else if (!try_module_get(nu->owner)) {
-		nu->ops.close(nu);
-		kfree(nu);
-		return -ENOENT;
 	}
 	tty->disc_data = nu;
 
@@ -370,33 +376,46 @@ static int nci_uart_send(struct nci_uart *nu, struct sk_buff *skb)
 
 int nci_uart_register(struct nci_uart *nu)
 {
+	int ret = 0;
+
 	if (!nu || !nu->ops.open ||
-	    !nu->ops.recv || !nu->ops.close)
+	    !nu->ops.recv || !nu->ops.close ||
+	    (unsigned int)nu->driver >= NCI_UART_DRIVER_MAX)
 		return -EINVAL;
 
-	/* Set the send callback */
-	nu->ops.send = nci_uart_send;
-
 	/* Add this driver in the driver list */
+	mutex_lock(&nci_uart_drivers_lock);
 	if (nci_uart_drivers[nu->driver]) {
 		pr_err("driver %d is already registered\n", nu->driver);
-		return -EBUSY;
+		ret = -EBUSY;
+		goto unlock;
 	}
+
+	/* Set the send callback */
+	nu->ops.send = nci_uart_send;
 	nci_uart_drivers[nu->driver] = nu;
 
 	pr_info("NCI uart driver '%s [%d]' registered\n", nu->name, nu->driver);
 
-	return 0;
+unlock:
+	mutex_unlock(&nci_uart_drivers_lock);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(nci_uart_register);
 
 void nci_uart_unregister(struct nci_uart *nu)
 {
+	mutex_lock(&nci_uart_drivers_lock);
+
 	pr_info("NCI uart driver '%s [%d]' unregistered\n", nu->name,
 		nu->driver);
 
 	/* Remove this driver from the driver list */
-	nci_uart_drivers[nu->driver] = NULL;
+	if ((unsigned int)nu->driver < NCI_UART_DRIVER_MAX &&
+	    nci_uart_drivers[nu->driver] == nu)
+		nci_uart_drivers[nu->driver] = NULL;
+
+	mutex_unlock(&nci_uart_drivers_lock);
 }
 EXPORT_SYMBOL_GPL(nci_uart_unregister);
 
-- 
2.54.0

