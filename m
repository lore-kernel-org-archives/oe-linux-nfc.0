Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379070;
	b=mLrJo+pM8pBwVhbmBM0GFNI6lyi+xmyxdk7ENvaPKqmCLmyRhay4ypcMBsv7J+qop4Gi
	 7CJAKxEn7tfp5NwNtpCephH+VAnapinM8jlTGBVjnbM1f8iDLt4nBk6xlVGxYB6w7jujk
	 eoShUb0JB2kN2NuhR8Y/9gmFQHz1y937rCRNBeYZet8A0Aw/rtnbhP8HCsFcyVJzXUQj+
	 j4ve9dRJC88falKVuzdyylxFQWoz/Y5v6FD6Py4HZ7k5j9TkiJoYkL565ujd4koKI7F8l
	 ZrEhL7KBmsJZurwZT0OzdFQYMcnkGW8pihgXtXZ0nrB8B2vyvg/9ycgo6G3e7R3I8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
	b=QIHiBddXSct5UgzceprOfjYxOHuzLuJwxhWzT/GnboaNzyefod/0QZmdvoWOHtX/gC84
	 sozN6PuteXasGRJeQshcrtrReYkkyp6ityBvdEJ2+zCZZvGcUKLzogmTr3h/SXwwM9NwC
	 sTGooBERRV8ONJdzDA+JxPex4CY3kG6kwrZo1X1ln4OjkYvmMUhygttHx5FPVoQMZI435
	 GE7G5CrNAn/m2IE7UtnuHBUKYBzDnmImzqKpL6t1tEn77h/bVdme8yP4cMYkm7O/DLL3m
	 1xI+FVLqyg7dFKmks623SQEphXvqwVKWZOc7wgiW85RDwd6x2lFB0B0nLasqolYcR/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6A7EpK9;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E44F606A322
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 13:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E44F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6A7EpK9
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2204717a91.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379069; x=1798983869; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
        b=b6A7EpK9tD9upRNAqvMIvw5bqX7dAr3UcUB/BhTKq2Vx1j9PZVUV2pYoC0YpIvF+Ww
         3/lYa2qQtfbYddN5z5j7ggRe8soJFxwHmdOAvP3VE8jUyjSTUWISqiHCBM4PBxTkM+lY
         mjhbiRCyz/7KfizETOnJ15jDJ982v1y8w5lin9lHE1no1hsqJxCIbyBpQj+F77Zd/zRv
         I/pyXMMEm2J/bg3XAIDBJmk+fbs166VIrSIVzvP4v1+wHvUdOZNIEP1Za0nso7MDupvC
         icAaKq8+G8xfT/qlggI98sGU2P4y3vBV4ShYCPb3EC/yCCB9WfCGfVwaHj+kAbnGbFEK
         05EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379069; x=1798983869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
        b=Q7cASPBTfle7MDG8biwY3FzZ7jH/Mhs9W0uZ5NNkNyensDXXK5at4w9FJKFFQFBFZA
         0uIOj62qyLYUr659b8PTvK13GeNkXcAr4q0WjyreKbjtszFLiVsDA1cwRWW1/PzxyhB1
         2io7jlI1vrAh7Ee2jH7m/l8TWMnXviEIQJJEkUpVYnyXhmlGuNKUqoe5ZBVI3i/+cLAt
         ajGT0JKY3R3ubyfUFHx2qi5gCqDIHwmIdpohz1ZTK7LZvRsZ6UxFHez21ZSLgBZohEqy
         7mxhEDPJmArNVJBifyMHDChnmIxd7/bTWFoi5OW2rGTUsGJukNUXuXDuD6rqxGvnwWe1
         9E8g==
X-Forwarded-Encrypted: i=1; AL+hErHzTmNY0K8RvuxGv/pChOE/1mHdzMXLNMMzUhcm1xUL/tq5NoWH4MCrQgzsxOwLY7C3u8NdNY0wIA3qcqU=@lists.linux.dev
X-Gm-Message-State: AB4q+uECXKq5VN5z8y7B9u1BTOK5D57uqbcFncaefuERRmjCAgzaZX/s
	AqnR0W4hSRfEnUyVljxADpqrLL8XzndezB5X11I02PB9pDH5+cjUAhRx
X-Gm-Gg: AZFdTZf+nJrCqGV64u5B2jkE4AG4VaYq3HOBL49A7++whFPUFgI8fHLl6ZMUkCMExi8
	WJ5Az6uUsI6muBqqu3JO5s7qq8jPJtvMAoE3z8rmtv0WrjLljnUXjFx0Bd7Y6sSY61R/JQ6XpJW
	vXN+NtwJe8gkgN27PAUEmGFUUcF+LGdoDPG4dd4Jf3Xueio86sYtuwkfXRtyJT/gfG2QHCIAMTF
	Xr8ijq7EFn9fCOa+X9GBZZY2FpqKYWuvKHCfm5t4olMl2Z0ZxOYR5BCSYbme5O0LRsu7ir6E1Qx
	EUiUlCp9a4Dj/pxDlLx0j0XLL9zOXXfyC3Yf7p9uBsK6U8bS8fkXbftSUcRV4h4MoNmsocgsZsf
	MxagpdEHjsEAY+zyCNFUKIir+YauePl6r5+1UrIeq3yBwIWzFZwf+5CPuDf2yOldpz384os4EaG
	4Z6q4KVDjHngA9cPOPb1gD5HA2Cg3Qi/uniU5KsCft/VYci2NNhkGuJFKrdVFPJ05dl4YYNpGCk
	utWWMo9PyBz2Jea9+KD9sTod1IwhlO4lSLL383tN6/cAiycm2TEvffGalGeC2CONbPOlt4km/co
	mD7aRJf8ggDKl4PLfZWWfO4rVPRPcyqjsv6dkiR31sBehQ==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr13473157a91.8.1798379069559;
        Sun, 27 Dec 2026 05:44:29 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:29 -0800 (PST)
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
Subject: [PATCH net 2/3] nfc: nci: purge rx_hcp_frags on reassembly allocation failure
Date: Sun, 27 Dec 2026 20:44:17 +0700
Message-Id: <20261227134418.612271-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

In nci_hci_data_received_cb(), when the final HCP fragment arrives it is
appended to ndev->hci_dev->rx_hcp_frags before nfc_alloc_recv_skb()
allocates the reassembled message buffer. If nfc_alloc_recv_skb() fails,
the function returns without purging rx_hcp_frags, leaking the queued
fragments and leaving them to be prepended to the next HCP message.

Purge ndev->hci_dev->rx_hcp_frags before returning on allocation failure.

Fixes: 11f54f228643 ("NFC: nci: Add HCI over NCI protocol support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/hci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index 98fcb4b91910..57fac07c6d9a 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -464,6 +464,7 @@ void nci_hci_data_received_cb(void *context,
 		hcp_skb = nfc_alloc_recv_skb(NCI_HCI_HCP_PACKET_HEADER_LEN +
 					     msg_len, GFP_KERNEL);
 		if (!hcp_skb) {
+			skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
 			nci_req_complete(ndev, -ENOMEM);
 			return;
 		}
-- 
2.25.1

