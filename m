Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315005;
	b=YlVbTMysLJ1D6HSHnLv9yPF4PpmuQdzzb7EbDPtigu8izDh3sjY+D2em9hYEyD6Upy01
	 Un12jq/Ilx4nwFxAWMvn/1xbB2mS1E1EcQ2EG11kuIQqUx+N8YVtV3/PbuPh7q+qE0rxV
	 sY0OfidY+oYQOIGZws5qDWNI4aVjLAb8/RK1+5daUZc0Dt06rW1O/hCHBFXc+DiV3Mv46
	 5JQJMSMvFxPgGk1+W/ZcBuBycGz/72O8B7JTLtG4oOwfJj36+9OVmuwiEXOw5obZ/3urM
	 yoMTKyQm2KedPVyE7xkL1WUBfEFqhgFu0wkq1ymsCbVx/4Mu/mZ4NW0Phhm4+64qcgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315005;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HuQmPG4SogDphBTuFf101vhGhf1V8OVXuHdyNxYu3dE=;
	b=onRD2/sb+phcHE2UGbbAGyGD6S1MdPmVJ0HdXA9cWtglLPc9t9Xt/d2rebYYxa+wwPGm
	 1eZeO+z3aQZRxpE1esFRwt4mXjSYTsl4IctS3to64/bf/w0MBltEl5UweV+iPmngedgdM
	 mLAoPSm2JYaSbCY7Vaau3Lh+w4PDe5+t0oHrOQnk8JTLF2+IK7PnKXlwowmmm6fNul0vX
	 cfstjxWifYSpzQOVVdIWvBbyHZRphTzsF9y4F9AyL++yoKRoH2pEpcx9QpQvXi4CS+1uu
	 Pmw2qjlr/JB9DCZfLvl4dN0duzyaMRajiTRcf6rbfPhHodPLbQqIO7dvsOMM1FyZrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=GIHpBd55;
	arc=none smtp.remote-ip=51.250.124.96
Received: from forward100a.mail.yandex.net (forward100a.mail.yandex.net [51.250.124.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392D2606A332
	for <oe-linux-nfc@lists.linux.dev>; Thu,  3 Dec 2026 16:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=GIHpBd55
Received: from mail-nwsmtp-smtp-production-main-80 (mail-nwsmtp-smtp-production-main-80.yp-c.yandex.net)
	by forward100a.mail.yandex.net (postfix) with ESMTPS id BCE6FC0446;
	Thu, 03 Dec 2026 19:23:19 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-80 with ESMTPSA id HNPiLlAb2a60-7chCTCt8;
	Thu, 03 Dec 2026 19:23:19 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796314999; bh=HuQmPG4SogDphBTuFf101vhGhf1V8OVXuHdyNxYu3dE=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=GIHpBd55q89sajRHi5HPkBLSHYgelH2LUbJ9bRmXwGbrz5coQ/PuAOnaxgJh7Tqmu
	 kzUrCBjo/b0k/NZFWs4qR0uoVJbs+32hAKb01A3YV+cVbIP1GaGdLxw0BZf4mJGpEG
	 vX4rNxfNjFPoQf9SlyfCLJZLjN3ANxaWjFRwyI20=
Authentication-Results: mail-nwsmtp-smtp-production-main-80; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: David Heidelberg <david@ixit.cz>
Cc: oe-linux-nfc@lists.linux.dev,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Subject: [PATCH] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
Date: Thu,  3 Dec 2026 19:23:15 +0300
Message-ID: <20261203162315.1152049-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

In nfcmrvl_usb_nci_send(), urb submission failure means that
nfcmrvl_tx_complete() completion handler is never called and
so context skb is never freed. Fix this leak by using kfree_skb()
on error, and adjust nfcmrvl_tx_complete() to use the convenient
consume_skb() to denote successful completion as well.

Reported-by: syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6ff33f5523299c56d363
Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/nfc/nfcmrvl/usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..3b2344f99196 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -159,7 +159,7 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	spin_unlock_irqrestore(&drv_data->txlock, flags);
 
 	kfree(urb->setup_packet);
-	kfree_skb(skb);
+	consume_skb(skb);
 }
 
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
@@ -254,6 +254,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
 	}
-- 
2.56.1

