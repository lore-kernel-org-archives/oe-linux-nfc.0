Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359762;
	b=rjMkMYIAYxNLmagUU0Hn6cm0nAMG2NXOHRY0fGJ6n02yZ0ts7bM5lS2J72M1VXdAN7FK
	 I+LVkkbBFtPIKEPVDwr9AaCrzhxL7Y3/dzBGAOVbyfuhgnmUMbnw1EFBuOptRcOIWqJFj
	 GzvTYFcmjOh0WnzsNx/OaYdTJbyhd/UtXDaHEvqKgFOZZc7KxDn2+2qaqZzrtF7j/4KOq
	 Yzi7vqp+44w+/memd5tz+Rsmc8KwUcyaUq5PYth82aGGRae48IzFGcNEHCj4bUqufIpO2
	 7Cnh4vkhlObk1i+a85SNSpPrjPevz7HO7oAvKvaQNmG5Yw0v1zH3/F/zJeuJKUomoiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
	b=D5IajuHXjY6XYlnpbqc0U7S00Zk5vq/LIcYAU/RsjmH8BG8ZDtAUm/SM02FdYF1Y3chg
	 b4LsPpYm/xVmdtoQsyxFkDdQU/7K6QfJWDC2YoPJMqWspCAlPPqnH9nb4VXSyCxzeeQgN
	 04SvSCHWKCemIvwHrrbLAQor1II4a7wCLz5qBk+5B7n7zm9woJwomowGy1M88aRoXA+hC
	 4lcyCTAVdMyyuILLf41FVlwbW/NRx2ejEi10SpCRm+1DXwrW/DynFXXxYxR6cauweyHPx
	 pqQ4Dox22DHs6eCheF0NTh/NcVtDWh6LKtYFv10GN+EBsP8Q7Xu4LXZ5TiZOsfpC4eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7YOyQti;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF9D606A329
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF9D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7YOyQti
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce41378f809so3430052a12.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359761; x=1798964561; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
        b=C7YOyQtiMygX8nvMuPOScuct/+sgS5OdXnXQ8zQt0mUBkIppq2pRJybwuKfse57PZm
         QrSYYvTRlOtDxtg6qE952mdnd53BV0EJtCGoB89PhMLUG4izfTUfQdrXUvrYML2lPHks
         Szkf6k7CIw+pl0YiD4uPGd8aaNod9WXG4UyU0UprdyynUxYBA5ZyGM6PgrxldXKgadR8
         J7xc5BWSDHW/576dIDIXbmeDa8pYJ6mvvBv4MhZ2By0urzclpb1M3C6pNzswX9ZDzJgd
         7jmMPIKyD1TOYRYmvvGFGwwXBm4sohiukMoOhnaFapWKBhJrX9h8jFZnSlNtiOlUcShv
         OkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359761; x=1798964561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhlLsm6UqoXXpPxhu3XnPe28ZmfSYhZbizWP9Q4SpVU=;
        b=n+FFH2crNLlEVcCdNhF07v7EUjdNVdZQK99hpD4ggtiwpsvdJM2bvkFKtEQaZBaPcZ
         rplTU3yzV0vV44pzSXSDgDB/vjxJeaZYT6Y9YeXyZ/7oiBF0EQZwQNIOyW1odyWEteIa
         +FYMmix9wki40b9DbqLR2dP9GrWEeuFfVpSDQU+DNNLkM+sfTkZ9LjVCEmBSmoCVXckW
         lC9cPiI2TqEEGREc25pmAplGXIJh0jClEMABGSlyG5tancsG21zqdkCbkQ/X6u8nHUDU
         ICBC4rdApr2eKA2UqzdnX5oeE9j7Nu1531xMXw3WfEQjnGXLb3H02SQj5p8JFoC7AdPm
         alMg==
X-Forwarded-Encrypted: i=1; AL+hErEzNjXY0hIgg4ufbyiHj6LRAICwuVBgHUNkw7XxIz/EXJEBn1uPAC+upV4MHXVeus8zX6HIzae8pqO53jM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEoXMGetatYv9nH/tsEZR65tzc/yr1b6JNyU67+rqTOXz3Hdw3h
	VhSGtKzy9n3v7Fd9gcHW12clEVxS+Ek/jToTrtwfBsoOVO40nb8GkqZ7
X-Gm-Gg: AZFdTZdMasxwOOrwVD2+PA7kuCN4IBZ/O+ijcG8HiZ4DPsQPcELhEStXK2bep21ha7+
	kCpak4YFWWYVP72TsotZfIdQaklK/og8LAWDgHpuLJyPxcA/rhviiK84+TJ4Fj7ufnL97rlLEkB
	9BAXf3FNML7+Kx6jAj7cmj8gdyM9XCirQXZEDucRoR+Ejdal+CsORERQNk/rQd3A+sgNyQT4SbG
	3TTanw34xuQCFzULTijMepGG0eIQqPz+qla27pMnXckAeyrC3ibf+N/a6ofBFjmaeNEE+izi41O
	SORpHX9GNMfhLhbxyNasb/Swi99GNMZVXqFxqEP73vv4ozUdVFHxeTZNAXtyhCN/5vDGYMSJH4H
	3HVjtVcKWrbjt6XW0+TchZHs3Z4Nwbb+gktgH4+6fPu6d68+WFhoPnAa02lRGVeyOExMSFAypVm
	bjjqOguwCR64+zlryn7+dEazj36g/pCZ6krMY8b5bpGc6kDMPzsdewqxmoacQs7KojnB7h5cIIx
	JLoZSXhw3cikJ+po8M0+38boWbPZKjdittiyTDthv5xtEMuer9Qzj3rhRH8H46a6+TxQVgZIc2B
	waMKhwW9Q6Ib1+mK3RXlEIs94ipaxVrAoOLpHEmJst9kXw==
X-Received: by 2002:a05:6a20:7f81:b0:42e:8e41:388d with SMTP id adf61e73a8af0-430dffc7e66mr15791095637.49.1798359761123;
        Sun, 27 Dec 2026 00:22:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm1668707a12.28.2026.12.27.00.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:22:40 -0800 (PST)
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
Subject: [PATCH net 2/2] nfc: nci: clear hci_dev->conn_info on connection close
Date: Sun, 27 Dec 2026 15:22:29 +0700
Message-Id: <20261227082229.4072512-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227082229.4072512-1-congnt264@gmail.com>
References: <20261227082229.4072512-1-congnt264@gmail.com>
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

nci_core_conn_create_rsp_packet() stores a pointer to conn_info in
ndev->hci_dev->conn_info when cur_params.id matches hci_dev->nfcee_id.
When nci_core_conn_close_rsp_packet() frees conn_info, it clears
ndev->rf_conn_info but leaves ndev->hci_dev->conn_info dangling,
causing a use-after-free on subsequent HCI operations.

Clear ndev->hci_dev->conn_info before freeing conn_info.

Fixes: 4aeee6871e8c ("NFC: nci: Add dynamic logical connections support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/rsp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 845d00a3d402..45cab70489bd 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -376,6 +376,8 @@ static void nci_core_conn_close_rsp_packet(struct nci_dev *ndev,
 			list_del(&conn_info->list);
 			if (conn_info == ndev->rf_conn_info)
 				ndev->rf_conn_info = NULL;
+			if (ndev->hci_dev && conn_info == ndev->hci_dev->conn_info)
+				ndev->hci_dev->conn_info = NULL;
 			devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
 			devm_kfree(&ndev->nfc_dev->dev, conn_info);
 		}
-- 
2.25.1

