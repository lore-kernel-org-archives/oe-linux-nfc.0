Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011262;
	b=POaEvsuFBrGdB467dmMiYKJvHYuau8Jr9fexza39kR3cGyDKvGCrLUrME7aXzdQcqOYq
	 a/cvWqAmtpsPc+sfDpHzOtuiM1DGkLVMDmYct01OmThUOx1qeBQzvGXqMfjM/bWSNkv1D
	 azw9W5gekIe0Q1vNmhOaxci43TuQIcV03Ui9NN50Fq46UPAK28wffwB1kPQlC0mwUpD6i
	 WJEkcy8Y/2Fq6strEgywmERWdJDyl3OumCcBMY0VV4T/eh6RzObFsTPmCfzrxZqUevKei
	 h6u/OwzF/seIaxHM1mUqhEwxGy42QJj1iIbOI1+lirjneVhwf6BAyxzQjwXSpejEnOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxbfrT2NxSBJZQH3Gzwc0a2HKgY6tDGCx4zRSLpsnTM=;
	b=e+GOfhyqqX2aw2AwIcsAcr0Q5HtLDVc+af+le2bUueDNNyHI5L8ntzQYxA1BpQ82qNVv
	 DTOIqcMz0FzAbuzv/DZSa9PexRdzfbRGLKgbpB34PqHRN4Sap3INZ1rQj6T0QQv1KM1Mi
	 Qe9hOrTi7GyVl8zIG8gZbNk8pfFk1xQzc9AqTE+eTiiWljQr1vKNNDZ1/GbNyW5L1wUME
	 ef6fSHN8y0yjDwhK9gs/Hsp6KCTjl1WjBqKyvKTrPYs1pmsRNeuiEIblDj7Yh/M5DkSzH
	 ZqD6QOyNDSehQ8Xr3/4y/UDobGnabvpqkIaaXZCvokBS0SLa07dx3bjz4hHCPnO/fBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=XVPV0y0T;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7C2606A31C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 04:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7C2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=XVPV0y0T
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04b676219so53311445ad.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 20:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796011261; x=1796616061; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxbfrT2NxSBJZQH3Gzwc0a2HKgY6tDGCx4zRSLpsnTM=;
        b=XVPV0y0TiJaYBBh+0GxsbcutRG/z+rDd3O9H6A/t/cWOmxC+axBMAx7WiHav32HGfD
         ifL1e6a5iltMZkwDhHzhXJz/C1NgESHe6+KF7xn+8hRcHnW713J5P5RFN/7DKuZ1aPOO
         VJWUkh7ZdX+9mPoREeTKmim8EI6i+GmNv3Bl59S8FPNbkfNenJm3k8qQ8Bvj+UKkoh0V
         r8TKhlZacO6E2UepGMtXKBq5jL9CMb9/PwFpnRnvlwNN44WWRlTc55XWucqgCfIu/aVE
         LnvXvuVr5CFKoYLO3+e2DcBocOgv9h2kSCBAj+evJO9aKUrC2o77o+1jWkpmgk3Rfa2Z
         oYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011261; x=1796616061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxbfrT2NxSBJZQH3Gzwc0a2HKgY6tDGCx4zRSLpsnTM=;
        b=xTy7pxIoTdHREQNgCrPV4t7d3TPl6HQGlT6xYxjBjbBAAFQYdCVHIQVpCMwijoV7Sq
         cYnghj+VABAsqpGzvptheoZK6JocoNcFbSau3P3URLqZhbgG07VfzUpm2u3t3XHC6lVU
         2Wv6u3Ul8aBv7gr9IIFzDkCHEFbadpspbAH1zwWX0pQATi4loBpIebEa7vdZY1jQbZGH
         ro+wlFRwsk549LVpCRiXj9iCBZNdLrD4z5O2OPFQyABRNaaGxnlblpJewHW3kkgIR1Q6
         FGEFhbPLD1etp3muHgWpbs3fAB8c5RWsLPsy2dfyU5AFZxSawHA6aIb5ZFlcw8lZK5F9
         BeHg==
X-Forwarded-Encrypted: i=1; AL+hErFml+ogKYVAwHrUaUZZBpPr6+JzXTYhcyLeDGjy8VUfHbtS7kc2hmCQ7ISd97WENiHtyytLyTMYNolY47o=@lists.linux.dev
X-Gm-Message-State: APuU4Z+OfIlhvhOk3nvtaefipEydwQmYfq4AMyJNRC6TCl81Apuy2noQ
	LvgcYIjuilPXFoiLBu0EcuAXoxNK3XUZtyPM548pJWdQbdpyXFh7j27CJOCyRZDaRSs=
X-Gm-Gg: AZFdTZcSefig0OIkavxrj3TLpIlQ5z0/LneFdcWbOL6Ydq2EJV7BXZxf1ZRtPc1fFCr
	3KvAS9jwXDctVVA3W/tU8Nu3XsKwZPacRjMfACtChHIdOqpkXXSaf0yJWgFQReyFAlzned94e/f
	n4PG9u47pu2K9zmZ7VU1QjtawnODd8am8QJ8YFYguyhrmGkSaRoX8jSsRvo0y8d3PBJ0iWDTMOL
	adcgFjcLPmm9B23c2mYEBx9tJzCtIbirNLO+XuSudX5sn4iVKLYAZ2Sw/ZYLKXAGQ3u4BSJ5PEk
	T47DP2F7ofxYQXEtIsGFbgcrQ37h+J25QOjM4feVW/3O9oHkHlOQPETViPmeIO3B7qXyKz0oRzb
	Wn7Yv0psLLw4da33p795zu2iahTR3edx5KeOoLEEGDROChNQH8rixTd7GQmpcDT1iDcH0+3vZ7g
	vmVkRwVSNhuMNDHN25peXZz2CVSp2Z0yI5uLIUgVgAY4KXw9w1VHVoWfb1zg07vQg6IOpc2+wJz
	qY9Eg2JpYWSGpSgNyaWEGppCA/AuUN7+krqKL3LpMmlx1PLmp296q6mQCfkyPrHQbFJ/gMSxiFc
	iRUT0wo80YknAq3w2InTVYcLarHkCQSEPT+EgfIheGLN3ZLrBtGrlD2OEYihDNp6fJdpTsHPXOD
	WML8MAKrq2i7lwlqVwkwPoYw0md+hQsibDhuaataJL+AXEQ6t
X-Received: by 2002:a17:903:3910:b0:2f1:2d37:6e93 with SMTP id d9443c01a7336-2f12d376fd6mr58977225ad.45.1796011261185;
        Sun, 29 Nov 2026 20:01:01 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm99763615ad.31.2026.11.29.20.00.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:01:00 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Shubham Antil <shubham@octane.security>
Subject: [PATCH net v9 0/2] nfc: nci: uart: split driver selection fixes
Date: Mon, 30 Nov 2026 09:30:43 +0530
Message-ID: <20261130040045.41928-1-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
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

The v8 series combined several independent NFC fixes.  This submission
contains only the NCI UART driver-selection fixes and splits the registry
lifetime change from the per-line-discipline selection change.

The first patch protects the transport registry and pins a transport
module before copying its template.  The second patch serializes the
existing allocate, open, and publish sequence with a sleepable mutex and
keeps failed selections retryable.

The issues were found during an AI-assisted source audit using OpenAI
Codex, gpt-5.6-sol.  Patch development and test planning used the same
assistant.

Each mail patch was applied independently to the base below on the Linux
test host.  The affected NFC objects built after every patch with W=1 and
sparse.  No physical Marvell controller was available.

Changes since v8:

  - send the driver-selection fixes as an independent patch set
  - separate registry lifetime protection from selection serialization
  - retain late publication and use a small selection mutex
  - add the requested AI-assistance trailer

Shubham Antil (2):
  nfc: nci: uart: protect the driver registry
  nfc: nci: uart: serialize driver selection

 net/nfc/nci/uart.c | 61 +++++++++++++++++++++++++++++++---------------
 1 file changed, 41 insertions(+), 20 deletions(-)


base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
-- 
2.54.0

