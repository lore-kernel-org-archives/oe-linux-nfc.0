Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625207;
	b=uazwzoGEsU5tGHpGSQQQA2l/EqK/iOy7pnhoaSYhj7eDbKVfXs9KcvfIh2bKJaaDGb2p
	 XK8kje/88EcLubiA65yoj6r645VWOeEN9iinKU3YcqJFcAtj9jzsTjd7djyhrGnHHMbvL
	 sBP4yXm227bQyn7JZwMRnqgfJwDHqyedLFVafHG7gr82TJae5olQ1QQ0572ekEWrStAJN
	 FURbA9P7go5HT+cjdtvB2yT+Pqy1R/AWHiXk70SPO7daM5Z0XD80q+1/pEav+QLi3k++B
	 vtkdF6PWcuVxQpRA02mZeC6NUHXajR8N7TXpWb6TrDqaYQbU4TsyiHDGHX9fh9kqxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
	b=FVG3XDaJLn2nlIPyseNKfEnzqtH45ztlLLzvMQKG1M5SRbkTwlBO932VGGD7YOOXNLOY
	 L5+vnesFZ0YSbinAzOZqrA0qRbuOE3AWySMqeK37NW8GnrhWr4iAHAz6Vo9LHry+G0oiV
	 VDeKvVQGw0B6XICMtRncDABAs71z1SwO351LMqJ+4IWZAQ6kORMpUwES+SFWQufASNFxw
	 TIOV7wlVUL4FcOHM2lT/U1QOlw1weQS+AIJpdJ1LYVHVjrYZGczZZ+nI8uWAHXn9ZAhoQ
	 jIZUBy3fvGBOI8rp/WMQjM9wkvfJoaAX01U51doln3IQuqk9imdw55soBqHrR+JINpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/QRgJ17";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E337606A332
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E337606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/QRgJ17
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1161622f8f.2
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625205; x=1798230005; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=y/QRgJ17PDYmYjPvH+lYXuzOalw2wzSmdvkX8QxdCgrH+1B1YxST9J9kh8ZQf7NWeX
         CHfL/sDKjBJPVTa6XUScTtlGfzHwt+WE5DYKy+AWeHwmej8dExJEbBSMk+b/VZDbw98L
         hvis0NcEKpgxXP8/grA96w7TNIbY1+hEm4Mz9rE5a2MMkkklDkG4xeJONyFiomxNqsb2
         4qQc8iS+LLZgTJ1nw/fLbMnwihHRTy7M1peeNuJ1Nm692o8D0gLBTMJS/U8WZXdCafUD
         1+RHMcGo4v3tu9Q+jbCTiPQzfFs/nr4qF3fsajzTKotybV0vIJWjnH/O6tnWDEq5yQwK
         D3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625205; x=1798230005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nv7ZQNBK3Xm4vivkz7tbIr1WSSAKBmftSmlsTG1CuW0=;
        b=qB/5tlVTwL77YuUNXq5yGS9R++X+hVBzosbkVvu4L4Gq+XjclXJcYEUvIXjRYF3HVL
         9+vYQrVCkbAXOD3UEKuVHUpPNKAe/pmHS2JQ8/DEd2jpgaayGSoGeV0aBjTo8ykInv6k
         ZqZtJ9CZmq1Lf2a0FmBtm1eeg0kWTrfsKDEMCGFAOm1uq7SIyaPXA291XhhorUgt1h3C
         9SzfyaTLAuOL0wer66++hGyJPr3Y0Xy0wL1FyWHmraLZlS1NYVQYXkuYDs7pHWFKGn/L
         EuTzHOlwFOBp1zQH5ugfeCanYZeV9pYaSrwNxtPF7OV9Cwb0hZW7y5pxx576WKcjOmmo
         sFcg==
X-Forwarded-Encrypted: i=1; AL+hErG++DDXgEiMyBGAgD2tk6FfI8YzNC0duyc0/15AqXETi9wE+4F5vToLCTfo20yGrnhVQtVloEajVeAyvxg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGigCzKlIWuCh447iJzDYzLQm2h2N3ngVcpfDLAB5Pdaxg/tusJ
	6bk+iTIYeREX3wcCyB5z9oQWk4ZBdDxD74SE4niF9X7vKeR+nL7+1tbf
X-Gm-Gg: AZFdTZcAgfV4nTD9iozVxhCbP7oqf2TWmqaacqK05X/gcWQIThSzfg/Jl3+Li5zZYBR
	cUeRdkn9WczuuRy4De1CIjAIXJpC4188WaFc2EOpfxyphqxERHQJTQPs8ZI3uermstjr4wQ94Nw
	bBLgyPCTD1bH61t3MGgkcKrsUeuq7Q4FjoCzVdWvGRagVW3dcAGz4HXtXIC3Kol2/3qRYMA0Ubk
	06Obh7HJkt5vVKJLKUVbJU3JXZkUusTZqm1YJc1YayEj6xQ18DgJ8Fcveqs6nWtuTRGoZr0AxoU
	f2fnzCJbBnsQ6mGp3FTdcNmhlwoakV8gD0GJxIPd2k05iQ3p3DhQhGyOGXgXpXZA8NTcfrowOfJ
	EgcMxcSk4yrbg3MwPgyaSlBAINCMrSKOg0bMtjDXMF7Ug+lbJ5T+pWWp5V5Fy3hgTAuTyHRtQnr
	8VZY6q4jLNsu9q0+C+8N4WiWBBnYnA8ArzNDT/fbaLnI0g3LKpNiT/j3VWFQwb0qSdDDK5ZjEqF
	dRCT0I7bs+tpxrRnSQUD6dW6RJhhWXJrzZLyYuWg3akbQt2rRn45x7J6jvJ2p5CLITVANdOsgSD
	QNyo3lhzRrtanS23Ir5HDr1lGGkLB09Iev+nH0bxZE36s7SwH768Fr6By8Kximi1FICryKtsJq7
	awncAtRNYKK8YBzy6
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr12203232f8f.30.1797625204491;
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:20:04 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 5/5] Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
Date: Fri, 18 Dec 2026 20:19:27 +0000
Message-ID: <20261218201927.1956829-6-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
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

The ACL, SCO and ISO receive handlers all pass sizeof(*hdr) to
skb_pull_data() and assign the result to hdr. Use the typed helper
to couple the size of the pull to the type of the returned pointer.
Keep the existing handling of short packets in each path.

OpenAI Codex selected these three Bluetooth callers and drafted the
changes and changelog.

Suggested-by: Kees Cook <kees@kernel.org>
Link: https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 net/bluetooth/hci_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9a..3c5516fdd 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -4086,7 +4086,7 @@ static void hci_acldata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ACL packet too small");
 		kfree_skb(skb);
@@ -4118,7 +4118,7 @@ static void hci_scodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "SCO packet too small");
 		kfree_skb(skb);
@@ -4151,7 +4151,7 @@ static void hci_isodata_packet(struct hci_dev *hdev, struct sk_buff *skb)
 	__u16 handle, flags;
 	int err;
 
-	hdr = skb_pull_data(skb, sizeof(*hdr));
+	hdr = skb_pull_linear_obj(skb, *hdr);
 	if (!hdr) {
 		bt_dev_err(hdev, "ISO packet too small");
 		kfree_skb(skb);
-- 
2.53.0

