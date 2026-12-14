Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238532;
	b=02LiXq0BIAG95x2CCoE1GJ7MnWCYE4rQub0jxznSSVyV+pi4oUl6HLoPsI+YPPIrARd5
	 Y+THVXmsyazRssQvjuzBTHxjXIBS/2vV9mCVhhoFEMBWrivh80QUt+1ixwBLInUjVyHM2
	 P2Pe4Teid64mcv6G2cSOkDq0jYpKDECzm2/rTHaSNGdDNH1J+i56+2DZCVNWvAXCMT712
	 xcZm/FRKThGZPk97GiOrwaiUEvjCik5oKmcTHb1r0slM3JWUSWDe4tH3tmF3XsvGFi8Yz
	 gnexjIBG9HYKKGYs1/nFKwIGLs+qO5G7/9t+RmaCNDBqrjgXMxoQHBUPxG+yCC/aPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
	b=w75CCoZ0JJ/52G8nE8SYd22Pa9fYRw+603UFKaaOgSiNx9XSkKHJ9W0MXlGbmoPNAQa2
	 m4g/vu+IaUezIm9QZih9rKKd3YbG1pr915XAL4Z9UCoRkSxMsPOJ6DYpEHctBHZllnDJt
	 n9n535QXaxyDwIXPH4CiS7TeKGxjnHTi2D2bNKS0xhTe1oox8crSVYvNVUqtTsBC1RhP+
	 HpeHvLUyDNT9SUNo5f0I5UcP4KPyU4J6EUShyYlXDZkkFql/y8IviGBsSHk2fPfq7f//+
	 L5zgiDqms9PDBzIUygZSjlt/6AIZJ3tlXQ5yQ9syQEtm3s7fdhi9SapMBM4Ub9WUcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mr7K8sSM;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8542B606A31D
	for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 08:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8542B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mr7K8sSM
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so856331a12.3
        for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 00:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238532; x=1797843332; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
        b=Mr7K8sSM9E7bYNzBnsr5zDxpjjLatKEfDaQBvRRQxJUMdj7UmdKL8rCpPBuaMmzKoi
         ImDPl/99OR/Hwcf1GMiUpuusbpIAiVgUBUkQzw/sNZJL/OarKuvdHiZRefoLQFUWBIJJ
         M2e7+DoIVUbnZuECAvA1hYAY/gaTqJ0D/Cpyk1rUdOduXwFsBxyiQcxxVS2JmeP90ULG
         9tH3/Sij4Fk4WUF0UA672AGWPmR6Wq1X6Z8HJO4zj5Ds39f6ao05jdzaRfv4UD5QUFE9
         4DZNwqFSW+008+Simpo9h9XRa8HbCKUyuwhDbxWCYeoMQw2QaQ+pgrMgUwP/MXTCQvoh
         +lpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238532; x=1797843332;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
        b=Pp5qImo/CCpYimSXgcjG/t9/lLCwyuEUltwROSBoKY0YHt2jqqBD8U9lmTafIGoicw
         t1ewbVa1Ow6ziwiXVeyh2LS8X6ioRvjfmKOZy1bjAgOvpOzTazkvxgTv0OKtsPIPf8ip
         bty/LwJapOmMyZ0WzdRXzfJ7VYjJl3R3AVGljYzyuy+p+gxEgk3gfPpbp1Ww+pM3ws9v
         ICcg9BXNe67FzBeBulP71N0GTfAigO4BD3g+w20tGq4arJJgHQ1yV7mgngGHwO+MFXqq
         GPWnrSyXYFK0hZXz6Hq06Dp4OkPurq36gSrrkM3QoEqYl+4dmfGnAoWwgdcQIFjiSOKF
         SBKg==
X-Forwarded-Encrypted: i=1; AL+hErE02M5Rhgf0hKIVq02VrqWN6Ltq7mJLZK3zEjSXUoUDdG/YdtPR91s11QvR/MkrM35rEm2ZalaYeTyp9es=@lists.linux.dev
X-Gm-Message-State: AB4q+uErVTBGyMy1A+BMaghoEvwMrtASFYoxJ12p3eCVN9nc2Qe/L4VL
	dEPJCwTKWHv1umIXf+Npvbk/biDatpKiu2KXZH7fWKewWH3pTudaLW7Y
X-Gm-Gg: AZFdTZfVbtAlltYI+jfuGwWNG7X4lOWCXGzanPeN9D+Iq81g9Njp4Zf7TV7FIANZ1+g
	rvDcybYHMcd1egD+nsHdx+mELnFxA5PG5HaJDgjqBNxuMzPm2wN41ks1kaC+bTm7WxZC/Vyu21H
	09qJ81rCfBjKjrtN0yoftX8goarcHLbFL2sSAKek0R5e8sr5fo2g7ek+ZZ/4rWP4bHZZQP/H8Uw
	fAzEahz9N9h2YiHmBoi09RVkZtvobOstPXAxOXnw1zytvp0B6PnzZOsLyAkM9mGvwbO8tekLQJj
	6r91lXEJOxJBc7QTsOD+I6C+nZe9e63cCL+M1QTJFYWRkHnovPP4rMmGbd7t5O8WIjTV8dNdcWJ
	5B5wJMYAy2GLkJAfDIid4R9VCEAC11Vd1NEU/Oc1wunSda0FGykAI0pDMWNCbuaBwruMvpxycvy
	sRR5WBAE7ECWpN4NeFHpMkEi7wSG5/2WIXkDlOVKPjVy8X3BGJZn68y5ZdO37EmrUxSeNyLRIDO
	/CvH5sAgcI7YxYBhXzaa4Wgq0/MD8VY492WJADnXEtT+aZZSyfs/4bRPRS4Nrbypa+LkXwLk/CN
	bqJ3i1yplU51zZvFGkCk+aG1rLfjJxbbmINoVCAeowruM/6PyA6vpVoRwG0rsJnx7DWOqJa2GIm
	M65+TOsy2uVgJMw==
X-Received: by 2002:a17:90b:3f8f:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b8ea0198a7mr4898592a91.41.1797238531826;
        Mon, 14 Dec 2026 00:55:31 -0800 (PST)
Received: from ping1137.eml (n058152022233.netvigator.com. [58.152.22.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm16321385a91.14.2026.12.14.00.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:55:31 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 Simon Horman <horms@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject:
 Re: [PATCH net 1/1] nfc: llcp: fix use-after-free when purging local tx_queue
Date: Mon, 14 Dec 2026 16:54:52 +0800
Message-ID: <20261214165452.342750-ping-xuyuqiabc@gmail.com>
In-Reply-To: <1792999447.107874-1-xuyuqiabc@gmail.com>
References: <cover.1791171477.git.xuyuqiabc@gmail.com>
 <1792999447.107874-1-xuyuqiabc@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi David,

A gentle ping on this one.

  [PATCH net 1/1] nfc: llcp: fix use-after-free when purging local tx_queue
  https://lore.kernel.org/all/1792999447.107874-1-xuyuqiabc@gmail.com/

It holds Reviewed-by from Simon, and the two AI reviews (Sashiko and
Clashiko) came back without findings. Patchwork still shows it as
"awaiting upstream", and it has not appeared in net.git or in the NFC
tree, so I wanted to check whether it is in your queue or whether
something is missing from my side.

If it needs a rebase or a different subject prefix for the NFC tree, say
so and I will repost it.

Thanks,
Yuqi Xu

