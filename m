Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027734;
	b=xb5o01Twp3ahB5XS6EtS2oXvmyg1TOh4h43cyapKEYi/hpzSSnNOe7k2dazd7R4eIhH+
	 oXZ1RQUTBv54WN9c8zfhxuEoKA7R0yEdc+2nmbCtciX9WZmOrckImvY5g15Oqc5UJVpnT
	 kQSx7E7Vg26KOkQBYZ7FwBlDJzpZY2xy+PPHRrG0W9uyhNGUfwbQJgNrdNjO4yBW1um3l
	 7ly5ri82Ki/4OoECaaBBQFesWHP7VBwQww3zU2PZmaSoCJDCAwgYPAwUeHpD8k08FRkul
	 cTfxHOTnNi8d2v3br6fiDFccFXUJb/EtnThYuA3vAYI361zvmRu4DEYE52+FpmBPvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027734;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=SMkksullb1HF2jN4vU2T2JOrITErKBVOGxjOlLit6SU=;
	b=44eH3LU9Pp7dWLI9OGgO4K0b08ijYFIREH8PyUuHkG3NCHC9WYfK9HKPLy1lbg3tF5RY
	 aOH/OGNwCUTfIPv1MM78SPndeX285aAAs8fb+FH8p67SJPYcXjUgPVeh8MLa1RSuWRKtN
	 e3x5SCcLv25tRK6W1leKgt7oXTHR6RHGY4q8IKGHwS0KrhJLdt2oLaIVURMiOmXuXFhMK
	 vjL73RuXPx7mjer6Qhtu/ne1uiyLAo7oqFqXBDM/88kKSw0UV2x1gF0vD+sSF2WXVfwPg
	 iiXoImSVPD61dTSVyjn5plDx5xPwggoR7b+5VfOSGzeucfwcdFZYBbTeqetqIBQRByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=JPB7RA0i;
	arc=none smtp.remote-ip=198.54.127.82
Received: from out-zbxj-a82.jellyfish.systems (out-zbxj-a82.jellyfish.systems [198.54.127.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B23606A336
	for <oe-linux-nfc@lists.linux.dev>; Wed, 23 Dec 2026 12:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B23606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=JPB7RA0i
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW456F1tz2x9B;
	Wed, 23 Dec 2026 12:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027719;
	bh=SMkksullb1HF2jN4vU2T2JOrITErKBVOGxjOlLit6SU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JPB7RA0izPxxmuRsOBfEIro4GsJuLzwi++31GwBlie+AyZZ3fUkUVGmsJLGeW4f2u
	 8hMWH+yVNn4XcoPr10Vn98T7idSAiAnvqDKxSd8iHkK/5VzTEbglpJNYvOvmFNcRnv
	 icZv5nGKcHVJ8hrlMrTNS2kIS/hbTMu1a1GKJz4XYtOB5Eq468kMkiLO3fIaGsgaLw
	 Tl1bSKEgDS6ajoKWB/OJoGuIrK7aa8CDlFoAQIRIQvVwyUlOfl1HHvuhKDvzbtCbQF
	 5hFBo2/9olz5asSdfO/Xjo+AOPw+UlgSYa/AVGQwLucBe9Wug6KALFiM5Bu5gTSwsM
	 mWO2tgJuhn+Ww==
From: Ilyas Mallah <github@ilyasm.dev>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Cc: davem@davemloft.net,
	michael.bommarito@gmail.com,
	poeschel@lemonage.de
Subject: [PATCH 2/5] nfc: pn533: check autopoll records against the response length
Date: Wed, 23 Dec 2026 13:08:15 +0100
Message-ID: <20261223120820.41792-3-github@ilyasm.dev>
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

pn533_autopoll_complete() reads the target count, and the type, length
and data of each target, without comparing any of them with resp->len.
A record length of zero gives a target data length of -1, which passes
the size tests in the pn533_target_*_is_valid() helpers because they
compare it with a sizeof(). A truncated response is parsed from bytes
past its end, and those can end up in the reported target attributes.

Check that the count byte exists and that each record lies inside the
response, and fail with -EPROTO otherwise.

Fixes: c64b875fe1e1 ("nfc: pn533: Add autopoll capability")
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/nfc/pn533/pn533.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/nfc/pn533/pn533.c b/drivers/nfc/pn533/pn533.c
index b0133e51dce..d397d2434f4 100644
--- a/drivers/nfc/pn533/pn533.c
+++ b/drivers/nfc/pn533/pn533.c
@@ -1412,6 +1412,7 @@ static int pn533_autopoll_complete(struct pn533 *dev, void *arg,
 	struct pn532_autopoll_resp *apr;
 	struct nfc_target nfc_tgt;
 	u8 nbtg;
+	int left;
 	int rc;
 
 	if (IS_ERR(resp)) {
@@ -1429,6 +1430,11 @@ static int pn533_autopoll_complete(struct pn533 *dev, void *arg,
 		goto stop_poll;
 	}
 
+	if (!resp->len) {
+		rc = -EPROTO;
+		goto done;
+	}
+
 	nbtg = resp->data[0];
 	if ((nbtg > 2) || (nbtg <= 0))
 		return -EAGAIN;
@@ -1436,6 +1442,15 @@ static int pn533_autopoll_complete(struct pn533 *dev, void *arg,
 	apr = (struct pn532_autopoll_resp *)&resp->data[1];
 	while (nbtg--) {
 		memset(&nfc_tgt, 0, sizeof(struct nfc_target));
+
+		/* ln counts tg and tgdata */
+		left = skb_tail_pointer(resp) - (u8 *)apr;
+		if (left < (int)sizeof(*apr) || !apr->ln ||
+		    apr->ln - 1 > left - (int)sizeof(*apr)) {
+			rc = -EPROTO;
+			goto done;
+		}
+
 		switch (apr->type) {
 		case PN532_AUTOPOLL_TYPE_ISOA:
 			dev_dbg(dev->dev, "ISOA\n");
-- 
2.53.0

