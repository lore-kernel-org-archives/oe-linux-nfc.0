Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796856047;
	b=SlaCsm1s4udl/HOSi935M2klmTWA7EagRIhXc9GxoNPW5EJWl864lLBUW0h3Qx5iBY1G
	 mOJJyyaGfG4WvFve+TvLAkx78aPZfH8Y9fxwlvP6HedQ/iq8+fI50PqFVbr3NrhZ5V2Cf
	 Eyg1LSLLr2hUSEcmwLBwFHMEajL5F/dv5KjeBXiMmx/1t8zbl8jzEdDXThDUvnrgOda9E
	 KX8xmzpprrF0HUjpXUIW+4A8Uta4H5AftCAmEaCOxHGZutRQowxyZU6ObwdIghdBoORIX
	 9HMOT3igYVTVMkgpouXg6vN4Hj4WbpiEOgCDJzpZgpa+lsoMVLPrIP/PPdiYaVTutUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
	b=XwPFNB181cHUWM7BQO7GPIaK2j2Bq+98EmJjvMTEVr8H1k+iIIxY17XM+4rjSKQS0geP
	 PI63bklCSiAZP5Ji9MtoSepxKjpZ3CyvlI1LmLKa2fw+RhN6s7gdzwGeiDsIdXwChxeqC
	 4MXwGG8OZmNrY1hM9tkfvkPFBx0xHht5ArPtP+qTwWkpqK5h9woy+wyFEq/+Si2B/mD5T
	 DpZcYZuRNa5TXHFplfhfVsin8WNtXc5a2KW/qWXIDFIUxLbqTPuMIyCRkd5CrSPXjHMsB
	 +E5YN2fLs+S/8zxKXvX5xXNMBBVpaQxDqH1pg/UhffTeVzs9131w2K66SHjKPNj6CKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeMU3iWj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56373606A31D
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeMU3iWj
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd69954c755so1022347a12.3
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 14:40:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796856046; cv=none;
        d=google.com; s=arc-20260327;
        b=Ey2nq478VsKUoiDe9DzjXIo3VvYCoC/0gHk1Cugbz2fiGR9+QKws1h6pDzxz+bOTc8
         hb+zYvWEIuQdEsiSPwK/ShL6Lb9ZUokH3B6znoL6TFtaOCWgghwo2V4lIvQ8Iy38Q4H5
         0LAXsHp9s0IEsjIIKNqrAs81eBNQQKKg+4CTITv6UVqpcEUUa13H9sgcqR1NojqTGTc1
         2/UqoZ3kz58w56IggZ/nd1N+jR4uw6fTMBnZSwDvkHOFxOwR2tXwFZAa8PkozRuIe6DM
         2X0fvm1ne3p8Zp/QI3ZPuXzdF5KxSiM/qzHSJIB9caOBLKTZuXylDjEdVq50TorCbwI3
         /sdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        fh=mXUifbLgdkGWfJed7KYcfvf9O28qkQ2NgRWVMoBbhJA=;
        b=OlYw2Y5Cm38OeAofUx99tI4TTvTSEuOiquSVdUCeaxSdAtEAzYvuSLvMKN1hb5IfKx
         mG9D92cbEQU/cVchpriHO9HXKmwZw3lRt5AdcD3tanu1D6S8dKOWWUgzAGBffx7cUVW6
         mWb6YZF1UdTscBLqLpdm/WLyDMufTzDGfbF49OfxIDcEfrmS6wtgLOrxtPApfWpj0xTA
         P3zuWfrIfUEOAltiTaYb9QPw9lu6ttDPYWUXSsbZKJmtlvoY901FEvbGwob2EA4F6c9C
         x0wWCeOLP3gLsCtspw/XNqNRPds2MMCX009GYmct19mxxGgBTBkoehQeX/LM7e2FQWLw
         MO0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856046; x=1797460846; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=jeMU3iWjMJWBRm+OM/SNyFfjNG/y74YxrJJH31NIab4yOcy5UhScrFek2482Qv/+5Z
         tp8mX9al7ToK/h8V7bLEu7OKYVUJ7cXuQP15G4EDdDT3NmZnjUzLiva9aKOmB4MHuG80
         KZbJDhl/pdaCSRa1SukvbEBMb2u/h1A+kSKOJYJv7dIErW531MHs01Fk3tIbYBwoR9Oj
         cD/WhHH005FphIVm1MZE5U0XeJBGYmmxgyehDXQkd5h2AoMauFIGKfUGfW1lGaAWPIfc
         +bE/m83VIJvk5V2KlbBNGgojJUDIvu0QbQs+EZUUqiPacLeOKohhpq0WXPP/M8kvXzVz
         06DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856046; x=1797460846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8FAD9tuR81LNzaXh5HBmgrtFZS5uVAircg8pn3OLO7w=;
        b=h9qXHSueLQ4AfOKBtGVWUGouBmA6+PVjKL//Kw8sMky/G3Smqa80MvNaqB+Y+wSxkJ
         NwxNjNYklHV1XMf8a8b/5WqmPle1orCdRfyghPbGcSZG52525cFM66KOBDPZoVtIY38D
         4hTaMQrYbufjGCe2zv2sfBAHUvOfdNSXteBMm7rCVizf8rzHtTCzBDZ4At24uqyoBIj2
         fM5L8074d1Gweq0NsVRL8jDTsxoXs1PkiiGoDV2d8BHPwmAkeDegNKWQupmKCOPFLZ/6
         drnDtxXilDl5YmcuWOXCkEVpqOiGqFAYd0y3TF5Ivy+DALDB5gT6vS3aZDmfbzAEhOUJ
         PucQ==
X-Forwarded-Encrypted: i=1; AL+hErFW3aWyjmdLlnuW7Eu6aucKeZhVxMIN/gFoC5G4O8uHJMNsrxGkDjCVTA++qkJBgRVLch2+NHaQP0dgHYk=@lists.linux.dev
X-Gm-Message-State: AB4q+uEI4hJNArfc/9yVUHYE5eT+zY1gs2VNqcq4YCocY5fACyXIPDMz
	GTEAEfMhYsrr5xJlHmibGT7VBOjJPB5aSTOm5Nh95b85wMw5avGRfnnvUNQasdWzQ8/uoPxFOLG
	KBYXwto42oCYttPLwCW3t4BysV7WlHg==
X-Gm-Gg: AZFdTZdJK4nCY3NFNnjjdgzC2KplAbpPIwRmwwSAx4XQFP/n0Tf159aB4QQVXSdamfG
	uFxMxnSAGdKwKsPCtlC6Btijl7zeYSEf5303VUYI5VIiqVT2DC12VAbAwEYgMN2uJ+fxsEI7pvs
	Jg+vJ9chzeE+IE6TIZ27CJpcIEEbmpbDamfHR6IaGwQQTj/p+8hoznp65j8+b/5/hkfqVzx5Ydf
	kib9y39gO3902RoiTSjHHGAOUa1yo0f6BU4b7IIpPgxQzPgh61gUNY/hg69PoN8JTVnLeLqrnTU
	d8k6YwBuuKl1ETV0gFeLKzNdYo/cnHKK+y3LS8cnVxnXwdczxw75cIZjz5ZOvmTqTPsfNVFH5EU
	9txM2JnzCnhCZLg6wqO3iak23OeYN02jo6qzM
X-Received: by 2002:a17:90a:c2c6:b0:3b4:625:3d2f with SMTP id
 98e67ed59e1d1-3b86f4f2d80mr4252585a91.55.1796856046583; Wed, 09 Dec 2026
 14:40:46 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261112-m52xq-nfc-netdev-v3-0-725a61ce4148@gmail.com>
 <20261112-m52xq-nfc-netdev-v3-2-725a61ce4148@gmail.com> <5b31dcc8-8fc4-40ad-8c09-aad8d77965f0@ixit.cz>
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com> <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
In-Reply-To: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:40:35 +0200
X-Gm-Features: Aa3M54q5TbWEoWBS07GSET5azLvgQKPQk6p0017GDOVAZTdlhZTsfoTKcotGUYw
Message-ID: <CAARotkf1HFaoLn18tYOQsqGz+t4cKZqQyV0UryNA9eokRkcDPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/2] nfc: s3fwrn5: i2c: Enable the pvdd supply
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

I went with your suggestion after all: v4 documents all the supply pins
and the driver enables them as optional supplies.

v4: https://lore.kernel.org/all/20261210-m52xq-nfc-netdev-v4-0-b757b24adcca=
@gmail.com/

Thanks,
Asdlerto



On Thu, Dec 3, 2026 at 5:14=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail.=
com> wrote:
>
> Hi David,
>
> a gentle ping on this one. Is keeping only the optional pvdd-supply for n=
ow
> acceptable to you, or would you like me to change something in a v4?
>
> Thanks,
> Asdlerto
>
> On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gma=
il.com> wrote:
> >
> > Hi David,
> >
> > thanks for looking into this and for the schematics pointer.
> >
> > I don't have schematics for the Galaxy M52 5G, so I can only go by the
> > vendor kernel's device tree. Its NFC node describes a single switchable
> > supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> > turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> > TVDD are referenced or controlled there, so on this board they are
> > presumably fed from always-on rails that the OS never touches.
> >
> > With only pvdd-supply wired up, the chip probes and reads tags fine on
> > the M52.
> >
> > I'd rather not add bindings for supplies I can't verify on real
> > hardware and that no board would use yet. If a board turns up where
> > e.g. AVDD/DVDD are switchable, they could be added then as further
> > optional supplies next to pvdd-supply.
> >
> > Does that sound OK to you?
> >
> > Thanks,
> > Asdlerto
