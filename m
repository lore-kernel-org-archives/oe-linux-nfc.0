Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027735;
	b=vgSPJbGbz3WYh2KWN4sGaWWBzIpSy90nw25TpZyEupShw8Gk21S+73XB3epdavIlVuad
	 qJcfW+pwLlsgfnpuWv/Zj8bH7GxWnQYgtExoANx7DrOEior1wpnrigQKGlVFjjz2n/OiR
	 JYEseXIwmdvfZT4/1YkQysK5r8PHSUKaPwr1r/i7fri69ng3o4C9rNByHUkNvUmf9Q+D1
	 /g7Pp9xVR9QliMy4meNNQwO/Lyua6hTBQID45vmtkNaPQX1QnVpDaYE9hoHfUdMjC5a/G
	 ldv6hsZiFD2zPoh2SOVIPvM1GpFIwKbZ8qBzv8QlE7QqGqru5lXc3cF0YXzfSADSGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027735;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=b/Tryie4LeQAFltvxuqC+fnWhEWJnB6Ozz3DHt2opbc=;
	b=qyppMSNFfg4Jn4kOBOo2esHFLKlxIiiSuJ8HkBErEfbYJlUkxylbF44IWMlknAwfCkOn
	 /K1shXVzLmHXxSVw8aCaqnqyQo2uLDOcbomDxRswoINtYs2FHNUU3/7B/j6vGuw62rpIc
	 M0Y23Q7EfO1GRA4aRNBucQfUADwefaGzpHk0mcfy1CwIQsoLtx0O/dnlpriV6UKua2dnO
	 Tp7GvWfwi3l92vND+yMwgo65IEXCsyKhDeUyfWSgYy2xDRTfmVzzNSjwSh4KETOlUTUhg
	 /a4VFrpu7mQLO4AYZBKnSDw0YkFxbnZ4U6EdOL9r/kigeQg83dapE5l5yKeavZFbFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=CR+90XeN;
	arc=none smtp.remote-ip=198.54.127.144
Received: from out-2z4y-a144.jellyfish.systems (out-2z4y-a144.jellyfish.systems [198.54.127.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2B1606A333
	for <oe-linux-nfc@lists.linux.dev>; Wed, 23 Dec 2026 12:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=CR+90XeN
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW4B6fV1z2x99;
	Wed, 23 Dec 2026 12:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027725;
	bh=b/Tryie4LeQAFltvxuqC+fnWhEWJnB6Ozz3DHt2opbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CR+90XeNKW9Xxb0L6HjKFC82ML7T1eJEMvEHk3c3pZjBbSi8bOMob5nRRRO90B0ZP
	 1fxwGfZZFUeMyl0NVS1ELWn8nJd4NBYqro1KZ0+hDrnHaD2HzQlpsmQHoIA9yFjhwT
	 witBfOodfO5gZV+22+OFf8uWFyp4AwxCpG2e1BegyaPVNbhpkrNCUAe2dYJP2tSi+v
	 s1XeVNaCma/4ZCDekzN/IuuZNF8pZS3LPvEUAP0C4//iqwlT654LvNCoyyQQOcIWgK
	 bBKAgn8dpNnkdYlsOKU03ZxFvYYnRfnv9StwIRTAov8cCtbl3idI+rh3tJ71O2/pqb
	 tKjnUlNfwk/DA==
From: Ilyas Mallah <github@ilyasm.dev>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	christophe.ricard@gmail.com
Subject: [PATCH 4/5] nfc: nci: hci: check the length of the create pipe response
Date: Wed, 23 Dec 2026 13:08:17 +0100
Message-ID: <20261223120820.41792-5-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261223120820.41792-1-github@ilyasm.dev>
References: <20261223120820.41792-1-github@ilyasm.dev>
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
X-Envelope-From: github@ilyasm.dev

nci_hci_create_pipe() takes the pipe identifier from the fifth byte of
the response without checking that the response has it. When a
controller or secure element answers with fewer parameters, whatever
follows the data is used as the pipe identifier.

Return -EPROTO for a short response.

Discovered by an AI code review agent.

Fixes: a1b0b9415817 ("NFC: nci: Create pipe on specific gate in nci_hci_connect_gate")
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 net/nfc/nci/hci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd3b..8826f7e324d 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -546,6 +546,12 @@ static u8 nci_hci_create_pipe(struct nci_dev *ndev, u8 dest_host,
 	if (*result < 0)
 		return NCI_HCI_INVALID_PIPE;
 
+	if (skb->len < sizeof(*resp)) {
+		kfree_skb(skb);
+		*result = -EPROTO;
+		return NCI_HCI_INVALID_PIPE;
+	}
+
 	resp = (struct nci_hci_create_pipe_resp *)skb->data;
 	pipe = resp->pipe;
 	kfree_skb(skb);
-- 
2.53.0

