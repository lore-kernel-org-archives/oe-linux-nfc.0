Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852324;
	b=1PhwrPXWyBtD04/4i2dhFcOmkE339EN+bUMHz1C3iSvXDvqinZOpN6HI6caz4LvidXK2
	 3MJs+di8UWscMC93pD6RxBzZY3JdlSSDpgC2qQSveptDByilk5R5VmjWhRFz7v4MC02w3
	 GuvYAZzjx90BjIGV5rvDp/u3szl338M8T6g/4djZXSh4/QFgkW8OJCcLCo3F0Cj73PbKC
	 x7BPbODOyes3SBukW/fbW1lKtjznAL8q6K7mPSdAXH2TPl4OZlcLh91OfiWFBwyrU7FmS
	 BUzb0t7rzYg8ipnv9YJcE0cTqBEI59o0IBbyCpYi/vfCcMusmKmG18MaA8UtecXHQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
	b=zAhBdqgmwJdv803Py6FuvjgTzPbUOPQNcvegdcqMe6QuLsPx7Gzj+mfGj3C+FNYzSBIF
	 8DR5tW0gdLUfDs4/B4WC05MDY1bD6ld+l25EcQoOuNRJV2iGac+8gjjhWNJWzIYEl7+Ie
	 W6UveVdOSj1L+G7E3tlyb1psRZIIfYd8KCgWKRdp5pMnDUe5UqQpLhtpABCAXRJWzkP/U
	 u8Jq22CXAIQNY91GitF4KYJyEShZOwuB/9tojkQpct+uvoXkNYzsMTS6n91hrC5tAEGXt
	 AqsP/vmFwKAGNS2cvUAVPObfCpMqqqJdUfTktqTdhcVPyFaO3U1NBMpYoc9szbJr9Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JAXZNYmA;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D89606A31A
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 21:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JAXZNYmA
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so121809f8f.0
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 13:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852322; x=1797457122; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
        b=JAXZNYmA9vGBWEuseGiMkQHs4eheaqfNTOIUOR22ofWO5OAxw05sEph4+lJh9uSa1l
         uDXNhvL0PVMgsT4wGsUhMDnkg3zU8z/Gr9ElrHBsC2fV9oq4zlDT9oCjLhYOTFjyqgE5
         2nn+tsQlJKTyqHis3mGCkecVRIkqURJmZFWCQCRg932zEYq/jVsM2fIsXYFcXhOuvBYx
         vLf9OO6JHLP02Zh1pwn2XlUxZQbZokXoLk4rGtX3Rw/N3syIhYIvNN63fynzz2c8b/SG
         +2UXT1k92Ob6OHpqihZJfZdGjzzpLwbloZn/BBmnf0ciywHX9Aj15Rc03FQgA2ay+jPP
         YlFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852322; x=1797457122;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
        b=gaHWafNhkbDnNVcbicf7gmnxmfaQw8yyzD2veB0cZJ+WDBFoeQ74z+qgkMTJuLf92Z
         s8+CljF9dCjUPJhjZ9Ekgp+isST9I9Q/QHqI5rXJyS4qvi0xSoXFMTe8z8G9KcQfe6BB
         Dky7Zj6/JoJIbD/PxsDFzxT/FrQie0DoGfwvn8ZOJ/1VwkYLprh9KnNaETn8eDjBahFz
         eIfmqJm1bGmpwr0FluNbXEr+qEP+t/b7v7OnxRqnw17KTih9+gENT1hXsyNfpvVXAvbf
         uMTZGVtQNaR4J9o1isaVwvxhyF+EVKRhjrLK80Y6kzQcJlhklEh7RVViaikoGDKYhKjv
         qIgg==
X-Forwarded-Encrypted: i=1; AL+hErGtlI0z4qSFx3z8IcVspMtj3CkvgVi9vo867QJ2mszeFXQBixJXMmsUG99cOjW49S+2BFqW4CJ6JKswVu8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8HKPsBimEciHu7OIyorF/iKLC2++pE21/wgcEJm0lnGynzVrp8
	1BQyDUgPoO+XTidsunKy/fd1kxfx+HeUeCADx7XNjSiur0A7J1ebXS821vRSRwFy
X-Gm-Gg: AZFdTZcDxBuE67z3QTfgwkNtdq55rSkBMGH5fKW29pVd0aZQJLoMWiiYzeRo/ssxZbS
	kDL8jP+Vlnc7GDM8GIjL5d+iNllxFX2f6n+e4Lwl7EmJ7eWnl5t0JjvqKEShTn8aenV71bmRcYz
	NpRIODtKkC01aoDZGWLZpi5+OTgkakY8jjWBsepaKZDv/vnMXbCr/mD4S6iHEl1+g+tAsALq+Ii
	uTtAAkd5HAmcZbP4PQH1OiNHafFlfwT4vqAe+dcFS13ZqJtI3dqIEqXsVMRIhxeAc4XEjQgrHqP
	aaIkp8Vr7PP/BF36BSb2ZnNzjdKNnKZgFYuICjuLkj7lzkER812FjtGIDaSjql2sPju4TKmFJ+0
	3Aj0q17bzIKdpKYTR1ZpDZ2ZwmqA/udat8F+k9Q13eoxXRn9aLAh//UcXcBQbSRf3FM6hUDTMDR
	Ktemc3Co25T88yohUP4D8pJeKRib5N6qBtNzgOscVoj+RfiWnmCgyupQBum1rPF28dxfW+BIGfk
	/j7bR7Q2rD0EDWGSxLgPE6hTRrSj7lJhNFpfrW3yArulRR6YiyOUlRwkfBOvGSjGeW592fSsVAN
	5lOqqE5njf6Z+X3ViT0yRLEp8TbfSXqdG+Hw58UiNKi6aR3fFERVUWyeFlUsv+4WiaqBQjHAWSe
	dMZY=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr40781685e9.2.1796852322527;
        Wed, 09 Dec 2026 13:38:42 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:68f2:6f42:948e:cabc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a036d0asm15383665e9.15.2026.12.09.13.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 13:38:42 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Thu, 10 Dec 2026 00:38:40 +0300
Message-ID: <20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in drv_data->flags. NFCMRVL_NCI_RUNNING is a priv->flags bit, set and
cleared by nfcmrvl_nci_open() and nfcmrvl_nci_close(). In
drv_data->flags, bit 1 is NFCMRVL_USB_BULK_RUNNING, so both checks
really test whether the bulk URBs are running.

The two bits differ when nfcmrvl_submit_bulk_urb() fails in
nfcmrvl_resume(): BULK_RUNNING is cleared, but the NCI device stays
open. On the next resume, the check jumps to done and skips
nfcmrvl_play_deferred(), so TX URBs deferred during suspend stay on the
anchor until the device is closed.

Test the bit in drv_data->priv->flags, as btusb does with HCI_RUNNING
in hdev->flags. nfcmrvl_bulk_complete() already dereferences
drv_data->priv for received data, and probe sets drv_data->priv before
usb_set_intfdata(), so nfcmrvl_resume() always sees it set.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
This is independent of "nfc: nfcmrvl: free skb of deferred TX URBs" v2:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
The two patches apply in either order.

 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..f29fa4ba6c3f 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -406,7 +406,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0

