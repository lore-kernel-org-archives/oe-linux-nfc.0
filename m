Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796310863;
	b=Ed5nM1tE3p5Kdtzwnne3PuR8bsDH0VW0ckVioVDUGyv5E6B1MnKxUUbWo0VijB1KkfKp
	 l2vhYF9Av2+ekR4F2UAFxWTMNjUlxgyRnRP4Git63rO08JUT8pP+7e3e8/2txn7OhBvqE
	 vBKOqU8mlVfAwfjkSRTQX5cGYrczTnLbiNJgoAQS9KkPV8BzQTab15FUS7RQpTViCSmMt
	 lqxWGpHMT/j3XpQwX1Q8M4K9Ek0FxTJEhV49ygfs6ycSyJpsJCzi7p9Zo8SrUMiX+TKFz
	 MFLTOegSgrx2QnA45LnTGr5dgcIz+g98tYyIfYkAkP2ecgS+YBKLTXpEzv6T3sPctgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
	b=X7/xNrL6mwR+4ORzgS2xJRXfyUlVtODXNVObwN1JlsL4p0eWw1nPGf6xUSyIG03YqbI9
	 9pgjUGVB8gQo7DbQUmxQrbfNC/0/oBcBQ/uVjCinKEu5mCRKfReLSjhnekGVKkIrkc2Vd
	 iuQuzvYQPlxvsakU/sT3wWiCDjziIPluWlRzt1NcTb7FtFjizJeb9CTqStsioN0TGYree
	 vYL1lvN0UmOhX1agV+OgYXDt2+vUcNW5dzZFuDMBUDfHWtA3U+Isn2nxGYOKTwpbPkgEL
	 zmwVI/Ug1UGN8IKer/R/Xx/m8DXe1MCi9xD2Saj+Z7lRX53/KGywkaQNzab1Eqy5aSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulhKS4Ws;
	arc=fail smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EBE606A32D
	for <oe-linux-nfc@lists.linux.dev>; Thu,  3 Dec 2026 15:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95EBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulhKS4Ws
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso6070568a12.3
        for <oe-linux-nfc@lists.linux.dev>; Thu, 03 Dec 2026 07:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310863; cv=none;
        d=google.com; s=arc-20260327;
        b=aOVSnvl4GOqgZ8E82rxxFqk+SH4IzUmNvNUF6sKR7yBBTepAlDsEYDxWpu2KSKdKD+
         zhBDYXiEAZx8xYHhjzU97CNIe+d0dnfuHTZG+LdN6CeBTtecU9nkihCqd/bw5GEyOENK
         qPfFAC3RBXhtgWnEgJb46oCZMBljeO+acQjnWlwPYnUvqXW0BzXexs45I7JAYRQU0VE2
         /LfBKudQlTyXzQNuj62WGSb3xVspvmSLSAbp/j8w/LMrXS+g4x47qqWTuf2xTckP72ki
         BCwAV2P+av4wAtvcS7jiRK1wmlXooIkPFYX9ec51bESafiFasS9KiPtXYU4MXYUd0WHh
         HUuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        fh=uq/N4OP4yqozPBDaAO9YGD1avMcdr/GLgAeHgh9XOho=;
        b=JkynsPqUCiFfDUxZUs0xvaUDbl3PDDmJ9wbBpYgEpfvImbh1GVaewukkEbTabTzxlP
         C914uaH0aXZP0LjrGGVMtxago/MuBElTbk9cg4WzSFYtqe+zP+/1fCtxtOyDG95Dht9V
         /CvePueWSCMeOLOcZ4uI1aFNCY3+DaFVUObnxXWzAKurQEZAHKden35ooIxs1Sl21OIG
         I4/zpG+28jhfsxTxl7z8JOBRgr50V2naWpNRzZQEWBKBUGdfot4Kqv1eWUVphglL48/J
         1pw/EBF3+PdBLIJYMwRtw4JwEEUGCdELtwHb8swDsD0fNH/8GXpf1PEuk5kvTmi7Mrl/
         X6tQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310863; x=1796915663; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=ulhKS4WsjXQ2LIGgHP9P3X1XzgOp5HdaKVxclNRzBpM4ANgaUkIy+dcmxI337PsTcI
         Ju7Dfeyz2hv0wm2H5g1Qhcj1tDkvEJALvxOO9HeRVW/GZ2Y5tAiYNdGZ5vJJXQkAOJzU
         nAzfKSwqAdl3ETk3+UhPxgRgwYak+SerFw+sCO6YzX++CnfsAwIe2K7CZN9Ti1upkWAx
         RsqBE7t2HElp8xHvv191F/ss+xP8RbvVazXrLNn9xs9HVSbT9NwzFUszybK3JGWssnxb
         flS23NmV+y74MiZ5r0HJ5ZrKmoFK9v8s9VGNxKdGZavpwLxMD5b3DNIrpYMJUa+7fUJ3
         kxBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310863; x=1796915663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KiuBeIMFJi+jsvOFtDEOCYDLr+2GbmcU8WiIMu9i2A=;
        b=r4RdKd+fRBbQs8mpZO1QfBeMCh6lXW3D6di9LQsme6TmRLz8cdxozcGTrdg+eKCVVp
         4RpYin/5rpqwwx3hVvOI2gBpLPjIPHGO/n2UFcuR+DnXhA9ZUEMIt2D4OaEuWbx7Cefr
         C35YgP7+9C01YIxcvYUx6NoV4GiglBzCPhX/GoIOkLHf2MVGdscvbp4IBXa6moAdsSgG
         1HZEYI0fqbMr5qi/RB1NREVG8afGY5t34C1O9n8x6Ydu4i05Q9/kxH1/1at369wBf0LG
         fgkT+Zj6XPwMP5VBQdoimgTvC4EJJBZp9ooa+84WuCCV4Z5we1H7XLe9QLltpjA87mrI
         6kvQ==
X-Forwarded-Encrypted: i=1; AL+hErHxiiTMp2GT2g/EIeT88fs7xVrd1cuoVZGWZJ01nVI8m7C+5rBXC6o2DJweXaGB2Kd57zrHPwGEQj82Pbs=@lists.linux.dev
X-Gm-Message-State: APuU4Z8yJ2A1zA1r5MXDdt4uSjx30ds4mcAnhbwNLU71wX0ksFeqi1R6
	LmYu+cEl4dVkb+KdNG0zPKu6VRE76cC1jyf5CxtKvdH42o/bw4e80CZgLEth+NA2VvKzLaWr/3i
	EOGQc71WHXyo2a8bYqXgdLcCsa6OAE7IlR4Om/w==
X-Gm-Gg: AZFdTZfz6F8Omt5UqZfRSiTNpZZ4aby8vqtpFRbL0nVe1fZcYSfBCYQvMhgGlr23XDG
	P505cdUZGmKdDhJYYId1gke4CLuUwyxSEDR5dS+m4cwDmCe1wEjSKvtinccrchVYCSUphEmUGuz
	wR8clI1lG/1SCNwsJ3IXo1fHbAZkQM8dPeS/ViwobWYm0W7R/w1RngxFmeL+jOGQ1qdkmRKF4aq
	zw0OW0vVbiDGbRLOyEACDaKrC9tYLg588raPmE++LmBvNcooW1EbCjZmUXxB7/FlQ6cFoRhEw0x
	QmL15eKgC+Aftq0RRZs/ifaPkfTOyqMp2IeH3G4aGVbIW+zoDmdrxZxKkqz0UUxXYC1NMZIHPPI
	/Sb9vRh9Ns/2RGXbssCmAHM+pq0jqXUBNb/F4
X-Received: by 2002:a17:90b:17cd:b0:3b0:99f8:eba8 with SMTP id
 98e67ed59e1d1-3b41c97c45emr45948373a91.66.1796310862650; Thu, 03 Dec 2026
 07:14:22 -0800 (PST)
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
 <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
In-Reply-To: <CAARotke1QDxr1XAHZhDBtq8nSqXzrbZk8pmdyy7ceK9ObBHNWw@mail.gmail.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 3 Dec 2026 17:14:10 +0200
X-Gm-Features: Aa3M54o_yBOpLPyDaSYlr0cIN0k9s0y18TjSwopV9y9A-cWOCLVJ-o2AW53yYjM
Message-ID: <CAARotkfmv3=4BtFCmXS+gDxv11ikFJUo3y-gE3Tviu7GzEa6Rg@mail.gmail.com>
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

a gentle ping on this one. Is keeping only the optional pvdd-supply for now
acceptable to you, or would you like me to change something in a v4?

Thanks,
Asdlerto

On Sat, Nov 14, 2026 at 9:03=E2=80=AFPM Asdlerto Korry <korryasdlerto@gmail=
.com> wrote:
>
> Hi David,
>
> thanks for looking into this and for the schematics pointer.
>
> I don't have schematics for the Galaxy M52 5G, so I can only go by the
> vendor kernel's device tree. Its NFC node describes a single switchable
> supply: PVDD, a GPIO-controlled fixed regulator that the vendor driver
> turns on before enabling the chip. None of VBAT, AVDD, DVDD, PLLVDD or
> TVDD are referenced or controlled there, so on this board they are
> presumably fed from always-on rails that the OS never touches.
>
> With only pvdd-supply wired up, the chip probes and reads tags fine on
> the M52.
>
> I'd rather not add bindings for supplies I can't verify on real
> hardware and that no board would use yet. If a board turns up where
> e.g. AVDD/DVDD are switchable, they could be added then as further
> optional supplies next to pvdd-supply.
>
> Does that sound OK to you?
>
> Thanks,
> Asdlerto
