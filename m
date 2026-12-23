Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027735;
	b=HmxCK6gicZnvKbcQ3u3rNbhVxtasUaxizpW4I0MkOujP2QvdKe+7viErZul8rI3mnf7U
	 pKbG/Oija+89CRoqAy2r9MkiIC2wHo3AqYVJABFy2I74yBkB078+YQyHI3j5kCQpxJy/8
	 9jk6iIXcX+xuYObosdL+aQWAKzQgC0uB/nbi64ab6UrmCO1eqZLyjrBBgubDhY4XB2Xec
	 +jYrcarP8wmE0bYQuL2njZIMqP9ow1erFZwZRb07lRGpapuv7biWPuXmBIVte3N/NaSV3
	 +6oN3nCgI1Qv0ZMS7/BKEnqhbUzhhb9Q6TBcgFAuZc6xtc5fQCMBTvIEcXmcvw09LCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027735;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=amtBASwkIxwRurQ7ZCpnQJfgLzbQwfdGIfIa/wLnawc=;
	b=Wk8/45KrXg13Df1sFL0lGvmt1tX4ZiDBYK0hxDvAmjX1usyrgwrlHOzz2h9uEqzF7p56
	 tPiTU3Rn9ogaK+X/y+eU0dLn+mN9+zkpENWp5cMr0/BFe79nO0V8j5pCDeoC7WuL24wq9
	 f4y6Et1teqqLd0T566WVw61pA18H75FXRLLxitsNTh39UXkDgQBJHGrlOIV8lz5axFNMQ
	 O8l93M0F5fmluoyFBQ1TK9cz0X+U7nYN/mwFd79XHOat348LiEI2Wx//Dutd2jxPzhkWY
	 0w9d1/a5PzD31SbCfDXBwJzRBrx7gIop7G3KCB+A/LcMeadvqP4LXRWqgJKc5x5ElVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=AXtFoVbj;
	arc=none smtp.remote-ip=198.54.127.131
Received: from out-2z4y-a131.jellyfish.systems (out-2z4y-a131.jellyfish.systems [198.54.127.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FA1606A33A
	for <oe-linux-nfc@lists.linux.dev>; Wed, 23 Dec 2026 12:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FA1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=AXtFoVbj
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW431sxtz2x9B;
	Wed, 23 Dec 2026 12:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027717;
	bh=amtBASwkIxwRurQ7ZCpnQJfgLzbQwfdGIfIa/wLnawc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AXtFoVbjVYhW6d1uMxE8Ud1+tX/3oFf7PsIIgeV4rx1bZsdnaOWu4NUdDLZP6VKFx
	 FLV3oKl/fr0EwMbzcKMWr4/v3w3epY5yo9Jwl2jOACVrrcUsnqiZHqiP5tQHGqb8pS
	 kUPhtW6cPMrStuM+Ojou7iWVQG5KEp4O9hZqK/cs4ISTGmncbTpyYGbu7Sm6F3iVLo
	 4B2MdzM0wD8uUScwiu+L6cJJ5Uui4bsgSpVgQg2oskxl8IZqlclhg6X5OVPGadfUh+
	 4m/LaCS076jyIe28ihveiSeWlyJ7DDLmmZqzi19n04afXLywbYQw7BKTKwYdX+kith
	 9nJuoovpJ8aJw==
From: Ilyas Mallah <github@ilyasm.dev>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Cc: christophe.ricard@gmail.com
Subject: [PATCH 1/5] nfc: st21nfca: check NFC-DEP frame length before reading it
Date: Wed, 23 Dec 2026 13:08:14 +0100
Message-ID: <20261223120820.41792-2-github@ilyasm.dev>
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

st21nfca_im_recv_dep_res_cb() lets a 3 byte DEP_RES through and then
reads the PFB byte, which such a frame does not have. Its length tests
also leave no room for the status byte that is trimmed afterwards.
st21nfca_tm_event_send_data() reads bytes 1 and 2 of an event frame
without any length test.

Drop a DEP_RES that cannot hold its header and the status byte, and an
event frame shorter than 3 bytes.

Fixes: 1892bf844ea0 ("NFC: st21nfca: Adding P2P support to st21nfca in Initiator & Target mode")
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/nfc/st21nfca/dep.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/st21nfca/dep.c b/drivers/nfc/st21nfca/dep.c
index a5fab4fd512..2e7b9c2b0c8 100644
--- a/drivers/nfc/st21nfca/dep.c
+++ b/drivers/nfc/st21nfca/dep.c
@@ -352,6 +352,12 @@ static int st21nfca_tm_event_send_data(struct nfc_hci_dev *hdev,
 	u8 cmd0, cmd1;
 	int r;
 
+	/* cmd0 and cmd1 follow the length byte */
+	if (skb->len < 3) {
+		kfree_skb(skb);
+		return 0;
+	}
+
 	cmd0 = skb->data[1];
 	switch (cmd0) {
 	case ST21NFCA_NFCIP1_REQ:
@@ -571,8 +577,9 @@ static void st21nfca_im_recv_dep_res_cb(void *context, struct sk_buff *skb,
 	case ST21NFCA_CB_TYPE_READER_F:
 		dep_res = (struct st21nfca_dep_req_res *)skb->data;
 
+		/* size does not count the length byte or the trailing status byte */
 		size = 3;
-		if (skb->len < size)
+		if (skb->len < size + 2)
 			goto exit;
 
 		if (ST21NFCA_NFC_DEP_DID_BIT_SET(dep_res->pfb))
@@ -580,7 +587,7 @@ static void st21nfca_im_recv_dep_res_cb(void *context, struct sk_buff *skb,
 		if (ST21NFCA_NFC_DEP_NAD_BIT_SET(dep_res->pfb))
 			size++;
 
-		if (skb->len < size)
+		if (skb->len < size + 2)
 			goto exit;
 
 		skb_trim(skb, skb->len - 1);

base-commit: 5899836fd02784ca8a42e80c40f371c18aa60194
-- 
2.53.0

