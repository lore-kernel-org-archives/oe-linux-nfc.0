Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813114;
	b=c9SnLVCm4/jYXixV3HG3FfNKnmS/qF5a0d5oaZryS1QRE4xITL2NAqq1Com3ZzkZc5t8
	 BENJnbTRLHSUowRIfGMzJdQbgAuYivfolTDh1dvOCB+LivT99p6e0i4M1EuZuBkry+6Mv
	 zWN+ajbHLbaipaweIJVVLxR8Nhb8a+C1aznia8UFFq214nq13azArzpxpBD/y5OG2yONU
	 f8k6S0KGSv9fJy0NHIkl/pv63CWGBpA62hdQRpTh8OXQUzhLwT/yRNLe5eZB9gCr/ocz9
	 +J7t/4D1zW7ZNCajJu7wBWCDzQ3mIhmEnA2sgWGoIo/H1YTMQq8j+r1rQ1W8dO8vl6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
	b=S5Q4ijI3qae8F6cjSV4207JXOG5yIhM2H26NI7vyqZt0UUkz4foEnrBZzSu/QzdrBn9n
	 8lDKYpotONBL5Cx0/RahJn5eFpkQ3IKaGptKE0ScUw+QQ7g0Jpgfx9nhUwX2WvsiMbSpJ
	 5Psloqsaxr84kLIqfP3OcpWkvwfHAW+XqFoH/g5VnElVTAZ1+FlV0A7B1/qf0knUDDHKh
	 57arY4+kcHg/ZjHofvqXB0ijgLX/+RVb4whQzClXKcqRo92v9DoeFn1jw9iTx3j7+bT4I
	 AwzhPsAO6g1MhQ/Dhb1nndgmnzxCTQYaHuRzIj2Ay+zBXQYE/C5xrSiV8IyF979q8ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSjycD2x;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC2E606A31F
	for <oe-linux-nfc@lists.linux.dev>; Fri,  1 Jan 2027 14:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSjycD2x
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f8c4dee3ceso3179665ad.2
        for <oe-linux-nfc@lists.linux.dev>; Fri, 01 Jan 2027 06:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813114; x=1799417914; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
        b=NSjycD2xI1VW/4IPP2i0MbU7uQ0pytLYWy5fQgKXgLxEFK3NzVwnnirOtbjXsQvVCK
         NWtdiM28UZWugb0Es/Duv7BmQoLEBekhlUDjAfMyoCPhPlWXi72//k7V7XmL/zvLlgUk
         Ha8aAwupV/v3YnYHnFa+D34ldt0w9ofZ8r26fQMCqsia3Jl1KvqpjFVn8FWapAE2NSoa
         7Y361lDkLVnQ4NByFc/AXOyKJHwg0BX2V16gYtM1CEgSiKAZaagQq3lSCQjpcb78Gu2Z
         NGM+v+o1wMascRVcIdMckf2pfqzwoN/M81FMq7cJO7cvnl+NFskTRa79EIw65869y4ca
         R3eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813114; x=1799417914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
        b=AR8EMgbn8O/bVJ3LwBBxxNqUDDsKGnq+gIauooGaG6+MmV2neIjyZXVHwAGF7ugpF3
         c90VNOfvjq2Xs8oKZqbh6Wp6OZxnL3RWLlVagK7msUhMBRMzFb2P9RQ9DlMjTqkbcalo
         D+JNmq5xlNyAHNk4mHEvI/Wg2N61cQm0L6Q6SrwoK2Pe3mHGJTi1AMkZ+OfpKs4OJWha
         V2F98EqnMe2A9MeCsTs7vgNWvBFC6IDX6MUnaXC2Gn4t7X7xgcaVa/uqK5nOBIcoqt5t
         tfOzUiFMPJqVPWR/MyTMy9avC9H696f4uaWgURcFUltwEFx374Uk5L+ZNCobsI0d/acp
         fAqQ==
X-Forwarded-Encrypted: i=1; AL+hErF6UAAnFSaqtawF88YUHebFo/cLIGDhDoGEjIU5JDCJD59Vwqfepb5AOmWsQmzpbA3Dsp6ZMVrFwDnHLKw=@lists.linux.dev
X-Gm-Message-State: AB4q+uESeppGLy3ZaR1Mxqe+wmlSd/+wp2T1WSgLZG9N3ZVaXcDZ7nLF
	kBBr1yrb6uvfa0Phxi+lNCEjh+9LO/RIXknHYlu0V33TWT/LGLERJmLV
X-Gm-Gg: AZFdTZfqL8L/+1HAuA9yeqzn++hmGNMKGJGefzF37gz6niwzl4XIWBegDh9gBVrxJlm
	Bl8ItMKCUL11OSWtVWB7odJb1eVWcQ6Mg/DZHu1ONybQXu76sFQKhrAN+oZ5N6+xgFGdlXWfFd8
	UITzBDYdTnVDqTUoNMLFxP4zmVeWbmdJtmeRxaDh9faHWl0j6vwHCkaVGwH5TMl5JJdu/BRJqfW
	zNIoOUCfToj492bg4aeyCz8meEq2x43ntbKqUEIcj/k4czk2AmIw4iKU/pm3PO+6j4cEQsqfaMI
	CIdJ4jC2Ey0ZhmAqyZKqUzIC4rq7t5vTe0y3WcyVwiEf003Xo1gVZC3MsL2ZhKOnp9qe763lE7m
	0aY0RX3LZDGqewKEwX6NRbs5URO73fp9tHseAYJM52nFnJdIO2bZzyCr/fvM0ukQxGyl5K8+gc0
	ncLbG0cN4tka4o/QHwesODUcsWb7FojS+nRgDmjGWkGyoSigCEpgz06p0LdQrBCEGjcaknXVk/Q
	TNbMAmXQ5Bxm4wZ+nDa3yoE5HUdy8LivVScQQMdr0S76rKai4lPHqlZoVGjJN0SwbrEuO7IjlE5
	WyPqLy49jzi3YUcBumuzYF+FKyCc4Gd+mmw00BuYMTMUoA==
X-Received: by 2002:a17:902:f78f:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f772385abdmr251677695ad.52.1798813113888;
        Fri, 01 Jan 2027 06:18:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: llcp: fix SDRES TLV list leaks on allocation failure
Date: Fri,  1 Jan 2027 21:18:24 +0700
Message-Id: <20270101141826.1960754-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Fix two memory leaks in NFC LLCP Service Name Lookup (SDRES) where an
allocation failure returns early without freeing the caller-owned
sdres_list / tlv_list.

Found by code inspection and compile-tested with W=1.

Changes in v2:
  - Patch 1/2: set rc = -ENOMEM and jump to a free_list label at the
    shared error exit instead of returning directly (David Heidelberg).
  - Patch 2/2: no code changes.
  - Add cover letter and discovery/testing note.

Cong Nguyen (2):
  nfc: llcp: free the SDRES TLV list if the netlink message allocation
    fails
  nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails

 net/nfc/llcp_commands.c | 4 +++-
 net/nfc/netlink.c       | 8 +++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

-- 
2.25.1

