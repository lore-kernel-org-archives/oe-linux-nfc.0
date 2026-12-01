Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152434;
	b=KLXDksRD78HUbj+dv1fxkphjBktCaqXczF9g9AFWjhzM1Frv3+GIoMIo9Av2Nkww+hWT
	 ijq380KmyNIUBqYlFPcgsnSxtSsBCfM1hu81FIFDSg3jVQLM4r738eY29EZTKAN+4leiE
	 JR6hrktLZKEa942nZzBr8W5Djv3yAYD2PtL28fzpFX4gBOV2BDUUJi+DC+p5DAqjNrFHZ
	 UQn5VT3n04uDXku3ziUnaisJ8bpQQG91hOqis+AU1Cqniw10gnJtmdm2N1GMxSEcoAodM
	 pCwjY3JDa7r3010WazqhuF7xzkuOLnWtlUE/gcSbavAbd6kMB9HygqRx3bYGpEH74/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152434;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IPfgT/fx7/D3gv22/EYSmMhT5gdnm9YHuUYRYAT7wwA=;
	b=xd7kbVVCA4wMOTU/mXABbwt+AWYCDr/KW6qLbV7lOrV2AsTG9bYnU7rM6KPhLgfS674t
	 wxy1/xOqhX96YPRT4+HFI3RbIAhAYJu8wGyOkgVnj9N1VMuFtbiUPpSYT00+ninWqXAkU
	 rNNbNhMe5w0j+1vkNNvlTe0JlO4lQ1h7IItCFBwcsQRke3St0jjjwMmvzrGwsEB4K5Zz7
	 B2IDKGSjL/nWXHErgiiiZxilTEqww4IT+A5LOFwVfMKaydiGALOdgX0ilsobIS52UdzpA
	 SMUTOfsZ92JVWcPC5tItlDZVb4SZniPWzj8gxiSKpNDaNSQXr32r5EpGy+NIFdxu4pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSl+9ZUv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBCE606A320;
	Tue,  1 Dec 2026 19:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSl+9ZUv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152433;
	b=yHhLOUWWW0Qn40nKj2SeDXfMxqpdsJyU/OMAVipQKVnRnuMB3tU/CXt6AfPsqbinMJz9
	 YVZBzBfVWUJVCUial7S02rE+mE5540ifP9UzoN8NiKLLcSkmmRYOMmKHFdzl5zjCo6r/B
	 PZnZGd1yk9A8T6a456SlWTJabiOCdyJx/0IIRjZyH+HQWFHRCIOci1/Mxu3MLR+BfMEqK
	 g+cDF4ompEshm9zIPm+BqE56UqvmQL1yoF6J9hTVpxQR7/OMa4SUWVWMeqbkRCycEedHO
	 TXQBivRqN4sDaaawQ1Y8BdgvfZJubeEFeh/xIhk2VgYot9EEuDw/XORNP9DsLHr5Sfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IPfgT/fx7/D3gv22/EYSmMhT5gdnm9YHuUYRYAT7wwA=;
	b=FgyF+Z3n+fw64LQhB/NGG1inrfuK4uOK316P7Vkr+/S0IGmCh31NJSOhA2KuWZv5WnSR
	 s4yctn3xq7n1DFus/emukBx2WtDJHISuLjnCbk+wwcxoBW19fFLygmRfAYUatUiqPlMzR
	 GOI0zwMLD1MQEewZlC6syehjHyHgSo0jeMM4rzuy26qI0LVgcokHL+EX+FxdVEXigiieB
	 xKJOIulMGfMdE30QW8sR/W1/nInhZj0KtnJqkIdnxG8Iv0ZxqLzPk1sDB6mFB9Qa35o+9
	 O3dh6jT7k7K4CRn7Q/AMDhwASb8Unc5vt6fwF2HmT7SH6A3j03stu4ICwb9YZ2Tezdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 783481F00899;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152433;
	bh=IPfgT/fx7/D3gv22/EYSmMhT5gdnm9YHuUYRYAT7wwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CSl+9ZUvP79HWDjASL4ch6WHSvYYHD+TRMbprf4SbiXatrPD1gjTP1gZdcqZBDv+O
	 3pBediStor3+6N/4Dan/7tIxkzmcsqdCuYtHd7UpUeLEM3k8nH4qtAeeF2lI9yZwQS
	 rwnA2K1ts0caDn9IubA11Fd7VN8YwTMgPDJqTJmDRiPBW39WjNQ4o/B3MoIe5KDQpU
	 b5l+AdNFaj99qBy0b3U7UtFArgwaSAZI+DBleHCnZaNQfxMMfRcWYD889C1Rfnj/c2
	 /3H1hrvE7yrHbZM3WS2R6a4TzBJWxJZy69rAa75R9IzJf0wRLHcOpgBJe4+E+4+uai
	 WDm5HTs2uTwsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 072794EFA0;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:39 +0400
Subject: [PATCH net 3/5] net: sxgbe: free the TX ring arrays in
 free_tx_ring()
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-lpr-net-v1-3-6d9279b0f3f1@mbzuai.ac.ae>
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
 David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, 
 Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Byungho An <bh74.an@samsung.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, 
 Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 oe-linux-nfc@lists.linux.dev, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=2157;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ztph/vMRVXsRZnQoWRrHAJKsXp+MpsH2xmvpbOlVqPg=;
 b=4ArQXRWGsPaJs+U+f+aW0oXBxGI/GPli0CmvlqgtjNW0ieHNzXkk2JMSf+PHB+3vycSuK7KCp
 ggyqi8UWzJYDEX6om6KmQWDrQXN/POw4xSkK2w6zFqOaQm/o8YVd28o
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

init_tx_ring() runs on every sxgbe_open() and allocates the tx_skbuff
and tx_skbuff_dma arrays of each TX queue with devm. free_tx_ring()
frees only the descriptor ring, so the arrays of every open stay
allocated until the driver is unbound.

Allocate the arrays with kzalloc_objs() and free them in
free_tx_ring() and on the error path of init_tx_ring(), as the RX
side already does.

Fixes: 1edb9ca69e8a ("net: sxgbe: add basic framework for Samsung 10Gb ethernet driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c b/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c
index 4a7d149149ad..da8215307502 100644
--- a/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c
+++ b/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c
@@ -408,14 +408,14 @@ static int init_tx_ring(struct device *dev, u8 queue_no,
 		return -ENOMEM;
 
 	/* allocate memory for TX skbuff array */
-	tx_ring->tx_skbuff_dma = devm_kzalloc_objs(dev, dma_addr_t, tx_rsize);
+	tx_ring->tx_skbuff_dma = kzalloc_objs(dma_addr_t, tx_rsize);
 	if (!tx_ring->tx_skbuff_dma)
 		goto dmamem_err;
 
-	tx_ring->tx_skbuff = devm_kzalloc_objs(dev, struct sk_buff *, tx_rsize);
+	tx_ring->tx_skbuff = kzalloc_objs(struct sk_buff *, tx_rsize);
 
 	if (!tx_ring->tx_skbuff)
-		goto dmamem_err;
+		goto skbuff_dma_err;
 
 	/* assign queue number */
 	tx_ring->queue_no = queue_no;
@@ -426,6 +426,8 @@ static int init_tx_ring(struct device *dev, u8 queue_no,
 
 	return 0;
 
+skbuff_dma_err:
+	kfree(tx_ring->tx_skbuff_dma);
 dmamem_err:
 	dma_free_coherent(dev, tx_rsize * sizeof(struct sxgbe_tx_norm_desc),
 			  tx_ring->dma_tx, tx_ring->dma_tx_phy);
@@ -545,6 +547,8 @@ static void free_tx_ring(struct device *dev, struct sxgbe_tx_queue *tx_ring,
 {
 	dma_free_coherent(dev, tx_rsize * sizeof(struct sxgbe_tx_norm_desc),
 			  tx_ring->dma_tx, tx_ring->dma_tx_phy);
+	kfree(tx_ring->tx_skbuff_dma);
+	kfree(tx_ring->tx_skbuff);
 }
 
 /**

-- 
Git-157)


