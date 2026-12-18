Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625191;
	b=agFRD9gmrrqyADB9a8ruQF1D0Gus3dBRc9VarwGbdxE+GeRtMM79sT6+UYbUfClLB1EA
	 qBGnCxxAOyhegMvDwYJjtDLPnpS50lWUXzcelEWWRJpH1njyZV/s+4cJF04JvJZzNDOD/
	 aXdr9aCjIhWgH9tZb77M0PUEXxgnQMQw2xKSDXJ0wjWCeohFvFKDEk8ZVuXBLjhX79REK
	 fYnTHPPxK/xVU7i4INz3FXhBbGE2MYO0AIkgEzLJNzEaDIJY/It1qQB1XqzxItxjqtrjA
	 n2V+UnfujZv5MpcNVS7hakSuVs1LXdUWdqLH9xmwWgY/VxkVAhX5bFsAGZB6YaZpPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
	b=lR+SCe7KcqQZb8Rbg+I61d/I19hrdMvbqvMzs1yQJh6ThumyBfyDhSVbNH5Blx+PXty7
	 Lb4ory4G4/UuUohvy0GDkS1O6Dc1lo6rnl515CQrHbS52Axsv9yKrm+nzG0x2FX4D17j2
	 5lj7JyyODV7DZnjiGUzDsof4st9rfViTFb1UtD+Ak2RBMbvIeQzLiagdvP/KFwrMLC8+i
	 fnbMdAKhG3VxAuscxumMrtnziWu3tTCcPNFf7sF+lkaSCzz6CTe4VMd8idktOnvnH3IZ5
	 qTSePN5Juj0gtpGtRjm0dC/R0Fxqrn8XjBHoJiG8vWeeehSZrvlvWmvfSrgReXGdQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIquLyMk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26258606A334
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26258606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIquLyMk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1809042f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625189; x=1798229989; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=DIquLyMkTLTrrkS4qTsxYl2IU8D++Ufsi+17hw3PUcEvJJT3+PuhCZifxsR80f99Ax
         FB7aw3p/CWHM5Q7xpfsBhL9OMFlODneo25OXngZyteqNFXnWXHX6U45iTIdhyd9KUtMm
         eM7hCNmCUxpL/xL0yuAjnqaYOA5XnWAnG3wHxwYxEF90iMtFGLpwLRPHVDUtZtPjT4kC
         tWmBS77V9WzlCc6fjiXG/YoU2zrUYI9USytr0jyYo3zfFBH/5fdUl5O05qPJxhsTdsSl
         9+eU0uERw09QKGp/yP+iVftQn1y3FSLCLWt2VWO8CA8Z2cSmvYHrBm2U4FGWr2rYk/mE
         9/7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625189; x=1798229989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZ/tTqnwtLLiZYsMjPBHpGE4yxbfRf8R3mLCH7jqfJg=;
        b=dRGxpiM+kwr09lxirUUcJWg7f0Y9YU7Stym7o+Ue8WQjIKJCCKp+KkbS1j5TCNXGP2
         wqsn2eUw7GlEQaCB+56kkTK3do2gmVwtxmFWqiRo1//Lt4gBDR74C5x8dWVbNiWTAgUo
         vB7T8poG6AJq6FyiAnx1dz0qtwCkB156hKBQF6TaURCA4+OaJfulWdlq92FZ4CoG/Nbj
         vtj4pI7jxxJF6AQ4Qv9/hcpqmTqe3BIiglltqYCASlrpl7CjNIbtJrAqgQBmbNaMxVH6
         yWK2PlvCDzn1xFs52UiKyCFIpHu0d20xcC/XjAg9XIUSIl/bYFZ6rxBhnNebTV2PxBit
         Twfw==
X-Forwarded-Encrypted: i=1; AL+hErEyi1nL3xYCMe2U8JBqBQ2HvOfEM9fki+oCgQ8WA2ko2eVK77uSFqUOlC52aXxRLi6DcE2HSbI4enHwh9c=@lists.linux.dev
X-Gm-Message-State: AB4q+uF0MTmyNeN65iBjy3khmuQMO2aDRNvvm2ggotpKVuZhxUngu2ui
	9kctYu0Y+FYLdtf9hJofflqoJcT6ZuatQS3+j101c+axL/MMluWddfdi
X-Gm-Gg: AZFdTZc+4nw45w5mcfdWXWZo3EvXPqHiX8Fcv01Eljcf0rKB0szfuZ9bhSzrwkqN3H7
	d+SEXcy11SfjXZTwUwmOjqp2yvK2+a712rhO6Vnr0AI82tHlQOWq2Noo+k6iFEuu4zA3uxxTMaT
	7GH4I3U5IbOw/Y38Avu2zBI0ZE3CrdTYsq3dTB+rTedcP729ruuMZHEf4CH+EFKMRxYjp2EVr3X
	5K8dbVZgbpMMR/LaOQjOc1+vXqqZKDknRweEPCCQDqLbnaJHsT2mnvqM2b0KzD1SNUsClbT/kXS
	JRUA4LJ3bsPKuDE54fvGiHmxHRVa/NkkyM+vHOs31DHYseptSC/HHeXzCEcbMemjbEZTRAYwlbT
	EOlMNm/sEAhxpM7cuo52fulQE9dTgIE8pmBeZ1mL2lC7VGk0JxZv59hDQTCwGrtnF6msj9Xn3UF
	KsppSgHnwcIfZXEdX35z7KOGxg5cJyJ+D8FP5oZfCbMUBctNCeZ2vL3Ayb5OasoiA3NBHGn/0TK
	BJOqoB1J8kb0m+4Wbda13C1EXjhl2mFQ3OTyX+rTk+iwRyBfEGa8D9iSLmZEyCzPvBJbB3q0lqm
	O7aH4IbR86/wMTT6bWll0r+sd/vY99eEXmrIxRoggNq9Ds+zDEoJQ002PTr+r7GeZuYQVMmtWBs
	jZvKn0MS4jjVL/17b
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr7774191f8f.9.1797625189427;
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:49 -0800 (PST)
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
Subject: [RFC net-next v2 2/5] net: skbuff: Add typed helpers to peek and pull linear objects
Date: Fri, 18 Dec 2026 20:19:24 +0000
Message-ID: <20261218201927.1956829-3-christian.sagstetter@gmail.com>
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

Checking the size of one type and casting skb->data to another is
easy to do when the check and the cast are separate. Derive the
size and the returned pointer type from the same expression.

Use skb_pointer_if_linear() at offset zero to peek at an object.
Use skb_pull_data() to consume it and return its original address.
Both operations return NULL without moving skb->data if the object
does not fit in the linear head.

Make the linear restriction visible at the call site. Callers that
need to accept a split header can use skb_header_pointer() to read
it or pskb_may_pull() to bring it into the head.

OpenAI Codex drafted both helpers, kernel-doc and the changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..cd2099184 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,36 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_linear_obj - access a fixed-size object at the start of an skb
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_linear_obj(skb, *hdr)``
+ *
+ * This does not pull or copy data. Use skb_header_pointer() or
+ * pskb_may_pull() if the object can span fragments and must be accepted.
+ * As with skb->data, callers must ensure proper alignment and reload the
+ * pointer after operations that may move the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
+/**
+ * skb_pull_linear_obj - pull a fixed-size object from the start of an skb
+ * @skb: socket buffer to pull from
+ * @obj: object type or expression, as in ``hdr = skb_pull_linear_obj(skb, *hdr)``
+ *
+ * Like skb_peek_linear_obj(), but advance the data pointer past the object
+ * on success. A subsequent push may overwrite the returned object.
+ *
+ * Return: A pointer to the original object, or %NULL without changing
+ * @skb if the object does not fit in the linear data.
+ */
+#define skb_pull_linear_obj(skb, obj) \
+	((typeof(obj) *)skb_pull_data((skb), sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
-- 
2.53.0

