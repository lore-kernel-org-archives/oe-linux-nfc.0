Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855558;
	b=bnbRjWpOVJk5ur1o3r3vRJs+a4OpwVjlS06XcuaUbxZ4qRx9bEf8DIM9swnw6GnWfTEu
	 5DuOBz1LjlJawlBu0B6Y8O9b4KOE+NIPDUsFWP4d5Jte9EHcG6aHJPl9x98J2J2sx5q+o
	 Fz0nEPbVROwWMoySG8hxPLPswQRa/eVbZxrjKT9V3SHv6GiZfyq8PM/1f22QgWHmGrasO
	 Eo7Dac//sfqOBI5HekpVzC4wAhEKdQ0Ko83J2WaggPXBo/o3TTMCF9L3ay1SzcQTMZsnR
	 jzX91fXmm4zuC/X+BsZwQVnFz5WNUnmx47mzEdWSJdx+xe1FNeYCTvoH1TG8woVwBbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
	b=twyBTC7TEMh37YlrAXVe7eXm9AySH/8FjjvGUbDfjLUIoaqoiBK61d3JgrhcotxsoYwY
	 713ETSpYXIVNrIqjQmBr8pGY398CAMZARtg+PYM/l6zEchst2W2+w7yLdEFukE/3WE0Bj
	 Yc8kHwQkdHuNayn5Surm7iFxfu7Tna75pccfDPWy7LgkP2CZ6PWS07SpSltkIR6MUMwrS
	 gsmFouPWM1WhyT3GuDorytGFMzrAoq6viYAivAdTWArnyllGGUFFop4pvy58FIFasttkv
	 CvXUfQZlqmvGWMRp39fv1bzRHB3STwBmPMWRsYavlUvCIiB7/F/PlAfpOLuaw+CFDig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kA5j9eSa;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725B1606A323
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 22:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725B1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kA5j9eSa
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so426279e87.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 14:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855557; x=1797460357; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=kA5j9eSaJqNyPdvi4+NOP0qdapFz3y4PYYiHjorjwhzUe+5A6HkywzzWpHaYWPUeOG
         LNbkJK5QOPGp70C63GWClGgkw0RP8jvnrdEVMQTV6mnGqAnr37pabMeVUCZsF2z745p+
         3I8HGly153EIbnbqJJClLUJq6ax9Bm/KXpAYB4XbLki49U84xunvV0qFQg171KcbNA3d
         CuIu4QDH61h3rKapMbnToxYZQK8Ps1A+hG3H94bn7U9n0+LLNSzUtHxfeabV4K82vaGO
         zaZthwrPm/lSXCB86D1C8BstTx9aCisLvzHZpMZ+AyrlROkRfUGWSlHs0wWm/en6SyHH
         crSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855557; x=1797460357;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57+L1aiokZsZGvmKkO39+pM+McN33z0VF3AnzG48wMI=;
        b=mS66VkHL5ybYm5Wex3kskFFraw7NweqPJ7FPTA3Nmgc4f4vp8T3/dRo9cyEYjYBZYb
         dR/YC1dBx0S0h01xu8n+EjchGXC69Ow1hiDz9RyJWMeRj7uBuIHqPy7eJT7nIHPjEbzr
         hMZoX3cbD7dGTo8GzQDgvTRvmiEsEfcEYfjTPn/8/Htn8I4r04tqgRMBrnSm3NBWTF+0
         SYfp26Kddcxr17uKa/gYT5vCtLbzuBkRT2/kdeNWcaOWMxwPim2ZmdoqUNU0bualg2O0
         94VzJ/CdOI2NYsQrBF8GDWww07n3TMQIC3gQzEjXDgUXOXmRvEwIUg+lZ1FAcCCHAyC+
         rLgA==
X-Gm-Message-State: AB4q+uGtTBjMWxXHLu5QBY9tLcg3qmYN6cgR4A1kYXNZikHdNlbvf2ba
	ukah8InDTu7w3LiHfAm7qUyIuKuPO66SZaGWNvDrKv/0w+j6SIwSrrw=
X-Gm-Gg: AZFdTZd9Ukq5dhn7O0UWDwoH52PQQsaFytl+AC2XAtZd5qnxJ7QaIujeWUw5l73Hevu
	OjoFhgXau0NpRmkfo0vbwHHgrV4BsVEaq7MxuSv0rmkEg20yQbACPKdpT+GFt6rUzQTqc0CR+BA
	uw2DFJgD1pqa+99YNUZNS+r1sQs7y23g4xsWSu6yUw+kXoVTbd6BpvmSHpBgnBqrw9fHSzJIJJ9
	tdtw0G8S3V9M4g2JLaDDtErreYpZkMMr5XhvscCRY/gkiRW3/DRZ9ja7qc+UlOwH9EIlniln7SU
	wbvnpxISXoHoWjlaPYs1LYwS4q8sRyxSf5EEldb454InjacSH6b2eZlzoJOhhPm8mSgd0mddvp8
	Y5crAk8u5ItO9cYqK4xGx+L4Bylj8CkOcKIyCU1y4N/M5jsxMRtJC7YZQh8aVKpgsX5q/X8iP4a
	hGT5xPmoICT8EPebhQocAGgtU0x9sA2YrSFf6FOJ309rQz/iEnIkzbKj4Va6O7o9Z2kXOJiAkpQ
	q1BSDdwRbE2Qr8f1pYHNFaf1qTXjYEIfxHDooeMHBAZxHVIpHwlOjbb9Y5kEJvpa5JI7v3In7BM
	XRDOIF72XaO8c2r0/B442yjJaQTlOXHl
X-Received: by 2002:a05:6512:3f09:b0:5c1:57bb:d916 with SMTP id 2adb3069b0e04-5c418eaa54dmr149230e87.2.1796855556382;
        Wed, 09 Dec 2026 14:32:36 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:34 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Subject: [PATCH net-next v4 0/2] nfc: s3fwrn5: Add optional supplies
Date: Thu, 10 Dec 2026 00:32:16 +0200
Message-Id: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2Myw5AMBAAf0X2bBNtqMeviAO62IOibaSJ+Hcbx
 0lm5oFAnilAlz3g6ebAhxMo8wzmbXQrIVth0IU2SimNe6XThW6Z0VG0dGNdtJVpJmOssiDZ6Wn
 h9C97EEe8FGF43w8QznUAbAAAAA==
X-Change-ID: 20261112-m52xq-nfc-netdev-709568b66d1d
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

The Samsung S3FWRN5 NFC chip has several power supply pins. On the
Samsung Galaxy M52 5G (sm7325) the PVDD supply is switched by a SoC
GPIO, so the driver has to enable it. These two patches add the optional
supplies to the binding and make the driver enable them before the
enable GPIO is driven.

They were part of the series "arm64: dts: qcom: Add Samsung Galaxy M52
5G" (v2). As suggested by Krzysztof, they are split out and sent for
net-next. The DTS patches stay in the Qualcomm series; the DTS node
uses pvdd-supply only after this binding is merged.

Changes in v4:
 - dt-bindings: document all supply pins of the chip (AVDD, DVDD,
   PLLVDD, PVDD, TVDD, VBAT), as pointed out by David
 - driver: get and enable all of them as optional supplies, not only
   PVDD
 - dropped Reviewed-by from Krzysztof on both patches because of these
   changes
 - only PVDD is switched on the Galaxy M52 5G; the other supplies are
   untested
 - rebased on net-next
 - Link to v3: https://lore.kernel.org/r/20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com

Changes in v3:
 - sent as a separate series with the net-next prefix
 - no code changes, Reviewed-by from Krzysztof kept
 - Link to v2: https://lore.kernel.org/r/20261111-m52xq-dts-v2-0-063289405882@gmail.com

---
Asdlerto Korry (2):
      dt-bindings: net: nfc: samsung,s3fwrn5: Add supply properties
      nfc: s3fwrn5: i2c: Enable the supplies

 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 drivers/nfc/s3fwrn5/i2c.c                          | 16 ++++++++++++++
 2 files changed, 41 insertions(+)
---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261112-m52xq-nfc-netdev-709568b66d1d

Best regards,
--  
Asdlerto Korry <korryasdlerto@gmail.com>

