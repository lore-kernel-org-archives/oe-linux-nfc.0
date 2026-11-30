Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043783;
	b=fnvC5vvJtJwpU5PIu5Fkvg/Gm4HasNx1QALBy17Lz9b5a/0/oUXaNH8RG9uyBdG2gCdd
	 Pm6chLu8F1mu5imC0+sNnfVY1v6cSmSPueHq4AzyrGxSueXkcFIuD9nnXz8v/dgWUe8JH
	 vItfL1nT7KHGqUuWDK/JG+8m3syg5CdFZ+N2e20k0M+uPfYrX8QjEv3YoEwBupgQscDpB
	 AUHTNrvxCQRAfATAGJ6ryvGAJeqscYvvrwxiqL8rLlmsVkRSI9BqNjiqLSv4BBltR8hx3
	 qq7DhDbgv/jFKfXk41wDNo+FQZh7JAT2G0NtAsFYgpqReSi3jHMXkRyxHHAAth95lJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pKh3fDF448vXT4S1yjcEXsEAWojxWWO6ab1YoYhGUVA=;
	b=qQW3t/D1KQayjSWC9epGeDtfS1bZDaNvcc6ZBE3sF9Z8/dK3xKELVYZJ0Mx1BOvA5EM+
	 6tKpOer5LohZvSEzux6gq2mf7cKdwqTawtj1nJ1Q9VVVEr9jZ/9kU7XthmtQeQ9ehjJQE
	 X+UZADgh+zPZvlSkgnjA2qn4AxSgLSDkDZZq0vmZ0JvP6xtKVo8JqCJXyApkrpGxaGMRz
	 zrAcgwClvnpMVCQHjzUS5LwziKPJt7n/AeYeK/ovaV8wMkS1CwZwXYe0KsYLogF3EgLdH
	 OsB+UAr2eLK2WF430pdqJU3209tyluuDyGcoQRHuqTraVTi7UNkHPi0tDtMY2eCCrQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=VqVMfIlP;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A7A606A325
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 13:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=VqVMfIlP
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so18009565eec.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 05:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796043782; x=1796648582; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKh3fDF448vXT4S1yjcEXsEAWojxWWO6ab1YoYhGUVA=;
        b=VqVMfIlPbPF7ccgLlnUeM5L0a+ybOsB9yh++gLI+u97oNCdLSMYUOSKGuiDIbcuF3W
         HVupMGc6xJ8Ne2WyBy7nWrjLz5SXwlxSc5h36kwGiURst7sSGBHWLnM/6cOaeIa63kR1
         PHCVC6WkJ6widIvI13UCRnLSg/RzkAW0YIoGoiAiX66bjz2ev8lTYlxfon5LM1ZB8suA
         AqkDEa6LKFqv3VaPOBs3mYgATKn8cCREK1D0VKf7oIgJpJ6EIgH0TKUUL9Ioqw0ETpBy
         lghIxM7CpKE6nZvr4ymlDlTSuvF62m9langRUuVfbN7DF8ppAHuhm+LLmCn805pujSgV
         FeHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043782; x=1796648582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pKh3fDF448vXT4S1yjcEXsEAWojxWWO6ab1YoYhGUVA=;
        b=pE7CUcFy73rTxZnDTkcpXzRLSUifws0EWW3FmMl2lUt9zgrmFwZSjjIfg48zVDsH2B
         WosALqw8i/n1b8M6N1n+yqYAtoDBX1C6wcs+x99su5B4ha7b/kiJ1HF9p448MyOkbFxm
         Ytpx3eqgkvRahsANnHm1WJulW/X4UOwYgN9XQrNfgK5lQaeur8ydhsg8RaKZ+ryH8Cau
         bYRWcihXs87ap1GInYw0AWaHVrcmSdd+msNcbe4dijbqvvWEtBIZVnjfOzJeXZ7CQHRZ
         Fh6asGKZVMGv53Nf0AVmZkGY+54i9PgSsgHgmADFxvsPPxMBz9x38POpGA7bpjXnti9K
         Fhvw==
X-Forwarded-Encrypted: i=1; AL+hErEZq9adqz7eHDGFRJhLUGwYm4iEF1imd9pUbqkE9YbJfX2w820GdFyEV9CI/2OQWwbs+z8FQYOf5/ELDOA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9pgEaoy5SpwK8PLeCyX3PNDeqX/jhKi+e02zHYzZ8V8ab9mfbr
	GrLLy039V0L3tiZ2EQrJSbAqbph5m8W++M8qSnW8kjk3lad8lauLgWvXhjg5Lf0Fr74=
X-Gm-Gg: AZFdTZf3KmS6WnfAZ36lQct11n6blTFHENnttiDgntpeeG0YXjFsDIsWelRKsTcq4FQ
	CrIZAhq7tKrPsKY6WDbS1SJTxg2LnjygiZnOhafVYhX1qcdo5fhdBanAtK7eE+tVoJn4+L+5JXY
	GcsclFvAW6g246hiiY2jJJ/lPmgU7PTxZFLp7FwJlF8pKZq1RMeVtNi8fvpg2KR6Fc/GQ6xlrMv
	XP01JYv6gJ6Y/KFIjBgGDKlItQ5IH7U2VV7eWccYkXJT0QDhWxDtnTEF+BoiPeWVss6LnL5nGI+
	hi/RgTYdoMdyHvfWrXJjzbQW+ShM1P7R5m0dHkOlve0DufGcRpInHr4LInjf0MzQVVzeNdcI0yI
	CiG6YMpP1IOUevyUbdU7b9O3CKe8ZgJwifm8DkDn10ttqrdDiLSIKaGarZ9gmRIK6h7AHx1zdys
	75c/ILGsJY7a3pSvrWu9rmygdrjFVInTEKorwC+qQqIMGzItaFR64IupVXhmHmf56Pmt+L5Pnhc
	BHPsMIw849pDnf+OhOZANf3gcXGrk9UFIlDocpKkzs3X2ObgyRe3CGYcvQ7wT1KhAL10mZ82t/s
	OE5C4ZTCa8Ixc6s77p+9TVOVpRtF5q62Nohai/fkTBd3gu5XbrE6GmEQDyNVBPEbrprQ1wa0umM
	wcDijj04MmWoF1Z71wDb58JSxMZbCSq3h+PZDthmfWl/se85TfljDgVJ0h3GMjUI7b7yiBWs=
X-Received: by 2002:a05:693c:83cf:10b0:386:b526:24d1 with SMTP id 5a478bee46e88-386b52638e1mr24637183eec.9.1796043780619;
        Mon, 30 Nov 2026 05:03:00 -0800 (PST)
Received: from localhost.localdomain ([157.119.125.90])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm111829929eec.21.2026.11.30.05.02.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:02:59 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 3/3] nfc: nfcmrvl: abort firmware work before unregistering
Date: Mon, 30 Nov 2026 18:32:40 +0530
Message-ID: <20261130130240.65411-4-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130130240.65411-1-shubham@octane.security>
References: <20261130130240.65411-1-shubham@octane.security>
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

nfcmrvl_nci_unregister_dev() destroys the NCI workqueues before draining
firmware receive work. That worker may still submit NCI commands, and the
later firmware cleanup can release state the worker is using.

Abort an active download from the NCI shutdown callback, after core
admission has closed but before its workqueues are destroyed. Keep final
firmware workqueue destruction separate so unregister does not execute
the abort path twice.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The active-download detach condition was reproduced at runtime
by starting a firmware download and removing the N_NCI line discipline.
One hundred immediate detach iterations and timed completion-boundary modes
were exercised. No production incident or pre-fix sanitizer report was
captured. Patch development and test planning used the same assistant. No
physical NFC controller was available.

Fixes: 3194c6870158 ("NFC: nfcmrvl: add firmware download support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 drivers/nfc/nfcmrvl/main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/main.c b/drivers/nfc/nfcmrvl/main.c
index 6efa83219..7677bcaf5 100644
--- a/drivers/nfc/nfcmrvl/main.c
+++ b/drivers/nfc/nfcmrvl/main.c
@@ -67,6 +67,13 @@ static int nfcmrvl_nci_send(struct nci_dev *ndev, struct sk_buff *skb)
 	return priv->if_ops->nci_send(priv, skb);
 }
 
+static void nfcmrvl_nci_shutdown(struct nci_dev *ndev)
+{
+	struct nfcmrvl_private *priv = nci_get_drvdata(ndev);
+
+	nfcmrvl_fw_dnld_abort(priv);
+}
+
 static int nfcmrvl_nci_setup(struct nci_dev *ndev)
 {
 	__u8 val = 1;
@@ -85,6 +92,7 @@ static const struct nci_ops nfcmrvl_nci_ops = {
 	.open = nfcmrvl_nci_open,
 	.close = nfcmrvl_nci_close,
 	.send = nfcmrvl_nci_send,
+	.shutdown = nfcmrvl_nci_shutdown,
 	.setup = nfcmrvl_nci_setup,
 	.fw_download = nfcmrvl_nci_fw_download,
 };
@@ -181,8 +189,6 @@ void nfcmrvl_nci_unregister_dev(struct nfcmrvl_private *priv)
 	struct nci_dev *ndev = priv->ndev;
 
 	nci_unregister_device(ndev);
-	if (priv->ndev->nfc_dev->fw_download_in_progress)
-		nfcmrvl_fw_dnld_abort(priv);
 
 	nfcmrvl_fw_dnld_deinit(priv);
 
-- 
2.54.0

