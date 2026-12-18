Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625158;
	b=P3t8qGPNczW00pMBH41WNKyGLaitVkb11cbzlhJbGv8CpsxQ3N65cuz0Jh/dwElAXthF
	 3Foi2xBiVFgq5dgIdA1IttodLwl+sxVFBtjIYn/uumQJeg58iCk33M+vCMSftvixeio0T
	 4nm/yjyJoynZ3w9wiEpZQGXSothzgyuB9XABwyTQMOW0KsTQ6/kbbfi4yo9kTghPQ94VV
	 PYMk3+6TfspN6XSgc6JTeFjRULVE06FsFhcwsvLYwbBCQCo6Lk1TC6OA8ch37vR/OFT3i
	 p4xCKK8jRtPlwPcZgBX7lK4HdpL1DRTFEKHOqk96P89yHz3zsnND5TXn78vjdt/3Kxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
	b=JJLv/1G3Umu2WrDAqT2bxdDohazG7Cc7vMJ3QSbjxx9iHEtx3KLNiWoijllKuEbdkyIO
	 rbG743+Sw4qqxvCSBAZy/5DX3zphOOUdZQ9yGKXJoiNx9CrVclezoOmqRIY6q2vt2NhnD
	 vu9hIgaVehUR5+uJWbm5S/ou/Y4iIVlqmKSwWRLnalGPigoQClavAR3+G6eTatVbycO6a
	 7b71bFqLae7XaRKsOsL/uRyC7pj742P1OMJnix4dVxv3J6nlP6alSy/4X8Qjj2grnleNi
	 UUlothXyTGecvD81IMV/CbXvMtnVSrJT6BRo1eK0sg7TFJH7tSwMTmWvnHfmepD+ojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Am1nXwyN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA594606A334
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA594606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Am1nXwyN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1529308f8f.2
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625156; x=1798229956; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
        b=Am1nXwyNg19kxVkxOjNByB4kYkM8oS+ynDC3oBeLXK3IPTgiEDn0yf5szb9vE4Sf26
         QML5K5ouZPWRUpzxzrBrRFvxbE0vAXcMXOayx9bMehRGBGkzQgLYEIjrQOWebJthCpzR
         hTX+2jfhxtmHa9TeumslCt53UTGIa2DWcFoUz6Jb5n6ohdpdw0YGDzlf2EaPBPmn4tMp
         qAKWkZ2qv/P0WhCmCeBJ5XqDNnqByceAbUOSD432dhFObJXS4Pwg4jo0eBzZ2RjNFZN6
         fkzWZRzabMy4Q+YdLDsldt1PwiQevR5IFPsoe4erg9mBY33lTftDwIn0UqMNFEDuNPYc
         Pitg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625156; x=1798229956;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFWf9KAPw8OJBRED69pIYNAcozzCV4hRFjjIewFanwU=;
        b=rSr4lmsKbaTECHfKZONHMz3Lz1ulC38vHqUArL43Kfr8kUPO2nd91DckN9H32LY7uh
         PhL9Q1W74wKCkARIIWKRwoSgT7Xdv778tVxdlmLmug0gCQZul1S/Yduw5lyKLdL5EQuT
         iqHhFElKDViadEb8Kw/tMiJFT5VCQMf5AV56VT5Lr/vaww+YjQrJLyzCm1aZo2aIkhz8
         H3if3qTaBYarz1OB3hTUJGh8dgq4mzA68nugHD231Behx7SzqZPnMcGmQU/5FrporlSm
         xXdnSFRIuNCADRWV8qQFjPRm9ZK6CYKDQr3r49LnZz7C68altvLOKeH+jKBWVZNJvzbU
         4S/w==
X-Forwarded-Encrypted: i=1; AL+hErHtgyjUWVa/1f7Q1fD1AF+x1YkqaBShT1k4FYPHiY2okdV9u3OeicBsOhPBzsPEzTnmb/pmzLAJ5r7OjFY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFaFj5PfzbTfR4rIE9vkiJtJTomtLvz/y2ihl9Q+9xmGCBcAH2o
	9WyCAHBmaj3YinN9w5pwCR8++rKNDa/EN3nDfrjjRhG6vUZh1CZH3xyF
X-Gm-Gg: AZFdTZdEPyiwJq2S/5fYQB9RIJ+s9ICU4h5rvNyk3+kPY+BBNHhTkQCyOYSoFfLIKLV
	jCrIGDh2nO++wBDs81/BPV1+lV+7smQ+VpsvlPpmepTgv5IgSs6HQxhqRuVXGcGPeXhJkNylXh8
	aBMOEG5KnvIQFBHpOKHp3TQ63GeP8wuy2P2WKZf42U5GSxD4FamMoko/TJJC006HjBU2PmB5KRk
	Ba6g7To3lmusw0Qb1/e7WpbkBS5Phi9M6DrqjT2yZ0WlDlweQG4BUpr08b1iFvgIMzzTGdzoqf9
	hUQmLk6ZbAiR6uvHm7awlkmSjPvKFcrEJSmHDSEeRS9r3MD2QQHeAiAMA/Uxsnk+3Q6e/IoYLJL
	PtdQKlkXLIz2Z0BDJTFRUty0vPTQvQrLnUza1XCNMTnNUgqks5JrKUtFZVhrL/3bWdyke+udJGr
	8M2c+7ZS8m7bitpEpn1RPSU5Cy02p74LUTBOrC0xSxjxLfjGKEN/2SPTEXqnMI14wKgG3/BOI2l
	DZn01rIzoG1DHr6gtcKMTBAtnyOo+r1tK/uMcWojcKmNmP9SaYdaM3Y3CVgB2lUrPhiGVeF8fc+
	XZDteqa/EQ1oebQvZ3de/WLNrja78IYs/MMgSNZJ2D06I2CDTl4/qqX+I3hCLNh/QE3hcUrO5dl
	3q4D/0qv0in2xnyJD
X-Received: by 2002:a05:600c:4689:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bd9e0aeddemr119600745e9.11.1797625155740;
        Fri, 18 Dec 2026 12:19:15 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15391044f8f.49.2026.12.18.12.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:14 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: kees@kernel.org
Cc: netdev@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next 0/3] net: Typed access to linear skb data
Date: Fri, 18 Dec 2026 20:18:41 +0000
Message-ID: <20261218201841.1956792-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1797527797.ba561d51f620b906@kernel.org>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com> <1797527797.ba561d51f620b906@kernel.org>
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

> Some 20 of them also pull the header, so could you add a typed
> skb_pull_data() as well? Bluetooth would be a good first user of that.

Thanks, Kees. I added skb_pull_linear_obj() in v2 and used it for the
ACL, SCO and ISO receive headers in net/bluetooth/hci_core.c.

The existing skb_pull_data() takes a byte count and checks skb->len.
Since the pointer it returns only covers linear data, v2 checks
skb_headlen() there before advancing the pointer. The typed wrapper
then only needs to supply sizeof(*hdr) and the return type.

Sashiko also pointed out that skb_peek_data() didn't make the linear
restriction obvious [1]. I renamed it to skb_peek_linear_obj() and
documented when to use skb_header_pointer() or pskb_may_pull() for
headers that can span fragments.

[1] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sagstetter%40gmail.com

OpenAI Codex drafted the changes, tests and this reply.
