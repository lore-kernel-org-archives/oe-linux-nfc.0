Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152427;
	b=SmVNf7HXv+6Ge+/dF6dYLYphOs0xP1pmzj3KfsXpcTe/GGc+0F5oQTwtP+FJdvmyQ8ft
	 XbgzGAjdTge4OLwUVNqMBj+Ma+6KCAyDv7IsISpw61Et1dUeNS4aDdLHIsLyY3R6CZYFa
	 Dxt37f31l0EhOMWal1dvDODqS6nukeuS2sThpoM2tdkdhD7BchIr51QWRikvE44w1+tsx
	 NWLXw58YzZl/8zJ7/pi75ER6ntYLjuV8tmKIhl/Z+cvFqtAqt1nz9ZrybXzhDt+VifGZf
	 g9yQMHZRzk3D3a4mb2/5N4GyhH1n83caMvEazMXsZcdeQN6nVSdcSXYGuxgaRkbKlSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152427;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v1ngHaRctd4xAEU6IDOTnuLKMUnWoBN1kJbLv1Cyj3w=;
	b=rnjxClnNzYl5qHeBA4uFM5O0b5imkHbHm6cz0pcZJ8tJfBYORnk8hFJaNxnMvXse+lCS
	 lZkayQmJlp3gny3oAYTQbnTL1rYG2oy8mZMf/lb5NNcIeFsFaLkTexkCIJaNZQvH4GUBy
	 Ws51kOWx1joFRN8mbK1qvCS3gdzA0mRNK7QiPb3sfEhX6manueoM4wcVGSSyAoBvBKWtn
	 W8PXl8T85lE4q1JHoJh5GdBCU8WN0UU0ducmG/X0G7XG/fPGU3+7XLUxU93Mjjrp7AP3d
	 70yq44Tu4HPtk4BnVHEqGWXx2ah+TqUKg5fp45p3mphxMlle06bLD318G5NqHhhtZsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O26JfjAc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD2A606A31A;
	Tue,  1 Dec 2026 19:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O26JfjAc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152426;
	b=mRZqYD0+BOZnIBsKnjJ1KII0KE+IbzSitsNaoDz4pwtz0twRXqwMUH+6b3dsnJSVV9M2
	 UwdfVIbrXnzfjjYQybKH9nflXBuiEOQvTdRClZ+JJACt1OFyDdEOm1vL+aEHJoo5syvap
	 EX3lyTBVgJeU7zdy3Sk3YPeVGNugnzraBmK7NfLXCfX8SUQNdJM3Wap4PDG1P14cGTdFX
	 ptQm14gNn2geljieNxeUnW/6pKRTAG+o7loToMBTYSqT93porLauqsHpgGOebAwvbgxwJ
	 ssB9aeR6A8s2suLlEOMWXOO5jrx1NQTTUK3NQL6cVDF/RKurj/lnt6For8Hfze/eNOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v1ngHaRctd4xAEU6IDOTnuLKMUnWoBN1kJbLv1Cyj3w=;
	b=f7dQwgkYWZ7g0ug22hYEyo8vqPs0tlYfqSF5PY55DhthOrD0PmtWwAqqIipATUyg2+tZ
	 2YhHGsT1uLPZJVotUqlNwsgTxV/GLMw5ylTr4jHnxHAMwP/vFGLKD/7CENGp0sJMPIHza
	 DKR5Y8LhOkWgLtM9mOK+gtym9BCW+lbGwR9KtAna9oIZREZ611zC2WMCcdhl9CdVTBFaB
	 mBX6JUcxN3+KrA8RA/3UC+q4l6QeTV3Il6DUkAFa/EXn7RrImH1/xVG4lbG39r6rm2hJV
	 KClHs68QZZBqoavTTcHhsvV9yt+BtEePHqAs9c6Mk4qwTv2BsP4CqDY/IkzDVQePVkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 294761F00893;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152426;
	bh=v1ngHaRctd4xAEU6IDOTnuLKMUnWoBN1kJbLv1Cyj3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O26JfjAcCAPt2Fp/y93yX+jFRB2qfTY7bnXVwlwuHOKNGQBfhDo53fcVJi4IEvOfU
	 jOzs6ro6DHZV5RM+d6cgNRCdzmOxKT/plMZPfOrTx+TjaJwkXB7A9APczCTfvwebSw
	 PxQJ+aVa9XNzs654QlQBEErFFkUCsvzXmbRbS3Y7GjPTKErorRneGYOJ8sKbU4lxuh
	 6hw3tBLyZvKZX1hO1eRTWt7WKP8i5RzKAG3XLvTOspW+DS95hEBtZsRvF4ZxxhvI+/
	 oc3zQk8+ub69vcB367GO1AgY5pardZ+4eaH+xcwlztyGdTMQhx73+STp1JeoBslvuS
	 rkgIRhnmHZ0ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD88E4EF9C;
	Tue,  1 Dec 2026 19:13:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:37 +0400
Subject: [PATCH net 1/5] net: rtsn: fix irq name leak in rtsn_request_irq()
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
Message-Id: <20261201-s2p-lpr-net-v1-1-6d9279b0f3f1@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=1924;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=mjrdTwGn/Iae55JwHRw3xlYp0But9ej+P6ekKPtGbCs=;
 b=QhRS3lJIluzrxNx6j/vRlz0iFSZqhPXFceXfpkboiQ14DjlaPB4P4YiMSISWg7bDE2anPmedA
 H9du9gAV1dVAiSgGZ66zUprn28QftzTZVqaJmSG2v+y4FONkhtj1CFr
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

rtsn_request_irq() runs on every ndo_open and allocates the irq name
with devm_kasprintf() on the platform device. rtsn_free_irqs() only
calls free_irq(), so every open leaves two names allocated until the
driver is unbound.

Allocate the name with kasprintf() and free the pointer that
free_irq() returns. Also free it when request_irq() fails.

Fixes: b0d3969d2b4d ("net: ethernet: rtsn: Add support for Renesas Ethernet-TSN")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/renesas/rtsn.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/renesas/rtsn.c b/drivers/net/ethernet/renesas/rtsn.c
index f7beeb73eb16..4e4d356f6466 100644
--- a/drivers/net/ethernet/renesas/rtsn.c
+++ b/drivers/net/ethernet/renesas/rtsn.c
@@ -514,22 +514,23 @@ static int rtsn_request_irq(unsigned int irq, irq_handler_t handler,
 	char *name;
 	int ret;
 
-	name = devm_kasprintf(&priv->pdev->dev, GFP_KERNEL, "%s:%s",
-			      priv->ndev->name, ch);
+	name = kasprintf(GFP_KERNEL, "%s:%s", priv->ndev->name, ch);
 	if (!name)
 		return -ENOMEM;
 
 	ret = request_irq(irq, handler, flags, name, priv);
-	if (ret)
+	if (ret) {
 		netdev_err(priv->ndev, "Cannot request IRQ %s\n", name);
+		kfree(name);
+	}
 
 	return ret;
 }
 
 static void rtsn_free_irqs(struct rtsn_private *priv)
 {
-	free_irq(priv->tx_data_irq, priv);
-	free_irq(priv->rx_data_irq, priv);
+	kfree(free_irq(priv->tx_data_irq, priv));
+	kfree(free_irq(priv->rx_data_irq, priv));
 }
 
 static int rtsn_request_irqs(struct rtsn_private *priv)
@@ -550,7 +551,7 @@ static int rtsn_request_irqs(struct rtsn_private *priv)
 
 	ret = rtsn_request_irq(priv->rx_data_irq, rtsn_irq, 0, priv, "rx");
 	if (ret) {
-		free_irq(priv->tx_data_irq, priv);
+		kfree(free_irq(priv->tx_data_irq, priv));
 		return ret;
 	}
 

-- 
Git-157)


