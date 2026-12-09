Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858269;
	b=fOpnKp8R9uq3TbOjcWzsSthoCJOy/HsuRXTOfvbK/gs0ZWBjY7KZIOjf+mQVwFIKD+eH
	 DURQCucjpqkPFAE2YVVvWpEWdxSxajODqdpY9dC8X7QA912409uAo0MWMfhS2ClcOTzex
	 H4GTPnvqJ1FuGymLRPSqUXIVwmp1BY7scu4DDv+x1kbg80zpxwgn4O7O0dxasA2Gm2zgA
	 c1W83g9xvauwvPWMCOQcGj1g5UlI9QnJshVBrFmUIdVXc4TjiCMIeAKMUqQ+9YLsgFy6j
	 7WtF+4uIxd66ItsIb6/1DeusOBhG+19XmklV89d5ske369KenJCCRCMDg98MXXgoimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
	b=wGG75PgSbwspMmhrUkqCx+nKvYx1JRyr3VO0PK4xbgRTyspGNkPFUFzOXbVxuXh9QumF
	 LiyMFilLq06Sn8LbZ6Uc687fdN7fpAMpMzWaJ6oGYP+P3eF8YQNKvGnFdTwu4Hgr8DqVQ
	 mYT4QG5e3z3V4Sugmr6CJ47VNF7PJBXqs/BJCQtJB9hO04rXwzR/hflFQIu3/unn+tYj+
	 PDKqjoZ/SoYOJTG/biV/FAvewBVzxO7QMPBoOdr0kF4NlErGAXFLf6iEgN1X1GZujhZnu
	 3Hg65yEe/h0vXKmbS0BxivNUCTT82QmF48benqDct9+l/L5PsYTdXv74671jShRvLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qi+r1eEd;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D622B606A31D
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D622B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qi+r1eEd
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921161ab1a2so5926626d6.0
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858268; x=1797463068; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=Qi+r1eEdc/bGmrS0XvQVtWXRA8tL4wck9X0pObfOL7ZD6wlZ0SvHheGcsV8prsTbxV
         ZJd6gUeF7QY6kC/mh/gVi6zGhMbtUdis+8KAUkQWZ9UyeKHatbAUmpQpGCtrusK4BG5p
         ummS3nyaLCkubDPBBcPr2LmS95HIZirAbCxY0qzyI3Tgf9QCF5eJ+hDSY/q0jHM9rq1T
         9LzoV8kLxGXGWWaldUE+D+eI/bly60bDgNJ9l5AY8AULnpCS/H42zgrLMh31+ehW3p5M
         NyZdxk5SbQhv5xCql0dcWA2NvK4MD+LhdnNZPLVtusbaYdd58vEG+E4a4A/hPiO19YTc
         qJgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858268; x=1797463068;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/7SU64olSSvFGCuGF4OORClGcyaJ1axJt3kr6+Fo1U=;
        b=SRgJ5plkyUwQj526fWfkUppxQpVZFiKos58pELTovFeasrhDI0L2wL0OUPWx5yZEyo
         ec2/0p3TqMTLm5tmH7w87u59BMDDqZpffeU33DGiyuJUkkwKNHymzoLA1NRdFmT8uewl
         bIkj5v5reDaEWj++s7fP2Rgvd8AcjftFFh1mbBUcFAtAVtksQaQCifYx1lthbdqcAc5r
         rGWUH8n9r3Ifv49WN1PF5+zmZoEy7OQiBSzWEOe0BrP6CUbeha00RYT2q6GeJEwXX/dD
         dVe5CzTGPVE7HEQwDDRCrsYLIIPUePksVSf2LZjwwnM0Rn4fI1mT1YM6lliMyvo26Npn
         FrkQ==
X-Forwarded-Encrypted: i=1; AL+hErEsiGaw2rsKSqN0wj3cDefZtHL39/Hr5FM09JWj/oVA6EL/1vdlNO3DkUwlzjIfc2lf4pM6alUXzSN+C1Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uExkGh9oh1OWH7+AORgp1HDhcXaGYLuJAfvbqRqQDOCNogDbsKz
	M/bplEcLe8/1CAV+dt0h/QDDrW0qKbd6yoyAwPtsx96TS/NqQR33Hn6f4TcqA2SGD0Cc6jO3zRH
	5GKuklVwI8A==
X-Received: from qvoi3.prod.google.com ([2002:a0c:f943:0:b0:921:375e:249b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5bca:b0:921:37ed:5c6
 with SMTP id 6a1803df08f44-923d26b951dmr18525956d6.22.1796858267490; Wed, 09
 Dec 2026 15:17:47 -0800 (PST)
Date: Wed, 09 Dec 2026 18:17:46 -0500
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
Message-ID: <willemb.2963c41dc0d14@google.com>
Subject: Re: [PATCH net 0/5] net: free per-open allocations and interrupts
From: Willem de Bruijn <willemb@google.com>
To: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
	David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Byungho An <bh74.an@samsung.com>, 
	"=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund@ragnatech.se>
Cc: "=?UTF-8?B?TmlrbGFzIFPDtmRlcmx1bmQ=?=" <niklas.soderlund+renesas@ragnatech.se>, Andrew Lunn <andrew@lunn.ch>, 
	netdev@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, oe-linux-nfc@lists.linux.dev, 
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Arina Kharlamova via B4 Relay wrote:
> These drivers allocate memory or request interrupts with devm in
> ndo_open or in the line discipline open, so every open leaves them
> behind until the device is unbound. In sxgbe every open after the
> first one then fails with -EBUSY.
>=20
> I found this with spec2patch. I model-checked the probe and remove paths
> of the driver with CBMC against formal specifications of the kernel APIs
> it calls. The specifications are checked against the kernel source, and
> some of them are proved in Rocq against a transcription of the kernel
> code. I also checked lock usage separately. With the help of an AI
> coding assistant (Claude); I reviewed the analysis and the fix.
> Compile-tested only, not tested on hardware.
>=20
> The other 2014 sxgbe authors' addresses are no longer valid, so they are
> not in Cc.
>=20
> To: Niklas S=C3=B6derlund <niklas.soderlund@ragnatech.se>
>=20
> ---
> Arina Kharlamova (5):
>       net: rtsn: fix irq name leak in rtsn_request_irq()
>       net: sxgbe: free the interrupts in sxgbe_release()
>       net: sxgbe: free the TX ring arrays in free_tx_ring()
>       net: ll_temac: fix rx_skb leak in temac_dma_bd_init()
>       nfc: nfcmrvl: do not use devres for the reset GPIO
>=20
>  drivers/net/ethernet/renesas/rtsn.c             | 13 +++---
>  drivers/net/ethernet/samsung/sxgbe/sxgbe_main.c | 60 +++++++++++++++++--=
------
>  drivers/net/ethernet/xilinx/ll_temac_main.c     |  8 ++--
>  drivers/nfc/nfcmrvl/main.c                      |  9 +++-
>  drivers/nfc/nfcmrvl/uart.c                      | 15 +++----
>  5 files changed, 67 insertions(+), 38 deletions(-)
> ---
> base-commit: c712df600d056cc35ef7621e43c8e12513bae886
> change-id: 20261201-s2p-lpr-net-fffd7804d1b3
>=20
> Best regards,
> -- =20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
>=20

Please address the unanswered Sashiko finding on patch 2/5 (mask DMA
channel interrupts via disable_dma_irq() before stop_tx()/stop_rx() in
sxgbe_release() and clear pending status so TPS does not restart TX DMA
during teardown or on reopen). Because this series bundles four unrelated
drivers across Ethernet and NFC (which has its own subsystem tree) and
targets net past -rc4 with compile-tested-only fixes for non-v7.4 bugs,
please split it by driver/subsystem (rtsn, sxgbe 2+3, ll_temac, and
nfcmrvl to NFC) and repost the networking ones for net-next (adding Cc:
stable+noautosel@kernel.org # untested static-analysis fix where
appropriate, and noting NCIUARTSETDRIVER in patch 5/5's commit message).

pw-bot: cr

