Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001740;
	b=BDyU/YS3BwRJU98+4F+bvvYTQi/1xR/McY94OzygyjThoAMA2Lic+sa5oCrkY7aeMBDk
	 WbxIGxKODORhOXoVEoishsSkwJIeDz0LdjDM0yk9Uyi+fHBbe/IWuD2XZyLryoNGgn9yF
	 +tK4FGjzoY1rDTwzS+4R5wZMflTOlBIcUcVmpFAbxZzObQ4nSgAoC7nQ1yysR5Xmeu5C+
	 vKRWazOmmPXG2b23LzWloSWO2SMpUFn5HVcbtSTMdGsg+FCl1AmGt4os/98k0CEstGHBI
	 5U110W6fDvO7/VDorAGg77Rvj7iwVpDPeYZvjQ4TIZiMYMRGG9az01RCgnJtatxs/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8usuiBkBLQuX2QaU3sJw/rxdpxVrTo1BEcmdqUbYzsE=;
	b=d5o4JZ94ZESkb/XSpdJsKCgzraJ1yoR35ni0LRl11hZn9i3PQcCuVBN+Fcvhg4MVmEfv
	 jxvygUcOWC8qXmYfMCeXTqSTIlh1nBTbpRIRMNxlnwZYSAhYkr3juj8Cn8Ri8H7G1GyqB
	 fpbK/H+3JveNWB7JjBLodbDZeRuHpWI5HjcPyJsaykaUB61QpWuWe7SXs/84qKteV6wxo
	 Gw9yW1yK0U9hA5t5g6VCk7T7LLfpMLTU84CWVRf3xHlr5ikZcMddrMQAMHJ+QrfjmDd9w
	 4Xlr2oC+1/XXesrgpKXr4LyUQAgJnbWgr0wP1Q2M41has3aXhv6640rB8BN/Z7jf6Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NlQUppuV;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9BA606A331
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9BA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NlQUppuV
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03920c477so83382615ad.2
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 17:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796001739; x=1796606539; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8usuiBkBLQuX2QaU3sJw/rxdpxVrTo1BEcmdqUbYzsE=;
        b=NlQUppuV1zlBzUjSUK/+dVubw7jzYvmUiBFzLq1sYIkJ2bkOoV8Gopo+wUFbQbVahJ
         /0jyGdU+odLo3URaWsjSAiIclz3N/6lF8s+m/tk7eWngZxmcqrdT1NrhxCQO5oSZADyo
         RA7bOtcC/HhpJXyCqPdRokoi5BZxvrcNzSPm0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001739; x=1796606539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8usuiBkBLQuX2QaU3sJw/rxdpxVrTo1BEcmdqUbYzsE=;
        b=ihJEEr1C8ovVoPwnYpM2jmpW4xmcWHGdreB8PwStl67kR8EYf0XWhTjuUP5zgyOFXv
         OLIc8giPy2MTfYic7RjKJ3YgZpe3Y5juEJrotsXAnof22RzDcSeJCnuqfV6MOaFTWGpI
         Ug1nC9oEH4sLC9pPAvu60N6x+VPhyYKN2gftiGtPynkh18k8D4zPTouZWrLZIFqLGsvy
         6YjxanX4Dp9QTYHlBJKrnxr6PJlroZm6m1EFE8I51XCJ8yIIwbY+frOFAFtaJ3qmt1jT
         0stbSHx+wsnsvbbGpPDnlEUa6EctEt0RgrfMZyqJJvsnz6dkk7Yz1yQtRvTUR2TC/S/E
         V4Gg==
X-Gm-Message-State: APuU4Z+7OrDr1MmTahd62hmscgv0vAE9+d5+ym5Os85dOYe7ywdubUau
	isIlCNIonJou5EbGm4ox8awyugIEKUmounBMOzfONWAalGYQ5a2CgvxIXGo4Bst5ntw=
X-Gm-Gg: AZFdTZcrPdgF5HFUw8QTV9NZzTJGeaYUpgWoMj8nrMCEVb/3F24iLuow3fim3rKL5h1
	hHOpi7Wyq98IKJESHSmT1bX108zTH4gDskqa568T7NK5CEScxZufaLAp4qm0NbnQZS5RVYxjO7j
	NlT4bVsjxtgzlN1/Bf3Wpbk65oltarCu9V2sxVGoI/6xLwXcjqiTkzJ7Zm+jJcrh9xDIcYY6Ljy
	79vK0bGKLCA1tr7nKOLoARDpfFMMBikB5QcUDjCY2c1OVpw4y3tiJzd3T07PSa2XfRWRhlatqcg
	mAobYLqLB70Xz39xMMwuIxMQ0AmT8WmfgnujB7m/3ws65JyOfuYm57gacm0FQWYC2QJqX5zwUcm
	VjHPJ6Ir7a3eMgYirTZHVrYtJVgTHCgpZCZ/5Z/dY65dPJaSCXGCXJ16keFMKz94hEKpJPzw1R4
	hmLAOs3Oddvj5XRi9rWxl9I44efcvRldvR75I5Hoh0NHpDoULj/sdWkQIFW3v7KyVrJdLuVHjQo
	8dwlwVpm/KMtdQ7mkq6Ikc9q+PCRUveyWdYNz33JUE9M1z+2PdnhdfVEIa9toF7z1bKnEl3s3d4
	uIY3yY26uD7QdATccMZ/lzUkH82U+1HApM8pZWbkywombGNvfXeElaaw0FCaI5fl1nUyINmyP6R
	jRzMBNGV2tCn6JahdXJFdSACiVzQHeWz/b38w+2W2R3DKgDaAqv+xjGKWnbM7FM7aQWDKId21T5
	YDDeh4zVqILWU=
X-Received: by 2002:a17:902:da81:b0:2ed:cab:e973 with SMTP id d9443c01a7336-2f03f0fbd8dmr340472885ad.13.1796001738844;
        Sun, 29 Nov 2026 17:22:18 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm98858205ad.49.2026.11.29.17.22.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:22:18 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v2 1/3] net/nfc: llcp: fix the 16-bit truncation that overruns the SNL response skb
Date: Mon, 30 Nov 2026 06:52:06 +0530
Message-Id: <20261130012208.1962491-2-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012208.1962491-1-piyus@iiitd.ac.in>
References: <20261130012208.1962491-1-piyus@iiitd.ac.in>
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

nfc_llcp_allocate_snl() accumulates the allocation size in a u16 while the
length it is given is a size_t:

	u16 size = 0;
	...
	size += tlv_length;

	skb = alloc_skb(size, GFP_KERNEL);

nfc_llcp_recv_snl() builds one SDRES TLV for every SDREQ TLV of a received
SNL PDU and passes the total as tlv_length.  Each inbound SDREQ costs
three bytes - type, length, tid - and each SDRES it produces is four, so
the total is four thirds of the PDU and about 48 KiB of SDREQs drives it
past 65535.  The sum then wraps, alloc_skb() reserves a fraction of what
is needed, and nfc_llcp_send_snl_sdres() puts every entry of the list
into it anyway:

	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
		skb_put_data(skb, sdp->tlv, sdp->tlv_len);

skb_put() runs out of tailroom and trips skb_over_panic().  With 16400
SDREQs the accumulated length is 65600, which truncates to 64:

  skbuff: skb_over_panic: text:... len:382 put:4 head:... data:... tail:0
  kernel BUG at net/core/skbuff.c:215!
  RIP: 0010:skb_over_panic+0xcd/0xd0
   skb_put
   skb_put_data
   nfc_llcp_send_snl_sdres
   nfc_llcp_recv_snl
   nfc_llcp_rx_skb
   nfc_llcp_rx_work
   process_scheduled_works

Hold the size in a size_t so the value that reaches alloc_skb() is the one
the caller computed.  A request that large may now fail the allocation
instead, which the existing IS_ERR() path in both callers already handles.

How this was found: by AI-driven fuzzing built on top of syzkaller.  Its
analysis was then checked by hand against the code, the fault was
reproduced on net.git main under KASAN, and the patched kernel is clean on
the same reproducer with ordinary NFC LLCP traffic unaffected.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Link: https://lore.kernel.org/netdev/20261123023548.3351531-1-piyus@iiitd.ac.in/
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/nfc/llcp_commands.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/nfc/llcp_commands.c b/net/nfc/llcp_commands.c
index 80a00938c869..0a3d66e6cd59 100644
--- a/net/nfc/llcp_commands.c
+++ b/net/nfc/llcp_commands.c
@@ -542,7 +542,7 @@ static struct sk_buff *nfc_llcp_allocate_snl(struct nfc_llcp_local *local,
 {
 	struct sk_buff *skb;
 	struct nfc_dev *dev;
-	u16 size = 0;
+	size_t size = 0;
 
 	if (local == NULL)
 		return ERR_PTR(-ENODEV);
-- 
2.34.1

