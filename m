Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359758;
	b=Q3GSig/L1jDdJNQJ8zYtLoBoT96B6sLnuRaJLSl0F1FmCqBbQPpqu1hyLnAQZlMo6/23
	 LqDJAT+4SlTc2/x7jeIXdw5aXJKimCrvClP+2voAkEYJ9k3FlJGRvWL8UNOm1RoOMZoOw
	 0tTLizlrEVp3phpxy62AFnIAu/6L1hXh0FXcM/zpr+QLmvS7FVDrAnVtAmOB1dVgkzYBy
	 kac9Fwc4AJ72+mJ7cQrU0aQOvuTbmy7ilbiy5eqh/VIGJh/97d60EvTuutl0umYQRlybc
	 osx5RHWvZuM84mdAxYSrpzVFvgbjsGBbkUJH6A19hyQwRGdV5VTVAEJ93HxtNSioHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
	b=r9IUFQ7fIIWTe1kl7z8ZjsZg0Tp71DHqFJHjZw3sSy4WDQWpPLG64c5wZp4dZdU00IXU
	 V9L5qVhr3EGpI0tfHQZs3yLokuxxxXXQioEyNQlRvSBxGIsZ0OakV3OH1fY+t7RiUr0+e
	 MxrCIvZXCTxuWLNa26TlMi6cNOvWcr9cd88byiRETKqrXVaeGx1lUllOMLOJ4tG76qddz
	 j0VoX3UpuKIYT46qnxaAbLs4TSPN61lmCf0NHSv0XFhJkUS0+mK6U24vxAVtC/OGCwbMm
	 wUsFUo5Z7yDbSng8t5lF421tPp0g51vF6pvonpQ7z4SPYiY6yva7IZ4JTMqtM//a5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDPSWLk7;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAA2606A31F
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDPSWLk7
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1713891a12.3
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 00:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359758; x=1798964558; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
        b=EDPSWLk7g19cjlnQz+EnNUbPatBOH8eXzf3GjQBa1PBksV9iVTqSa8xevSBmTPlspJ
         b2kwBNVYWXMhmWok6y53bz/7HsceqFQpnttkpWneSJyV6XujGWJmzjeMZV/tIKllKOps
         hN2TeGuNugwI31id2Mki5bOcW3JaPE4dETfxFQlwhuhysChf3RC8aLb90SRaV2XTJErj
         +baopQwlaWEY5Y8PJnzf5l+q0G0/KeEDFke1/9llpG0hUYOTF/2nJDlZk95/mtzF2uPT
         pubSPFjIcJ1miBjQrmq6xWQE2h3yB8QsoLnorphdj7mGZqMqXxD7BsNOVhPpXHdQyNZo
         CkPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359758; x=1798964558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
        b=wUyl6GceaPNriNMUxlSAiV3V6RhVSHPJUARh/yNRgR8Fz80ldadiapFDV+03u151Q7
         rbib1SttiGtlf+D8tGgXfI9Nwg4VnShRnI9J6e3mgrOstT3dfk9JWFx8JBMQJZpDgJ1X
         5Wn8ckuNCZiXNgK8Sf359+Ik/6GqdzvnFab4MeGCzTlmICds5VmhQMBU1f1h4R06mBgR
         verSQWWHn2+c0zuEo0ymB5qNbklcRRBYmsa7CQDg41fJX0vu3ChaQ0laIxOnbKuXdXmc
         8lRcQYXakM8/n21YtduJbcjL0n4gps1yHAl56tM+ovIxm/CBJWYFI2SZi6afbWEq1om5
         +ohA==
X-Forwarded-Encrypted: i=1; AL+hErHKYkoDFX/YwPTO7Sg4sOao/GAdRBeCEXDtSjRjz8qKUKxM8Yb02yi6yMcauHQOUWbMfujwSPgS8B5kbuQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/gl2oPEJKAmiGzlZs4FJNNrVeOgX192rv0uLPmFEEUG3I1vqw
	awegxC4/QKPWvSB3ExFL2FyF+o83Noyfza7cbRXPMrIVxrIsnPxC64A5
X-Gm-Gg: AZFdTZfGDgoLuY63173do1H39Q17VU/BkEeLPn+CGcv1oloRJrKNIS2gZX1xEXPo2dO
	13fCHbm4UhnkJETXh5CKl7z1RqUCtPzZKMDNwvbwTtjwcePGp8MoLKgoZgd6DFG18MN86co47nW
	al/PeAglUP87tFcPG31mSiDRnVeq9pyyAZL21Nhc5QxXHKkrnh7p7Ht/mtU14NC+NuP4WqO/5VU
	6obNkrAl4IZJjUtM2b9O9sLxs6zD8+Fv1Yp5A2am7IUU7vNSat6rqoHwrEyzMtwK/LwQ1RzPpUX
	C0XPXe36c/76y9spieHa4YWniHvdF3pAh0fXUYNYw7bNfkzXncvptk7LlDlfElrwPX//o3M82Ec
	Ccz2l8j1DG8WwXbfwY/flW0BAGD/zrq44t99AYxJoJ0YXot5PytwijLWhqQCqF+VWK9f7izlEuN
	fd9giBFupCLkRhK5sLEvFfkFCvE49oVMbuqrQbBU/fpxkGMyGPxSKv4lZ5oJ416wEI1Gw/Q1dRi
	Vn5+0afdROb5L/hDq4cvkac3M40SMSQWd2kpsyTK5AINQhWiizGaX8HSxilRPvkKV4LbJYItP+0
	+UwOvQ2KMrNM1n4yn8JSOLbD7idX5L8D78PNPJrZ//PDtw==
X-Received: by 2002:a05:6a21:2c17:b0:41e:a0c0:1235 with SMTP id adf61e73a8af0-430dd516f38mr14247708637.49.1798359757532;
        Sun, 27 Dec 2026 00:22:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm1668707a12.28.2026.12.27.00.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:22:37 -0800 (PST)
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
Subject: [PATCH net 1/2] nfc: nci: validate payload length in core response handlers
Date: Sun, 27 Dec 2026 15:22:28 +0700
Message-Id: <20261227082229.4072512-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nci_valid_size() only checks that an NCI response packet has at least
1 byte of payload, not that the payload covers the per-opcode response
structure:

- nci_core_reset_rsp_packet() reads the 3-byte struct
  nci_core_reset_rsp whenever skb->len != 1 (e.g. skb->len == 2),
  reading uninitialized memory past the payload.
- nci_core_conn_create_rsp_packet() casts skb->data to the 4-byte
  struct nci_core_conn_create_rsp when status == NCI_STATUS_OK without
  checking skb_headlen(skb) < sizeof(*rsp).

Check skb_headlen(skb) < sizeof(*rsp) before reading the response
fields and complete the pending request with NCI_STATUS_SYNTAX_ERROR
on truncated responses.

Verified with KMSAN over /dev/virtual_nci: a truncated 2-byte
CORE_RESET_RSP triggers BUG: KMSAN: uninit-value before the fix and
fails cleanly with -EPROTO after.

Fixes: 6a2968aaf50c ("NFC: basic NCI protocol implementation")
Fixes: 4aeee6871e8c ("NFC: nci: Add dynamic logical connections support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/rsp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c94237f..845d00a3d402 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -34,6 +34,10 @@ static void nci_core_reset_rsp_packet(struct nci_dev *ndev,
 
 	/* Handle NCI 1.x ver */
 	if (skb->len != 1) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			nci_req_complete(ndev, NCI_STATUS_SYNTAX_ERROR);
+			return;
+		}
 		if (rsp->status == NCI_STATUS_OK) {
 			ndev->nci_ver = rsp->nci_ver;
 			pr_debug("nci_ver 0x%x, config_status 0x%x\n",
@@ -311,6 +315,10 @@ static void nci_core_conn_create_rsp_packet(struct nci_dev *ndev,
 	pr_debug("status 0x%x\n", status);
 
 	if (status == NCI_STATUS_OK) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			status = NCI_STATUS_SYNTAX_ERROR;
+			goto exit;
+		}
 		rsp = (struct nci_core_conn_create_rsp *)skb->data;
 
 		conn_info = devm_kzalloc_obj(&ndev->nfc_dev->dev, *conn_info);
-- 
2.25.1

