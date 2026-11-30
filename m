Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001743;
	b=rPGA3r7teAaGDL9d2fw0l/W3BqlnS5uzHO9VkH+eFRn+LlkPWL5oQKZYDsdhX+OdMUK0
	 N4je4psLk38/4p/GlecbJVT8jfefN3a0j8og3+IJu5x89P/cq6tihTi12+wEYaWhYxgq2
	 5nQ27KPNEwhuZDsIO8eVFt6gIpj/cjjKtp0mQJSWW4vSCn079dtl035nkgfJ9Lah46fwd
	 qMDteJYIwLcqq3m5BQKlFwk36wsJETGfmSU+zlDKm4Yd/AidAVZrsh0jup/giZMZxeOP3
	 Z7OPyKVsdjir+kbQdlh5k00TptErTcBHzJO+3vnxE7H0krW8RXBv1rVN9oZTbLEMP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVCU+LtMN8HyJkx7e358b+NpJ8xF16MuyquKPR2rXzc=;
	b=YDB+L13GJHMXIibnkrQZWNBFaMMWBE8reF4zVgZKpWi7QVgiAjYqyk5YEPlcLtoIQcLG
	 OgbwnjKoS7lHRLuj5pTpFnBerUtYal9k4msW2snNo7dVPDl7kRbY/6rxLo30dyAcUhwqy
	 lEnBYMkOJrcA+cvp5VdmhGF+DeqnfYyE8SO+V2AL8n/GUSMsRVBXUxzMsyxAlBALR2sNR
	 yrncOXIgyA1106GPFlCNwYE38tVmBEYvdGm+1Lz7NYX4pCs/CR4H+RPLyrjZ+6TO4F67+
	 suZY+0IFhPtqJb5NZ09Q9P/8W1q8JMi6S41Ubb+XMrEtfzYnIr0w+iO8ELHJmhT2iiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=jknF1MHQ;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7B5606A329
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7B5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=jknF1MHQ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f07a960666so75404575ad.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 17:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796001743; x=1796606543; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVCU+LtMN8HyJkx7e358b+NpJ8xF16MuyquKPR2rXzc=;
        b=jknF1MHQYtEs6Yh9qZxY1M/l+v9VuEp0z5PFiO3L6daxfdSW4EWpSCfI0I+ae090W0
         KqwRbZTam7qKFt0btJ5BIFnRhr78Ita5yJT/2Ue5wTfddHdQXQByaAdfoancTRoisHFh
         xUCPNfeBRwpZ0HOijALkyDULpPSU1+98QlBrI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001743; x=1796606543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVCU+LtMN8HyJkx7e358b+NpJ8xF16MuyquKPR2rXzc=;
        b=KU347gWza+itr++Dt9QKPFmsV0oDIBOSfRrgQO5RojXl3CYm2caQ4v/hUHHIXbo6qy
         EVzj5dT1/RPO4HuKJNSfgBmAR65sV0NlL9/TBqFlahtJ76bcIvBBmHvoxjcHOb9z5lEK
         N5ZcxTSb1cSCjfYYOoUdslCiCdSeXSzNGn2CVfzsXNS5IX/3bggJXsg4Vx3Mrv+/jLqg
         htfz5WIdjwq9YewYKOMneiNFDX4MugGKGNGpxJiJxRfrZOvvlmJZTq/JOS63vMVvJc4P
         4UqjqSrkV/uqUukxdKH47M9PU1DoGXLy5SqRIRkIkpMocyp4HzHKSBQlVaItUpt8MXz4
         lnnw==
X-Gm-Message-State: APuU4Z+Hb3WPCeZmHUVlOLlNe74chy8KSheWDaPg4K+7vYzxBf0vPwkp
	ToMMhc6+J5dtUPqTJ01Re3SzbO+NVa7/24Njen/+pJbrID+U8Bybieu0fW3kF4FwIw/vJ8LwNL7
	rQdH6LrBE1A==
X-Gm-Gg: AZFdTZedG2N8oIY8E7gILmVyRXYV0hyMwxvfr+laFzmwbs3g5EvrrVbEtzfss+kRu5F
	16LJBfdkk+6q4QRiPXWGjnLw12WkZDnhgMy+Eyulqoqz5nJVslO5jHZIiF9f+Xf6M71m0sOcewd
	ZI4f6WrupR+Y81a5FT/FQnvzUK4YxFDa1n5/2Dp075Ts9ZnfEz6lWU6o7eu9i2Rs/bkE/qBICXN
	eiv4IBQhNg3FPuT/KzEksCacG1THFeJsnXCb7Xh5azWfZBDDcIDH6pMRbNBQMpLnv+X9JL1QBab
	O4wTcCFhGYU/6P2E5MqWswEfZgNboF8MFi6lq4zWhNBFc5MYJ1wWwlg/sffBfA4JVcq50VNshkB
	6B3aOkNdGu0ejCMG9AQGMn5VKJql6e6Yt/3MbrAI8UtG7tbsqoudcFdkDeumXzvuDesac/499qR
	7Ed246+Rs85OaJFQ3RbMcwj1fXlkpuwQT5yni5VvwlAn9lshjVX9kW3mq3BJ6nv8f/D148UdgbC
	RcqFq33CTOsap0DG5cFo79hE+prmtDKeGi7q9PKNeTvgtJ5x7NEERZoW9Ehrd+ojwXFvx+p2Z4A
	zOQZaS0wCJOejecKctG+24ZkdXQeK8PzY9hvW2zL+KCgBocObPhmY5SxZ4FootbjeivFwZRPPAA
	jg8f0GjoVOK4VIv1G4CdPF9VI7YeMcwTUkZNmzgowytAiiC99Lm49CE5Hf1qg+l/O
X-Received: by 2002:a17:902:e802:b0:2ef:f280:40ae with SMTP id d9443c01a7336-2f03f0fcd9bmr370255495ad.12.1796001742926;
        Sun, 29 Nov 2026 17:22:22 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm98858205ad.49.2026.11.29.17.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:22:22 -0800 (PST)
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
Subject: [PATCH net v2 2/3] net/nfc: llcp: take the skb reference before queueing it to the socket
Date: Mon, 30 Nov 2026 06:52:07 +0530
Message-Id: <20261130012208.1962491-3-piyus@iiitd.ac.in>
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

nfc_llcp_recv_ui() and nfc_llcp_recv_hdlc() queue a received frame to an
LLCP socket and only then take the reference meant to keep it alive:

	if (!sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
		/*
		 * UI frames will be freed from the socket layer, so we
		 * need to keep them alive until someone receives them.
		 */
		skb_get(skb);
	} else {
		pr_err("Receive queue is full\n");
	}

sock_queue_rcv_skb() takes over the caller's reference and publishes the
skb on sk_receive_queue at refcount one, so a concurrent recvmsg() - or
the socket's own teardown - can dequeue and free it before the skb_get()
runs.  The increment then lands in freed memory:

  refcount_t: addition on 0; use-after-free.
   __refcount_add
   skb_get
   nfc_llcp_recv_hdlc
   nfc_llcp_rx_skb
   nfc_llcp_recv_agf
   nfc_llcp_rx_skb
   nfc_llcp_rx_work

  BUG: KASAN: slab-use-after-free in nfc_llcp_rx_skb
  Write of size 4 at addr ffff888055abe5e4 by task kworker/1:2/56

Both handlers are reached from nfc_llcp_rx_skb(), and the aggregated-frame
path widens the window by dispatching sub-frames through it in a loop.

Take the reference before queueing and release it again when the queueing
fails.  That is the ownership rule the rest of the tree follows, including
the raw-socket copy in this same file:

	if (sock_queue_rcv_skb(sk, nskb))
		kfree_skb(nskb);

sock_queue_rcv_skb() does not free the skb on any of its failure paths, so
the explicit kfree_skb() balances only the reference taken here.

How this was found: by AI-driven fuzzing built on top of syzkaller.  Its
analysis was then checked by hand against the code, the fault was
reproduced on net.git main under KASAN, and the patched kernel is clean on
the same reproducer with ordinary NFC LLCP traffic unaffected.

Fixes: 1727cf937401 ("NFC: llcp: Fix Rx memory leak")
Link: https://lore.kernel.org/netdev/20261123023519.3350997-1-piyus@iiitd.ac.in/
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/nfc/llcp_core.c | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817007cf..e988c95cc172 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -922,14 +922,16 @@ static void nfc_llcp_recv_ui(struct nfc_llcp_local *local,
 
 	/* There is no sequence with UI frames */
 	skb_pull(skb, LLCP_HEADER_SIZE);
-	if (!sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
-		/*
-		 * UI frames will be freed from the socket layer, so we
-		 * need to keep them alive until someone receives them.
-		 */
-		skb_get(skb);
-	} else {
+	/*
+	 * UI frames will be freed from the socket layer, so we need to keep
+	 * them alive until someone receives them.  Take the reference before
+	 * the skb is queued: once it is on the receive queue a concurrent
+	 * recvmsg() may already have freed it.
+	 */
+	skb_get(skb);
+	if (sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
 		pr_err("Receive queue is full\n");
+		kfree_skb(skb);
 	}
 
 	nfc_llcp_sock_put(llcp_sock);
@@ -1136,14 +1138,17 @@ static void nfc_llcp_recv_hdlc(struct nfc_llcp_local *local,
 			pr_err("Received out of sequence I PDU\n");
 
 		skb_pull(skb, LLCP_HEADER_SIZE + LLCP_SEQUENCE_SIZE);
-		if (!sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
-			/*
-			 * I frames will be freed from the socket layer, so we
-			 * need to keep them alive until someone receives them.
-			 */
-			skb_get(skb);
-		} else {
+		/*
+		 * I frames will be freed from the socket layer, so we need to
+		 * keep them alive until someone receives them.  Take the
+		 * reference before the skb is queued: once it is on the
+		 * receive queue a concurrent recvmsg() may already have freed
+		 * it.
+		 */
+		skb_get(skb);
+		if (sock_queue_rcv_skb(&llcp_sock->sk, skb)) {
 			pr_err("Receive queue is full\n");
+			kfree_skb(skb);
 		}
 	}
 
-- 
2.34.1

