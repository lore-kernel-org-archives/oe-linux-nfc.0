Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527500;
	b=wOLOTqr7VIXht/P89WiBUv6cd5PckEGVq5qJJ+Eu1CLjoQp+sgFs9L1d3VnVN289wINO
	 p0uLmI5bX1dLOaK0oq13Kqh0s4TIRaXJkwiVHJXG5tecdLYdysSN0I00kEq3c43bSytZt
	 p3HRsSoaPOSjXdnKGwY0f9c62NVslqqNzwLKg+KgAStG8Cr6tVgmabLwAdagKt0X8G7M+
	 F5pZ+TJK/FiXVEvTjHUumBK8R6ZKzR0f2hHj68a72yOGSoq+HzgZf8iykS3Hb+3Jx0T5g
	 jLVBDj4XcjN9zFKIgovCy1l4freu4KMlpV9AYHapr44hRLgjxiXJB0Em4Ktii3Iz51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
	b=PMB6T8i47FRDlIPyonnr4WfM/3ENcl0fFTpKerDDKP50MJ486dZWkb+V0wWZjFYJ4FwH
	 o8+/yBrzV/1TQJXzPLPk2SDVibauowSvtt4MG1OocOL4DF8YA7lo2dY9JiLntrrKhwZnJ
	 cNmwtlzPl2LEV4ItBo1fimrXroJP/sgb1r2T89TtXadEKlhhjjNZFsJ5peTMo63KW8mEE
	 HjZp5ggQl2Pvln29ApG3TmqfdczEi2wEupJbpdCBjMdHXvdpAYcBWMxmUxiJFh2y+7+Lw
	 AEBsHfv4ePHSDSAE4CM88fN6ZRzvZzCQTY5JszDQ8EHVb/E1NsQcImAwXg5PUzDQC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJzqy9hp;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC9A60A2614
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 17:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC9A60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJzqy9hp
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso719471f8f.0
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 09:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527498; x=1798132298; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
        b=DJzqy9hp7ZdypRRLLdnH5zoHUMwZ6HN+dAfTxRRw45GQjc7jgOxzIOb8yaK5F5o2Zx
         VLRbO4d2njiubygTz3fbghBVw1CBTRwcomF+jGtUPpUiC871fKhFfSMgGuK1UrETn95i
         z3vPRbik40J6Oxitkrrr4kkWkbinJ5qjTPgi5yLGbOxRp+e74hba+8CVxi4niJQHF/MQ
         0MZxY5SwERS9tGg/E8dR861tzyLisf0NwkoO85F3ZjuD7Pns7oIc3MwU+kQ1fGqihKan
         t4o1mBaQJLApH7q20YNxhJ498lOktZ4l+4ayKP1WH5v1U1bDqHNw0juQiSc8icHiyRER
         VzyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527498; x=1798132298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35qXbmEf6RDm8Brxx+9LrjQUcsp0iIFA/uK7xY7EgC8=;
        b=anDO+BPT9Wrn1XYYBwB1Nr+/d6Urch6wzk+bV/3KCPG21ymSgQwF6V7U4XdVLTMpAl
         veL6u+z5qy2px0dNkWPVVWfpSU8RlSvRKKZCMnD1CDOiX8nR5wFe1MvmNb9IsZ3zKbfS
         TneilxmuBXTdM1QkqsCt1pifKCGi0X5kwDNChY/WWxcWQ1B8ZKYr6IitHCEa7BcXdTI7
         XuvK8j94rHvwgXnsf6I2XtAET9TFdBsUVZebGNU6Lzyzus4GZKeJ9hnozHGgqoCsnTCw
         +R1NdJJNsh1umBCoNXB4likRMyDMcwxPFTm5AQNrvq42q6EanU6KjY+akaHtd38un33b
         SgtQ==
X-Forwarded-Encrypted: i=1; AL+hErGvZOxtRITfkTq+ot7EdAXM34aQwNiVojXDRgmTDRyPuKAGo7iHMEOzizhXiGBWXtf0I4BD9/NL2lvH5Iw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTXHRHRxzNfAyZcE731CIODcvC9bRNnv+MQfAqazYpe5XOaqur
	U4jSsPVFkbDVBbvsJHsXiSNds9FSh3tRGGeIs7ZgBFaM4CioDJHBB6np
X-Gm-Gg: AZFdTZc9RqOnbMWTsrbre9JJLs7ho8UDPRsyHK3rbhTc/xoUFCoFpCmfijFyTi+rO3g
	E+f+QExSP95JLOIVSk5pX17gSsSEs1ld0C/gYKIQIQhFWpgodOh6Zs+j5TNSRhajrRGsQPvXWP0
	6jypxaqruSw7f/u7YmqcEy/KjTIsQKNQ4v/VDQNcXzh3zsoe1W+wTgiPtG6xW7lKuPM1HiH8JVl
	08FXTr/BvzIo6CRp3kcrFHUO8CLDX01FObns+JrSOvjXPLu5YLL9HytZJbJlDE2MRYXfoulqc0g
	kFmx06IqeSVom5VyjTpP1eDUWc058AdeayDrHlDmwplS2xK23x0cMUl3/oLy2UqyXQZF2ISm3H8
	EDBG2mtfwJdaDUoqudPkkV9U+OW5oYTcpuRVhY1axXRo7nzEwL4CusKcMVbRuUNMk4D0Wrfrpst
	QVcRNCGw/SLe6yxeM/S4lBDolcQUQs6ZurExH/qNg736aWF8yQ5Su1K8NvSSo6A+a4aegzbJWeg
	gI+dx3BDExNGwzuBce5+PZ/PKvqCvSlule6gy8Va8e7aQPoHi3JMwTq6D7VvQC2cOweMQejS+9Y
	jrHerZAUtpq+dSbjWRLTq+kv2jujzmBZr2S4hWxbARFAGFrw5q84AkecNmL3WYvBBXZawg73YqL
	2bIhjaK+bpX7ddS+I
X-Received: by 2002:a05:6000:2012:b0:4b3:e605:1654 with SMTP id ffacd0b85a97d-4ec1da7efdbmr4457543f8f.52.1797527498211;
        Thu, 17 Dec 2026 09:11:38 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 0/3] net: Typed access to linear skb data
Date: Thu, 17 Dec 2026 17:11:11 +0000
Message-ID: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A packet can have enough bytes for a header while only part of that
header is directly accessible through skb->data. Kees Cook suggested
tying that check to the type of the header in KSPP #140 [1].

This series proposes one accessor for callers that can reject a split
header. It uses skb_pointer_if_linear() without pulling data, allocating
storage or invalidating existing pointers. The call follows the same
convention as kmalloc_obj(*ptr).

	const struct nci_core_reset_ntf *ntf;

	ntf = skb_peek_data(skb, *ntf);
	if (!ntf)
		return -EINVAL;

The four NFC conversions keep their existing error paths. Callers that
need to handle split headers can continue to use skb_header_pointer()
or pskb_may_pull(). No change to skb_pull_data() is needed here.

Is the typed wrapper useful to netdev and NFC maintainers, or would
you prefer to see skb_pointer_if_linear(skb, 0, sizeof(*ntf)) at each
call site?

On x86-64 User-Mode Linux with GCC 16.2, the .text section of ntf.o
was 5031 bytes before the conversion, 5063 bytes with open-coded
skb_headlen() checks and 5111 bytes with skb_peek_data(). The latter
also checks the returned pointer for NULL. These are code sizes only.

All 32 net_core KUnit tests and all eight virtual NCI selftests passed
under User-Mode Linux. The affected objects built with W=1 under
x86-64 allyesconfig and allmodconfig. No physical NFC device was used.

I asked OpenAI Codex to implement the KSPP proposal using
skb_pointer_if_linear(), convert one subsystem and cover the
boundaries with KUnit. It drafted the code, tests, changelogs and
cover letter, and ran the checks above.

[1] https://github.com/KSPP/linux/issues/140

Christian Sagstetter (3):
  net: skbuff: Add skb_peek_data() for typed access to linear data
  net: test: Check skb_peek_data() at the linear data boundary
  NFC: nci: Use skb_peek_data() for notification headers

 include/linux/skbuff.h | 15 +++++++++++++++
 net/core/net_test.c    | 32 ++++++++++++++++++++++++++++++++
 net/nfc/nci/ntf.c      | 20 ++++++++------------
 3 files changed, 55 insertions(+), 12 deletions(-)


base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
