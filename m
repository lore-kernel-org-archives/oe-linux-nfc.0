Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030107;
	b=CmGBlb+u1HSvAD87ndQ7+mWKtKkOuPj0Sc5Fnng+WE+29hErOdF0pCsavfoFOZB1w5sF
	 OVgUIKT1qM80EhB+WwfZuzSw/I/chSlgN5E9vo72TKyDiWCk52u1roRmMXtMx8XUzg+wC
	 1zpwQU9Um0xTkzhWUgEUreTkFnKvXhwtFK16DfUal2w9Xc5gzuhtfHXASAURg6Sy6KHWu
	 aulChFbUc1eBXxNosNcg1Y6bIxmvFo/mDvn+xmMjs37yQgLFBrU/d2uWxaaygVfXcDXGr
	 Z00wusxg44nW4qt2Vva+EfK/dpJhPS4GsSfzkTQcTIccIIbEFrm1P5Mpq2kuKEoExEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1khyKxyKqaVm/bN/C4kiBhWx5BEcuf03JYGExzlqvUo=;
	b=wAkHprWDXSj9/0wz4RxSEjgAtxsqVt34KyeaZncpAMe7vcPodBKig4tamsGqILWBfhEV
	 S7wnHSrW8rTDmn+UjM39WB37gXtPVc3H6ifbDmfvKQ3jK86H44cKoG3Boe1zB5DHcSrVv
	 LB137UeqbG+47vh1uKZyhXFVv0S2EGXkXM8xREXUWtkjIg7VSX//9n78dtz4nvN7bHB5c
	 FIwSR3MjozFOdc6Qce4kEGbZbRb7jmE7tADsVkOkNiYJiqf87hqH8MYnyB8qvliiHoi+c
	 4w7ZqSp1UaRHxsiNtOhNnni0JlOzrkz+j0c8MVRjO5rCOj/BtblNTjRbG8cwROWtH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=Pt0b0mCQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E368606A32C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 09:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E368606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=Pt0b0mCQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386b8f2f671so5898071eec.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796030106; x=1796634906; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1khyKxyKqaVm/bN/C4kiBhWx5BEcuf03JYGExzlqvUo=;
        b=Pt0b0mCQE4pDPtLNmwqgeChbeirm/W5QEEmlqLaLXx4ISq9L+THYaW0hZox4VSLHBg
         upnT9aTSVYnf0c1OYWhNJ2ZkAzsOpBGQDyzhEDt2ks4rMWmAP49jMeG6osDpMWo/sZ7h
         3/T+VgLgKobBuAcCH5UNDeo1W3Psx3xquXN8EF8kOtSVaIPV6VB7ZljUuANiwmx/d7uX
         lIFHKY4V64gpO1GeJx8Yaq0kr2RWZMxZfeJ/TIFAvsV5dJrSkaYZjZrwiqmb7dwXzi3l
         kWq8p9EbVerjID4uqKbMNs9nS7Z+gm6Jh19iuhqOo2Bd3k7jr1L05gjii4PD5AN/V2T8
         4Zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030106; x=1796634906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1khyKxyKqaVm/bN/C4kiBhWx5BEcuf03JYGExzlqvUo=;
        b=lab8qQKc/X1rhjC0y7vtXfqUnNM/LjODVaA/FWCyLLdZs27Qm3KUNLJHNIxMrS+RAT
         VdyqamM9FqqZGPXaHb14x9PCO/MgqME4Kr432xDLN/y0FuC7IwoFkfUc9MnIPzVPrULN
         lTUeeYedacZFSD71Fqj2Gz+zrKTFGDeWiKCP92r4FIguaDwsw6JVQk7NklhQoDmaGykD
         GVRK07V7veeYkfGeDy0+UisUVGZrkBcPHjmW14dVf43hAtKlcCOJUCSvH6x5U54wcALV
         kXrDdeCoiQaPkiIXg/wcwCjyHr4Av8RU2tbFg8oAWbKhHRGuZEtqMv3N2yxw2LH3U11U
         ymHQ==
X-Forwarded-Encrypted: i=1; AL+hErH4Dw5F3ng2LzkD5qbpMXN4l9z769OZY4gPl31u3msXTjVzJE87hN56oL51M1h3Afr+lZJm3NEsYfJTXo4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9AYVBPeh3Mv+07W/u07J5rANmg+wsqH7CtuoHAHsZZXRFStJ95
	6bfjrH3s2Kz8rWLVgLwmukJtyley9b3LxvbFUi72Gt+Lq/QTwT4p8THRHGkS95Dx+VQ=
X-Gm-Gg: AZFdTZdMZ69iflzmupXTgI09CbU3P22jHSLKXxU5he9XArcPwotpBPqwF10enya2ysz
	lhHMuveou/wn+1deUi6xSIf7gmhOxG1ODSaJGdJOZrJ4fqPSNS+aBaVuRf/vYRMpo1tyKRrIc8N
	Zs8Uj+Ur9z/LUwkQxgMa4LHGhZlZjDls3qgCe7KB9ZH33MrNer6JSw/qyiMGK2ofeprPrYoKXaq
	1dibM1OdBQ44CC/qkhqdJozFaOZZbdNpi0RRNAsF63t0Z5ppeZ/BONbn98e2sa7a974ZyQzLOOG
	QI3cW0fJvbA2/apnw65LZRs0RUSIzc91b7s7jqkulVmQy8kX8/eO50GEWowssnWyX3+nkNzYBfU
	8Xccj3S6mxNFRpTUWD/qfogc9Vf7n0cIVZHc9QKPEMoyscckYdBDqNJsBpPT6H9GsdEbHXahIjs
	Ea94sw4wjxE4TArTsluxC6uaMh/6UCpcygtBTI1e7ifu2fQOq20tKPxvB58BmFLe0AmAHGEzAXW
	YGdUe0I1V9gkRRsah9WuAx1vqBGfZy3PoxD5vLvr17HnaOBNLj2tU90yWsL27DS2zFBbPLwkiBe
	5FFnta1dJKnUTt4eczupGS/YunpsmrPqgi5/77GFVUXQsOrLCw3RrQ/ehq+Z6qV5amrvIg5VUv5
	6cdtmMJjwEAP45GH+6K+xgKATuOZtatkXnV5FS5jAYJsdTtd7
X-Received: by 2002:a05:693c:88ce:10b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38713e7d611mr866579eec.12.1796030106138;
        Mon, 30 Nov 2026 01:15:06 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13869349eec.22.2026.11.30.01.15.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:15:05 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 1/4] nfc: keep devices shut down until registration completes
Date: Mon, 30 Nov 2026 14:44:53 +0530
Message-ID: <20261130091456.62379-2-shubham@octane.security>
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

nfc_allocate_device() leaves shutting_down clear until unregister begins.
A driver which publishes transport callbacks during registration can
therefore receive an early request before registration has completed.

Initialize the device in the shutting-down state, use one-copy stores
when registration opens and closes admission, and only admit requests
after the device has been fully registered.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The early-publication condition was reproduced by racing
NFC_CMD_DEV_UP with NCIUARTSETDRIVER on a pty-backed transport. An earlier
high-concurrency pre-fix run also hit a general-protection fault in
nfcmrvl_nci_uart_tx_start() with nu->drv_data still NULL. Patch development
and test planning used the same assistant.
Confirmed with repeated pty-backed NCI UART registration, open, reset, and
hangup cycles. No physical NFC controller was available.

Fixes: 9674da8759df ("NFC: Add firmware upload netlink command")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/nfc/core.c b/net/nfc/core.c
index f52166929..685d1727d 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -1065,6 +1065,9 @@ struct nfc_dev *nfc_allocate_device(const struct nfc_ops *ops,
 	if (!dev)
 		return NULL;
 
+	/* Reject requests until registration has finished. */
+	dev->shutting_down = true;
+
 	rc = ida_alloc(&nfc_index_ida, GFP_KERNEL);
 	if (rc < 0)
 		goto err_free_dev;
@@ -1133,7 +1136,7 @@ int nfc_register_device(struct nfc_dev *dev)
 			dev->rfkill = NULL;
 		}
 	}
-	dev->shutting_down = false;
+	WRITE_ONCE(dev->shutting_down, false);
 	device_unlock(&dev->dev);
 
 	rc = nfc_genl_device_added(dev);
@@ -1167,7 +1170,7 @@ void nfc_unregister_rfkill(struct nfc_dev *dev)
 		rfk = dev->rfkill;
 		dev->rfkill = NULL;
 	}
-	dev->shutting_down = true;
+	WRITE_ONCE(dev->shutting_down, true);
 	device_unlock(&dev->dev);
 
 	if (rfk) {

base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
prerequisite-patch-id: da5eea669279340f2925f9be0d203fd3bc407cc5
prerequisite-patch-id: 109c531926f84389d8f1d2030160f6113a749142
-- 
2.54.0

