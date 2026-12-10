Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939826;
	b=f79Q+sVyEGxcND4XxVpugQsWrydaQC5p7mtoOt1tTGF7aBuT/ohAClmDqALmEL1nytl6
	 zYnCcHFWIFsEoCk6W8Qd4ZagbMq/USZtYuhZKJI0KU7DuhCDcww0zMNg5F7W0HEnLFCbk
	 6kl7ecTex6LBurTSMy7DkFoYOW1Sy4IvCxRzIkCqC8FPr9jdRnAh550cE8/PaRKfIGgCR
	 mB/WaE9Sr96afiVmCqAlOyO532wRrLIeztdsuUKhIfwsaMynUHizVoxaB1dYo5EClc4nw
	 nnZly9P5M7jiiCg5Qu+VUgVK5Y4PKnI3y8QAWLzYJeB5M1JeFysl99m0kLp6BFzqI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
	b=WwGPLWnY789Dj/Etsnkag1dU8BDjam7VCD+Wl5Feipi2jGHnJWwRNhNrjFqcNp7O1/Hi
	 hiy7zTVe9fKSAVdSyBoYeYi/XiE9TEWxpr//qyuWvXdhRI1r/4HwhGiIrhEy46FCN5EF1
	 1rpGcktSMmSklVd7wd8I0NWrfTL3eIdlCCYWp8UcCjiO2UPxvsj/GJ/qpqRc9/asmI2nn
	 fQ5RJ/SyOz9TumpyjVlAeZSYbKsTQvyBEcS2YimytGTDqJ5LPIgYug0PyQdiw/lzeLay6
	 IfW73vuOJqO2j4sTL62eD7/BJxfkm76DiUc746KKKHh1U7WRwk1lhSB5WRQ1VMqsRdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPkW4szZ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAEC606A325
	for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 21:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAEC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPkW4szZ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49d611f6938so12892f8f.3
        for <oe-linux-nfc@lists.linux.dev>; Thu, 10 Dec 2026 13:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939824; x=1797544624; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
        b=jPkW4szZEsMxb1XNEqbtWhyxBOjsa88ChSNw6CucY3IWSblEFn2QhkyDmnL1cSmKmn
         lMg4G77ThKszXmDEID//LTUzYMSCkQGNql2oXOm9tKTgIVwAfTAcuS9JQBNyrMNoTAGI
         lKnIonepnm9aboajecJl/Nnhb1YidR46A9dyAracfMGG6xw0dy08pGEXAkIbEd5AF+AR
         s1hvDT8R7SfQ+poN2bzqMBqlZFc5eqyx+GHQvKVTsfznXj7j7kDgLiU/s1SE3jAy4WO3
         E05aLzo0LWvj/QnESq4byPQx30X86vSBbSU029gunyNtKS2Gy5RXFm0s3BEJ0UqWPrJC
         LIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939824; x=1797544624;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1jPrHHuDeS09s2AqoHxwgdLhkw6+dzY6Af1jWpRfgwU=;
        b=SL7RBDF9XwcKq5yy+XVb1z3lwfBq1WUlr+Yoic5yemx/obkWMV7tIP72BUvTgiZdRg
         cUuzMOvXYCH8NQeesAD62LgHrD+dNTYsCMy+CkXogkim2X1Zu72JFeYiLe3aBOPpousA
         j1jKlS/mDGJvphAzIm/GUvLqi8Hhcy/1PLw3y3YwI4krDxritlrDcx4ksGRwBjQnYMcX
         /LZkT9nLTABQL3MOufo7yRc4ComwQXhbXLJTmLPWiuj7LIwn5ic5wdH7aoy5q+qQAmwz
         p9n+0b+pA/svsuueLIN8HodslYXpDfC8cAKx/P8eAMDKmvptJVehlKTa0ZT85TePpvsl
         3u7g==
X-Forwarded-Encrypted: i=1; AL+hErEgZq8RdwZsHRXGlyXojntQjSwhFIDMsSLHDPa3J3htoNr9KISptGCZRqYlkl9kuVSFFk83u2a2T25uISY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAtQJq5XTIXZ58TmWXy+NM4UQge5vxKPOZt6P7o+9UZA9RhTL+
	Kr14yhQO04FWW1ZC0e9mWD8+mrxBODHsGU+LPdnLb/0RT5ILMCDOpXKd0rVG1VfR3cQ=
X-Gm-Gg: AZFdTZchHbx2ZNdOuTR6CV3LCmizD85iCs6si/uY6Hr4iHSORP9tAMvtfmcyHpLNMFP
	OFigdQJ/uZvr2BU6o+nOxbx+81uptF8AkjYEVmJsKAMnAOoF5mBsmHLuAbTeqLXfzhCT8ro/R+g
	7V80kOcIeGcoKOlLDT0dxzoEnRz61iOY37jFSKwCVH6odDS6GpGysTq1YGjGHX/o0rzqvTXKZBE
	vS+DroLIjl9wBRqKBLG1HRnT665IiYXoEWSZzCSouyMYlmPiPmZ3uPO33aSMNw+ZeiYvXiI6bbp
	pxrWRZmRck1fen9Nel+LB6jZVcCTNQfMvj6IlCoRkUOToMMRM2YzhMu12fmHj8qzG/KmpHvn/rM
	XAySFt+tt3Nx7Dy6GKgEWzy6W1ElYtBiKzyiBd5qwQfJx1IlvKqh1D8nkoMDWROcKcX9ulUfHSh
	sPgzlE2abDGryfkUfyCdXGwqNLYgbVfKGpxpHAZu9azH/PI2sjgjzGxSfFUaPaQCe3GRL187kId
	4sLCuidYGrex7ufeuDxkC+wUHEapHXkoTjiEaB8Zpe5NCjy8nz6g00u0yM7LMd7v92flTbRXZ7F
	pj8R4sEDXK2dYxzyrjugVvS3LCa4L+TJOknOs9PrKj8bNLo3Y0mCqU01nQbT0yKDcloqZTPmyQE
	=
X-Received: by 2002:a05:6000:220d:b0:4e3:738e:b903 with SMTP id ffacd0b85a97d-4e3738ebafbmr63066f8f.0.1796939823789;
        Thu, 10 Dec 2026 13:57:03 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:03 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] nfc: nfcmrvl: fix error handling in nfcmrvl_usb_nci_send()
Date: Fri, 11 Dec 2026 00:56:59 +0300
Message-ID: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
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

nfcmrvl_usb_nci_send() does not clean up correctly when it fails.
Patch 1 frees the skb on its three error paths. Patch 2 drops
tx_in_flight when usb_submit_urb() fails, so the device can still
autosuspend.

Both issues were found by Sashiko while reviewing an earlier nfcmrvl
patch. Compile tested only, with W=1 and sparse.

This series is independent of these two nfcmrvl patches, and they
apply in any order:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
  nfc: nfcmrvl: drop tx_in_flight when URB submission fails

 drivers/nfc/nfcmrvl/usb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

-- 
2.56.0

