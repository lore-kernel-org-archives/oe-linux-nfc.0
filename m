Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110718;
	b=fuxpHHLxKIsqHEtm6Y6IiSMMr+pwn9H/iPLoKiRPhfjCrNT+fBacLaL9CkcN/VgY3JIr
	 GyAQWTML9SSjaDp5i9+tmJqWeOCvwYF8Wo4RZ7vJA1nuUYyWfVGhXPpk/ea8fMMLnTZL/
	 j/d7WKGXta3ZLY2mWfUHa3+wU65dSPH1GPcM3jvfJKAjmqOWh+Wxlx7mQgpwtf8AvdMxo
	 MmDgjMl/JhuML8g+ezApN8HcDOcx7ZCPmasDIBnHHMFQdTKYKLOmKBOHogb9fN2uVz62Z
	 Bq+Qy8tsAUvsajNwzUHnU3wmZrkOXgHI4443YE4rizbX/MrSv8DjP543wfudHPyM/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
	b=KVnwho1htILGEJsdrdgU6O4YDMal6D4Z09tELZ6yuKkQE+HxmQ5bBtDlKckEoT8N7CSc
	 OChoGxRs/TWGZ9L15PYh/NcFDCxH3XIh7boDjydnrfBwWyn8Z0rUL+bFUndrrqAKmr3Qs
	 E/3y21shHk/WjfEQohHHV2F9cQEuRQ/2x4REEsdngeP8uH1XvDOnS6Ea3jOppI6KZtFuh
	 SOMmR+HvJkPBhp4P5KOzHE6jwxnbHZSnwQHsk7JYVN4nig6Tt/jJ7jOISkBdJpxNiKk8z
	 eEJDNyZoKMFUf2mGt3EixvCq0Lvno9V+us0WtHdq4Y3Y/lKGsLTWAs9WNUnmrqjNcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0esAaci;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4CC606A31A
	for <oe-linux-nfc@lists.linux.dev>; Sat, 12 Dec 2026 21:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r0esAaci
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so192312f8f.0
        for <oe-linux-nfc@lists.linux.dev>; Sat, 12 Dec 2026 13:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110717; x=1797715517; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
        b=r0esAaciVLWfYAqEVX5Hjf9CT9QvBeHAZEItC7utD/HsgwWfguUBZbGvOn+g7WSog0
         GYIMhE3Nn3F5lLaGecOeL8iRXT8xOOoCV452LV3u9eNKIRyuz3qowk3MWpHY8Q/PgIng
         i262ws4u/eoHClywhXGwSHPzOhbF7hRGDEtzwziEm9AwCNe/C36yeUSGLg47YfCQBzNO
         7ysoWr3up4XktmbhVZBuDIuOgCN4mm2hAcnWaHvgxMAdpuUbGc269BMVpXH+EoWl4bhD
         PgFVMF/ffyWB8/2Ia/dWzx769kXDVQM2reOLCdXTwDd+wqrgjG/N3iA80U1jq20W1Kwz
         4LJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110717; x=1797715517;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XwsnZZBeTwJkNGytSqhdhnmzthExGEJki6MnMCwMbwg=;
        b=Pyy3lmXEE1P4mWHXK5qQSEMRmz2RfX9bSOGOKCkW2PoDwaJtSJ2gsbWDeMdhqgnTzm
         XfKFV5yoxZ74eEIwyMkKLOjYAXib0f2WNjTSTKYv2bI9O5uRFg0OrvkHl08/ZHALB0UF
         mauEfxtGd/RuRscPGgrC0Mq36KeczxrODe1NQPNrqlxRbUfa0U52sast1hqpA6EwGgHU
         MujNV0CGXdlgt98hjLiLhJe7JCOBp1r7X3nwSlxn8ZxH8OfrYDrxKQBR9cyBXyB+AMxo
         FcyQp0r3j4JydWZoZBYvpIgeInFg0y4hZYPD4TXiPXS9azWWr1ggO/LlKdL6eL3XyJB2
         WwBg==
X-Forwarded-Encrypted: i=1; AL+hErG0HfnF41f6sfHlUifhv9Ux8BJnuGHxdflXNKtyUCr6XfxoEd6O3OcJh3YB8atUNiqORcbCtD4mXeko/X8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBjbgT4JlTJri+RmZcN9gTL/+VuRC8ubytQ1ePDYK811OwBlAf
	yHnYP13H6TA0GdvHQd1daSZ0YHdo9wlyeIhjfyh7+1LkvjrnrRCEEs+mylXAi0o1
X-Gm-Gg: AZFdTZdZytom29mZNkqmxEWS799+tAVEYIjeKg9ZHuq3ryWNE8qYbgDCsbtyD6se7OW
	H1kzzGYzryOKUFZFZKF06L7VXYNRo/g8+JDLy8IN1yfbvVoJLn972896VWXNQHm77/W9IRWx8E5
	0BpCuASIAFFIQ9WbE5dSK5zJw10LeXsktjgAh997iYQa/I6cNrmNSGlpUtPGrNqtMRYrUMVzisk
	i+8n7pVO27evOWZOjydaZQdOoU5fUq+sa07G5BEUWhJyydLYgtXHDj5mT8f0Re+AqXwrn8nMhvo
	w/jrhzQorovNA+q2tb8+bcj8xcuvcOxhIin9MnYCzyHOSt8G/R5Mxi5wp7aegzIYlq33NrxVCSI
	B0KUXOtEdzQNun+Gze/WtAek3a5JWQ2dAzsI0Vo+pJXOmZgAyU7xz88j/cEDf75BeGhkNlv37Bd
	YsCqnDKFuLXOSqq9yE7/JC0e75A18QEAKWxg1nG5dwxCnrOalwGdNuTpQUZh4E2KigSSKVaHhSy
	uVNK5PfEKfCA/VizaFeQyuZfFHME09CbhpnbA2P0bJSc2dOIhHKJAJN2Lkco4N45Khoaf18290l
	housHzJi2eT6o+4EvbG9aWdjbR7vFIzOTT0sPwG+kCvaZ0pgUNCTM5pLZPRotF4JCl75AHuyBsY
	EkeA=
X-Received: by 2002:a05:6000:2912:b0:48e:6675:3a77 with SMTP id ffacd0b85a97d-4e4b36676bemr5754252f8f.3.1797110716843;
        Sat, 12 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:16 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Sun, 13 Dec 2026 00:25:12 +0300
Message-ID: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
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
in the wrong flags word. Patch 2 fixes that, as v1 did.

With patch 2, nfcmrvl_bulk_complete() dereferences drv_data->priv on
every completion. Probe sets drv_data->priv only after the NFC device
is registered, so a bulk URB can complete while it is still NULL.
Patch 1 closes that window first.

Compile tested only, with W=1 and sparse.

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

