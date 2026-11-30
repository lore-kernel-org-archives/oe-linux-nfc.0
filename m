Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002501;
	b=UdEUrBw7s3AfAyOmy3MKIl58cBAkqe0891iJYryIfl5PLZnieqs6Xw94FhY90ey3lD6B
	 ts5+dnRwshrHL4jYZTEP5Ww2wVnA0thQB0QdTjiq4O3iHYmLf30202KT/kP5L/VrbGRXr
	 hm4N2JXg9UPBsGBjRg2DBbrYyuQcCnRJ8idUlOFNUvRMWNesZIx1vkD4vrQlKJ8Qn3G+V
	 gQ0fWFvYCjJ0bTc1kGirbaGzYejEAqWTf08qlSs2SRvVeGfipJgBqHSYhT+qkdWF3pINL
	 dGzNt+lHHfprO63o9I9VxaNLYLjbNgdR+m020fPAAl5geqsk8jPBJv/DDRKyRa7ZGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ac8aXaJXRn0vTaWZu6Gpegn/vQuKmQzyriXv20c7ss=;
	b=wphQxlRwiitGU3wf9zSO34kGqWZtTE8NCaGjhsuM4M2LPNJFwHOzk8SIvNiBV25akGja
	 4lye6WCeQ36yhSTwkxImpOla/pDTQddRyIzeyoJF+7iq/qmhCaNhsSd2kd6I5ZEoV/sBY
	 4Dw0Q8HbCaD2kD7yaXBj+mT7nJMpzmA15w2UtABtWETO3TfgI66GwTMvCngA6prMZ13zK
	 BOB+St4KUuFEQTBJ9JRdNtyJkO87g5G4I0mAIoCXxSH6bz/7yv+wmq4Q1g50iUp6gRn6S
	 YrOZ1wrfRsnJwCTVIg8X8a9lHc+v/+5GJ/sKfSoRlUH6Vj7g4KzF1TJXJyJoYgKYk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=DecYWPKw;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEF1606A327
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEF1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=DecYWPKw
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f06ff94acfso45405765ad.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 17:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796002500; x=1796607300; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ac8aXaJXRn0vTaWZu6Gpegn/vQuKmQzyriXv20c7ss=;
        b=DecYWPKwYeFKw5uQUf99owd9IyeeMJ9HeyuADOVBRhphJYUBMV01jym1dxHFG5ufNz
         Lv9+QCS+QIDScOshih2WqGHUgTG6+RIHleWeGNZPrHVXOdABcusLTxnzKnZs6TcPYoim
         N/rj68ltaK/PrUAFTf/6DWED/gVYrHw99Vqvg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002500; x=1796607300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ac8aXaJXRn0vTaWZu6Gpegn/vQuKmQzyriXv20c7ss=;
        b=OM/3TKAlMbGYpA48DFQXD3uyLlZs9CljEp9+VlTlqvMa0he+ssHLwRxI/op5bHn/9J
         iMR5Wv35N+pA5+kVNP5UDAnIQ7+uN6UfFpSx9s/QqFPLpyYr9QlVI61eyYeQ3GUHZ9W7
         d25oV+Uk8m0kmTefSARULsV98WYwB8Z/laC82QU9ZD6ZXBLcmf3HQ9QjIvNkhnVs7Aur
         VE6ogghEhboJLx+/R1zBOMvmOfhbGcMp2CD6mxi2/9Dnx0soCn4LKNk1X6dvxHAnjiQw
         ZwKXZ/6j36NkOOzW48gurYjayELX9CDsVV9/tab1yVi+WybFIhI+OMjnwxApCKkwNwsh
         I9kA==
X-Gm-Message-State: APuU4Z+ip6vTk24NAUCGk9wgnpE4ntHiHmgAmh2YKVoF0T7/vSwmkcPq
	VftNYFPh1ObC0tC6YqLt76jw1NngIS9Tq7P4IEcNeDnzb41dwibCBG/PCd7fh2JKjO8=
X-Gm-Gg: AZFdTZeYa0VuADIOmla3N8tHNQ298d7OqLXQJsQlVeS/9mlzsD9R8ZIc8vjADsM3d6J
	k+I5hzYC3j/kSFxNo1jGJzRCqEqqRGR1dUPd3N3fjBfOm/bgbEOBUick+dA3ZxzhG5D6tgLzmmO
	OZ9pgXexgHAwFGEH47p1VR2WGZu5RmbfaOKwQBDMWFTRzq2f/fNSB7pUpwlPipRX7r51dph1aBz
	DSoRRM3yVWdAmMVhPFfBUraMMye9lKsUrf0ReC4R0eOzFaNggowRfg3TaNMdNHaFXt9SsDNJy1v
	Dl5s7UapgkRWB7Ba1nCrNsPYwk90H/Ow203jH+pdhDfmFZKJkm4ZT1zlvRBLn4ITav3IKbrowWU
	klIyhPwI+Y93jMVjdTASjuY8GXsf8TizQCng9Fy8xIsiH+oErxCtQk5L4AoMaTCip1tZO/3DwH/
	Ey7aN2QNpdUNlxllcf90XOw1Gplv12hpexhPX5mMz2yHTUoUeDzRDA0XDdtPFXszEan6EO8w6gT
	8+e1T3Yx8BhdpQKrozOVyYQhKIlv4yPQpE91T0o45IWAtcPvb4AE6pdRX6ObhfU7EfecJWq3XP1
	FtfsiQRTcGJgFT6C1s2ZGfjs1OqFyC1KnoSIjczU3gxa6r3+6LdeGORm3RThSSdJoUwuG1NiSp+
	Rd+yT6jYLrUfBP9btfGXNi33lytuZsleO+qTD/S4+Y6CIjcm2dfOA2G1cqFT5STFJNRxE1rn7Rs
	NJKi69a82yuA==
X-Received: by 2002:a17:903:1aa6:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f09ca7f39emr213845585ad.70.1796002500612;
        Sun, 29 Nov 2026 17:35:00 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm153878445ad.59.2026.11.29.17.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:34:59 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Willem de Bruijn <willemb@google.com>,
	David Heidelberg <david@ixit.cz>,
	netdev@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net 1/3] net/nfc: llcp: fix the 16-bit truncation that overruns the SNL response skb
Date: Mon, 30 Nov 2026 07:04:53 +0530
Message-Id: <20261130013453.1973843-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <willemb.360aecefa3166@google.com>
References: <20261123023548.3351531-1-piyus@iiitd.ac.in> <20261123023548.3351531-2-piyus@iiitd.ac.in> <willemb.360aecefa3166@google.com>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Willem,

Thanks for the review, and sorry for the threading mess in v1.

v2 is posted as one series with a cover letter:

  the series: https://lore.kernel.org/all/20261130012208.1962491-1-piyus@iiitd.ac.in/
  1/3 the SNL allocation truncated to 16 bits:
    https://lore.kernel.org/all/20261130012208.1962491-2-piyus@iiitd.ac.in/
  2/3 the skb reference taken after the frame is queued:
    https://lore.kernel.org/all/20261130012208.1962491-3-piyus@iiitd.ac.in/
  3/3 the NULL skb forwarded to the nfc core:
    https://lore.kernel.org/all/20261130012208.1962491-4-piyus@iiitd.ac.in/

All three patches now carry a Fixes: tag.  v1 had none because the clone we
were working from does not reach back that far, which we should have said
instead of just leaving them off:

  1/3  e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
  2/3  1727cf937401 ("NFC: llcp: Fix Rx memory leak")
  3/3  122c195872e9 ("NFC: NCI: Forward data received in Target mode to nfc core")

The cover letter says why each of those is the commit that introduced the
bug rather than one that merely touched the line.  3/3 is the one worth a
second look: the NULL has been assigned since 2011, but until the
target-mode exit was added the shared exit path only reached
nci_data_exchange_complete(), which accepts a NULL skb.

The recipient list is now the full get_maintainer.pl output, and each patch
carries a Link: to its bug report in the commit message instead of being
threaded under it.

Thanks and regards,
Piyus Kedia
Kapil Vaswani

pw-bot: cr
