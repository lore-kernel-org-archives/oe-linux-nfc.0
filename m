Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625194;
	b=WLUCYp0FiiWnY7VhJi3775RQwZK4d6U1IfVp4OvecMb9Cb4X72RSJsJebJv4DunC++Ay
	 kHhXM/T4eRl8AVrvhgmUJkH7QjYNgdr6e9DPcV58cUPTCmw47speA4phCevHl2GRXGQUV
	 bxt2Uq9uX9WGb73ttGSElImXlJGLwUJem9/MAlzoHSr8Y4lkvKYALRxYo+mHiYvuCFDho
	 I7dy/nt7QwIwaMQoq/ghxWNe/2Mplm/NBBseWppA8N5WDBVxbF9TNabRCn1d1BSCd4BhL
	 idz3Efd7iE9gTER1zaJRF2gOPsokviy5ciajIk+melSwg6P8nw5xOW1l84UbPHS/aKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
	b=2ize9Fm3Du0GjE5d+1/eCX9ht/pHGo7bfvfH8vHKReR3yxQ7/QCJCDAlOuxUIBDSJzpR
	 /rjdwyea9TYmUocipgn346zio18Ntk/fU+IloBMVyQTRPEPvphVAvRNVk5vMcdofkYQq0
	 XMREtwOheSIdlwAeJU3kSZFCh8Pu+Fj3PTe1YK0pJbsYmCmwx73PmWsKyKQmtBkfTg8BB
	 RPn6zbpiMxX9jyP1bHINmJDnU8EYn2TDgVVxMZB/JxYEKcLpHF+csG8Csa8PvihqB3n4U
	 RweA/+1miZ6LdChP9/jZ4ZeV1yPHiVigEHXmadAD8ZcKM/b80OpDSvJ+x6fIw06+PRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lM5gRnri;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC0A606A332
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC0A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lM5gRnri
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso391612f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625192; x=1798229992; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=lM5gRnriVTR3BhtvVHXk+DFnz1y5C4Rr6rcSA6LN58qjcIiGTbNMpmEQhZ5NsQZkAB
         M/72+A/acx2u7PU2yzlfJImGCDAbV1gxRWWnbtGmfGBl5eGr7DB1nchjn+8zIxbQgvt9
         SEIS/5qhPs/EQ9Aw7xZs9dK7WVm1zT4shprAydLJc03xTkTowl+GsNs9QSmnoFmnhV4L
         qSYfvKsf87/PqVjlJLWfBNMYOEv2wR5EYF/ADhaoqwF4P/zLjJTbXEdDJ+f/81gtypOz
         8SiOsqr2MI2wn/emyNSBs6eKwpr+YPNo0oHK+q2WFoYpgockfzDyn2oeeBHCRCirUNou
         VodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625192; x=1798229992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVarnUuGH7k0zNKf0CdfYrf1/6J/oxp3bpEMytq9NOU=;
        b=LFPat8z9VDDPalZlFIQTL4tlRYIElzw18c/vR9eLUwXMUev339+AtELEbcRWOIdtqV
         Scx34P0Y9x5Hty/k8PfqrKuiSw197BMGBdKxgRS/rvKWOQm4jhd2zey4kyVqPUp1Snw3
         NyS0UZTydxxfWO99nSg3kzPwcbRDMQMlNJq5S9DxrwrMPHGyKooslJ3SiJfcTNIEtpyA
         ZN7L8ocpB+e+ImWnToQTV7xDTARp0gmx4jCG4MHaA1Uv7a+wPay/HWrkNLSqU36hGLOw
         3G32jNrQYzJZRlerJHPKCNv8IKsUY0Z9wjirES0ZC90AfwbbhtKj2CVXEAGhMPZjtBNK
         vX8Q==
X-Forwarded-Encrypted: i=1; AL+hErElFe3bs+kqr8wmQ7Z4Vi1kkrlfBGSWv7libxwOhLkKIsP2sbz/nTGPALRBQA0y/jwfLzs30+/N43TPuT8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxx1ISwCGCHYhQywrOBc4ju1dE5fsWoXr+F3v78rNKi1PDxJ6T
	qJkxcni4ekUBeQyLXv6EXGuUYoFNHAqqJist4CqbOOSycFa5BSr6DGNX
X-Gm-Gg: AZFdTZfnBq2tRKVx8mT0xtIDahOIssWUwlu8wzA5hntfhhv+DdgoIHXhDErGSnFzG3l
	4excaZvZ+0Yt9d2+bbqFSbKv0pp4zY5x7e3xkQV6plWYt6H2wb2a8jA6XZ9ImpV4aD5fgdIWngs
	mNpTYAMFhrXPjnyXUvsAXo9/ohMSKILGAxXRDc2V2B24fYYBEYZffsL3LtrqHZIAPXNc2Bwf2Zw
	OGj/+c+u46gQLLv3y4OnrJagxJxReLFg6yE5ITcEYflgErzUoPsZ4eozE/JKhm5mc6K64qYTgH6
	qyH6K1V8ENa5A+SC6XZIFdoQqDkKYP1R68fIW8nj8Yaehi2YgL+083QYZC0WjGI5r7CctOjO5JN
	iRL+akCjztgvtZ5EBqGRL/AIYS2UToBry7hbiQ/QHYbQGJbnr5jUkYUp2GSlt8Jzd3SULFcL1G6
	P4j+/6teHPJNZNf9vi4DArIDU9kPQyDEkQu52eIPkobD9Uu4XLtByU5nXgfuncmjEY2GLBBxaMv
	z5oTFSE4XzrPSO7cQb0ckow9pBKZOa3nbZ7aUaNs1YWMXfy9anGJVCjVuyETyg9FMJYjUgjlzAf
	LYQX4fLV/h5IgqfEgK/xoQHYB76O5422bb+30rnTIuItBLJVM3XwYvViUEzlrQFEDPxFr5rkNtL
	1SsxXjtEwEjyZcf9B0y3Nm7sqDGTbCeod/ljp8A==
X-Received: by 2002:a05:6000:288d:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4ec1df53cc3mr12055808f8f.15.1797625192449;
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:52 -0800 (PST)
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
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 3/5] net: test: Check typed skb access at the linear data boundary
Date: Fri, 18 Dec 2026 20:19:25 +0000
Message-ID: <20261218201927.1956829-4-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

Use the same Ethernet header to check the return type and bounds of
both helpers. Start one byte short, complete the header and append
a one-byte fragment. Pull a byte from the front so the total length
still matches the header but the linear length falls short.

Check that neither operation advances the data pointer on failure.
Restore the byte and pull the full header. The returned pointer
must refer to the original header and only the fragment should
remain in the packet.

OpenAI Codex extended the KUnit case from v1 and drafted the
changelog.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/net_test.c | 47 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6..15da3ebf8 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 
+#include <kunit/skbuff.h>
 #include <kunit/test.h>
 
 /* GSO */
@@ -1928,7 +1929,53 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 	kfree_skb(skb);
 }
 
+static void skb_linear_obj_test(struct kunit *test)
+{
+	const struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct page *page;
+	void *data;
+
+	static_assert(__same_type(skb_peek_linear_obj(skb, *eth), eth));
+	static_assert(__same_type(skb_pull_linear_obj(skb, *eth), eth));
+
+	skb = kunit_zalloc_skb(test, sizeof(*eth), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	data = skb_put(skb, sizeof(*eth) - 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth) - 1);
+
+	skb_put(skb, 1);
+	eth = skb_peek_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_EQ(test, skb->len, sizeof(*eth));
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, page);
+	skb_add_rx_frag(skb, 0, page, 0, 1, PAGE_SIZE);
+	KUNIT_EXPECT_PTR_EQ(test, skb_peek_linear_obj(skb, *eth), data);
+
+	/* The packet still has enough bytes, but the last one is in a frag. */
+	skb_pull(skb, 1);
+	KUNIT_EXPECT_NULL(test, skb_peek_linear_obj(skb, *eth));
+	KUNIT_EXPECT_NULL(test, skb_pull_linear_obj(skb, *eth));
+	KUNIT_ASSERT_PTR_EQ(test, skb->data, data + 1);
+	KUNIT_ASSERT_EQ(test, skb->len, sizeof(*eth));
+	KUNIT_ASSERT_EQ(test, skb_headlen(skb), sizeof(*eth) - 1);
+
+	/* Pull exactly the linear header, leaving the fragment in place. */
+	skb_push(skb, 1);
+	eth = skb_pull_linear_obj(skb, *eth);
+	KUNIT_EXPECT_PTR_EQ(test, eth, data);
+	KUNIT_EXPECT_PTR_EQ(test, skb->data, data + sizeof(*eth));
+	KUNIT_EXPECT_EQ(test, skb->len, 1);
+	KUNIT_EXPECT_EQ(test, skb_headlen(skb), 0);
+}
+
 static struct kunit_case net_test_cases[] = {
+	KUNIT_CASE(skb_linear_obj_test),
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
-- 
2.53.0

