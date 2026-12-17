Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527510;
	b=aqQQIa58pvLcrCVHRCIEPX25daTFiNelzyQsdtG5H/CCoDkm5SX+yYNUuntBMHZoewGY
	 mDvFz8lpYVO6Y2n+24AKKwrP3fVOdBboSJX86TgNponvWKkgQ6xzxP4RbEGFGiSILYnKk
	 pEvE4uQKCI6hWXM8d3kA+7gToepkNqJ+nPJITvLj7B2tlu1+Ub6z/Lzku6Ky4Zk4HtCHE
	 WhuwwU42tj6pp2f27TPIqplIz4Epk+IVwN9eHN+5HLhViA6XPY9+rwU0UEO7o465pth25
	 35Lk4txlTg4QOnykHwFJuBj3hJuYBOVPRDVry8Cz2WdlZsUabSOzB3S7AgxbUhpksKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
	b=z41B+UOssqEINsFMQ39CiAnw5Jd9KYHlr1iz1sc+z33SNzax9+kpVxcbzVyVg6UGKrQw
	 rdPHDLIWdO0siBhGPZLxnLy7hkil0pFI6mCaMiHmo+W4npXov6Gn1+B7/KdIZzt08Llk/
	 CAKdfKZhxnNlERk8oX0GgD3bJb1cj8cCZAHCE69L2TVz2mj3/cPSfSP1R6XZuty/7o1nc
	 NVU2uXO86Q6aLuqeolVhCyvyAnzJTYOu9Zay7WImxrgLz5TPqeEYpbF/cRR+vRTXG/dzq
	 acDQHSiTDXdGyjr2mveKy6hnMxaeKYVQUZ2TqvfMtrKsLphAamwf9kMbHpCNgKWHRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yJ8tS/Ua";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D1E606A6B7
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 17:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D1E606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJ8tS/Ua
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9781485e9.2
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 09:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527508; x=1798132308; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
        b=yJ8tS/UaVknpxzJ6zjvk7nJJP101MTdx9nSwdLe0taad1VWUlqupor2y9px9sda/B0
         6fQNWqe1JGr5bhl9c/7nHFS61q+7emNVIZjnwxpkiuvYIDnOa18vvr9IvSWXbnFxUEXg
         YdGVUO+sWPCX64bkKPXwussGQz9fiikGGcdy1J5JcnKtpgtDoucBBkg5S6Zd9JRVGznD
         P4BY2Bvy0AN8g+Setxr0PbLJ7nu+K8VPhwNR4T3sbUiIiVqEQol6uDAdwkQO7Jtke/fi
         vej081FpdV+MgZsMD861P5g2xZjhqfO7Sy+QReG+j29mRV6ZLH01PrvCM7sxgcMtDtnZ
         XbFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527508; x=1798132308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oqqwXFasI3lGFxKcEut/fkWqecL1KGfX5lKvJ+Rky8=;
        b=o6SDev3CrOUCne0uI2mKAUX4AJfQq66DrASqABWhA8YKnPmgygg2lMBa3kB14KJ9qs
         nOTwz79kjyyfqJWlieEYBVEI0XHYou54Bu/Lnri0sv4bIglztVyquU7WXl4/GWjjfQbU
         QPwuWqRPngwVuW4BaCWNvo88Cqp2FH80ru2XdPLQng3Qdn/nof0INzA807tLhvU1mjed
         6TWtv3uRLidNgIfIQst2dtGqfaSfNxj73g8oZjyv4VhaZNzZOlkyVM6qDoLfXnHKgP7f
         r8rke3xCLzIvao6D68VE1VF9LnlKTErWPI6N49Fmh6YZ5M9AiER9yrcsFyXJ1trqMJE0
         JWwg==
X-Forwarded-Encrypted: i=1; AL+hErGDkGELulGJXPdY5KSfJPe+r/zHQsYYc1t9RYgtVyGAk77REcvB7dU8ky7vQSvgnlPGzg6vr2Kw2eiXeeY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHzfSGaOcnh3StEGfZBclf09OQQh2namSuS1fEdHaJA2vtVtY2
	XPzFLgtfecv6EOqJ/or/LFqXV8AJIq0LtHgXCgj58DBH4/Kc7TPlVS3v
X-Gm-Gg: AZFdTZdTb/noO0/LgFAv0GvsfrZ7xvOpC+sJGDjtT9BN5gvLZkhTdKkrlzpiZd6OP1z
	jYkjqyjnkCiuOLYKPR4lsRa2gde5ZTbMpiZgTfc2yROYaNc21vW1A97/Q9indOBvZ+036B7/y4L
	3GHSuJMD0dKMQDMwYsYgBB55jR3FaeEysfzfBT+wwWG+ZdfGSxc7nvzJxCl1Q4kY50V3bC4wxtj
	AACFZ9RCFRSq45F4SW4vuUubUsGOFzwXmPQ5Rt1+PnLkjZN5nsi9qA9C5xzWunGOAyiVunaZ1uG
	6GG0va120RFJS/OPJ4bWZhQzb61Dem1pa52NNFomosYb4CPsa8arRzdBNcoZxeyahU0Ni/eRmOD
	aOOG34CJosXxNAsXtHdon4B+xFpRS0+0OQmBUTn+afTsWunk5AI/mfV1YHMZUocdb+nY2oNtbUa
	Fqhdo633n6au2EMDdYx/ixxQnkEdL9iDJWu0ioL3HxYVsAYsiKcOa0AG2l1QS5GQArhGmW5iJs9
	GI48ImQWE45GGM1JuBwyupKnhMc7NW6Wqj7OSRTJcAWJSITEVB5LrxODCF0OQEnHQw1xIe601JX
	TmcLQku7rNM6nx32mHXR/SbulX6gmCIevRfRmipGaC5yjrGAWZhzKzIvX6qrnlDVmDd3Sg4cSKe
	GMoj2FjEb0EA5pVjf
X-Received: by 2002:a05:600c:4ecb:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bd9e0bf36amr47913965e9.13.1797527508173;
        Thu, 17 Dec 2026 09:11:48 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4653sm2896567f8f.50.2026.12.17.09.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:47 -0800 (PST)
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
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next 3/3] NFC: nci: Use skb_peek_data() for notification headers
Date: Thu, 17 Dec 2026 17:11:14 +0000
Message-ID: <20261217171114.1457818-4-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
References: <20261217171114.1457818-1-christian.sagstetter@gmail.com>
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
check skb->len and cast skb->data to the same type named in the size
check. Use skb_peek_data() to derive the size from the destination
and require the entire structure to be in the linear head.

Keep the existing -EINVAL path for short payloads. Leave the credit
notification alone because its size depends on the number of entries.

All eight NCI selftests passed with the virtual NCI driver under
User-Mode Linux, covering NCI 1.0 and 2.0.

OpenAI Codex identified these callers and drafted the changes and
commit message. No device failure was observed.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/nfc/nci/ntf.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
index f5c9a8ab7..70b1d00a9 100644
--- a/net/nfc/nci/ntf.c
+++ b/net/nfc/nci/ntf.c
@@ -33,11 +33,10 @@ static int nci_core_reset_ntf_packet(struct nci_dev *ndev,
 	/* Handle NCI 2.x core reset notification */
 	const struct nci_core_reset_ntf *ntf;
 
-	if (skb->len < sizeof(struct nci_core_reset_ntf))
+	ntf = skb_peek_data(skb, *ntf);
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
+	ntf = skb_peek_data(skb, *ntf);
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
+	ntf = skb_peek_data(skb, *ntf);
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
+	nfcee_ntf = skb_peek_data(skb, *nfcee_ntf);
+	if (!nfcee_ntf)
 		return -EINVAL;
 
-	nfcee_ntf = (struct nci_nfcee_discover_ntf *)skb->data;
-
 	/* NFCForum NCI 9.2.1 HCI Network Specific Handling
 	 * If the NFCC supports the HCI Network, it SHALL return one,
 	 * and only one, NFCEE_DISCOVER_NTF with a Protocol type of
