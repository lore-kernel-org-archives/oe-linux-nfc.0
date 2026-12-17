Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527504;
	b=NlilI29XUjS43nz4dTpALT6Dwu5G9u3F6fJLzy7YmSA0OEOPh1uMnCKibzS+IU4GzHT/
	 2I0ZIz2PSC2nN1BZ08ZzH2Q9x7TagMbtU7PQve753RbpJZe5l1Y7mmIAUrIckcFGmftHx
	 2d6KddBHx/HiXTU4KoxYhDRgVvabPapH+tUALfzH1bGax05/KBKLazZo+4Uo6FInzo6Gt
	 VwHAPwodHukidu4VeQHF/+IZCGTjQuIFZqn156+FfM9TlGeTzbbOYQ4porkAxnuDDWtyr
	 JZovIQm+vWmdWpSBVyV+ExfamZDc3flVMJ5GNwebIiK4CX9LygIZ6NeyQoxrQBZxU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
	b=NXqrXSapARcNjrLnl0Mu6504LMhwxe30eJBNyBoKIBDo+56Xj1s3Uy6nSt1BmBiLQbwC
	 tIuBf5osJ7VFMf151jUObyuudy4Mfp8uDOC0Q6CeI6QEilKhkHtDWyK4sBFYSeH+ZEYaZ
	 KRyIL0JYF1i9Hka85hzXHYmsYuawk7PQFFCVA25Id6OFPSsmN3DgXQwS1PzDVETD7g5hD
	 Qjp8Tmx3habnh/g9EywQaLPUISmSuwhW77i7Ae+yJl7+QHzbJlmqOB0tzB89jIkiOdju4
	 3w9OuxSA2WMRjFgF7RwjCyqoO2xTjBCuRYuREIb0XAES7JTpeXhkM3oYGP1qkrHPPjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxIK4Zq+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E40606A6AB
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 17:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E40606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxIK4Zq+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso9074125e9.0
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 09:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527502; x=1798132302; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
        b=IxIK4Zq+PU8Ltw/xhk4Ems7k2+65ze7I11ZkhaMt5Bum3ePpJizmmMTMgU+qGZl/db
         YJCFq3QUltCEZ+l+ertfMq8Pq9ZXc+moNHiuEn+3MM0D39UqAE0Tz26qE0kAHdolkY6I
         NCjv48h6rRIyEyUnAX8xs8F5u3+fpkXbVGVY9TsEyUu1wYfIWPTRG9948qj9KmyOE2Ll
         512xjkP0MIQhnk4rU85AwoZhnp54sYxpkTD9y2xXiwLqhXGimpRqzB/Byulehdk+w6Gw
         SjJCTLJK9pQyZtUSde2Klk1CsH9qy5vNLViT+M7fQrUnUOLhda6ZSpQE1hwsII6t6vr+
         KMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527502; x=1798132302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgeCWe6I+gyvfrPXaJKOzteo3sjtOgODMCRWdnTKc3o=;
        b=TdmI7Z74oZfFX4+09BCFk2KbwtuHDp+1xW2mLx2f6Ih/95XmFUxE3XXPaMAB5Jmdga
         I2JLvnlxGBNL+91C/vD/MCp1snR17QzgdCj9mIYcFixLCRthXdLsWvYvd8HCLGTmwa3n
         P4YYFzkx362d99phiDxsgNGDc3/5FiD2zJJNFy7MyQ9M9nu0+5L71Wk/NT62hAGQMZMI
         gz7DDP7665cGJitURAoWIV1FU5wIjlOo354xj5eYwQzoeCFu96TNcQBnpFQuEQ286kuj
         O3GP5/9NaTQBkPgGt9p7DRDioaV6sFZ48wQmqq4BlKlzKAFEaWin/8E2rE3eHaSjuVNV
         yzLA==
X-Forwarded-Encrypted: i=1; AL+hErHaQ0XMRuWH9JzmBy2czdPKPIUTZXG/fpKmtAFPWcksmNEC2UzmCXtKxKPwabfnCuN3154a0A1ULWq5k9s=@lists.linux.dev
X-Gm-Message-State: AB4q+uHmJkN5Z0bH7PqFsi/7hnVUN0DgwLrU39xsfBgRC7BMtbaV1CZx
	uYvTkACjwKBbPffvKsaY0KRT/qyXtD/dzW6G0nNv+cod+BFZHmolVgcw
X-Gm-Gg: AZFdTZdB3Yby/wrSybXl28ocVeLEFjZ7KJW3AIj9Uh/n3LqDH4XzQXZ2idm49VYrq8u
	TZWOwcNCKFVRyJCBnsc1OHeiCTfllfE1x6jWD52qwV+IDn9Iska9qWLngBEBv3AUb4vpK7N/APO
	e18WsEMc+Hewj0RLFVw/cM0EB99oBeHl8PVqWfeoxhx7UQDGrgqIAguNemRnacWj3o+UPNKQJ0R
	txFb3gpAuPhY6r66EPGmsgwGaJORjanYUJnqDN6jo09YQZhnlTQZZ1XvKHpWSsjv89ESjtu8LEG
	vbjhwyj4yN70xRCnHPqIQR9hO3qDviIYIvd+fYUPFmqPFskQpadLhEgu91FXBAlLvUudPWlCB5H
	SZVeSRbKDepH5CSNMEADKltkO+nmicogMwTFAKbL2z/huvgVpFNwYvyLwC4uBQwKZrsDdd4dI7P
	IzMBuxb5Pjxw7cFnlCO3/nc0E+hAtuD6zK74/1FvCTyFPBIBozEhGydO65loWsU1eTjhKEYHHmJ
	yYzmjBwe0VWasRZohb5T2jYVXzu0M7QO0NIUIyk/JlIGILDr8+7dPJkf3ikqeIy4i2GeZYAfG1+
	ubFWBKg8WWot2ZxgmaTt+vD01bhZD7F7J2aCCPuNLaW31uxRvc8EKa34/ESRcPAf6bTslly4tdl
	VFDr82AZAGSftrxRAzsWivjjjT3cOJ8zEgsz7Tw==
X-Received: by 2002:a05:600c:8283:b0:4bd:867b:6955 with SMTP id 5b1f17b1804b1-4bd9e0cc2b5mr48694765e9.24.1797527502172;
        Thu, 17 Dec 2026 09:11:42 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:41 -0800 (PST)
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
Subject: [RFC net-next 1/3] net: skbuff: Add skb_peek_data() for typed access to linear data
Date: Thu, 17 Dec 2026 17:11:12 +0000
Message-ID: <20261217171114.1457818-2-christian.sagstetter@gmail.com>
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

Casting skb->data to a header pointer leaves callers to check the
length separately. A check against skb->len includes fragments, even
though the pointer only gives direct access to the linear data.

Wrap skb_pointer_if_linear() at offset zero. With
hdr = skb_peek_data(skb, *hdr), the size and return type both follow
the declaration of hdr. Callers can reject a short or split header
without copying data or changing the skb.

OpenAI Codex drafted the helper, kernel-doc and commit message.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://github.com/KSPP/linux/issues/140
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 include/linux/skbuff.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7..704f62a72 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4390,6 +4390,21 @@ skb_pointer_if_linear(const struct sk_buff *skb, int offset, int len)
 	return NULL;
 }
 
+/**
+ * skb_peek_data - access a fixed-size object at the start of packet data
+ * @skb: socket buffer to inspect
+ * @obj: object type or expression, as in ``hdr = skb_peek_data(skb, *hdr)``
+ *
+ * This does not pull or copy data. As with skb->data, callers must ensure
+ * proper alignment and reload the pointer after operations that may move
+ * the data.
+ *
+ * Return: A pointer to @obj, or %NULL if it does not fit in the linear
+ * part of @skb.
+ */
+#define skb_peek_data(skb, obj) \
+	((typeof(obj) *)skb_pointer_if_linear((skb), 0, sizeof(obj)))
+
 /**
  *	skb_needs_linearize - check if we need to linearize a given skb
  *			      depending on the given device features.
