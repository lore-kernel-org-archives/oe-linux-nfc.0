Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627421;
	b=HlIUfsF6Um5yXDM14GU9hTjAS6e4ehrLLW1tNKsdfGdoI2UWtz7eUvkCIn4kkYfTFD7a
	 Ss/RjqO5oj9k327PUl556RoM1wszYK8gWfg+zfmoM9PWGc1B2AAinA71DLDLQcjlPQLR8
	 8TdIyr3q4anwweY0a72v14D6pNShCNFgWbLypbqe3t6rbIEfAw0gYNKcDfF9tQ0IJ2X3N
	 OWftm+rRrPV1/X1P2+tWab5D33v4/X5dgmszQRaK20ZoM1dutXh5yguYu7G09s+EtEw1m
	 nRtM52cvBc3qslNn8K79e6jR1c9mTQJob3VrHeBdn+UkDrly4vVUk1aLqhH9jRvGiHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
	b=KPKIfECGfIhhW67yXEdHiyLQPnjkCZ9vJFhsGhbgHLqnqFz9yG0Pob1Lhknxq3hF2r9r
	 lHSCfrjQ/6ny1qG5vvulZ38kSsxj9bqFD16K2nm48PcOuScqpHAC9zeRdW2sjdC7IJ2iQ
	 8LE/1i1R9/T/FHbVwGMqFAY7FBgfEeM8pWQC7yvBy64dhL63Um8wz0vU6tgqRpcAhPKpR
	 NS3QJj/5WkGm1+LJXFr8ssPVk//nutFSyx3TEf/EHLU2cDXqdNVeVIiDDhUIxMwy18jSF
	 kuAnEwJLe+4hPconokj66/wfXLXAj66lN+eLrwhjA/StztZP5wHg8NJUj3goZCpBVOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpTcc56+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD79606A32F
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD79606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpTcc56+
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680b930cf8aso2271114d50.1
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:57:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627420; cv=none;
        d=google.com; s=arc-20260327;
        b=nk/jSw6J69MPeAZZoac46OtEhz9yY4iMFK50lhMqcdC/feopoO/rbx4OarUw/bp6Ec
         njGIw+zWdlIQsuZoqv1nNr+5UTTfol50PMR8AAc+A0zLiFD0dswHxNLjyDiQz2GYONsc
         JB3bAMJmGPUSoCi3XQAGFZuMol8vx5WVEG66Dy4vRq4T0qDo1obRxycfLRbCrZ9sS7qs
         86o6uqDxdTBZwg/woHdpZfGo0oQEKUTP1HxSuS5u/9zcoJW2ejxftAkwVZhwe7ePhrVb
         xUnbAP/+VrDRWQ1eAy6kNj2AWLSmZ+IpO2h3Pa06EpXiFWldH3X3wNszCjctytPIJFyg
         poNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        fh=rCs32eiLO/va/KXyns2Dm+ClvO+/FBYfDn9oymaFXt8=;
        b=XrdSV/3hsfrIxTGDBntdEh916irEpj41OFWsMBXIrAQ0Ridd/FvzXmaE1ZSuvsMG+V
         M2LSD1iJlYb/qDjxmOZ7FuTcxlKwguPaqr7Lf/OYQtckeqPB9H+UyqQQmPxgmOV1Kr5p
         5DhpebUOY0negJNE5mpE87o+zyKUlEhYWAvvlU1d/Xj9LzX4DVvDvsnnxVkKFuQIqhTE
         ZbrVrvpjmX/cqFfGt5kNuUnuITlR4B/SbImgW9TAYKPYSnHq5Lx4sDKyy0LM2nDa1nuy
         5kRABwcydajsK9yPo43NAGxkdi6NnTZ32OIvmdHmP5Yp4Ubpa6owpQcImaLnIzr611GG
         +YdA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627420; x=1798232220; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=VpTcc56+gEl5uBBTJjQXgCJ9TJIz1yQPL4kOJeNjtJtOe2Qb+9DmM2LXK4zMLHLZt2
         geb5FR1WafQCfnIFTFZ70Wc9wmdnLW13dkW1awxBxTZFoYQm2n8JA0PKRz8B4Z8ghage
         gk/AqvjGYdIFOq6F5TNr7V66SCvRdNX8dKf9VYcdLXcIwHpugD021ccy4Ok4evCP97D5
         b9Xn3MDIID8MmyJ1fJXYmPQR/YCuNkxteZkTZE8PwzVsr4XSh+Tuce4DgVd9NzTHwTHb
         xm8p/4kyv7avsMl6hfyrSuI0SZXfO6womSr2LEDt9WrVkij2AqLQ6sreCFGuADTMM/fa
         shFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627420; x=1798232220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMTfN8/Gz6BQQ9Hqb3acwl8r3kyGaIgGmhlT/Y2S+SA=;
        b=gpUMF8StlAhFG9R355mPe/rshUEGurxG9NCwPFmhQEavcaIPYHS6L1lNsMElOKC5Kx
         IaooBEAQuYddtz5UztXjCoPoR28dKZVCHqP8Gw9DNCjD96QKe0O3XS80Oo58F9KsVS9I
         VHVJZN7jnKiRCB+x7q5Jbq4TYDvQnTPnWa/eQG5lZEcjobIi9PhTSCDYyWJNkP1DVuzG
         XNa3+heiSjFsygT/ZaOQxMhNCs00ks9MlUJqdjuFkyvPzY02UmMgU7L9Z1PEWpO4EvdX
         ZcGtSLim4m3VUiy6QHIKLbP7Dcs6S9iJwK0A+nJky8kNwCRCSYT/+31N9GwJRctPVWn+
         g48g==
X-Forwarded-Encrypted: i=1; AL+hErGAd5He8PruF+rqnETYHpXM/5Kzepx9EBeXRnSuCLfJWKDtDdPYtzHSpRyN+w2RXrfHsdOApWNCkkt15Bg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEnT7mh2Gq4GtJDTat745HyvLH2KV5Ol0aYtBAyYWdPGyOy5pDU
	j6GdMCTZZvg38JuB5+x/tMsV9J2k8IY9tZefVnpgjKNlVc9Q5l+BLkvAHZFFxL1uVwB2Oy5MgRA
	DFVYvLO+FM3BeXb//nCrnV8KELRiOKRY=
X-Gm-Gg: AZFdTZermkgcVHZM8vkXUrP59Jo7WRJ3Ic1d5HQ/6NlCpaCvBS2aTCRWIf+Vy4+MxSk
	laZEwRj4OXPJvgb41InhETC4mZjItQ8vASkSV+XV1pe0vnJwokMZU3yLvgcjDUjKZK/gNrf7Wu+
	wU4vv96kT++Dn2eTqJw6EL6KWAVKx51VYOg/rMcG6EDIHa1RXRLqISVTlaFZCBiLP6a8x7XR4ne
	2t16iEhhMrVu7Wwc5W2lD4tqYqBubh/BHTcnC14tgQQjVtmZWlExxH4ZiPPm+kpq0e9XmiaTTDa
	tjBKW5MNh1a47LYob6EExpoyvZ67Fn+Ngla59OjxqOO+2sbxt5JEXvIvz9ny7q04HA51yQRxJSp
	GkEsWbzI0tjhgVPHl/yIFgvHalwSE4YRBZvh+v1KjHEgWVHWOc4gcyuhgeahqGQHi4TO/DjQr58
	KbouShOiZ3zl0STfcjV6ie1hdtTxwgLShK6J0MMtDXzMJ8kwSuSCoSfX3hTme4Ay5vTxYXEQiBH
	n2CEw==
X-Received: by 2002:a05:690e:1189:b0:680:b867:8068 with SMTP id
 956f58d0204a3-680cfac53e7mr1941787d50.108.1797627419957; Fri, 18 Dec 2026
 12:56:59 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
In-Reply-To: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 18 Dec 2026 15:56:48 -0500
X-Gm-Features: Aa3M54rFxAz766GvZ-RbYlEb590jrftBMBrcfC8Nt6OR2sWs7p9f2DSSuOHxemo
Message-ID: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Heidelberg <david@ixit.cz>, 
	oe-linux-nfc@lists.linux.dev, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 3:19=E2=80=AFPM Christian Sagstetter
<christian.sagstetter@gmail.com> wrote:
>
> Kees suggested adding a typed pull alongside the peek, with Bluetooth
> as the first user [1]. Both helpers derive the size and pointer type
> from one expression, as proposed in KSPP #140 [2].
>
> The NCI receive path can inspect a notification header with
>
>         ntf =3D skb_peek_linear_obj(skb, *ntf);
>
> and the Bluetooth HCI receive path can consume a data header with
>
>         hdr =3D skb_pull_linear_obj(skb, *hdr);
>
> Both return NULL and leave the skb unchanged if the complete object
> is unavailable in the linear head. A successful pull returns the
> original address and advances skb->data by sizeof(*hdr).
>
> The existing skb_pull_data() takes a byte count and checks skb->len.
> Patch 1 checks skb_headlen() there so that both the byte-count and
> typed interfaces enforce the same bound. Is that the right place for
> the check, and should that change go through net separately?
>
> Changes since v1 [4]
>
> - Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
>   headers, as suggested by Kees.
> - Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
>   restriction explicit after feedback from Sashiko [3]. Document how
>   callers can handle split headers.
> - Check the linear length in skb_pull_data() and extend the KUnit case
>   to cover the return value and skb state after a pull.
> - Rebase on net-next db491aea7cb9.
>
> All 32 net_core KUnit tests and all eight virtual NCI selftests passed
> on x86-64 User-Mode Linux. A virtual HCI controller exercised each
> receive handler with a one-byte-short and an exact-size header. Each
> handler rejected the short packet and decoded the expected handle
> from the complete header.
>
> With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
> skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
> for ntf.o compared with explicit skb_pointer_if_linear() calls. The
> comparison covers only the wrappers.
>
> The four affected objects built with W=3D1 on x86-64 under both
> allmodconfig and allyesconfig.
>
> I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
> review. It drafted the code, tests, documentation, changelogs and
> cover letter and ran the checks above.
>
> [1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org=
/
> [2] https://github.com/KSPP/linux/issues/140
> [3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sag=
stetter%40gmail.com
> [4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sag=
stetter@gmail.com/
>
> Christian Sagstetter (5):
>   net: skbuff: Check the linear length in skb_pull_data()
>   net: skbuff: Add typed helpers to peek and pull linear objects
>   net: test: Check typed skb access at the linear data boundary
>   NFC: nci: Use skb_peek_linear_obj() for notification headers
>   Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers
>
>  include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
>  net/bluetooth/hci_core.c |  6 ++---
>  net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
>  net/core/skbuff.c        | 12 +++++-----
>  net/nfc/nci/ntf.c        | 20 +++++++----------
>  5 files changed, 94 insertions(+), 21 deletions(-)
>
> base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
> --
> 2.53.0

Looks like there is already something similar sent as an RFC.

--=20
Luiz Augusto von Dentz
