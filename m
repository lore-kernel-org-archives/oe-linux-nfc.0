Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026018;
	b=tK+0yDpFmqp88FOfPOfgF/nC8dVmyEPb+oZOELyeeUAofoUfoubSiZVqcHfSt0/CSAgk
	 FaBtXiTcLID7lAJFo+cgvKK8wjOFPVwSgDG+yHMVFlm47LvMEfYnk4Z2Gw6YDu6k8pKNW
	 LAXF2wJLnlCV+JkKYNrCRhSO4aJENhIATV71R3vrHdDrpuh/F5ChJc11BwqLiqXLPk6Ms
	 JigA9rO0q3GDafpZasoOPFv2ZgBg2bJcUgv7+9Mhu+4sM/IJWZdYCHBHL6h5f5ddL6+OA
	 X9o55OSNR5rYGDNJm2n0n0tfxCvNzU+ibXS1n2FMGWCC7ngmVPhosup3uINxx5301FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=00ZnVXtvJdbQ6EFCvIdd+vEU62B4FcKLVFM1WP60avk=;
	b=h+JBmWgjlR5D/yXUEK5kNUZxmTNHUGPyPUVK966JfWDgNAy8/O2GBhV+fZYyjuYWyvN3
	 jK7721W3LSZGuEzckGDWzzVrkNSJKmI7WZjRwU5V5R3F90DSeiDGQXaEAyeGzGr0Pvcf6
	 iH09Mv45e7KYOncpOi1lttWqEH5R0I9Q3kd9zd2NDcrlGCfxmgIzVZV6RIMdNEznrgoEw
	 WWSVDmrSWGl79vbqz0UlCiVutiEwJT0DLXNxzHGhgk/WzF92W2zhGt9iDsOeBtSDec4h4
	 nukop9CVn5DL7xoRkL/CuAKWaMWk3NkAnvYhU5DqO/cdcQaFucRX7BPNCbEcg88oFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=aWcW94rN;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CF0606A32E
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 08:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CF0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=aWcW94rN
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-14394530ec6so4887015c88.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 00:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796026017; x=1796630817; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00ZnVXtvJdbQ6EFCvIdd+vEU62B4FcKLVFM1WP60avk=;
        b=aWcW94rNBg2j8V+Qo+6rWErlZGdhiQS3s4CLRP3aVMzJKYj6OHeEtaNUE4D6BAvCYM
         VSFpjsvSkNnCIwi4pmob7OytSwhjQu3l/NgJ2Bjvo4OdFe77CwieQHjkvz7gs+UeRFPd
         LMKv7JfQdwjYY6wjauyAvm3jSpnaBOISGbTjeQ3nRNuWPkYS63BLgmSkq/My01n0E9oj
         ltx+VYvxh4pbu3ZjbdLKKOTSkMfEnkUchkldv31gsqlt2La0acnzziM2nowMitAWFVNT
         j2Gbr6Vn5+QRc4Ak46K91yD5Ctzb1ONqfdbMfzDoaxzD11C5FOhdBj9Z+qcYW4Meg06Y
         Oq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026017; x=1796630817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=00ZnVXtvJdbQ6EFCvIdd+vEU62B4FcKLVFM1WP60avk=;
        b=Owm1epiDxgQ6Hho49WsuIe5gP3cq/rn7NxlYpNi17V9ZiIMh47QGIxWr0mV3qUiIWr
         Xbnb5T3TtXwocdJjDDyeTS42+0C9gE84TLo/V4VRCux3mhAhCXUKlf6+hqcq8Wi1fx5T
         UwzxP4CGwg90mF3KEaIi2/WhyNxcoTGSNKsRQ2wOWkCY8sFMizVV7RNKiw/16zbrkHSA
         xp9QNa/WF1j19LvjXprLEX5gFHw+Fzqdrq+R49uQEWGa4rNnb6oQx43+hUhW93UEXz/T
         /gUP0CzbYemenwCCL0WI/HMMPHp2ZYAvkM1BtXBCRwnOBX2FdOcvFxSd+cSmHuYLTe5J
         1dkg==
X-Forwarded-Encrypted: i=1; AL+hErF7t1Y6UwbenelZpgUjE+jqKTAJ3j2nAGbGlLneLmj0dIO/MvD+D3d+r4WAsjHzVZe3DUzoDriZDjnQi2U=@lists.linux.dev
X-Gm-Message-State: APuU4Z+lH16CarLqhBbS8BJ5x+r3U3hg+QQNJOJ5UF8lf2FOuOZ/eU7A
	TFQ4pdU2b8vuwzpLC9nguU0OOipzfRyPzYIvRFT+lb0jCT7C9MnUQf5RBkcz8BsEISU=
X-Gm-Gg: AZFdTZc7bLRzfA/iqMvYODj8UnMN8dt9sOpuZDcAEcW/X3iWrkjGtEinJOSPjoOR3dN
	h/N8r6+VZngiYJy9puiB0IFA8G64aDHjFixCJ+bdPSzMP7be9Pv+fkwstAhB1yzSnaVOcFcHz7W
	xslbbZhgU/P8TrwttiWDaHT/zNEKLoMpngCBiGsZ+v9FYDG9sWsr2NpIz/YmN6ZS6Y5KP9HOtbM
	RSRGEL7uEsArmtQG9O5M3EJST7LI2t5acr2L9VnGolHCPADlP8VyI6Jj8r0wRTR7b8WLV0rJjmy
	VSS5xeQvMIQvE5Iv4AluQG6FcFxsoEYOTwiEBbWJxB0tezGWhWvqKmCrNMc4lI09SIQKD7w/qNG
	1R4H7t6PBfc65Qkj+mIRQdrf+B44ktTWZMkgaAfSmdTPCWqrUPeWB+eaHouPpE5Ldo9MAHiCSdc
	7BUtCMU0Nl27cWH9uHi5wZkaIq69iAo9wH5Mml9Lzl80aULYKGNPGpwF6z4OrtvYZ+B1oB4WdT/
	QI3rHF0wlxGFPFfGPsLsMU4pesZku9q6DD92YlDmnWSuKXSNW8L9ktqOrfr22cc3clYR/Q8E11K
	+wTWr8W7ZLL8FJsuX+M/E5uw/boHFa4RU6rJ0naWssNhzvTnOSmyvWt8ih6KxB9GI/VNG6cw1xH
	5QyNd/ZORBFwLFhTiwBWKUShO6GFZ2mZTz1bb9mG6T5Cg2X52q4N+nd0rik6u2pVNCMfxHkQ=
X-Received: by 2002:a05:7022:23aa:b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1b5568d73acmr38205682c88.24.1796026016503;
        Mon, 30 Nov 2026 00:06:56 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm123533184c88.9.2026.11.30.00.06.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 00:06:56 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH net v9 2/2] nfc: reject overlapping firmware downloads
Date: Mon, 30 Nov 2026 13:36:45 +0530
Message-ID: <20261130080645.60464-3-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130080645.60464-1-shubham@octane.security>
References: <20261130080645.60464-1-shubham@octane.security>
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

nfc_fw_download() marks an asynchronous download active before calling
the driver, but it does not reject a second request while that download
is running. If the driver rejects the second request, the core clears
fw_download_in_progress and makes the first operation appear complete.

Check the state while holding the NFC device lock and return -EBUSY
without modifying it. Asynchronous completion remains lockless because a
driver may report completion while holding a driver-private lock and the
start path invokes the driver while holding the device lock.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The overlapping-download condition was reproduced at runtime
by issuing two NFC_CMD_FW_DOWNLOAD requests to a pty-backed controller.
After this change the second request returned -EBUSY without disturbing
the first. No production incident or pre-fix kernel warning was observed.
Patch development and test planning used the same assistant. No physical
NFC controller was available.

Fixes: 9674da8759df ("NFC: Add firmware upload netlink command")
Cc: stable@vger.kernel.org
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 net/nfc/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/nfc/core.c b/net/nfc/core.c
index 91b3274da..b03b34b40 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -48,6 +48,11 @@ int nfc_fw_download(struct nfc_dev *dev, const char *firmware_name)
 		goto error;
 	}
 
+	if (READ_ONCE(dev->fw_download_in_progress)) {
+		rc = -EBUSY;
+		goto error;
+	}
+
 	if (!dev->ops->fw_download) {
 		rc = -EOPNOTSUPP;
 		goto error;
-- 
2.54.0

