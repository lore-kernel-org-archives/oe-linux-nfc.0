Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796910820;
	b=OBkDC8JBTX+D58J499azudOv0NKIDb7KDmvppeqjBcfYGEvoLxhEBygTjlqtwjfVzexb
	 zON0y3TkMccokcsj9biO862/2m3l7xVkFoIvfcNE2tg9OVQAUYVfH34NZP44glG3Uoq1Q
	 DNQyoKLEpax5pKy2ml/cJRrfDtmZR40oIfXmgCg+4QHMhc1GkqbKpHLArxo5ZcJmFYzzQ
	 q/8nZAWhKn63lkZ+DUEQCmcs5TLpyKwnk6Y0y6nVha/urrajcTc/pJnuC5d4H59/Ebt+G
	 a8vS1nUBDtXMHbgZZ7qBuv70PIuOLIe3HzUa0Ay1GDMg+JfnqjcrOARgoIi09gevFsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
	b=eRdBcyB/Mz3RsVBxxzfmpI80Eumi2UEa32m0xStj8MMiUVF+lbt97w7b2YgZupDAA0e4
	 +xI7mdin3chV8NEA9cJ/FrBaMjU06HlC6cDDSyQTATkKH6WsSZJnwDbwLOLicVUrJnd2r
	 BSh9TLQGtmtIpi/hV0IuYYy90thP3EhHX2SuVjtzZEGg9ZodlQmkrtXrALPi+OHFX949L
	 WKernX5Rst8F6NnhOeZTT92FqVQwNaENVbyNyHu7l/Y7EHyst4032L9LddReSm12Hcuve
	 wFctkUBAxsF9RbqDOQTGCj2FFQQyN5If8K9Cx/9scYnC/sSB+vMTCsyce/IRFNfJwVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2u1ICCT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C31606A325
	for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 13:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C31606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2u1ICCT
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1430967a91.2
        for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 05:53:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796910819; cv=none;
        d=google.com; s=arc-20260327;
        b=ZRdVHJdqftJt3nNHTUyLnDXhH0jyiKOg/Hm/A1ETaZjLSPDeH8OA0G4s/Im7HxUnak
         hiiCkrMBnu2leCojlxnNpLBdzUl3FfNm0ntUmKVDzVld6t9WpxRajNGByBfX83yqIVYK
         GUK2/DzjDd1g+NrSSqRiCkoajQlpCBwvwP1inOcM/0RKTcW2q3eV/zAgpz772p+aUN3g
         Pz5jilS3A9RXtyu4k+8lzBMH+EtAQgrx45vkFXOzj8Ep6y3y0nbzfSgnJK/3HZWnkdDm
         ld/As/lchHhi2YpPIVB9A6S0mDOweMbNU+1E2N8OUm1CS+kI+dE95MTcSdCeVMnuJ9RH
         XQrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        fh=Jm66zApA/9yk0qWz2JUuXPgiXZxd/b+X3/lVwmzVfeY=;
        b=VZ96gO7fvazR4VMBo6BvlqfrwylnyUR/rUIYBE9br9SV+d48qyOV6Q79RNwbe0L09D
         j+LmG4zDHyEh9f8Eygyf4xk1zrBNyyvDfTlnWZxHwrEi+ekXmwdJqwq1T6KS3rVLGjkg
         ZScDQi2VgkDIBKWqzZ2ZfBwY4vvJQxhvOYCCxOaAIJzFlPSHGscyYArUysJJoXeCuCT1
         oITHhJ3sWXjFmppdxM1vgTuvSldnSklRv4/aq1OlIlgsIsLu/DUkjB4C86HwybqdgWF3
         uj0OyuWnNyrUmIRupsquhQppPWBYd8byYNCvy1eMYXK0lEfpbhPagPAIKGrYrzUMNCeU
         brJQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910819; x=1797515619; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=M2u1ICCTGmm9xOLmVpEpTI2NXSTjDQwDTMV5CqnQ3zzE4qEmEp0MdNfaacOB+K1uCg
         TQAgkPM11cJKWMfElwMUphMh504+2tO0suUROBToTczq6X7DIJdbhaN4SPMPAsQGaUo/
         YIADi0VWLhZ08P1vG7CBR1a8Ni6rnvkB1QLVMIGR59POl+DKMBQ7/FhvxSpij30PP7St
         RYC3rBDitqbMKYvr7xaVk0+aeemuTC9N/Od17vbrRp3Xw8JDFirIglWc4OnVlwW+6A8D
         TTmvb9w+J8J2GYuPsocAHk/waFg813S0woQsOCK2Gq+sKNS6U68JdePj2SVSC+JcrpP9
         xrIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910819; x=1797515619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0+KNsueTRpeJrUh3RrF1kHipguGvEAeR2jFTjDP2yM=;
        b=mREEs2hN6RJhxipyonZi/hdo5XnxlU6fDQCWTVEx6YTCapSAOR3k/NdsNvuuSM35PP
         uMATZv6ffZweNnKfhrxoMZ1QpIF28Gf3oFtwI5hQpGgvAvl4yeQg4QSKpfJnQTcStQpa
         ikj6F5DtE0vfw918pbqPCrafghMIFYMD3O5t5SJVysZ2CVytq9iaiNmHwDeBAeisab8V
         g8njbk9ZWbWeGppCuSbN8G40syvg39TH5w8IOPP49yQyTEFYemmFm7z+fjnZXQ3j//Xz
         LQqoZdmepTZzMSTApuf8NoFwZiVlJGOOys+qfSNs3TFZNpZSKHvjjAoRf+dPYtN6Jy0+
         nlPg==
X-Forwarded-Encrypted: i=1; AL+hErEhPLkY5fxaiRvWUJ7zR7ULOl+hKpspv94n0UflDpYog/daY77AP8aIOH4K3kqmvSSFMUe2d5GOXZGDhl0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHFU+bCgX8NK3ISz2froZCRzfwjoQ8OHETYqM+svtStaMEdmBJJ
	r+4iqlkOzfEYr7YvkZeCSgWX9flPcIFwBBvuKT7QPuEvykcIWMY8XY84UsyQvSjqWN6QMPzr+/C
	mzclPSbou9JzhVnobWAmnqVrURVWqwA==
X-Gm-Gg: AZFdTZdk23WKix5cPAkSvXdi0aZbUKszej6HoMJeGQpMs1hoKqa7SiCxMKYJOZ9lsuS
	VsOOGPezkp4HSBAvdnsNRJb4+5aP6MunwSJXDFwHsHOMyNE/0oKgCR4mvF5Xcx6s8vsTOP/qzM9
	BvPDCzNpt/gPggHULT+8I98e3StUAoB7uyyk3EgBigzZjpjP17s9+qpvn9+lXSLV6LqzC19SpW1
	ZFUH0/BiJdCM86WYcQoJe7Y0R8aZynsSP5l/d7DgscF9NrnbdmxNqnT4bpGKMjKcn2wTee39tNF
	Gyq3/fF4Nq7rKidCt/xpo2RPvfcPCae8ElSS/xmhhx53NBWpzJEEy89/YSC+tIWOTxgaUGaGx8c
	QdZHYXQp96tcgU+23qmZDEcXIKrLfELMxI5E6
X-Received: by 2002:a17:90b:51c2:b0:3b3:fd13:6846 with SMTP id
 98e67ed59e1d1-3b86f3cca6dmr6573921a91.11.1796910819305; Thu, 10 Dec 2026
 05:53:39 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
 <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com> <20261210-active-lush-mussel-ddc2be@quoll>
 <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
In-Reply-To: <8329b9b4-aea8-4842-aa97-c714f86a6aee@ixit.cz>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 15:53:27 +0200
X-Gm-Features: Aa3M54o9-GIe9aPT-OCePhEkBwAeSA3lFWqymS2oW_Ds5kojWV5-7DJvQHT9gmc
Message-ID: <CAARotkeZCa31kd0JAp2sYXLk2Vd9y1h6i6fLEjrCWArWab4+Bg@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
To: David Heidelberg <david@ixit.cz>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof, David,

You are right, I did not verify these pins. I took the pin names from
the list David posted in the v3 thread. I have no datasheet or
schematics for this chip, so I can't show that AVDD, DVDD and the
others are supply inputs.

pvdd-supply is duplicated because I based v4 on net-next and did not
notice that v3 had already been applied to the NFC tree.

PVDD is the only supply I could test on the Galaxy M52 5G, and v3
already covers it. Please ignore v4, I won't send a v5.

David, thanks for picking up v3.

Best regards,
Asdlerto

On Thu, Dec 10, 2026 at 1:12=E2=80=AFPM David Heidelberg <david@ixit.cz> wr=
ote:
>
> On 10/12/2026 08:57, Krzysztof Kozlowski wrote:
> > On Thu, Dec 10, 2026 at 12:32:17AM +0200, Asdlerto Korry wrote:
> >> The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
> >> TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
> >> PVDD supply is switched by a SoC GPIO, so it has to be powered before
> >> the chip is enabled. Document all of the supplies, so that boards can
> >> describe them and the regulators can be handed to the driver instead
> >> of being kept always on.
> >>
> >> Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
> >> ---
> >>   .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++=
++++++++++
> >>   1 file changed, 25 insertions(+)
> >>
> >> diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5=
.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> index 12baee457..280509dbd 100644
> >> --- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> +++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> >> @@ -34,6 +34,30 @@ properties:
> >>       description:
> >>         Output GPIO pin used to enter firmware mode and sleep/wakeup c=
ontrol
> >>
> >> +  avdd-supply:
> >> +    description:
> >> +      Power supply of the AVDD pin
> >
> > That's marked as output, so how does it work as input power supply?
> >
> >> +
> >> +  dvdd-supply:
> >> +    description:
> >> +      Power supply of the DVDD pin
> >
> > Confusing, how did you actually verify that this is power supply?
> >
> >> +
> >> +  pllvdd-supply:
> >> +    description:
> >> +      Power supply of the PLLVDD pin
> >> +
> >> +  pvdd-supply:
> >> +    description:
> >> +      Power supply of the PVDD pin
> >
> > It's already there, why are you duplicating it?
>
> not his fault, I just pulled v3 shortly before the v4 was sent :)
>
> David
>
> [...]
