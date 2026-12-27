Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379074;
	b=mMH9bduK+bynC5MW/XPtr89Ah1A2l3sj296L6yPUEcpVQsq/1O6bnLWHiH5w1vn0F/Lx
	 3pY806RrPIdcAJfBTuei6ABZDAmZvBsVakKhOs3cWSt4ehsmRw3eRIYrHXnGNtOyMq2RL
	 5AXJ9uMLU/GkJ/xyr+JGLvsCl62+Bmklgxzl5VUgVhKvhr6M/xR108zWDnq7iTStA2vhy
	 luZInGqNE8swNVUHVv4TJmCzt6yzNKjaIcRqKgpRXSLOPgKvlt6hXhbLBw6fYlys0gJbe
	 E9i+8A/Pb48aC8OYGb2Hydf8FQkk+i7ePMIC2qy4bAABOYWufaYEzVOSzDpbUtMMeEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
	b=d3oC3zjw6FBUuIN6P4zAA3xsl6Zl/U+83PiyUTpA6hthCmXiAdWBIhW4KvMXqkGkR3jF
	 OFIwr1H/nYE3mmiv8i6AJG7q47RSlkHAAqqvkwOF9epATf+TjfODYzZi1uS9CT1u6/jo+
	 DqfsmdMzfnQO99bvM28Zxs/lh7PsQqfSr4e3DsR6ggWOH+KSzEXk4P2y8B8+STiwLCL39
	 m8z8zkyPnzCy0zH1L8tbFockti4o4Hb7EzUMX1xxGXRvIvaWnA9s5P4VbtL86e9bS/v7R
	 NtjBZ8AcqMCll1heLCAxPk0xb75kkuQ/0IUYxWedRRQMpvvdazuEKUqLClccTE1PRCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVAxz+mM;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0EE606A320
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 13:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0EE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVAxz+mM
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f1d18fbb98so30794795ad.3
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 05:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379073; x=1798983873; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
        b=JVAxz+mM4sKhPPOcSPMYCFnuPA/pqWOyem7vUwP3V+TAB5givTYIoI0TT9jyijC8Wq
         xJaJJ7EUG83oTezGIXd/hXI2pOMaIBlhDjzXjAZIUWTdNzWQAi0pBJuDd5YH7fMD7chI
         zp/i1q68QBfaknlV5ZCljMzqMv63jurwkmJZpBObBjRgfLeDFOle4wP4xBmW/8/uyKiq
         CLLx1XdpKUFmfRp6MCtQ1iXAdOWXjOc+Hq+2LUOzlAhxa/9mQQFOjJfydsX4qoh4Jd9j
         nR362/iOUBBiuA+1FGryIbPeJ5UaMSSqrdb8tNuRxkx5dUVO/H4DK2Tb0IKzeJiFK4rN
         Zjyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379073; x=1798983873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qqFqGvqzFncJ1ObQEOKoQeEHOhuy73SYkc1JWaDK21E=;
        b=T6aUGKApobw9WY2fBuk+EKvIzAShQDez3kpR7YUH+JKGnHbSbBhPTYPFrsGxX8Ci19
         TagIf1NBp0Qgk7da29b59PYz3LhMmXIVqKkg+Dl5KMynK9EeFkpg0rkxS8tN/t1P3zHY
         WK0WV6djltviN55sBhLQX9EibUJpGISTniPG56gj9xgY6m4EDQ1E/3D+7jSMu2ic8kmP
         Q0DJsTTPuSDYbT7LkCOft4R62T9nh8+7PicQImXgbwyHEJqZ00FilbFB6jtxK5ArjRfF
         RFFKXrM9mKJJJ/1wexw2nTY6G724G70kyZ49aB+542WUssgvRYaUHvj/c2zhb8bQ1go7
         JPkw==
X-Forwarded-Encrypted: i=1; AL+hErGWCAKnOS7Ngt4PBEbhnNLuI3AUgsw0Wz95UGwH9PJMtBKJKByTCUIIRfSWbtXaj0fxFnxV2jdVz8auKPs=@lists.linux.dev
X-Gm-Message-State: AB4q+uEjUhGoltL0cc0N9qfyrC+XVtpEtopufr9HLMRyvwJfX+6PDG9l
	dPlcaAIP1ToJ2ArEogzIKi2OdroDGsgPkcP1C3E8jnPJzfMacZL9gr27
X-Gm-Gg: AZFdTZfGIXJ7V8ydhDyFzlk25i3LB+RomSmjdiiGuay6G5WAdp4qBdWO7OoFMs7L2QB
	o5iDUE9LVc59hL3gwbxn1yjR98tOePgYTMtW4VGjjrpd5NW6ZeFHflNXg1oasUwFUAz6E8nqgEf
	KVtLvV7VXjBgJALLIX9DuW/tydRU+r2+I4vO6mkTGe5Mp8qadAVMNeX6XF+mW9j0K+znrxoSBt6
	jINgNSb6ENDHPchJOzTgsimT2Yboh9ccgGFTDt2LJA+7Df+KwG/jNLKt49lFRDmHRffZD6ahkPl
	FiWVdY5uwnEuSSMWCv+rRZNOAfw9obomkMikQ2lLJMh4o217RMq1ONIL4tJ5cOwvoGc9vBqsopM
	DPCNKjqfSLSKXNU/66w4mncygupabp205pgI1395gtzXUzt2h2CJJ8pnCJ7wTG/ZtmZio3l+IPX
	ZREYTkas1/n9ttYEAULXWRezU1dw9PvJ+C0DYQFCaksxXf0xInJKdAwYhDdNtiYwZKpX2/1Rstq
	LzPjQUtyqAd5Z1At8CRnUsAr5I+ATpw/mkWp4suHuMdKg7FDuK3I9LqCuLCxFx6LngrnPR33+/Y
	mdtiQIvKnqPc6P1DZGWsaA4fAXDRwGiBDvfd31zM2I38zw==
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr15289903a91.58.1798379073479;
        Sun, 27 Dec 2026 05:44:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 3/3] nfc: nci: uart: handle error return from tty->ops->write()
Date: Sun, 27 Dec 2026 20:44:18 +0700
Message-Id: <20261227134418.612271-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

In nci_uart_write_work(), the return value of tty->ops->write() is passed
directly to skb_pull() without checking for negative error codes or
out-of-range lengths. A negative return value is converted to a large
unsigned int in skb_pull(), which leaves skb->len unchanged and causes
the failed skb to be re-queued on nu->tx_skb.

Drop and free the skb when tty->ops->write() returns a negative error or
a length larger than skb->len, matching hci_uart_tx_work().

Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/uart.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index aa20e8603f32..249b06d77db9 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -85,6 +85,10 @@ static void nci_uart_write_work(struct work_struct *work)
 
 		set_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
 		len = tty->ops->write(tty, skb->data, skb->len);
+		if (len < 0 || len > skb->len) {
+			kfree_skb(skb);
+			continue;
+		}
 		skb_pull(skb, len);
 		if (skb->len) {
 			nu->tx_skb = skb;
-- 
2.25.1

