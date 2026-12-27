Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379067;
	b=Ruar83zEMm/zdqJ0jyUcLA97gIPDy/Aq8XUQnSyWCGb2FbgPv2PS0Xx00Zk2p1wRXBLS
	 QpdYaG/DWSCSkRe4yC4ngCs9w9VP9SGbji/PHNL+pKcyZ/+xZyeaR4l811r2iJlT9ZtwC
	 8ihKxDag88sgOaockEABJJsxsANhcZal873gnqh2AYjEsiezlYutK9cuQW8lxehuc3aQG
	 Rv72Hs+ovob8rj1ZQp9xWiaYU5hd8g0cXyFl2NxchYj0UUmZTJVA+qrgsRh9p2F1Y/Kb4
	 7wqnIdTQ5awCx1+O3gjVrFUA9efmL4wcoeMYUqLXbbKvQRpdh5VSOY37vPf44Tea8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
	b=GNGZipaLriiRhwlZ+b8iv7SYN1io1LF5iA4FBL926zKEbIbeEFWgL2EziEpvatU7+qoT
	 73caTwz+FFT7cOHy0NVEOw9f0xtiHQduw1hteImGlsGTpgPh2Sc9AmCINIo/v/Kw9enB+
	 c9sdWCtg3r9UnaUMzwNRuBZNpbQDTSqmjZmS3cYf5/xFqsgUnrEiPZFi7CcQQV0Fxrkqt
	 g6KGMmqGBHMFYvySwJL7pp14mMW3nHpP1Unqm+V/5jy2G0GPwMJuh2YpXAaA7qUbQSRve
	 ZnJxsW1xxA5pFeAhAnMn7LEltchhRJtHbJywR+oXuXPX+U2vlIGDxEDL10lBOTM6k4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5xGsp2S;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C25C606A31F
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 13:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C25C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5xGsp2S
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso2052791a91.2
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 05:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379066; x=1798983866; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
        b=D5xGsp2Sl/KDlqAPqTT+AGIRdKUYpwsXVgOyRIBea7J9nT932gIxgf1w+dR0C0tf31
         mg6zh5IxsSuR3xCKSiofVenRlkRUeOCXPHvIux11qoSTTwqONDSqJxWVDTFfhEwTViZS
         Pkvy/ZIm5kxNr6K9KRZ4mqAXCDKtNJdOXIjFUZHLGby9jWHXj1KfSRa642ALRWPrgSD7
         V/rzMSp8YeZZ1BKEtFG/07glfyakjA4nPzs7DKANntKJO/pb0nT2Tkhhl5yLRks8Yl+Z
         iIgqygoeEhhhNMVnaTkgDTFUFUt+JahVEmw8T3oZSlYNtqlRb6OE7D04msZoqSrxdsX5
         +pWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379066; x=1798983866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
        b=sH8ybqFeEPJ52Bf2T3r5Yn9y5cm2eAELAF3wpeMR0mF4kns51WEtuk7OIotJ/He48T
         02BCVn55VRu5Z/x04SoIlQuy9v40CsMZNlX82miZC3ZP2WmzyISWhWbviv50oX9CxKiM
         cMpK3JcqfbnarbSsCw3He5UdjByJ1lxptliYJExDd4K4SvXJE/3PKd8v41QPA3SLQr2u
         bedO9GxUVU4lbRjhhP12JBSkLKZ3YYP6OlovJSRae9nmFbGzLoY8TXnd9VQfMDby1o/h
         YCSs1ycQS7U9AbKeSAImcTtzhxOzAYk3BnVs8XPTsxS6wHC6CWkmuYWjdl3pzfjha0/Y
         V4nQ==
X-Forwarded-Encrypted: i=1; AL+hErFeSDSrBkYJ7mfUAXCKIl9ZTFpm1poDGqafAAUz/cyYbAu6lgfQpF0YkGgdANHwnDxAwt/dMscanZwaX6U=@lists.linux.dev
X-Gm-Message-State: AB4q+uGxYw9wv7cGEsUMQ+ZAfDanWg4PA4Sk9MpmvlivYkbnfPo3aihZ
	9ewoNCH7Pg0nYfAwbDABI6jvU0HtuXRW4U8uWROJ4Jhz4/YzQbE3HVuD
X-Gm-Gg: AZFdTZeHjiZOO39dHZ9XWa/d+ChIXQFWLy/EIE7JFqKKVn3/gVIBHZHd+gYgeBbE/BP
	oF7P+D7mGPQQ7WNCbhmOCBt1jZwFW3kqbpBz9Wea7v1NSbmu5NE4x7VRjlHLF9D9cy3Dp4WyVip
	9adB4dSIWhhy1urIxVApM9UKkrkj39TbmjSegLKS5LH9hetyZVhzo2A1UYB9bwEG7TN5DLIA5E1
	8JvX7f/Gp5kBNR3nLxkn0w0jM0vtW8/Ga4i8gDXPUYKFtFdmObx/2G/Y3DBzC9MoHX59KdxwWMM
	58vtQNLLeKwPr97KVMpTzrdsZEaDF/Yar8fH22EZeBO2Pe3/oMJa2F4xt79fM+ucUW0/7CunjUE
	OXLpvB6So4pFAxtCj2WyEt2WA/2aWefnEpCYGmfXqPEZz6F1RBejEa+guqIMB8EfYehu0NIXZA4
	dC0kjMgmVICVdHCW+BXt8n+gRssgGCj0OiPKQFVMKpoMLji3ZxZ+NXI4crbWeLeDTxPNmoeosMc
	GuzaOzuY26ypfNEzv2bQL6jETlQehq4DrBVuqjczBebsBLqcFqsbWKsfuHIYM25lSX1EapgWnOM
	idhscgWtpd1pNpOg2RbQ84Qcr9BNiAHbdZJk+TCSsCWA8w==
X-Received: by 2002:a17:90b:268a:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3bbbb0e8a06mr12826593a91.8.1798379065616;
        Sun, 27 Dec 2026 05:44:25 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:25 -0800 (PST)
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
Subject: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on HCI teardown
Date: Sun, 27 Dec 2026 20:44:16 +0700
Message-Id: <20261227134418.612271-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nci_hci_data_received_cb() queues incoming HCP fragments on rx_hcp_frags,
queues non-response HCP messages on msg_rx_queue, and schedules
hdev->msg_rx_work on system_wq.

Neither nci_unregister_device() nor nci_hci_deallocate() cancels
msg_rx_work or purges msg_rx_queue and rx_hcp_frags. If msg_rx_work is
still pending or running after destroy_workqueue(ndev->rx_wq) returns, it
can access ndev->tx_wq, devm-managed conn_info, ndev->hci_dev, and ndev
after they are torn down or freed, causing a use-after-free, and any
remaining queued skbs are leaked.

Cancel msg_rx_work and purge msg_rx_queue and rx_hcp_frags after
destroy_workqueue(ndev->rx_wq) in nci_unregister_device() and before
kfree(ndev->hci_dev) in nci_hci_deallocate().

Fixes: 11f54f228643 ("NFC: nci: Add HCI over NCI protocol support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/core.c | 5 +++++
 net/nfc/nci/hci.c  | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a96470ac..baebfb5b5c55 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -1331,6 +1331,11 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
+	if (ndev->hci_dev) {
+		cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
 	destroy_workqueue(ndev->tx_wq);
 
 	list_for_each_entry_safe(conn_info, n, &ndev->conn_info_list, list) {
diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd3bd..98fcb4b91910 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -801,5 +801,11 @@ struct nci_hci_dev *nci_hci_allocate(struct nci_dev *ndev)
 
 void nci_hci_deallocate(struct nci_dev *ndev)
 {
+	if (!ndev->hci_dev)
+		return;
+
+	cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+	skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+	skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
 	kfree(ndev->hci_dev);
 }
-- 
2.25.1

