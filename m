Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152434;
	b=NZ4NEvrYrQNf/1kEkJtFzC/fpkJzAilez8S6sxtoq8PxyRlQGOsGdn/6IhjYMHceAUby
	 Irx8MJRBMI2OTr+N538GYOWBsT5mAz0OZ/UmFTGgEaIVOHvZPOlzZfq393BCeEq56XN88
	 gmBCRN33m0hNeiFxWWN8Vrm8t6D7eM6XFHb7jOw2dToLscl/rOUFlMN9IezxwhgVHf8/U
	 xc7snFv0LJ6dEKP8POgRGvPjdDmKClm75WARh1wTBOxl7aSzZ/so03Hy6xaj+bGSbwtQ4
	 8VXQon8w+Vuk2pXzztAkpEHucQCbbczFBJ9TVtYNgWoEMBvb6D7r9rkLWBdq1B57+EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152434;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4bcZKsm7tfNlaWrHcpiNFXkaEClkA4XrBNL8LBnNdYs=;
	b=CqzFej2mZ9vqbzBF2cwdDS1o7LC3ODg0y+jWDG7fvJdIB9cXN4pzh/8vDQe/ZcOZqHje
	 6RvVind7vH4/PCbAlpiVNqRFfTn7+YMmRNr3HRfHjVyGAd3FMaMk8vuB3kgW61B/qxIvn
	 iAoGZa4co/FU6NU9Nx/kE5RC23sUKrhdkzrYK0B7EC0eoroncDrdMx2L/Pg6ue9xMEpLV
	 OoEfZimf+nPbHiIQpX+3dhlGgDVz7O4PrcY16tN92VUXwHh0/ernwAolfC0gmLpkHcBZ1
	 V/DnJm3zjSXYhYxcmsLhkGiL89ryu6qjWTdqZC26IqLy4ULhAmzNMkYiC4vrowpKRhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PA/bJour";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF86606A336;
	Tue,  1 Dec 2026 19:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA/bJour
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152434;
	b=WJsZLzKcZAcVBWUFLDYonPZUY42tdMKlW0mjObyEONeG7Uzr3P2DZEGAQUosl6pDp7T0
	 NLfeBeSgaNx/CfqNd19VOqvGIhaJrzhzClpxnxry8nMaphamzf1TDyDkA0dfRRuD8y5T6
	 ZBHonlQRtxmdVE8HqGAIhkamdNKllvgE1TiwZGeCY9vfmg75vvTU71w9UcCC9MZFTiBFF
	 WBDpHwdTzzriNPjBE+1+Hx1/bWsTunk335wgR422+mqVGOSXqkH/06+Oj+FwnDZt+hP6R
	 VxVP6pO0pzY4emedHtl1O54qKcCVUkZ8VshnKESs1DQQcq3JddskyEoEK6hGKuDAYaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152434;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4bcZKsm7tfNlaWrHcpiNFXkaEClkA4XrBNL8LBnNdYs=;
	b=vvSrkpGATH9PF/ZnCf1R0lymqnpAXBBlkL4hkZgaWnxoTWO91Q6pOpEBwPwK/QtJQPYw
	 Q3wtm/OmEw41qm6G+tr3akYrE1WlrrWpZCIEWG7UNRIqmbUjNRe7mQ60jcDocFBut3IrW
	 BmVp2FOeydr6aD2H2LkyyEhCp1RsOeiV8+mC4hUZNdhbF5JJXlR3p1mVAqL9e5TCc/1d7
	 QteNuQxxM1GBVqR0zNIGU6QFSycoYOjUL3t9xzUs/ZmYHaQb/We10NMqCma9lRRsQr6yr
	 1DM3+Sht+8FRIEN27ksivaTIo990L9w1J161tfWUb1y/mPl6QbqnvpZJ8W121YYi0Fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DE791F00897;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152434;
	bh=4bcZKsm7tfNlaWrHcpiNFXkaEClkA4XrBNL8LBnNdYs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PA/bJourkLL4tm8wcwK5fT4oQFwEjtl2xvRwu5Fhi46Ll/FGlYAHne7sTDgjxIT8n
	 XwCpR1juFEMni0srWONloxnLjM7sol1r59PuPd7V523K3u5zmr0MihOgazPvFPlSqN
	 4Q93xkgeCx1/z/B66qfaBjDIN5saEKhgzI5Wo1nABUCnO4RIFFw2SHySlzhwOSAdV7
	 ISo7hSL+FAkM+KM2XTC9XNn2cm9AxN08nFt9LXisH4zy+gpC9YNY35YPdamP4enLoy
	 G8KKzsjiVC+i0TAF+Z7b92cJ8saJntpNiEtBw9/exEIxtt7WSCoyp304LwjeTqmwF1
	 brkjPicoVbS4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1D854EF98;
	Tue,  1 Dec 2026 19:13:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:38 +0400
Subject: [PATCH net 2/5] net: sxgbe: free the interrupts in sxgbe_release()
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
Message-Id: <20261201-s2p-lpr-net-v1-2-6d9279b0f3f1@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=4573;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=JBZx0vWuA9aMk5sG1Dk4huK4GapTErIkgEGIXZOojUk=;
 b=JmwbDpDijZpRvKLduOEi3tgLxEfzOKbQpOiOvHVGwvu9sQS8zPGKrnLU83hNEnPfTJnzP55CA
 1uayfhWpIS1AIS2kRqvkM/bL/v3uIpuAoEJFwFTT+ddFdzhh8sYoc38
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

sxgbe_open() requests its interrupts with devm_request_irq(), and
neither sxgbe_release() nor the error path of sxgbe_open() frees them.
The handlers stay installed after the interface is stopped, and the
next sxgbe_open() fails with -EBUSY on the first TX queue interrupt,
which is not shared. The interface cannot be brought up again until
the driver is rebound.

Use request_irq() and free the interrupts in sxgbe_release() and on
the error path of sxgbe_open().

Fixes: 1edb9ca69e8a ("net: sxgbe: add basic framework for Samsung 10Gb ethernet driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 50 +++++++++++++++++--------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c b/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c
index f2fecc3bcea1..4a7d149149ad 100644
--- a/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c
+++ b/drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c
@@ -1100,8 +1100,8 @@ static int sxgbe_open(struct net_device *dev)
 	}
 
 	/* Request the IRQ lines */
-	ret = devm_request_irq(priv->device, priv->irq, sxgbe_common_interrupt,
-			       IRQF_SHARED, dev->name, dev);
+	ret = request_irq(priv->irq, sxgbe_common_interrupt,
+			  IRQF_SHARED, dev->name, dev);
 	if (unlikely(ret < 0)) {
 		netdev_err(dev, "%s: ERROR: allocating the IRQ %d (error: %d)\n",
 			   __func__, priv->irq, ret);
@@ -1112,39 +1112,36 @@ static int sxgbe_open(struct net_device *dev)
 	 * register a dedicated handler
 	 */
 	if (priv->lpi_irq != dev->irq) {
-		ret = devm_request_irq(priv->device, priv->lpi_irq,
-				       sxgbe_common_interrupt,
-				       IRQF_SHARED, dev->name, dev);
+		ret = request_irq(priv->lpi_irq, sxgbe_common_interrupt,
+				  IRQF_SHARED, dev->name, dev);
 		if (unlikely(ret < 0)) {
 			netdev_err(dev, "%s: ERROR: allocating the LPI IRQ %d (%d)\n",
 				   __func__, priv->lpi_irq, ret);
-			goto init_error;
+			goto lpi_irq_error;
 		}
 	}
 
 	/* Request TX DMA irq lines */
 	SXGBE_FOR_EACH_QUEUE(SXGBE_TX_QUEUES, queue_num) {
-		ret = devm_request_irq(priv->device,
-				       (priv->txq[queue_num])->irq_no,
-				       sxgbe_tx_interrupt, 0,
-				       dev->name, priv->txq[queue_num]);
+		ret = request_irq((priv->txq[queue_num])->irq_no,
+				  sxgbe_tx_interrupt, 0,
+				  dev->name, priv->txq[queue_num]);
 		if (unlikely(ret < 0)) {
 			netdev_err(dev, "%s: ERROR: allocating TX IRQ %d (error: %d)\n",
 				   __func__, priv->irq, ret);
-			goto init_error;
+			goto tx_irq_error;
 		}
 	}
 
 	/* Request RX DMA irq lines */
 	SXGBE_FOR_EACH_QUEUE(SXGBE_RX_QUEUES, queue_num) {
-		ret = devm_request_irq(priv->device,
-				       (priv->rxq[queue_num])->irq_no,
-				       sxgbe_rx_interrupt, 0,
-				       dev->name, priv->rxq[queue_num]);
+		ret = request_irq((priv->rxq[queue_num])->irq_no,
+				  sxgbe_rx_interrupt, 0,
+				  dev->name, priv->rxq[queue_num]);
 		if (unlikely(ret < 0)) {
 			netdev_err(dev, "%s: ERROR: allocating TX IRQ %d (error: %d)\n",
 				   __func__, priv->irq, ret);
-			goto init_error;
+			goto rx_irq_error;
 		}
 	}
 
@@ -1185,6 +1182,17 @@ static int sxgbe_open(struct net_device *dev)
 
 	return 0;
 
+rx_irq_error:
+	while (queue_num--)
+		free_irq(priv->rxq[queue_num]->irq_no, priv->rxq[queue_num]);
+	queue_num = SXGBE_TX_QUEUES;
+tx_irq_error:
+	while (queue_num--)
+		free_irq(priv->txq[queue_num]->irq_no, priv->txq[queue_num]);
+	if (priv->lpi_irq != dev->irq)
+		free_irq(priv->lpi_irq, dev);
+lpi_irq_error:
+	free_irq(priv->irq, dev);
 init_error:
 	free_dma_desc_resources(priv);
 init_phy_error:
@@ -1205,6 +1213,7 @@ phy_error:
 static int sxgbe_release(struct net_device *dev)
 {
 	struct sxgbe_priv_data *priv = netdev_priv(dev);
+	int queue_num;
 
 	if (priv->eee_enabled)
 		timer_delete_sync(&priv->eee_ctrl_timer);
@@ -1229,6 +1238,15 @@ static int sxgbe_release(struct net_device *dev)
 	/* disable MTL queue */
 	sxgbe_disable_mtl_engine(priv);
 
+	/* Free the IRQ lines */
+	SXGBE_FOR_EACH_QUEUE(SXGBE_RX_QUEUES, queue_num)
+		free_irq(priv->rxq[queue_num]->irq_no, priv->rxq[queue_num]);
+	SXGBE_FOR_EACH_QUEUE(SXGBE_TX_QUEUES, queue_num)
+		free_irq(priv->txq[queue_num]->irq_no, priv->txq[queue_num]);
+	if (priv->lpi_irq != dev->irq)
+		free_irq(priv->lpi_irq, dev);
+	free_irq(priv->irq, dev);
+
 	/* Release and free the Rx/Tx resources */
 	free_dma_desc_resources(priv);
 

-- 
Git-157)


