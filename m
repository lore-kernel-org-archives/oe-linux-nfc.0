Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026012;
	b=jXHj+jGGBjEMh1JGbEmeDgtbktiT09vW7GHy6kbIL97wbIim8Dr8inczTVQ7f56EbsXL
	 pxB3NFHBHlgiTZHS76yzq75I9avfHdzT9NQbdjIxrUklnQHYeKE8i9WvJBtZH5wAP8QUn
	 LzfPqwaR5hNC1glT1Rj1kuHdF47VS576OvWHEpQBj5GX2ceW6fDHv/Bol8MqbY4XFWdX6
	 pDTo3AlL6JtrOavxnR1FSZRmdLdrCCa+RTC1GxNB35bAoFN5VTj8xEK5GgZjuOwRvW3FB
	 Xy/LCPIQCbEsZdmOC9EmEaVPfPsP3pGwGsx/Z+a51YZhh6r/2gJornq+vjv8M+2ai2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=54dBXNOxOgnSGfbno/olJRksDdNSr43mLw2ujhqdFHw=;
	b=HYjNWoDSSHMhVq4llwxqJ1bvzrdBslC5NwcyeyelJQb7mDMSGmTqV3ns+K2bVcMgovCX
	 17Y6RFlvAw4B/VrsIZETUSddq0OSdY4HheytFryVbS3ROYhQD7MWNjRpFJYBHRffCfOyt
	 EIx0yCHx59jFCzR7Yuzp+vKq7uZZ30/zxh8+6fSNhZn7Kw9+cX+W5kA7aUz+0RZO1mYBB
	 54afi2WJMe2tJ7pjn3HlBwW1hS2OmnlCAhvaG5K8xlcq+fg17v1SA91Y+w72vQYR4anXX
	 0lda/N6JWPCPlKtqytT6SJMOUyYZ3lox3dC9IZ4l57m+RlYeuu0k4WdBlLUw1SmKPSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=Q9CckReR;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CBA606A31C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 08:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CBA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=Q9CckReR
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5786e099cso9658001c88.0
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 00:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796026011; x=1796630811; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=54dBXNOxOgnSGfbno/olJRksDdNSr43mLw2ujhqdFHw=;
        b=Q9CckReRlxWrC8T/fE2wG9vDjhogx1CmwT8mpKymifnUTAiwD7YIsvyv2xoWUCkI7I
         oOl6AATAZw28S2k2hI8UvHoMvC84oazSiILEzqBpqFTNPh35gy9WMfadsFxv11XbIITu
         g2/GUZye23VpNv5r8oyTWscSmcMx/KIO2Od/2rp5iAJMvVMEIBkCvceh3wCg744OrBXv
         tJndLZofue369sTXZn4uHX6+jMEwvOx9pYlBgN+GHAASnEiHWvwnz622q2IjNXwd35Zh
         +C/N6AOXTciyH1DrEEJouhoPN8FvA+Kqypo4Q5G7tfutd08apmJYjjGRAYrTTU1Bj5aZ
         zeZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026011; x=1796630811;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54dBXNOxOgnSGfbno/olJRksDdNSr43mLw2ujhqdFHw=;
        b=M9shObCTEQDaltxAj62MpVKjbUEVsjQ2bF0C3d/Ch+qWwjq1J7LDaKbyUVpewd/twL
         c98qF6KVoCqg0uhzYbcyn9ElDZbmSF2jABJmn/fU6pJm/HhzbIWnTagt5XEFN7jFR1Ah
         xrEkhFPx8q3RrJley0dnu2KAeMWdmnftVGhPds+jOYdVcLfy0w/0CduNApE7ykPuz8r+
         wn02V+6KUd+FJhGWL2vf72Ifdztgg0yNbbfMCZGkZgdEtLV5LBV6o3nGNWTzCVYFv0P/
         z27JQduLcTYDhnBIe7dwiQ2yxpwJ4IvDb73fB8EPt8g2vV9p+A52tGwbucyxXOsoYdnq
         2TDg==
X-Forwarded-Encrypted: i=1; AL+hErHe+6QfoGDn/mzYJL0umjvfqzeN1Mf5W7/KVzUi4BSaLGHwCj0pG4EUDVpRYT9INeDtdeQhoza8zGTbkgk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/cnyoobFN/X9lFJaBTQQVG8pbKIqK/eXXVfXIO+RpZguDm3l2q
	desRq+dztafr5pRReYo064LQZHx7jukMJnpiUUia6o6MD1QfQCsDu3fifs+tOQWSC/u2VdKrhHl
	OJ0MN
X-Gm-Gg: AZFdTZeJjQAOuQd28U6H06oU//Vc8Bys50cl0uyuSr4iufxG36t96xa2XRr2C8vXBXW
	AYJ8YaL1HZJqFPnXmz01Y2HOzApP8R1Yycpqukiydh37eTKM83rRkM3qdKPmoQzvhRQGgyUdPb1
	HhZJHCwkGT+kgNFgcYhF218hDEP12zhniLDs+dZ/Up6bigiEKPOpX+fYCXXt1K9vBm5VfnKZ7ka
	iWtXY+Mct3X3jFS5uHjhd+zjldIiKpSq7OemR7AhvP4QGtc0BULSW2rbDpD+pNHm91zW3fH5wzd
	E9xOwl3Ryc92yX0TWMzL6dZSLtsDlDeh5hWb9ZAEqFSaTXgbReteaKNUh45S6g+rqAXgdd3zj6l
	aZ1v7xTDHAvoeQNyZyht9EvFIOtogK5O/2aTHAu8G1gLVbSB3YTJq6gRVMv/zGEefoU9TKzSjz3
	PCcSY2sp06NRBXa0hcf+eg+95b1iBnJB5mZxHBbozfgG/OKizPVKn3oQXQbGIypUDlCaDOWxeye
	C6HcDpQOcCEjHQiwEg4pjyZjzm51/pYN473IwfdWqab0NN6gx7fyqWiVHzDRj+PJdN3yirhGLSp
	KYI2+EicR+SRdRgrCjKojhKCNnZR06AP3o+8/D4MWTQm7WvtINntRXgz13pqStRcTjcj/u1ZrCX
	FDUAV5lJco9WDmpUEGKPiZcW8TBPtnesF/5t9m1BliJtXh/O/uw==
X-Received: by 2002:a05:701b:2083:10b0:164:4e36:f956 with SMTP id a92af1059eb24-1b5568b47a4mr33062960c88.16.1796026010614;
        Mon, 30 Nov 2026 00:06:50 -0800 (PST)
Received: from localhost.localdomain ([103.47.169.47])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm123533184c88.9.2026.11.30.00.06.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 00:06:50 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 0/2] nfc: split firmware download admission fixes
Date: Mon, 30 Nov 2026 13:36:43 +0530
Message-ID: <20261130080645.60464-1-shubham@octane.security>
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

The v8 series combined several independent NFC fixes.  This standalone
submission contains only the core firmware-download admission fix.

As requested in review, patch 1 adds the READ_ONCE() and WRITE_ONCE()
annotations without changing the state machine.  Patch 2 then rejects an
overlapping firmware request without disturbing the active request.

The issue was found during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol.  The overlapping-download condition was reproduced at runtime
by issuing two NFC_CMD_FW_DOWNLOAD requests to a pty-backed controller.
With this series the second request returned -EBUSY without disturbing the
first.  No production incident or pre-fix kernel warning was observed.
Patch development and test planning used the same assistant.

Each mail patch was applied independently to the base below on the Linux
test host.  The affected NFC objects built after every patch with W=1 and
sparse.  A pty-backed controller was used for the overlapping-request
test; no physical NFC controller was available.

Changes since v8:

  - send firmware-download admission as an independent patch set
  - place the one-copy annotations in a preparatory patch
  - record validation and hardware availability in the commits
  - add the requested AI-assistance trailer

Shubham Antil (2):
  nfc: annotate firmware download state accesses
  nfc: reject overlapping firmware downloads

 drivers/nfc/nfcmrvl/main.c |  2 +-
 drivers/nfc/nfcmrvl/uart.c |  4 ++--
 net/nfc/core.c             | 13 +++++++++----
 3 files changed, 12 insertions(+), 7 deletions(-)


base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
-- 
2.54.0

