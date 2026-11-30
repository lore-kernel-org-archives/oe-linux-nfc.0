Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030105;
	b=OmLBdxxrOKMI/WKdD4ha2QTdFUwN/lKiMZl3m7CIAbcpqINWaeH3YUNQ7YSYSJ880u+H
	 bym/J60u73j0ZBiE9KYXnfVsufPhs9HedliftKzFvmseOGz6CZRswaMhn3G2qkFxPqwsK
	 Y+Y7VzMhm6mHPxqCZt1S+45bmJQcgisqnO9oWLOPBi3dfDtM2lL9Tht7HU8jTI3OKLbmp
	 1JaX9t9b/uSpizWdc0Vw2dJBGJSQ0e9R4LDi/ZOt+FvXDRDNMha4ZChCzjzaQD/TfSviP
	 QAm/+KKvcis1Hf2DVvm/g1uxOw0ae7+pCrB/hm+Tnp7ba4DTTOCJFuvloboDG0z1T/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iB9ME09GW6CmsY+k+yV51/xrYq6/QDBiZWnbJ6v9Vis=;
	b=cpulK8ID9ijyYukm48B3PgzLBja2qI9Z8r+Z5O1NR4xUTfoPsDi9Sjs7D8GB5bQw6zWu
	 AGnIf/ROY1yKyzn2HlP/L8RSLhc0ZL+GQvBf2UOLBfy1r6InRMT/Jbp3BFrDrO57viI8U
	 4wEBabZwEyGlPSaIvwQseWvTeu5UkykmRsNJ6iQbjA3IVT6+jNt+lGVxRRCq/YfREuS6i
	 SxuQUVWp8qvH9TLaTMnCNwkSrDWDE52hdxmEWlN17pBbDXhqIN0fb5Am0QFQmKTGJ77Is
	 f2gtBGX2m0I6idIvg7n8OHZyB6hdWV5A9+PAuFq04D1EuUXA667pn3NJuQ1+wThYddQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b="VG93b/sE";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0252606A32C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 09:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0252606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=VG93b/sE
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so13173678eec.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796030104; x=1796634904; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iB9ME09GW6CmsY+k+yV51/xrYq6/QDBiZWnbJ6v9Vis=;
        b=VG93b/sEjeo49b4PLSXbBk5kmyMLFLkeg4NqoI3AH5v1GhipTtzAp2VodBG1IjKPpV
         zr//teUkvREYYtHHnycKDNfnytN4iHOkZl+rhpaY1vVh9/fLlnafcT1yXndGpTmnomhL
         +SL95eMqEOFfhKjv+aD74eMWtj0pgNKgolC5q6kOjmNsXNRQSw/cMD3gq50xjBPIP3DD
         6+QfIAiLcgEWG/7ZMmBCat0HKStGQA7alZTdlRh5hHW7DMLdHH11CYcCIw5IJBE9hOyX
         Zgr0cAvRs962r6e6gKkhT8US8Fb6GZd5tzAmpHovgrp+/2D+T0cefR0YRde+8qmilFR7
         VxCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030104; x=1796634904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iB9ME09GW6CmsY+k+yV51/xrYq6/QDBiZWnbJ6v9Vis=;
        b=t4pWCoQHlg3C2Sxvr/9tMREBc9qmFUv0CqhQHnnTtaVgdhj3B/leCqjA0WuFX6oY29
         kWDMUVqcSrOdFsgMbIAdDdu0ecO8RMbNDMkSj4uKo4glzW6NOCqguIfns5mMl8u5BHc2
         lKty0y5K3o/pUpw6+tScLvd9YY4ur8b13JGvMYj0k2f5O4ZYsSqrO2EwWjjbDrmltapD
         b63RHToUwXglilWVYSsbvTekcIJwHvTMFc/Z+OHfC4C5vIfhiktaqUzGUCAxv3UCk5RH
         +UOEbrQD38v/ZyoOMZ/YcSR5HRsHw6Tfh6NyKy6V65dg7/6uzVb4MB8zPKDmSftslqIf
         fHSw==
X-Forwarded-Encrypted: i=1; AL+hErEFZEHZOGO0gh62a0Ac4iaLdLhM00PEFOItQmRl1ErO2+qu5ryiW/hUrIrV7fC5lHk6FTu2L4PE6IzxWwQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Ouur/9mA0NcUeLQrJD7rbsUw4M2GXVIP2JTxX9Z+aTtIDRivt
	Gm7a2T2z1viQPviGNBBw0X7Hzq9picIzYNMUS9xLTxL697n/nK6Dtosgm2AxKN57dEfnqy8ssio
	5p0+f
X-Gm-Gg: AZFdTZc80w2rfBHBpxMPNBbq9Ay/Z7/evcIEJxMa33ue2Vz0Hu9f1mWpnHKwQ0O6lTs
	HKs4VlE0Kh6q05tHTAG5neMKQ2dRB9Nok3FdJ4GaYaMw1HPxWRBSmrlSbZzh1WuSCzVjGyEthAk
	tWb+cogwIlYgEFiUip+hYcIE8aZ0GDSmrmRZv6M5eZ/5Q/Hyw05YsAXqEX/M1SGRIwdJmsUXT2K
	HPEAwOuInr8vK+E0ZM21kReloubEmYAQ7U9xLnggbuIiQfhnkXSeFpgitD8YxYLY0a4Kdoqcf4g
	eK1h+kOKEstfXZoctV8siWXgCku1WeLGR1n4Pj11CHLDJ+XNtcxA5SAwOWbODLlfiKBwX5ltgsA
	agGUZ65HEd/oPYA/yKuqXZgpvAuKqqwPpUI/MR9bCGo7RacUkSLRxvj3oaWMp7hLmewgO0Rhjoz
	9XBwI5nw7J0aNrAhHWsGHTerQnu6WaqoiaqquFtuOaLAAiFVxqojRdeebG1dborePuqsGPX2sXc
	E7T8q9fO/E2+j0bNI+Jk/qfWR9fFiCs85xJKFp7hLoYj02namx19l06MIUF05DDiZ7TJzUXEkG5
	m4h9uwtO0TuYZpT5EuMmfG4FK1JV5RwmQdebZAplwzsj3BVB8xGa+T/6YJCGQ/Czv4qrZpc84MN
	4AREGFZ83xF3b3V6vX2i0w/icFy2Q2bmgwvCvRWYSgf3EV7QI
X-Received: by 2002:a05:7301:4718:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-3856e63b224mr31956715eec.10.1796030103303;
        Mon, 30 Nov 2026 01:15:03 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13869349eec.22.2026.11.30.01.14.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 01:15:02 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 0/4] nfc: nci: uart: split lifecycle teardown fixes
Date: Mon, 30 Nov 2026 14:44:52 +0530
Message-ID: <20261130091456.62379-1-shubham@octane.security>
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

The v8 series combined core lifecycle work and its Marvell implementation
in one large patch.  This submission keeps the UART lifecycle work
separate from the other reported bugs and divides it into four reviewable
steps:

  1. keep NFC request admission closed until registration completes
  2. coordinate NCI command shutdown and transport flushing in the core
  3. serialize and quiesce the generic NCI UART callbacks
  4. adopt those lifecycle helpers in nfcmrvl

This series depends on the two-patch NCI UART driver-selection submission.
Its patch IDs are recorded below so tooling can resolve the prerequisite.

The issues were found during an AI-assisted source audit using OpenAI
Codex, gpt-5.6-sol.  The UART teardown issue was reproduced on a clean stock
v7.3-rc1 kernel with 318 KASAN slab-use-after-free reports in
nci_uart_write_work() after nci_uart_tty_close() freed tx_skb.  A separate
high-concurrency pre-fix run hit a general-protection fault in
nfcmrvl_nci_uart_tx_start() with nu->drv_data still NULL.  The remaining
core timing condition was exercised through repeated lifecycle and
incomplete-RX close tests, but no separate pre-fix failure was isolated.
Patch development and test planning used the same assistant.

The prerequisite mail patches and each patch in this series were applied
to the base below on the Linux test host.  The affected NFC objects built
after every patch with W=1 and sparse.  A KASAN, UBSAN, and lockdep kernel
completed 20 concurrent driver-selection races, five publication tests,
five open/down/reopen/unregister lifecycle tests, and a partial-RX
close-time regression test without a diagnostic or leaked device.  No
physical Marvell controller was available.

Changes since v8:

  - move the UART lifecycle work into its own submission
  - split NFC admission, NCI core, generic UART, and nfcmrvl changes
  - declare the driver-selection series as an explicit prerequisite
  - avoid a receive gap while NCI_INIT transitions to NCI_UP
  - drain close-time responses before the final command cancel
  - combine UART queue admission and wakeup under one transmit lock
  - preserve frame boundaries through ordered tty queue acceptance
  - reject a close-time reset when an RX frame is incomplete
  - reject firmware download on a poisoned UART transport
  - add the requested AI-assistance trailer

Shubham Antil (4):
  nfc: keep devices shut down until registration completes
  nfc: nci: coordinate transport shutdown in the core
  nfc: nci: uart: quiesce callbacks during teardown
  nfc: nfcmrvl: adopt the NCI UART lifecycle helpers

 drivers/nfc/nfcmrvl/main.c    |  46 +++++-
 drivers/nfc/nfcmrvl/nfcmrvl.h |   4 +
 drivers/nfc/nfcmrvl/uart.c    |  63 ++++++-
 include/net/nfc/nci_core.h    |  21 +++
 net/nfc/core.c                |   7 +-
 net/nfc/nci/core.c            |  83 +++++++---
 net/nfc/nci/rsp.c             |   3 +
 net/nfc/nci/uart.c            | 366 ++++++++++++++++++++++++++++++++++++++----
 8 files changed, 532 insertions(+), 61 deletions(-)


base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
prerequisite-patch-id: da5eea669279340f2925f9be0d203fd3bc407cc5
prerequisite-patch-id: 109c531926f84389d8f1d2030160f6113a749142
-- 
2.54.0

