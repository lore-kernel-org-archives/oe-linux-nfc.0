Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152434;
	b=zmdpumlD0Vt8itkJcAHQYS2hQhDRIbXBdqm3JT/WtgrJoqveqhG/yCebYXkyEwV56ABt
	 YChzcZl/yoQu079F9DKrMYg//wboSplInxnPiHxVq4wbwqWi11dBf0+iz1Ivc5ykh+56I
	 igNdieDXxE3WBCsnMgSFg1T3K2G8V6Gwg6Fwa1GAC6v5DYzQu0EFlz0TpihHR/3uUa1JZ
	 p59h/BxkR8hXyMbMCK9ptrR2wuijwToaT7CMEYfzz+wN9F5HwUcZNclDTy7+LWvmvRzZJ
	 qB84VB7sQTmj1prqlZ8C0aLrbQyUhbxGCLEurhgG+ZRbSTHbIyHMYoTW4kHkZPYxJnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152434;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UMRKiRNBvD4nLwtUeBAtTMTJqHSfQP5w1NsZlQ0wfxo=;
	b=QBRYmrUR8rAeULk+7x4srwbrq6LckqVEYRtA+o9FLwjJNpqtT28B9CTrgvdIBmlgf8ZQ
	 ezU14s0yMorbfwFs3O57fVWwk8mbTiZkLPbCbRSeLApyQNns2grQeUnB9PIaN35jknBDL
	 q4siTJpDj0MmjoOo4s3z87bJcQwbhlEt+KgEvb3UbTSlC5wHqjm1Nutz/D1MrdesG9j54
	 0dl6uNklRTSSwxtcQNr6Zt7VQPsIEFvrT+nx65CpqZwnbJuukJaOCSEHN4lPdPvLQBi5D
	 eHro2EEk5bZwLgCCx/AheuqTaFdGLwm1O87D87ZDzM9mHoFz0zcn2MOg9wBQZRRo6sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bi1ZgMsp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E613F606A31A;
	Tue,  1 Dec 2026 19:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bi1ZgMsp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152433;
	b=int0h6aZZtGikQjl7HuWKlKyOXucAB3DioEmxxL8HWuTvXI+Geti9HjxJBhC2WqPm2l2
	 PxBBqlS/CXpLfbvrfSMB0XDNk/cqRMBUeyvx5sWVkeRxuH3AUkINud0B3ZwZy/q+L57HN
	 KdmfP/pFOh2fkE10rS423k1ezmKhtVrhRjJam2eluzoX5e/10/jisVcU8OfeKXhUPw00L
	 Q5JCkuOdcaLLIC+4BZQ+HWrdJL4QiVn1B0afYY3/SuQ4+bXXTA/gk84LJ7HU3VaRrJ573
	 TQWn68OP/L4akFgt2gJavWDRAtCFZlYMtitIADdGZk5gREAtJUSYUu9lt3trSAy7blA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UMRKiRNBvD4nLwtUeBAtTMTJqHSfQP5w1NsZlQ0wfxo=;
	b=LCCFfSZCckIaLwfbfJObpfpXiuf1ZYEzYu8dAASNTYDEQr6HmiOrDhnnL3y6mZo3bLQq
	 M8xlE97Lhpitopkq6cCdq/G2nNAeLuHPrxgE3kuh/oh1cJRyX6NAH6/HsZkhIuO2audXo
	 bq+sUkIJbtuFMo0mgnQ1CSYu6/eORwl4X71KSpFS7DmRR76nkzX6X4P2Q2kd7BVQTQcwf
	 6Cdw/SLcRm2TiGPUrutwPAX5uYveKAXVzTnMbqhXow8JYiVsDPpSqGXjfQK5Uhmytb6dS
	 jq6+3UF6h4BX3a2CXjPGuilPXq56KNBv9OrELAm3HHwX0JofdlaZG3wqkjpeXY8Bpjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B5DE1F0089A;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152433;
	bh=UMRKiRNBvD4nLwtUeBAtTMTJqHSfQP5w1NsZlQ0wfxo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bi1ZgMspDOZX9sMForHGh6WmC4wBGYuLUqDN2JxbUPfT/YRjVWsmiELXXhwf/Hoqg
	 miz6hD6pmhgfNYbYZV5VUDmCijVN/gDOKgwFqt/7j+ftxaW2DrxC+5in74Iyu6kUoQ
	 6MRNRexHVxFCtj5xdOXhJghSEDZtlWvRgK/WwtzSGW3xuY566bWRED/dW5bM130Z2N
	 GTWZS7lu02KJLFM3MLKe71PO+uZ2U0S73kPsHuo4qGSfuwholOuORY0RdNiZ73Yzc7
	 +cBLJ85Uo7GOdmuAJaZ6SIJC5w4dt2Y7WItDp77M/wlAGQSqROXVGyp+C50KWsjR9k
	 OOuBAL3DMRdkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BBAF4EFA4;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:40 +0400
Subject: [PATCH net 4/5] net: ll_temac: fix rx_skb leak in
 temac_dma_bd_init()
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
Message-Id: <20261201-s2p-lpr-net-v1-4-6d9279b0f3f1@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=1871;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=CGpG72bzkVc4Mmt6f+BhsAqEQ6yiANXaaAdiQWg7KgM=;
 b=q3U+y4FH/VoDhTCo1ioN8WO7zVpQHQV+SCewWZGQUfjUZ9VWOqRFn5UqRZgQf6xkuus944FKs
 KOMFcev1dW1DvHc6PmX/pka5wpQTfhid3ZHWM0YJs8SBHFIfALZnmlA
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

temac_dma_bd_init() runs on every ndo_open and allocates the rx_skb
array with devm on the net device. temac_dma_bd_release() does not
free it, so every open leaves one array allocated until the device is
removed.

Allocate the array once in temac_probe(), sized for RX_BD_NUM_MAX, the
largest ring that set_ringparam accepts, and clear the entries in use
in temac_dma_bd_init(). temac_dma_bd_release() stops at the first NULL
entry, so stale pointers from the previous open must not remain.

Fixes: a63625d2a0e7 ("net: ll_temac: Fix and simplify error handling by using devres functions")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/xilinx/ll_temac_main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/ll_temac_main.c b/drivers/net/ethernet/xilinx/ll_temac_main.c
index 45d16464c2e8..2ce4f8e944df 100644
--- a/drivers/net/ethernet/xilinx/ll_temac_main.c
+++ b/drivers/net/ethernet/xilinx/ll_temac_main.c
@@ -329,9 +329,7 @@ static int temac_dma_bd_init(struct net_device *ndev)
 	dma_addr_t skb_dma_addr;
 	int i;
 
-	lp->rx_skb = devm_kzalloc_objs(&ndev->dev, *lp->rx_skb, lp->rx_bd_num);
-	if (!lp->rx_skb)
-		goto out;
+	memset(lp->rx_skb, 0, sizeof(*lp->rx_skb) * lp->rx_bd_num);
 
 	/* allocate the tx and rx ring buffer descriptors. */
 	/* returns a virtual address and a physical address. */
@@ -1424,6 +1422,10 @@ static int temac_probe(struct platform_device *pdev)
 	spin_lock_init(&lp->rx_lock);
 	INIT_DELAYED_WORK(&lp->restart_work, ll_temac_restart_work_func);
 
+	lp->rx_skb = devm_kzalloc_objs(&pdev->dev, *lp->rx_skb, RX_BD_NUM_MAX);
+	if (!lp->rx_skb)
+		return -ENOMEM;
+
 	/* Setup mutex for synchronization of indirect register access */
 	if (pdata) {
 		if (!pdata->indirect_lock) {

-- 
Git-157)


