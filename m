Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116116;
	b=ZsAW/S9fr8lCV5JTHlhu19ix1rdtTVZ6NLP1tUTreyNxqHcZyHUci/EJb45yHstiQ+s6
	 fy598BuUVLpnv6XfsJXSZzMyv9VNeFfYizuwWFXoXQQbNQPtshuUFlRtQk5nH4EkZIIFg
	 XgLUPiKrdKjV5MbYTEVhog/STMvRK7KkomBzEtcZV4/OMCmaBqyyh6Kyuw15DNie+Lqg2
	 OReW0psdBwSzLifnQPfJcNvfGXULOuSOVHZ/FlSERzRGWKmMA3Mp7/BP9/ySegWzpA2sE
	 +pEqQ8Xu+zWCj4tz1RwTnjg+XlrN49mGSLixJuwbvya97Cl+kfd4eLkEJp/j+VzTaUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2sjiDuMWnGKazthj3g1v93bzNkGjViq4fnCkvSIyt7Y=;
	b=QEb94WEst/b5AmNGxngXxIzk+Y8ti0WMwZNkb6DyBB4tGv1hGizgKch51GTkzQXSg2W5
	 Rtm4a+ObyoVi6umYHFXdzurpXYXIeqz8b6c+MbhYfwmmVEIvf7Ih6fp1JgzunZv7OSG+h
	 CH3vMnsA4h5AG+pEx3hQJNMwxTOJEVaquV9TAgiD6hYx0XNZfSjwUeqi2j4i72WOUxasg
	 LOjBlDIjO5Jw2pMY6DSN7Rjf03cKJ8ppELnZtAX+Dl/rDdayhkTY9gnflEiJPvzOLoIBf
	 M8S41Mcj6gwUNX2PKYO3yKWhp8sFsZZ4L0JXjy+35Prkd/oqL9+IUudwldaBHLDw1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIDbXN2G;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABE4606A31A
	for <oe-linux-nfc@lists.linux.dev>; Tue,  1 Dec 2026 09:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIDbXN2G
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso19320913c88.0
        for <oe-linux-nfc@lists.linux.dev>; Tue, 01 Dec 2026 01:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116115; x=1796720915; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2sjiDuMWnGKazthj3g1v93bzNkGjViq4fnCkvSIyt7Y=;
        b=NIDbXN2GPKwjufQtd/xXNDmzWRvL9vsdsyXOzRtGuWIbOHVg48OEwassQDzDohVwFN
         P28+E99FBIw1n4plYLBbtKFfShEWB6rbV3Ek21710o8GkpnRqn4i8km/Gh722AzDOQ5s
         TDt4ISy132RouRuB7UMEW9gopSJ3y2ur+nZXmQMqVHse7G9Qu20c8fRyE2Vq+fGEB3JQ
         8+FxJgXlVv8iPyqgr/ulEDQ+PIOutmzbTW44xKG1fmAV0TXyYwgmw7ANiQt59HFg8VOC
         0vfsV7S8PeycMfN2jSyQOgGseU/zV8JXooN/S17ozYuPxjCpQa5X+4R/0vWidsyZ9BYS
         JlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116115; x=1796720915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2sjiDuMWnGKazthj3g1v93bzNkGjViq4fnCkvSIyt7Y=;
        b=L8SXnHT2g2b7SXHJpW+hEtwFJPgXvlhCwYD6Kfz0AjTlDytktLedf5vCmGZITjo6vK
         3ACasGFrDCe13Y2nfsyjVW5VPlcmmhDhiGP6mcslfNUAXU53o9gI8VFlAAZAF6aGfnjm
         3RN9WsSm/QNBX7i24Q9QuA6zNYPzvqWRn8Jsfpv8Lc/5c+4kWnox9Nc4pvDIq6IUZQa2
         Xz4EA2gIKAXWk8BUi63mBt83g2qyKebJSdEf11Kv8XOyrfEkxt0+iKJmnG6Sxo0GhM/3
         MF6i/kyCFgj+aZ4TCelKJg+K57kcYHgay4auFmuLq8/n0Ooh+FiNaQqdJTqShHJDKzdJ
         zPCA==
X-Gm-Message-State: APuU4Z++kzHj9F0DBuGsv/SBdawKD8UCXpgiOYerT2K+28eIMDrJMqs0
	pPTQNkDG7G0rteEfAk3emIVRbWIKHMDrFyvceX8ay4FSM4F144WDKZBC
X-Gm-Gg: AZFdTZfMn7xwkUuxQw3IgQduTQw2qaWEdV4boUZ6jdsuyZcIJE7UoCx0bMZ9pFdW7mP
	NQKHrndWX/IHMTtbXXoTxh0+I5sMxVgx/zTaBUyfezajC2OlczeoEQ2cC7pSlw0QWo8j0rfi1xd
	c5LZTmbANIUQ7UqXjny9h4/YrwcFZ5KlfwWKaEp5pBW03wPU8RlbSOpUsmSRxjCBYVlmFXc+/sn
	on5IBnwMkD6Fe5BulsXZuQF85yrRY0YxxQ878r7AAOllwTVJTrWzvyoP6sfeuP3DjO9zcTX3Qg0
	0KLeOZ1QegbNIvvZMwPmknbPsxCl+kuFyCbcGJQl5cyca+sVOCtjL7kN4JFvfb1Iw+imwzAn5uO
	O/AqwwkhWZte6m1Hgcna1G61dQ8ai6XHAHaJkc4886w3548u73fvTOSE0kXBtgG9AbWUZGOmZJw
	qRArw4ghV9V675i3ogFMBsdtJOh8S/+ywOUlsN/2RcG+buYjkwUVM2m+wMyLJEkWtp9m+Fc3VwO
	rI37zhGlWAVJ0SrJpTX3z45lld6OOtOCP6YkMg1qOOwQqWuWvWlct49qTpThjuIbHR/p58OLpKc
	wDlVrz9/sjNv+sdTJNUI0YJ5nEWVsdftTcF7woNX7EbjuTvo2SyjNg==
X-Received: by 2002:a05:7022:b0c8:b0:1b2:6855:998a with SMTP id a92af1059eb24-1b556911007mr31348375c88.34.1796116114616;
        Tue, 01 Dec 2026 01:08:34 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm79974422c88.4.2026.12.01.01.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:08:34 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: oe-linux-nfc@lists.linux.dev
Subject: [PATCH] nfc: pn533: fix frame length check in pn532_uart_rx_is_frame()
Date: Tue,  1 Dec 2026 17:08:31 +0800
Message-Id: <20261201090831.3657828-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pn532_uart_rx_is_frame() compares the frame size with skb->len, which
also counts the i bytes before the frame. So a frame after stray bytes
is passed on before it is complete. pn533_recv_frame() then checks bytes
that were never received and rejects the frame. After enough stray
bytes, an out-of-spec extended length can make it read past the skb
allocation.

Compare the frame size with skb->len - i. Read the extended length only
after the extended header is complete.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: c656aa4c27b1 ("nfc: pn533: add UART phy driver")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/nfc/pn533/uart.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/nfc/pn533/uart.c b/drivers/nfc/pn533/uart.c
index 83c1ccda0af6..c0f346f49aaa 100644
--- a/drivers/nfc/pn533/uart.c
+++ b/drivers/nfc/pn533/uart.c
@@ -169,7 +169,7 @@ static int pn532_uart_rx_is_frame(struct sk_buff *skb)
 			break;
 		case PN533_FRAME_DATALEN_ERROR:
 			if ((std->datalen_checksum == 0xff) &&
-					(skb->len >=
+					(skb->len - i >=
 					 PN533_STD_ERROR_FRAME_SIZE)) {
 				skb_pull(skb, i);
 				return 1;
@@ -177,9 +177,12 @@ static int pn532_uart_rx_is_frame(struct sk_buff *skb)
 
 			break;
 		case PN533_FRAME_DATALEN_EXTENDED:
+			if (skb->len - i < sizeof(struct pn533_ext_frame))
+				break;
+
 			ext = (struct pn533_ext_frame *)&skb->data[i];
 			frame_len = be16_to_cpu(ext->datalen);
-			if (skb->len >= frame_len +
+			if (skb->len - i >= frame_len +
 					sizeof(struct pn533_ext_frame) +
 					2 /* CKS + Postamble */) {
 				skb_pull(skb, i);
@@ -189,7 +192,7 @@ static int pn532_uart_rx_is_frame(struct sk_buff *skb)
 			break;
 		default: /* normal information frame */
 			frame_len = std->datalen;
-			if (skb->len >= frame_len +
+			if (skb->len - i >= frame_len +
 					sizeof(struct pn533_std_frame) +
 					2 /* CKS + Postamble */) {
 				skb_pull(skb, i);
-- 
2.34.1

