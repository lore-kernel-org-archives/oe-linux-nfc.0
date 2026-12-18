Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625189;
	b=FmGAkUy+3r+fT4FGhgEoM2qq+UBWGu6IdHPZKxgKed/YE20IvCqDawKQQva6P3aoMlSw
	 AWsezVi2L3hGZAYTMi/baWwGgdmdm/SeB/58w5e9XLHEpRZJKZZ8xY2JXaGJPKmL9bxrb
	 nBKd3xD7tqp5N8mnzq9lK2JiMYfylD9SBBIesff/p/UEJh3HCqeQ+m6EPBjxUCo4E/Vhv
	 d/DL5nOMOMNQY/Hcc6y/Mnuw2vsgOe4eX8ckiFTvFM6fdO04GfFDlyhUkbKl10nl9wHiV
	 KO6SN4Rm/r3k9I9//ka2rxmRiDdhpGQ6+zqNoo/7Q380APNdgj1/Cmq4TX92DcYRD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
	b=q/3I0CmKJJtugxIUgPEBL+JOsv7FN1GGdPjD6zvLwlPzL22MZMal8KTlzZiTWdz9NddQ
	 yL9kmW9F5USLc7kf0tokJlHL1l5GXKygM6mvprZAbxTp/KKul+4PcWNYdi8X8+FSaz0Q/
	 9EXIvBcA0ZpygBbNJXyFY3DPb+eH1kFRoDzSHqba9gtZ7Wpt2wWItbycWGDLjSDmB0Hzq
	 /FW+0CR+6PkD/Va9c5s1Jo4tx63ZZaG2v0EyhNaV9taS2w51JCi48yj10bnpXCIl8E7WT
	 1eaGVpPcrbxBuCeo3CmkwDtI5Bal/f6kxF4cdF3os0oAaqZP6PB2FXJGhnDy8TJHVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijie1LNa;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4460606A32D
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4460606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijie1LNa
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd999df950so17495435e9.3
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625187; x=1798229987; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=ijie1LNalxteaZyognUAp7m8Jud5vAnuDXUsVYAe56G1uutOWiieu3QZ1f1NAXn0ag
         OIb0SSVKSoCs5AErccQZ75CeR/tgnp78eEHLR3YgVLc1s+R+OTKBiOarxz8m8jXGjcrT
         /oBtziVyQuzIfj0+7hbKjIY+mdKsko8RL9ja54zbPPtPiHUyu+zmOFl7LPNs3Pp4Iheo
         AiBYLgbn6puprKO6Qh0KXQR4U240nRpJitDFS6xn/4Z/iTQe8NhB+NSPI6g7gr05nT2Y
         60vJ+cw7/DwYvWe/yiRndsGwgu4SNNiPUnZe0YFgHh66IcyXQWl5RJFj82ivjGRZvXBY
         +gAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625187; x=1798229987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVyRsMHeb9b6lqsWdw5fvcVJOQlbARs7brTA2JLnHIo=;
        b=c76G5KEWaPF5zs1wA/Cijzie1mVhyGESChayN8/E6PltkETaWKJi1sM/4jeuiwpWKU
         Vh7+JrSoYxxfYtPgTBidpiUsspo345pgsxnoWOmppEjDuPRy5ZZGMb02lUvXWPx8kVtL
         DXvzq58F5VP9uSMwVCKWiORrnGkZI3ZFwn60BtOSOuxZEtMswyVWix4Q6QrWkQ95I4vh
         Iliw0a7h0YHWv7qiY8Xr5xGWrnmnD+oXHTCiWjuihiZBOL5s9zuBVf4Myk2Qe9105Y2x
         iZAI+Sfe0Pimn6eY5UARsBXmAnxwVQINY/6u+ye568rlTf/5T7NMN/wWLPrN2ZIAGdu0
         DeYQ==
X-Forwarded-Encrypted: i=1; AL+hErF88sWBwOU4ZR1aHp4oM7PbflhdRf1Hc/0mwMa1N/aVLj0295daSSDCg6/3cr5Trivxp1r8DEJuy1bNMYY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHmVglNDPgJi32s805jRw9ibHiWK1LmJlFKpOnL/lbS1pymt725
	Umyx3CCB9wnW4bmKRncn8B8y2N4eNFRUSbJ85GbtuV3+K6b+VhQkuewz
X-Gm-Gg: AZFdTZdg6t1IOq6ODmaxT9LaoITZ4ekLjrm+0NO5ilRfnZMd3yIRfX0+p4599pWQG8q
	v8u0oLcZ0lxL0TlYSGlosy6X8rQeF9u/iCf9UPyVfu0rygxU9nhsSKg3kz+jLEmHKP1u35hhVBF
	MszRE7iwgW8+Vero4jlQqf+XATZgK9vrUAE7AYulalkpCAxrV7SiYFs3+Ihk05g41qQHlTugo1Q
	vZ+jOSq6zDTNZFeNjzpo6lGDrcfuTu9uKWKktGAdfuHFRIV1W03knKKRdqb6lt1WbCRum+rUBcc
	FzyU+T2PxK0nrbIXj9W+vvJiZr0N6NBcopNEM26jFVHSheg2YXj4pXlgqJpwGs34awPvxq9s2fL
	xKob3BntE0oKI71/eDo5qzBT/doDsOXBxo+90Qp3dUzAS6a/D62HphQnTGS+UW4ZdzjPaRqqMdq
	iBqyrSxQch8uYsd/siXv/iZAlavCpXOrIRC5WmkJ3trMZvg56G+/nXNTWd3L0IrX9mw0qJW/pqr
	FtNeP5A9rlycO3vkZFl98HSWNXmjjeH/H0JlaONA4YPe6l1YRtI++ioaak+ZoXgdUdw8Zs+MaPg
	4ma44xEZ8psOT1MfD/tqfQpsbEVl7KmFuzPA5VV0x55YQ2fVZcoA3aXzVzLRwxMCyF2v2qIgfA3
	+nNOM7R2qD+JKpbR2gFbyygqWG3i72iuUw3/tsw==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr122518595e9.26.1797625186625;
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:46 -0800 (PST)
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
Subject: [RFC net-next v2 1/5] net: skbuff: Check the linear length in skb_pull_data()
Date: Fri, 18 Dec 2026 20:19:23 +0000
Message-ID: <20261218201927.1956829-2-christian.sagstetter@gmail.com>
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

skb_pull_data() returns a pointer to the bytes it removes. The check
against skb->len counts bytes in fragments, but skb_pull() can only
advance the data pointer within the linear head.

Check skb_headlen() before pulling so a request that spans fragments
returns NULL and leaves the skb intact. With that check in place,
use __skb_pull() directly. The linear length is bounded by skb->len,
so there is no need to test the total length again.

This gives the typed pull in the next patch the same linear bound as
the typed peek. No failure in an existing driver has been observed.

OpenAI Codex drafted the length check, kernel-doc and changelog while
working on typed skb access for KSPP #140.

Fixes: 13244cccc2b6 ("skbuff: introduce skb_pull_data")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/core/skbuff.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 074058636..2a7576b05 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2790,19 +2790,19 @@ EXPORT_SYMBOL(skb_pull);
  *	@skb: buffer to use
  *	@len: amount of data to remove
  *
- *	This function removes data from the start of a buffer, returning
- *	the memory to the headroom. A pointer to the original data in the buffer
- *	is returned after checking if there is enough data to pull. Once the
- *	data has been pulled future pushes will overwrite the old data.
+ *	Return a pointer to the original data and move @len bytes into the
+ *	headroom. A subsequent push may overwrite the returned data.
+ *	If @len exceeds the linear data length, return %NULL without
+ *	modifying @skb.
  */
 void *skb_pull_data(struct sk_buff *skb, size_t len)
 {
 	void *data = skb->data;
 
-	if (skb->len < len)
+	if (skb_headlen(skb) < len)
 		return NULL;
 
-	skb_pull(skb, len);
+	__skb_pull(skb, len);
 
 	return data;
 }
-- 
2.53.0

