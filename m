Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435094;
	b=JtLaiEQd5CtT6skoFKP3xY1ZSmDr0CI4vsyZUJtiozDyiDoH3PLHGy9GtuNtxmj5dgVH
	 IWp9qrgu8Q1wFtlv1Te2gl5BW5pRVVacXGBSyIWZ8mBIMSDUz0GmUl3sxKWrJupUjdzXv
	 wu1LUP/zPnhiQkk8W+qotRkhyhDzNQmSpHs5xABrZov8SbEP1eIzzgCGhn7YPd9pUHDRW
	 7e+bIx9GvEM/lZWDXb2cTC0+viLCWSS0DgBumsiW7QlohClzr5zLT7YJyw+TnwX8dPyeq
	 HcC8fPyIvPm+Ojp5MgE39PryN51jyFQNNoLnfceThLYVNHIghvtkQUnrpi4q8OJkCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
	b=yvHAQ/L+DmistiMf3dXkhPOpzgVlQWtkCMNuGgn6pqVkZkhswMNL+W2zaUyC4cjvuDAl
	 83qa80ikVsqdqhRRwX+Vi3qXq8etz+tLsF5QRAlUR+O5FmV04ZEHqW3Ark63OPdyy4qOK
	 1G5pMO1RXSwxaNO4ig1zKM19614JygENXKrwX6zMAcNYec3DKwD7/mw/Ae17qtAeK5eMQ
	 QzFcd7rwkMmbPvHtnCbcdNrwHXDYu/ySsAD5dnt3UFpGpoytOXdCL1Oa2ubvtYJFS1rYK
	 WI/7wYUOOq1/vXZ1rYXVEuriEdOEMcW6g9zWuZ4snTVCM6ZdkSUVfERF+z8+hmR1abQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrkTN4Fo;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF82606A31D
	for <oe-linux-nfc@lists.linux.dev>; Wed, 16 Dec 2026 15:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrkTN4Fo
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48df3912dd2so183357f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 16 Dec 2026 07:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435092; x=1798039892; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
        b=JrkTN4FoO1IMNxpYfEtlhp+Du5KDhhCnC0I+ZzSA3SmDlLaOkcDr+/o5dovkoYM46U
         q7tD3k9kmQLlm2x8iHtVxtJnjQuIYF3ELiusGU2eM3Ph3r4XAJz9muy5erwFLuFiI6eE
         qGhabvKK+pSMnos6WJCEXiZ2bQXUMZ7cUIsBqeSeKrHfUPtOVoNY2AWGxN0QdfBVsV4L
         qR7ppnem9pOGt3adqeZMNGG4SSO55dAbceNqfr46esrAJH6BqvGEQ6XjUblwWzVfpzST
         nU1iGi6YyC99ny4ANo7EL1UpZ64TRu5r9nJs9G1gBAax1ShirE4uLQaJ9Cj9az5NFsSq
         Qkvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435092; x=1798039892;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B4y+wmh8a5lCsAIC+A4V9WLJloQK1duYp6H19Th3yIk=;
        b=LTA9ut3f7wO2rI7aPLMMlWVvguTSCycS0lXYbnh9Z6shUJoLAHTM3nhdkUXeJ2CiaT
         XH4MO0MMOJvOViLxlZ6YSz+h6XKGEtFuX/at4r4V1GVeMtgInV36Qg793yksvpm0Sdn8
         LN94JdHbYx6tteNzMNkkO0oFkZJaI1bPwgBW1L6Py5xQReR2twWLqq1pZJpXYxsWTMYu
         u5UuzkGk2TPKagqGYAfO+h1r36df+s1ZHFJUqXasHsluy1Uc4CD9J9DLTQxcwmDDze69
         DkFn0R7vO4/GYGLLN1h1gWhYIml7qOc1SMOsZTUkqJoTN11bogcwgvSZ9EFlanN3xTuf
         FpsA==
X-Forwarded-Encrypted: i=1; AL+hErHvTNI4UNJm0ZdLpj1Y+0Q3luPo35Gm8ekp+XcXsadAh4Nh0ZtwBGh+nrc6xHJ+3ZBuTlwpqA+VtOSKHbE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9WPEszc5o6lt0v0Rx/rUlKftJlNl0J4AvX5lZqOR+Ugk2fRde
	IkSvGZeAHt3F96C7kimoKfR2VyZBTnkn7nM5AlrBwT6ZP3U10H60KtH7JmN4EYVu7J0=
X-Gm-Gg: AZFdTZf6/aEQ981NimksArZOsoiaf+q/S9j3KVLYkG+mrxRlZE56cOupm9zYbhQ0vLy
	208f+niGRsEGogZAQqw7SVdeQ7E8EFDNFwjkL29pgRXsLBfNv5TOx6COLG/WK0EoBV5Mte2N3T6
	pm5QQrgrY0iy0ZXaL1Qh+jPD1qKMSuJeeBwPse1ELeN4GVZCn9dlaxI02d+/f0w+YtZiUy+C9zx
	xs95eUkrOLu8C2fcY8hjr21ffsV1d/7qxyaLwnOJqaZdQxdcoRtLMLssleaiIu7fdvwjo8M+bGA
	TAeG9+R8yRJwEDMz8R99pe7EEPST0iUzPdVRuY4TpreTstauCDBRVO7d+h9ZtIfPJeYslr0xeun
	TXs6vq4poVeF2kZm+1kUkhuVXe6Vm0FsIZ/E/B0kJkGJSjoyH8+svOWP0qqehcxZF2hw6DlnuWJ
	imhAoP1Zwa8bTAYmLs8yBg/S35F3/scm5Khow5BhSTfbxBZ0kEwsqleMSLcg6brzDYVPgPe85FW
	K0VotHnOnv5xMd7WgEqjUoBwsy8QmKn1UVPQb/Bo7sKKBj6EjV6ha51iKJwsfm8llZrdh6bgppY
	8S66Bg9blvIqDKGAh7OmrkS1zHF3sb472ib9kNsVkBfbDkkyyL0gb0OGpqrMf+QcgRT1wqmO3T2
	XSy5icN6gQJl5IGpAPPnpH1sy
X-Received: by 2002:a05:600d:82e1:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bd92cfd462mr46180975e9.1.1797435092332;
        Wed, 16 Dec 2026 07:31:32 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:31 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net v3 0/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Wed, 16 Dec 2026 18:31:24 +0300
Message-ID: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in the wrong flags word. Patch 2 fixes that.

With patch 2, nfcmrvl_bulk_complete() dereferences drv_data->priv on
every completion. Probe sets drv_data->priv only after the NFC device
is registered, so a bulk URB can complete while it is still NULL.
Patch 1 closes that window first.

Compile tested only, with W=1 and sparse.

Changes in v3:
- Patch 2: reworded the commit message after Sashiko review. It no
  longer claims to fix the state after a failed resume: RX stays
  stopped until reopen, as in btusb, and that is a separate issue.
  No code change.
- v2: https://lore.kernel.org/netdev/20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com/

Changes in v2:
- New patch 1: set drv_data->priv in nfcmrvl_usb_nci_open() before
  submitting bulk URBs. Sashiko pointed out that v1 widened this race.
- Patch 2: same code as v1; the changelog now explains why the
  dereference is safe.
- v1: https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

This series is independent of these nfcmrvl patches, and they apply
in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: set drv_data->priv before submitting bulk URBs
  nfc: nfcmrvl: test NCI_RUNNING in priv->flags

 drivers/nfc/nfcmrvl/usb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.56.0

