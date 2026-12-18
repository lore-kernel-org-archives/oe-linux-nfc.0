Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625199;
	b=THpiUsjlRjpQzPHtFzeRrTxaRGaNfP4aVR//uZxC5Sy+ixAZUEBtv+nBpLxxhVuJn9+j
	 ykQUWKLuqpsTzjnSwGhF+LPLwMKReYyIdMQFqGRA5qA58vUn5VV/oW2H3ftQk0HbjWreu
	 HuFVXN5VO7zXm0RCSwpByWBx/tqvEjiCV1H50VJKkbPtulunwLkQVVPwQw3wNmuJzIDPX
	 pWAaGO5Jy2UGJ+/8YmLx/n9Z2tsOZ/IaBE4YuHKKp60gCBtq5izkCniIGmF750Sm9tVav
	 7QN905yomcpAarG7J+/QUEncXGU5pg7bEqqVzdnMQoqkpULoHLcpLDmiIBhuZyh6Ahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
	b=qEfmHSpdW8x9B4znHH+me1316z+gh1qs6wY2JrbqJZB6QXJ38s9B96thFxjRyhwlfJsM
	 4xj3kl9CRj450jx3qM7b41EEzs0kzL0N/QqyVGlJsScDlhvvK//GpvwIArYRki/iT0PZ6
	 VoVi1EHc/ZyzOi56qgD3xKyXtM12mpb/WiuOSry1Xa+s9bKYR+bqmj+kvDF8ZMTTaAeGw
	 eObS8DWARDU5Bd7Dm1FEFFNJFjJIGNwE1lCYL3p1MydpWhYAj10t6YcFWWBCVe3DMKbTt
	 ge54dYKc+ZX6/f4HEFUIqh7Fnj96egBIQaHnqpbt7J+hxOAEVe2iVOHAjhoDWIqMPtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed8TP1D2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5BC606A331
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5BC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed8TP1D2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1657409f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625197; x=1798229997; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=Ed8TP1D2JXQgYQCE30ROY23DB0ARQ0ONaRrBuNBR+HGqhhtinXs+TvgUqk2M8WMHNl
         kfuiAlA5mUHiXJRLfaOd2hoYljz2nAXJ3UyNnhug6I18bfdnZBF2mW6u+g+WK4NxMpNB
         AcksrRDXhtKJSjAAlq/SFKZ1yDNMGaOLpPT0aXWUAkOgFJum4xYngu0a9joM/PJRFsmU
         eJMmcnKjAyih2XeXZpJWCGDy/3nBVk9xRjt6hP0YMIQA+wNZRZ21MRiP9r52jvatLoA4
         1AKAAL+dzYBxQCUGkbHdrGbIFaCjqL1elxWoYdPrWI3F56EqCQ23uLZera0TYesY1kyG
         6Vgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625197; x=1798229997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVqgBcvxV3qUCXv5ffL/lnA3FusgxACgOmPbXtvKoiI=;
        b=O4DhJDwjeyxQd9bhuCaqnsh1QU7pDOmBJsE1ZQJTLPfS+UkN5jL1fYWpuUroXnsCTo
         01juiDJt0xTn1929nEwn1NyPYnbQkn2h+ZktiPUj0FYWuAnRyjeucmP9mdQk6B5Q8SxV
         iTyLnUa21lo7QA+ZJ74xV3kE5RHViClpsIrCAHZu8W0woyoF8rmNxnN2fIuxrVBp50sR
         d8MFIgFOqDcS+j31JJLYXSOWMNMT6rfFiWKi0M/EcwKSlTP+DjQb5u5CI/JBgFFLJ7qf
         IpPne3oDZp9j0stYIZXpHSTOyZnEDSG1VdEqC/u81g5TlPGBaJ0s9Ot8oJoB9fbjzMyG
         BGWg==
X-Forwarded-Encrypted: i=1; AL+hErFX/lyf/lSbr9dvh1M2YhlYnYVU06dYJYNlOvAHgx4cBnhe4B2yCzrmxaJXMXZB+1B2+3y3CdJwazSRDnk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGio1QvX4IJg9ZV6GzPUsfeUIM+EASkTJsbAg+JHAaNg6bJtn3y
	JvT0hQanmPNPzn/cJ/DNA4KGXVoH9Do/4x4Al7i4EOOmiCM+nkU2qZFX
X-Gm-Gg: AZFdTZeMtGzOcOAjRfPb0ieDU/ZUtWzijIGUrUTvgu/vjWuhzlH/D/sDDvhXtjoKE3U
	7nYjvcBo8S3f4+m6O1SlCyi13G9S7LfM3xMjPhiSXn0ZHjq3OS2jw8C6gkFDlXXAk/6IVyG/GyS
	SU+E8NisdocM7eeVfQWqhCc6YWK4yrbERq8eaaKgyQHNUyzlTBr1vdGunQLxL4edfX7Q8YCpNMz
	7bary0a0q3k6Mvr6j5HWCW1w1ZyukmA0Xzc8bO5pwazd0wS9DCoRByPWfy8B25HHLj7FKcURNu6
	OxzSQlvML/g4V2vXN6eoGmZ4RZ5XDZw6OMVCQaIhqp0TaGyu9PX8VCaZdAymFZWwFw3FDz4n0Yx
	sZYAlHLJGOnSCWBdJsguk8TRADqTD05iUw5Qm+IEFNF4CncPG9Ak/J+Ne4IFB2MBMJwyWPkr3dD
	wGsu0x8TmxkEQdee5gosgDtl8VKusREpQnlrmyNRj7zGUI1lZPo80zjbTkuvlOTpWJGXDgeAtgG
	X0tWYQ205QWvaPhLyQHaePSUHDqeiN7KQ6lK/w9dGZwCRmqkY/Gw0eqn0eY4rxHpo2Yo/dCJeTE
	/qRWkwXo2Z6TrbwaX7B90AlX2Kj3VUCHIyY9vZD7YH3fgbMWXS5mbKAKDesx488AI/WMHqYJguJ
	P9QsNtYs6bj3ZM6bj
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr121096855e9.9.1797625197260;
        Fri, 18 Dec 2026 12:19:57 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:56 -0800 (PST)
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
Subject: [RFC net-next v2 4/5] NFC: nci: Use skb_peek_linear_obj() for notification headers
Date: Fri, 18 Dec 2026 20:19:26 +0000
Message-ID: <20261218201927.1956829-5-christian.sagstetter@gmail.com>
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

After stripping the NCI control header, four notification handlers
check skb->len and cast skb->data to the type named in the check.
Use skb_peek_linear_obj() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

OpenAI Codex identified these callers and drafted the changes and
changelog for KSPP #140.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..c16eb7907 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_reset_ntf *)skb->data;
-
 	ndev->nci_ver = ntf->nci_ver;
 	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
 		 ntf->nci_ver, ntf->config_status);
@@ -123,11 +122,10 @@ static int nci_core_conn_intf_error_ntf_packet(struct nci_dev *ndev,
 {
 	struct nci_core_intf_error_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_intf_error_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_core_intf_error_ntf *)skb->data;
-
 	ntf->conn_id = nci_conn_id(&ntf->conn_id);
 
 	pr_debug("status 0x%x, conn_id %d\n", ntf->status, ntf->conn_id);
@@ -918,11 +916,10 @@ static int nci_rf_deactivate_ntf_packet(struct nci_dev *ndev,
 	const struct nci_conn_info *conn_info;
 	const struct nci_rf_deactivate_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_rf_deactivate_ntf))
+	ntf = skb_peek_linear_obj(skb, *ntf);
+	if (!ntf)
 		return -EINVAL;
 
-	ntf = (struct nci_rf_deactivate_ntf *)skb->data;
-
 	pr_debug("entry, type 0x%x, reason 0x%x\n", ntf->type, ntf->reason);
 
 	conn_info = ndev->rf_conn_info;
@@ -969,11 +966,10 @@ static int nci_nfcee_discover_ntf_packet(struct nci_dev *ndev,
 	u8 status = NCI_STATUS_OK;
 	const struct nci_nfcee_discover_ntf *nfcee_ntf;
 
-	if (skb->len < sizeof(struct nci_nfcee_discover_ntf))
+	nfcee_ntf = skb_peek_linear_obj(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
-- 
2.53.0

