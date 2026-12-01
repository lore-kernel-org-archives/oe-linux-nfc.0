Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152424;
	b=zoBtHlJfOjb92NYjoMLipSMJhl6SMLZMlNJUXFQOorRciDWJB/MzYoCqi+QY5JMCMylb
	 NI7jIgr4u4hxiEcHkQEOyvuRE1wRq6dfEQPMmAlOqwP0FAeQDlyHg45qptgicBEUZ5bs3
	 mrLfRwdpyBl5pqQbE0VkbYL28GtrhVAIzlfQ9vJYgRwffmF4NB2hao0Zl9POH3N342it7
	 ARSswDiUmLEjtmVeqoXjMB8U+6wUqWr3X6Sw++LO0DLfD5XR9/Ux4n4lCRUCKGkDU+uVR
	 CjfAdygdVa1vgZOtjOT99mfi+dwrFHTeIsL5x/x33bcJg+tZk+Ix5vg943002yuAJ7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152424;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZgT5ypupXZb47KPrJQFCD+FrpkSism4nghdoeFMIRgQ=;
	b=QLSoWgxEL+ugQ+8jxMkMLcPrrCWKk7rzoXYi5MTme6yGgQi75B459X5kOrLfq73n8mVL
	 f1NjC9y4D7Ekeq2ikAdFZfSGdh9QMsaWN/XDQk7Vo7lk4oMn5djdQD2iLeZuPsD8buvmR
	 JDDpnDN92Yhze9wOGYo185UtbD+eLr/jDG3eLhtrQg74TWnAmqUjCxe89ObiXkSY/Vf6j
	 O2MJA0kzkYkXgYdpt9N8h7+Oroe0H3PICsvng7bIknuWFZ9+rx2RAJQZI8klbZ/uZl7XB
	 xVOwfHeXEUdyt7IG/YzPh3VwILwAHlujyT4ckJeNv4OWoySnMaYuZ3vQcG7lDM4XgpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3DNHEmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166B2606A31A;
	Tue,  1 Dec 2026 19:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3DNHEmJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152423;
	b=x5/c/SU2uDxbBTHT9InnRZ1cbMI8NOeNxEfAmoLoR/Ti2aMCe95Rwnewfm5X/n2HD+ST
	 oRGj6YPL9Uz+OyJLG7xAgQemCD9gnUaVqvsV9bMmSvCqZqONAycet058aRn8FwKwCwVM9
	 q4VdcpyWDpc54igBNqsQZmU1uiP0LX/r5zLwYQIVDTfJimwWKQFc5I9VbHAep9x+y5gVj
	 q3wBdPUbxcVO18vopE2diaayzpCbEBcqSrN75SZW6gnDJ6p/mdH3T4UJsO9uOhdBacId9
	 FfpKSzEPaebfdRvtxrgTo4oqqQkK1M2jRaAfbX/cXdYFde7ca6IL5jS5bbW2s9g2pMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152423;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZgT5ypupXZb47KPrJQFCD+FrpkSism4nghdoeFMIRgQ=;
	b=qy1OuJpW+k/NdnRJr7KOF1LuIEfDB3P9TmH66z4zW0zFAqhoea61NHPLe8z/01gYfWPi
	 uiKjsQJ2+oC703ZLUKJpFZch9nLbcnBh/hfwukvZv4YyB5VtMjaBFg1hlf52j800ZFDok
	 Jq7w4s/yh+DcZFDek79oK24otN5Qio/Lmpq3JZMe5WqOuGyxWjqDejWfkVOCmMlQy0K0l
	 wQNnrYsw05eFUAl1QhcafU4NcH3/0908X4bijAZwd9DE9ukS5QciBOmc2/UBVHUCIx7RA
	 leRCnvgdGuwdNZBUWzW2aiZV1d5LgUdr6jW2Pji2YBQpkadN7D5LQj/J4KYHZ/h7QTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 037931F000C1;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152423;
	bh=ZgT5ypupXZb47KPrJQFCD+FrpkSism4nghdoeFMIRgQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=H3DNHEmJm0COLs4sxVsbIbcDIZsZkxfcJgMpT41Z8uY1w2EhrZjIjfylT9U9gu83Q
	 uaigUXYBpIHYdg2zk64Ym9MXbTBOGt/4JTCNL7LJlBPsNoVSJJZXaNJU19KR41k64W
	 n6n5jD9ygRUJ3YVnTTwUG7c25/iQNNwO9SlxrSii3M2wDGWYfkfvKehxv3+tPPR05W
	 xbpigrSwrqieqsKNAYonvFZGRcVerIloXc/KB8FUxbNavsQl84UaYr3I8S8xtHSn50
	 Nfx/jkZ+RPggrGXFqxpi6+J4KD0QHim64226J95f5OsB644bwwMeQ4sN1kgakMMhxl
	 C3p7PyA8YAwSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 875AC4EF59;
	Tue,  1 Dec 2026 19:13:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH net 0/5] net: free per-open allocations and interrupts
Date: Tue, 01 Dec 2026 23:13:36 +0400
Message-Id: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMBAEf0X2uQdJFFv6K9KHai7tlRJDzoog/
 rupPs6yMyuUs7DiXq3IPIvKGAvYS4Xh/YwvJvGF4YxrrTOW1CX6pkyRJwoh+OvNNN72NYqRMgd
 ZjlqHcsDjHPXXf3iY/h1s2w6+j9XGdAAAAA==
X-Change-ID: 20261201-s2p-lpr-net-fffd7804d1b3
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
 David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, 
 Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Byungho An <bh74.an@samsung.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, 
 Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 oe-linux-nfc@lists.linux.dev, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=1740;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=8Rz9g3SoHlzBnht1qPJtPovL98qLM94lScuSk3Yr2/Q=;
 b=MXBK/0ra2cs/3aZ+7QmFwsBUk2ILO0k47+Zitp+Q8olYbBU8pL4aAIisRhiv4w2CCB4+YHXZU
 XUdDSNVxjHzAmjvVi+PKgof7LCH4y+w82J3uIViQ61Uvj7CD5L/D9z+
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

These drivers allocate memory or request interrupts with devm in
ndo_open or in the line discipline open, so every open leaves them
behind until the device is unbound. In sxgbe every open after the
first one then fails with -EBUSY.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

The other 2014 sxgbe authors' addresses are no longer valid, so they are
not in Cc.

To: Niklas Söderlund <niklas.soderlund@ragnatech.se>

---
Arina Kharlamova (5):
      net: rtsn: fix irq name leak in rtsn_request_irq()
      net: sxgbe: free the interrupts in sxgbe_release()
      net: sxgbe: free the TX ring arrays in free_tx_ring()
      net: ll_temac: fix rx_skb leak in temac_dma_bd_init()
      nfc: nfcmrvl: do not use devres for the reset GPIO

 drivers/net/ethernet/renesas/rtsn.c             | 13 +++---
 drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 60 +++++++++++++++++--------
 drivers/net/ethernet/xilinx/ll_temac_main.c     |  8 ++--
 drivers/nfc/nfcmrvl/main.c                      |  9 +++-
 drivers/nfc/nfcmrvl/uart.c                      | 15 +++----
 5 files changed, 67 insertions(+), 38 deletions(-)
---
base-commit: c712df600d056cc35ef7621e43c8e12513bae886
change-id: 20261201-s2p-lpr-net-fffd7804d1b3

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


