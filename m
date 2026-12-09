Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855562;
	b=C5tezmjtw5cRLlkMvYAIZFCfeZr+j7Z+opDjv3SpyZoZkg9P/8+HEbZb3INJRHSs7HEv
	 ccCfdrf0r+MTS6xnothlvxUdZciPAyLfATV8TEdkO+kwKfNpZ1D340P2X72b4RGa2dKJu
	 yppQReFUjxdLyEaWg0OqXCVopXL4VFMtm/zpUQVYDu5s1dXGJ09glNfFOgLbQT4odwJe4
	 u6zmKIKCcr9o/XK2EwODSWsW538+XhDto0I3pKMFNKcT/0Pxal32HFXTPKi8eC/QA9o+U
	 5IqN3QZP37iVigcqX7l4NKk9A+knmbxtEbLCZHjqK+erysiP9/pGGEvn8mFmp6CPG4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
	b=pi4L+4xMyzne3cr7BHMvvrOqSApPP8sCaJdBWqzcH8Ta/jdbL3KnzaqBB4da3+N377na
	 noDYbUM3BwDQyGJmfIRc8XvbnbqhQTDJFTlo57fZVZLj8tWpDT6ySCkujxQV0R03mf2+a
	 QytvdlljjCW2r/7YCNEoNa0knmOCWsUSSazx6mpcsaamx+zAYkWxwFLGjzK0DYstH31Fo
	 G8NL4m0HHoKc9KRar9kZffEKzz3L8ifeGUSipcd0mhYcxsIxbeDf2bVxhjGtj+lLxTq0q
	 MQNcVl00vcXu2nK21scJPdQkZFYXAExOzXyy6d7iRCK2JiLdIBGCO9gjHCh8gSl+ukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcVnESnA;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C761C606A336
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 22:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C761C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcVnESnA
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so1160443e87.2
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 14:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855560; x=1797460360; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=vcVnESnAXKNym4eUBFiHiQchQ2uWc978m3Js73gZtA9tBzddytyp9FvdFS4f5DBy8t
         gQ/+yy2OwrIqBdL9OVGpchRXDRUKk7ldzix9eygjuEqvsjK1uCvjty8J3Sv5EyKJBaWB
         Lxr+Tg83uKmTfqYjZkCiGyC6/q4HugDtPYdqff07974CkVIF38dZO+kLRiMwVJG517pI
         tbLfLzaR4P3WRQKa/8yu4L/q8MNrM6y0earIV84Q4oRZi2Iqotgjy3sT0rG/ORRW7Z1z
         FRC/oDqpqobfgZBFg/I3pi7P7wS0BOxbZsnxYRYiwr7v2lvtGqkAg1NPm/ch3KGuHnNr
         yTNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855560; x=1797460360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yd5AIFW1YSczWwcTE23g2MYNiMPWUUNVpVEhTMWP/Jk=;
        b=Ub9iktUaDyZskDTaLnEwgJJFiw0HZE/rX9q5fKEjrV7smMzdmVHBTbawC7ZvMvYU97
         vkdZUjoB54w/PvhIsGy8j00Ioo/f3BaLFqk8oYWwYoloXdVXdTcSDy0pDRtwE2YELKsZ
         cWsUk/uw6ZrrIFE1XHGFOx9Iy2R8TZ/4ehKKqL9u3Axr0tqvysEVUscQZ9gcr7SYZIbO
         RqPkrWCHgGwACcAh0s+GawpgtvJ8Wbib0WhSLkJxpLFP/U09C6wiOo8hnI/x+jcAJwHC
         xhFIZSof3K0XC2qsjx/927a9ttCtuUZfsqkYtWjnt7T9aRVySkuokBjiqEKFlndOPUjv
         5NBA==
X-Gm-Message-State: AB4q+uEkgLwBMXhaUo8ET7Z2wDofJVdF78c8oMiSF9e3XvVMuUyc5+Mj
	rWlCBFmbckISqhS2f3Hf+3/3F7cD0luTwmdZtplEo1Ghj47rchvqho4=
X-Gm-Gg: AZFdTZcdYF8EkhvXwlNrL7l8f7QPLVkf3FxOHRRV0NF0rBxg8otMXXpqNG2KHrLPHDY
	IYj/0o/Lo2Tm/5KSar+CSThyW9/a+QQj5oiiHrplSqZgVF7+JcGg1Ok/FBu9S+hmLeAZr9vGVtZ
	AZsM5aWBm4fLJcuCaaSnGE//DzFFU+hhStTIPIhdGbjfyifrveUJM6f12/31PWT9wlglOLKsgRR
	SF9XPpxpts3CwyrK4XbRf3xKVlbalioBA1miUXxMq16Xoo+autbYUaWdFobd3g9BX8PkCPXei2l
	G1wsohYcmAS5KX+jLzGKV0b4Fj+aHNAGA/CxDGKbOJ1kYo34Yj3/WijSFb5oQtkzJD7DKVOwxR9
	X3Uqf3L22wqmtJU/9zrjPI8Bu78bsN6BjgM4jhPIaJM6UXsOjjJ3yGkCF6/5meiz8z7ZH6p9Q11
	R23zQUP3wJohepgPTi6uNWxF5xjTg/sr2jmKp1e/ev16MV6kc70QuQej0bCUxITwNTB2roQrISy
	4l46cc1Zj9cGRKUH0k/YNVqMkccm7wWmEFnXxFgcb5YsUd3yegpTc5m54Gaco/PqlYIVM2pQ0nd
	LvVUQwZzKBR556puKS1rmFzfcXX4IkhI
X-Received: by 2002:a05:6512:2353:b0:5bf:e540:85e6 with SMTP id 2adb3069b0e04-5c3b4b5c8d6mr1048552e87.24.1796855559977;
        Wed, 09 Dec 2026 14:32:39 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:38 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:17 +0200
Subject: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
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
Message-Id: <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com>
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

The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
PVDD supply is switched by a SoC GPIO, so it has to be powered before
the chip is enabled. Document all of the supplies, so that boards can
describe them and the regulators can be handed to the driver instead
of being kept always on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
index 12baee457..280509dbd 100644
--- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
+++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
@@ -34,6 +34,30 @@ properties:
     description:
       Output GPIO pin used to enter firmware mode and sleep/wakeup control
 
+  avdd-supply:
+    description:
+      Power supply of the AVDD pin
+
+  dvdd-supply:
+    description:
+      Power supply of the DVDD pin
+
+  pllvdd-supply:
+    description:
+      Power supply of the PLLVDD pin
+
+  pvdd-supply:
+    description:
+      Power supply of the PVDD pin
+
+  tvdd-supply:
+    description:
+      Power supply of the TVDD pin
+
+  vbat-supply:
+    description:
+      Power supply of the VBAT pin
+
   s3fwrn5,en-gpios:
     maxItems: 1
     deprecated: true
@@ -84,6 +108,7 @@ examples:
             wake-gpios = <&gpj0 2 GPIO_ACTIVE_HIGH>;
 
             clocks = <&rpmcc 20>;
+            pvdd-supply = <&nfc_pvdd>;
         };
     };
   # UART example on Raspberry Pi

-- 
2.53.0

