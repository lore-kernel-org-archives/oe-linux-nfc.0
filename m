Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527507;
	b=OgxDS1SDxDvKOeM7rdZee4PeBrXJYSVe0XT6PTVguN1vlQMewFyPdiyigqDJdsvI16qQ
	 an1JT4VNnT9SCe/Icv19Gk7CQDf7pIHCVN8H1QvWWA+uLFQSON2DuDRLONWbXs6seKkq4
	 owY/AnZH8BXldvVVbnz40JkNDAJjNEMOPRoXUWTm3shpNmQI0oDx+864A6WhfPq15amij
	 N3dpmBu0yh9lqt5ubpFOpML7nFAcwaw8SS7hlGub+RmFVb9e9kLOwNPjLUZtcLqqDO01H
	 7fFnEGpYQQuTx/GS1sWzSS1h3F/haU3woEKMNnbTQ1KA7m7Dx1BIe0uOtw+YRd8sZ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
	b=uBd34Fte9dabXCu9q2nolT9oDFLq9JmRPlMYGg2+zzWqHdMMip75qHvLuMuVVTCS8Wp6
	 svTk+4CwsEzTxvpToVvf2X7B6yodGbDatW0KBjf2SFRogLhLAs6PIa0BuzhlMRVDayqpg
	 tD4A+RPtxLvJVWnWXYU6fm4IaouF+yXmRCIv4q7EKVCWy8Hcv+X/RJuGv9vzvgZ3hBdcZ
	 Z+RxOKSBR82g9WLOSEzPFWA3fHovaaYlhrcOGNGQMeYmrAkR1x+6rs96XGgHl6Hc2W1WF
	 7bp5UTZF4TDIBcX+0RbkReMAur4WQvGmf1eWyXtw6vGieyzCtBUa1ReNd6J729VxKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTYce7MA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7770860A263A
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 17:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7770860A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTYce7MA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec721089f9so623559f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 09:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527506; x=1798132306; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
        b=JTYce7MAwmIurYemRd2EEB7y2KXWkwoRc/qYmhP4GeNwu9IT6n8/3x23whNKp1phFT
         iJP2QuklSejOlO8N8dc+dzBmyEbf536M/HPAw3TBihwQCoPnvNsCOLjo0J1hBdhwxoK8
         u39lBDgB17B2HP90kgdikrNFMdwJs6pzDG0Uo/ldeHXsf2R0b8hnDTnChVbVfieyrJ0p
         raTnpOl/BmJ3SxWQ3Q9MDdA0KVQRcLetIGw2Z6+bIxYP72ODK/2egn3Co6yV5M7FwBO+
         iXLlUuCHbm7IUrCiuCwpiWmnWVkqtJqAfupCxW2+VmdhZaHL4xxrcNU1QofysFldop6R
         Q+mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527506; x=1798132306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8iTVLsX0IyhZyGA0tlaWc8EPI0Po+N+Pc3LJ011FoJA=;
        b=ei5JRCs+NeYXmzFFtv3bkuVCgHBt3pcNNACDqzniHVP5iCaMzgG9o3PBEwlpCbGQuP
         9+skoYQ851dxx4xigqXuI0xUww25mfabeRcGqEvvCbtWzGb6eh5f9k9Pt8IG+kdqMWZ3
         LOUuIRmSIEhvBF3qX5aH23iw/h8PCJcckSSS09llVtYML2f4P+OS+B8OqfqbM/47f5O8
         v2J0azcNJuFUXrzyk5EWlG9eKuLb0PX6lfRLNieZHXaviClApeYdnR+y6z/l0h2QmgK3
         EJ+Fo7+n2PD+GHBRjw9hjCX+LTNUfu1ztsEHAzKYlFECzISvYj/qaEdKnABN4I9gPL/o
         vZeA==
X-Forwarded-Encrypted: i=1; AL+hErE9a+gFgrYoH6GRU4BHlVGx+Yicv6ckWXrtWrbgtzP94qpVSOsJxZZ6Mik25bheNcwtCr+Q6sbiVmefJdo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHkgkSw7Vi+6xXSqUuYC/HcSgR4DYDV1xDbCCMhaESuTdpqY6lx
	K3ss0z7VBqSHq8MYKCnNxukB82VlDQvIvbYOrtixrN9qhHoQAr2Vg9U7
X-Gm-Gg: AZFdTZepkPrJ1IAveFOHjaJFRuOXXnbm7py1kxN9OWwgrkx/0rz39bIv4ZIlHi2yXMg
	IglZqv5vwcrXh1kzWl6rYCFvTdWHM4x7HwdU7/NeGiUnu0+gtTZHCAliWYf2qc9C50LlWYlDUNp
	pCfVHYlkIYo4PHs3JOLSn4mCFuUxxhxD9FGom8u/EioVXzRf/oyQrRtHiKYguGpxYpjl699g+dB
	+IxhoBcMBcnl+RgTR6yYpFDB7INeI4TCBxMhl2pE43baFrlq17Hh6VgEWcVeuTsM/yabQZ4az8W
	WHsG2UK1OEjcuJ+wYhTlGBaU2o86h7oxQCJ3GL20dARZjuV0CxmMj9pmfNal2bI7K1EqbQ8n8GT
	ycLvW18+d54kv/mgEqtXA6SDOaje/XaUBDuuqlDSwcfSyUN3bSDTbRgC/NHQpFn4KwKkrXDIyFq
	Tt+7BxObZxOcRB/ppiCbY1MjfaFZCWsftnUZvp4qx1h5Oi2HGFCMqoxF2yQl/hebCtWvMK3s+X1
	l2vcoMJUYFMynUeBWMDM+l1EsC7FonOZhhOdQ6+b3LLv0hHJt/rO2iGysnmg9IipgPYMDOySeje
	ryrlAi3UVVT/FJ20S1XCgpAn8Apb0O5zfeqwZ6wfE7UWC1oCiaeG05qQPjFxyYXeZBEiHlu22q7
	jmMUbrgc8Kx4hcmhqig==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr7223992f8f.19.1797527505876;
        Thu, 17 Dec 2026 09:11:45 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:45 -0800 (PST)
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
Subject: [RFC net-next 2/3] net: test: Check skb_peek_data() at the linear data boundary
Date: Thu, 17 Dec 2026 17:11:13 +0000
Message-ID: <20261217171114.1457818-3-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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

Use an Ethernet header to exercise a head one byte short and an exact
fit. Add a page fragment to verify that a complete header is still
accessible, then pull one byte so only the total packet length is
sufficient. Also check the return type and that the peek leaves the
data in place.

All 32 net_core KUnit tests passed under User-Mode Linux.

OpenAI Codex drafted the test and commit message.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..86f893063 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,38 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_peek_data_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_data(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_data(skb, *eth));
+
+	skb_put(skb, 1);
+	eth = skb_peek_data(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_data(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_data(skb, *eth));
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_peek_data_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
