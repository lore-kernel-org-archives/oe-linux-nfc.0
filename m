Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935293;
	b=Mj+LW3Zv3jtziT0JStptjua3/xKxl2kpBZ/E6nB6E8QT0jv8XI53CDb6+aiC1+2FaGaC
	 bW0WneaWXjGKUPaFJKLa4BirJjL33WJzlWYyRo7+N73eg0GfnskKERQyH1Axt4lmyh+bg
	 QkupYtE7fe4wp0AFCTu1w+qnaWPT2G0WqEo5Als3lMeL/QBukAcaohPoaVkOrTsMk9XnG
	 tmLn6o4h61/n75T+ngpDbZ+5b8M0QLWtgnV2fxaK/G0/iGTFt+I+b7IdJFctkOugyi2qn
	 1g3P+w+NQ4FToiFz4CcGNCBMdSY07imMKE4QbS0pXoRoe2rGIKudVr4Tzxrh59H7CHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
	b=ke9mzZaUTPIHfXFKtktgwZtVzshaOOBvyxY3nqagJmpkULDMBsKg68FsQUY73MkoCaqt
	 lcsE7dv0EhjwxaHD83DdWz6Z7ssr+UmcgB/YtRkUcDX+ND84OIoSf95eWVNyDssOy9rNW
	 9AKLhE0qzQiNmpbdXidfBUBj1J3LwefQElhx44kEifKAk22x2NM5kyUf93TE4WjVmSp/4
	 twlHg7oa1ZxW7egzpqe82h8TVkluUBDaWba9bEcEU0m5oQfw9Ar+wbAXdC58a8XfgqmG2
	 pGmVYIGNALv5fSxSFkEVcAYr5OvEfRZ8Sx5Q9v01Um8sLdUvDLSkYUzjryMDOiDOGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU2DNAJF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B4E606A31A
	for <oe-linux-nfc@lists.linux.dev>; Tue, 22 Dec 2026 10:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU2DNAJF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef43da58a2so63548f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Tue, 22 Dec 2026 02:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935291; x=1798540091; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
        b=gU2DNAJFNn5v5tzcpmSourWZ2sSalAika+tz3FJUyuMQTVSKXN69wJFKkjjFSM9bN7
         vGd28+TOsOrbyx7cvpM3cXqfBSPcnVyxZaE7DmCYd3FV8H66EMdQsKfvHN+Fuc8XDWwF
         nrvNn/G2GJ6xR0ryDOMWjw7IafI+W5q7HGmTJop8SoxBwhTtUSIquwaFkTbIk8n3c84g
         hr/pILc6y+upB6N5u0dlKWhiB3bi0I5BaZc/2478jI6f63zXrPOJ845/vdewdaQrlE/l
         52SgiHcTXznbjTQH2rk73RekpaGh8mKittkTkPyiqAID7Jia7SkkidBpUvuNqzmxoMn8
         +4+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935291; x=1798540091;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
        b=wTEXInymOFBnvBglP3njUlzlabYue1FobqC4pXNIuLE3IO3umtOPD30tS34a8Dk7H2
         zD4i50/j12Uc7Sh2lsbsIEpaxZvaWVMyFsAhgZXNfd3Jrp+rQptwg/KhOO50XqakjEin
         qrEfyLceVhV43s4loQGRpzf+ScLZeiqVY6rl1BJt4VorWL3i5dLa7w4lFOfIQcflhedd
         8rlsIgKra0aZGCZuqKobJRQhtWTbJmRBf7mpTpzmic7VJqOBzcJ/cHdQsOBTs+XelqPh
         5wkL7TY8jDG4Hhw1DleMODNyK+Rbqc16rCta02qX0R2eGT8r66Rg+5/FAHCA/IFFPJZF
         pfkw==
X-Forwarded-Encrypted: i=1; AL+hErGB+4cQUBo6S8gFYFe3GPoh/Bws3OZON/ytOgdZyDA0RNkuQvxFZM+MkX5FVYX++G7km5OlsYQfVNG28gw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGpQOIyX44lbDMUveUzlCYT3QyO7jD1Kcbt+L+lFKMWZZdfiPlO
	TKaItMyAkDAucicbQW/7B1sPO0OjFhcd9ttHMQtTuPs84oDlnG10Yyl/gq2p4Yxc
X-Gm-Gg: AZFdTZeNxu4l6JmfzJ4/lkjPhMko9ok7LR79I7erYnblPnhV+o3SbmOWWSyn4QYDtNQ
	ZfhQoxevphCOPHVW4Oj+J0Mh/mVIrnQW3In5geoUkhRuc+tbYW0wCb0k5ULkajk9h30o1GVaJjA
	w3sR3j4i/iMBGohqbDI5EWjyDakPGV3iWpF7dPOJHK2UufGF8OOsw0MxTRXEYHbhAgSYXN2ZW5m
	9r3Omk5RTs1+l556BwaUMcUdaiRGTab6qPV8IjVVyLISUKJVRj45cG0nFnkg65emTr07pQlMUGe
	YXypvDrMsh1V0yPfN4rG6wAuakZPgwYtk+TozkrdpBVI7j6yGmDDp7K8TO5EKShR4jcJ0EYByj3
	6dR63k2thmwg4FLyCfxqI5Kp/FzNvPUlt4/n5NTNtdZ+jmrpFo4rE23kKz6QHEmi99Ajhq7f2LU
	HHeA9GErwGDL+1q1fRfwQWHX0EkI+NkM+f+r1jfmfo+aNvrd8b4CLDFwU2Z/Pz46llkXAfOULLh
	+A5EMrheouK3DzQQLoQt7yd5OwfBn9TbD95MbKP1q2E180000QBB0XhQKspq+GXd6e+LnXaY3l9
	3S/Dx4xzjuZHuibGsfc4ThxVE8b0i9jaCaVow4oNGJNTX+5yv8utMAFb2Bw9PrQhR03/3C4rReP
	tRHoUdQNOZ4Ro
X-Received: by 2002:a05:6000:98f:b0:4ef:e29:397a with SMTP id ffacd0b85a97d-4effb76bb9cmr2856294f8f.1.1797935291187;
        Tue, 22 Dec 2026 02:28:11 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm23036276f8f.59.2026.12.22.02.28.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:28:10 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: David Heidelberg <david@ixit.cz>,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	oe-linux-nfc@lists.linux.dev,
	lvc-project@linuxtesting.org,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Subject: Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
Date: Tue, 22 Dec 2026 13:28:06 +0300
Message-ID: <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221135756.427301-1-dmantipov@yandex.ru>
References: <20261221135756.427301-1-dmantipov@yandex.ru>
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

Hi Dmitry,

Both issues have already been addressed by the following commits in
net-next:

bf93be237fda ("nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors")
301cd3d24c24 ("nfc: nfcmrvl: drop tx_in_flight when URB submission fails")

Your patch therefore no longer applies on top of net-next.

Could you check whether these commits also fix the issue reported
by syzbot using its reproducer?

Thanks,
Bilal
