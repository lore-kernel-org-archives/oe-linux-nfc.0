Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121161;
	b=yg6edD7cpRjrDUnTJf1/wrbU7uviz0CxaWFQhhsMroHemAIgzuvsXWt0fvpE9NP7RkY7
	 D7Yl/HGjOEic0lgoJF24hSR1xoax9v9+mshTVFFXUhzXrfFMT4ZhD0RhmjqJ1z2lwFxS6
	 XsQQ1oBFtwpbQ2TbIqWO7zRCSbehvZryEEIce/MYVMWRQcpF9ufVG6U8DNZkH8kgpv0F3
	 +LxV8ueDUNe/hivjp8MoeY9h7XPAwR+rK1hKtiDgFI3yLjV0dMGdxXeZmySp9dKTEuazM
	 8Z/yljybZyczIjF5tCoqAuO9baNI0lTItubiEO5hzdu9iJYIYXgpLyKXs1qmJ4o2NfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
	b=MR7I2+hO2cgLB3gV8P181+lPcZ8Bmo/nLKnA+7Vx3+EvzrSBYNRXVQICIffy97ugbsdX
	 B/ASOhZY9be5+GfOnQqW8M0n66MBzRhe6xv5kc+BPXhMxDtkmQ1MCDjRRaNlPk2j1k9Eo
	 489IMQhqFzPOwCuw3hCDghIappadxDupXQT3+jafW6Hflbufn+n8orIy6E+t0YFA3EwYG
	 dku5zfHZlezWkzUSx+K0Np78/JdoNUEXfDPMJK0SvqAo834D1PWp2yU24kIzfhzuZ94lJ
	 85KD7/NfNLQytSPRxTFZiDCGXjl/cuumkajbMeFaHX+m8fhgKdDkIqMxVhkWPSBBrlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGwE7CRr;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD0F606A321
	for <oe-linux-nfc@lists.linux.dev>; Thu, 24 Dec 2026 14:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD0F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGwE7CRr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4002524c88.1
        for <oe-linux-nfc@lists.linux.dev>; Thu, 24 Dec 2026 06:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121160; x=1798725960; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
        b=OGwE7CRrTbYDnq1BubOG3uOieuERAZv3Uh5XFXC58WVJAuGO8RsBq6nljuZ8/QXRuF
         7Aj+ajlFlsfn7ZvuVjnm7SCinhCiipDIGJJ1spi4MOELfBA1Rjlnrm5x1zYLRvj65YBK
         BdLHk09k7NqEJiyIEMkD8uPDnlA1iXM7kt4U1JsEg5W5b2bHh+WwxMIp3HIIXGRpbmIm
         AtoRq/WygUl4v83qphyZ9qiOuswQXmaJeL4eSJ5wJE+jIdNhTGZHMgO3JlK0oGNnSMUz
         kUs3kSCV5T5pffjEyYE9xXXjffLmUtsPSJtncC9TxxC607CamiTBDPQLFkigK0WxaPTh
         MvmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121160; x=1798725960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1vVx5RcZfFMeSyZRRVKGA/dCz8BYT9Y4PgVHuYz3s4=;
        b=WeAVICzuqv9m6yW5VBu+wMKWx6TgJuzDOq9vndQmW4Jq59EPrxuyuR7wx6FzonK18f
         zxaA8alw4FKAFh+TmCmQMlSd2Qh1BIt13OKa2qEuNVCQqOR/5ugPVw3GjQt7FNsGR+XC
         kwWAZ3mJ1rOVsswKma7a4q6vhUWyBY/CHBouhp2MhNEeIBRc+6NgpS9NpCaODkQj8Hlf
         8y9QE7mKeNAhVpkNIUTAXtBR38drqkvLX1aNrKZv5hysiMvlQSFQrB0l/qcwpTgM7ito
         ZX/e33vL8VcvERPRSEbPC9xnTyjLYiR1cipBjZmhjL9D4tJMgqYoXm5uMK5wFCZUjzTp
         5d0A==
X-Forwarded-Encrypted: i=1; AL+hErHBYYDwXmzmjcF6zqZ9XVyLMdu8mD6obaTxh+jeaVdlBqelmjIw1ZKtg6jVo7uHshv56J+Y1X82CNVosy8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEQ7H/2yLNMCOB7zuNzbCp+vSodjCT3+o4fJabvw6MxvZwTRGuX
	2MI4Jv3iEKqjl/oxTBniuybaXKoqgTd8cLvoe3JE/G9jEHrdFUgnCasr
X-Gm-Gg: AZFdTZfCKAR31NXmwldz4uFGRoNk6Tv//MS/7t6u0GVW0L3El3k6apRtUwWX0+KOkso
	t+IK6W6uC8loM7nDQT12L41UHrU3/b01CWZEXt/MrVRfykGEPT7yk90eYar8cVIsSEqQlrccugN
	dRa4uKMMrVxVGkLf7Beme+/SvDbVai1o+AZ6+BSiKJIUSr+3c4J3Llg0saovgQQVg7ACj1s7bMI
	XEbzgwjcaLCTR3LkpmJ1/1hFlbF3BRtDAWxpPaZHf2VLw5GGr0nihuOxKZGiahPxDG3TN6nmTHf
	74uqpWnR0IjA61rgL21lrEU8qSvRebBs0G1Y68T2pOm6Uuv9PDD6gbCwRagz6qvYKRp9DaQwRkk
	0m+wGUQUgwEvBwsdupPdNO6lsgHHsSYRv/tiLaNiaM3vc1HzGfHLup+pu7TCAzffFdmyaQIxfrz
	BC5b297yQtfIWNsqUazIOO5PKbPbuo7X+8J8908Z0zI3p3eE5l/wjeFReIaOY3gCvaS88i7M0Kt
	VGj3tMkbU5R44aqkOExosrxARLkT6AXGg1jpwbqM/I9dNrdj3cE0wyCESqwJb+SkcNvYxxb5fm0
	inpr/l2dkm6/aBxdn4Sp/vDfhbboeVsqE5RnSIc6urNilw==
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr13562024eec.4.1798121159757;
        Thu, 24 Dec 2026 06:05:59 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm40435283c88.2.2026.12.24.06.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:05:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails
Date: Thu, 24 Dec 2026 21:05:50 +0700
Message-Id: <20261224140550.1456835-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224140550.1456835-1-congnt264@gmail.com>
References: <20261224140550.1456835-1-congnt264@gmail.com>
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

nfc_llcp_send_snl_sdres() consumes the TLV list it is given: it copies
each entry into the SNL PDU, unlinks it and frees it. The exception is
the nfc_llcp_allocate_snl() failure path, which returns the error with
the list untouched.

Its only caller, nfc_llcp_recv_snl(), ignores the return value and
passes an on-stack list, so every entry built while parsing the received
SNL PDU is leaked, together with its ->tlv buffer.

Free the list on that path as well, matching nfc_genl_llc_send_sdres().
nfc_llcp_send_snl_sdreq() is left alone: on success it moves its entries
to local->pending_sdreqs, so the list stays owned by its caller.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/llcp_commands.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/llcp_commands.c b/net/nfc/llcp_commands.c
index 80a00938c869..972deef4515b 100644
--- a/net/nfc/llcp_commands.c
+++ b/net/nfc/llcp_commands.c
@@ -574,8 +574,10 @@ int nfc_llcp_send_snl_sdres(struct nfc_llcp_local *local,
 	struct sk_buff *skb;
 
 	skb = nfc_llcp_allocate_snl(local, tlvs_len);
-	if (IS_ERR(skb))
+	if (IS_ERR(skb)) {
+		nfc_llcp_free_sdp_tlv_list(tlv_list);
 		return PTR_ERR(skb);
+	}
 
 	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
 		skb_put_data(skb, sdp->tlv, sdp->tlv_len);
-- 
2.25.1

