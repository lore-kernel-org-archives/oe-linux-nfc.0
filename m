Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855564;
	b=gDGbumylO2vdxADlCHOHBovpkh7dBsinaFfJxjHNr2Pn8J0Zu4XbMxyOQA/f4ELFSiFl
	 O2RWzYRtnHNTOUO8yf/nd+Ap2cRkVucNEsCEJAoedj4x0cnWkyDpYIPAeN3KMqedI1Bj8
	 cuA/HCFTHomO5rB92nVOycwkXLJdUR7Gk+z2pEWd8w7Lkwl2m3xg/8emxEYbVo9V/KamS
	 KPAHdUS67+H16cVZTtnfyXTygpXJMUVQ/QdMVnXckX97VDRMGVdkOPVoXX8GJm+4nNaFk
	 rUZZr3OKFQ1qHlTK7G9CiGaIj8OiNjHSjH+J4oWUkgV8s4UUy6t9msX167AR+iRmHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
	b=HmSm2z/cqWramPdUQCXIoN5v/yOJMhGQdXtHDPlsOM0/08R+bnkmpS1q25Xn8dPPBEno
	 YpRLs0gb6x2GabfY9xub5Ecm1ihWzojneJ5J/7YHl6kDVZWsafEYZjuyG5m4T1q5aJpsP
	 NXlIKSJ3wzS/dkU06UI40APvaBa3ECA+0wbBnlsfobYZpLItp+KwTrp5VjkglomVLoOW4
	 UalzRVUv7RB67cMaIU8rCdC8vRXPSHc0NHleHte8zt6JcgdBB1WkWOmgc62GASvhbATxJ
	 dH7ZhUwGv2+2B+vo9Q9TWfk1E4dtHX6brU3Ew5OE4b5BMC7Fay9uzpEkMQvL5X1J8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5bWGyQV;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50673606A330
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 22:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50673606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5bWGyQV
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso1220338e87.2
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 14:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855562; x=1797460362; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=Z5bWGyQVcv+6CBIsisDqriogcBCFpzsis0lzTmo3dSgUN6AJvRjGi1sb4u9UGK4hbA
         RysgotVbsyLAWfvrMXVkzF5LY015EIIR/UsKOHhi+C11bktLAKwCfV16IzpBh+lj0ry2
         QkcB106rzB+CLFWc1HIjEhtVccTSbesPh0bfWjIuAn86YC5pbHSS47Oh7ij22Yq241Fh
         ruQ8koh6wfa8h7VSkMmGUN+6qg8xGQTJpBdkorjDMD3aplk0Mra1v2I+bJkrXs0JFkvX
         1tebFnVtTxlmB0K3rI/wk5Eb3OCrZoX2yC4+AuVawvBgypc+H/PzneOUsM2A7nN1S0T7
         fz7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855562; x=1797460362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=ggbHr4ZaXzKOCUcM5AIphoneReQSqqZsi4VYen/36DkIeShpkZnSbH2++jXbvdCrRS
         CSi6vMbkJGSTfDSedvjlg6RJ4dvY6c/9N9BB0mD1X1+VQ/9OLgtCbnjsKirjDpiaChzl
         o136UTQdhXmTjq+1Neo7Om5wKKjAkH8F7P8U0DImoQQpkdRR+ZoVO5E3Afjhn0aCNhbx
         bcHG6RX2pmVOuRHSBF/PES2CRCjfyKiz1qe9tqSJi+sKmL0pEYGI0bN1ORAPG57tWG6+
         1FiY2XKoO6wqZ3l1TtOD/UA5ZtGrr5Wj+3lZHAbW5qpHOEDMoyYHwzuP3iHxPSWIPEfW
         nRsQ==
X-Gm-Message-State: AB4q+uEBm9LkfBHeWd5LMBK+E/8pgRngcZCSZWHB8KEYGHJeLttWGO7M
	7tMYk5p90rfME6RSnT6kwoBIYbjDcwQu/A1IpPvC1fooiDrBjF3hqCo=
X-Gm-Gg: AZFdTZf4aXTSGOkX2ZcpdMr7bkAv4zHZzfzfmOnni4YyrBWUrh496Phz8swCRpf4IUf
	jmUY+h8NzSgVMF7KbCTqP2xzf27VmfgRQ72cWSEVQjB15Ch5gRKbRqFnMO+ne0fXId75vTocSIJ
	ykfDq94VWjYNv9bl+ZIaHBZeycuDX+TcpyTbPMl5rsheTwOTQlAJF7Zu3QibnhWSxKiSopBzV/I
	69VAP3Xy0+WX+sWTlMRkBibLy/n5itxr3IKW6iAzsnPPCOQFVYwwqZn+A7CYqlrCJh+JYf3WSti
	3zP2sfRvEPN0H4Kgl55F/g+nfSEgLRp3sSmfBb1JVUozCi1lx/Rq5aDzemdtwzz365/jUPJf94A
	7pLXNKxlo7NqJD0CD3uiMUm86r27rHH4lifwH7mV3HNR/D2OMeEt7mxJpqv2RX+VFfr2MM1kZg9
	P/XRNh6OQ28F2HJImReMtzs/BGOg/NIRWGU2VCDn1A2eanscq0hFyvOcr/12bg4gVgRR3rvNaDa
	vaWer0aglEXHuPefrZSN80EUEg+n3yfKt+iJgtYC3keHV4mL+Wqw4ixMIPt6ZiSH6dGC/g5K1X6
	z120rG1WnpkrFWONIx4Z/npKn7yjGWWUBds+JXBpwa2X4lWXm8n9Cg==
X-Received: by 2002:a05:6512:304a:b0:5c1:4a42:fb17 with SMTP id 2adb3069b0e04-5c3b4c1b405mr963272e87.59.1796855562452;
        Wed, 09 Dec 2026 14:32:42 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:18 +0200
Subject: [PATCH net-next v4 2/2] nfc: s3fwrn5: i2c: Enable the supplies
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

Get and enable the optional supplies before the enable GPIO is
driven. Boards that switch one of these supplies from the SoC, like
the PVDD supply on the Samsung Galaxy M52 5G, no longer have to mark
the regulator always-on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 drivers/nfc/s3fwrn5/i2c.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nfc/s3fwrn5/i2c.c b/drivers/nfc/s3fwrn5/i2c.c
index 783c87425..c13cfab8b 100644
--- a/drivers/nfc/s3fwrn5/i2c.c
+++ b/drivers/nfc/s3fwrn5/i2c.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
 
 #include <net/nfc/nfc.h>
 
@@ -144,9 +145,14 @@ static irqreturn_t s3fwrn5_i2c_irq_thread_fn(int irq, void *phy_id)
 	return IRQ_HANDLED;
 }
 
+static const char * const s3fwrn5_i2c_supplies[] = {
+	"vbat", "pvdd", "avdd", "dvdd", "pllvdd", "tvdd",
+};
+
 static int s3fwrn5_i2c_probe(struct i2c_client *client)
 {
 	struct s3fwrn5_i2c_phy *phy;
+	unsigned int i;
 	int ret;
 
 	phy = devm_kzalloc_obj(&client->dev, *phy);
@@ -160,6 +166,16 @@ static int s3fwrn5_i2c_probe(struct i2c_client *client)
 	phy->i2c_dev = client;
 	i2c_set_clientdata(client, phy);
 
+	/* The chip has to be powered before EN is driven */
+	for (i = 0; i < ARRAY_SIZE(s3fwrn5_i2c_supplies); i++) {
+		ret = devm_regulator_get_enable_optional(&client->dev,
+							 s3fwrn5_i2c_supplies[i]);
+		if (ret && ret != -ENODEV)
+			return dev_err_probe(&client->dev, ret,
+					     "failed to enable %s supply\n",
+					     s3fwrn5_i2c_supplies[i]);
+	}
+
 	phy->common.gpio_en = devm_gpiod_get(&client->dev, "en", GPIOD_OUT_HIGH);
 	if (IS_ERR(phy->common.gpio_en))
 		return PTR_ERR(phy->common.gpio_en);

-- 
2.53.0

