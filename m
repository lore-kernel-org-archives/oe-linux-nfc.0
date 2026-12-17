Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523507;
	b=EzTvXq+C6e9yYOOwFOR42GlYKebY9qU8ohrdookTUPVQrcRK/Gkp7wVlH9KkAPUECkFu
	 muMnYTclzz6jo593Gp5BMPGf7VzesrX3/Ty5cCsFrX3oLGPlI8V6lnhOc879GiBhfEu+x
	 ULYR9IvlvGlAOziadWThrUvehVKFC71n4wc7mLRovpdCzwQf43R9unVqkbBLUybymIQX8
	 gKXfyJRV2Hh2dl+vB7CUrAUJgSwqqu/0FwwTo9RczBnHuUteVojSSl2C/Q+08uST4J+lW
	 +8UFLouVfCqmj66G1QXb67r5ghiFhggKgd1Wc1UXBLzEO0hDlNUwPVYAPEDjOZUw1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
	b=AHJm6jY8dQYesbi5gCvl2CoCXl24JjI1rToPlF/Dvqx9WxRoCcb9OGcFYybRamZQGTzA
	 smHA8nzNri4PtSUumMDHxtsy2w/uZuSY8nDgwyztpNlHEr9f/J3vv/UVmWvgknkEGo3eB
	 s08wMdhcRPZCHQZ7CUVR3BCGNx43EXlWY2dedW4jlJO4X8iz7wovteMmvvq3uxTLtkFaR
	 dGWHqbdOTArlDKpNNlBHnvRRlrdv7oqYuelIB1TAsknVisaCSQDDdJVNkFVcKHQtPoMQn
	 YDX0MIDdelN6vVWw+a5aZ83o29ZSqlCTjSgqGcaywkFXBxEwrAez2Vjx5WBtHjnK+dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RouL92KH;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDFA606B7DD
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 16:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDFA606B7DD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RouL92KH
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52759d62feso20859666b.0
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 08:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523506; x=1798128306; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
        b=RouL92KHIvnASyNwwpNM7LyyZRIXAHk05v9tN1Zb4MpOl487M3/Ne3tLZH8mH7SK8P
         /MbGtxCVI8Gj++DOoeQtbxT3X0jsg/Oc7hCwqjG48mI3+R5UR9Ziqj6jTX9UVVC9N7f0
         /0WH1Tk9/epOE/c7f41r05B36yIwhgznZ8V/j4XbaQoDJwnpSJdR1fOQ1mk/R/400jAT
         CoCoeLzYO1tfyQclIvDSYFOekXMgk9hbdfGxXAbHVUcY8SsxB68q9WiwNcGifUDKs08T
         n4bePhX0rz66XKjj+JeMtwyu30VFx1IVUiRNElpI9mOmyw8hwbWCqVV8wyoDj92nVI1w
         /j0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523506; x=1798128306;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uyp0bzX6zTel3uLmYJN5sOF8eHUNyctP4+1tkEf6eNs=;
        b=AsrwB6lvEZ4aZRlvqcTCDb1fc7CvgzzCozue53rXJJNqzHECPO5ZbjjbUtlDcPupRt
         wiijbhcRvNmmdg6QIjuDIm2foCEZzprrOH14dDG+FOX2PIj/N1JY/4AgP/IekFx6USa7
         /CgVQfVGVpsVNhcMxbWwg7mfxfS6zSTm0tXMoXNuIX8BdtKqNeuUn2dSYK18tzhpuPvl
         14Ji/bwfNCWOeF6/BelkJEYa2JALPz+2gCLlvDLPX4uJVBcW4viUlTzuRXbW9RG1rAf2
         GyVUlDnLhafbGAgpnVKkAf40UeX4vWZEby5BLB+YZeXhUJrdIkkZuLekgmxRRm8CJbAe
         SlWA==
X-Forwarded-Encrypted: i=1; AL+hErHFjgjEtMAfEZxHEQ6aqZN3/amkgmbd9wNDHoKQNJjPaoZVskbc5fVPUFm+p4b7zisRwRjXGJVgoEUP7EM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFNL8knaNil4GHWtFHXAen3b2ScrThcSgzTO1QNGe0e6OWFjiFY
	b/Nggokg92V2Jk1NU0lk4b86t77qowbppVPh6SsCmseTiuKOHsoxgGxh
X-Gm-Gg: AZFdTZckO62T+fwu+34HjJMtbp5Hfjs13/2R+UepYhjSAaHuapan6DoIUOHma3L0d2q
	ni5qVJBF40y2J8J2LN28fesbCQdyz7p7yxDDQCASWteaS03TjVvuWCixLmFlP4fr+81zeFe9pwo
	3WbkaSxYgAjfh591W/g/htfJ1FWrn+IhWgDTP+chRa2/VFpr+KAkd8g8lvQ/FiTeMfRJG2JSWez
	X1J5t4Sfzig6jHnSzFkPZL4wWrplmWa9X2vj8VsyOmcV6OjtVoyWhgLUb+9wKjrLADRUFnjSc0Z
	WWBWBjlEJs/IKX0ifco9ZGi3GVCznVL7fGN13oN9d3SkygP3tAXGJ32bC1RQtfP9e6LhyXnu6aA
	XqSi4/DpPFPqXBtG7M0h+9DytqMapLPpGFou36lKOYr2ZYlWhq2l8SwuLlDYX2SFIylfhTwKFcs
	FZBtxeic8PBxoC3XNacEZ6PjGnSB5vDCmbTThNvm3VdkHbcoNtTdfvqyP14P9vYifPZoqC8os+W
	fZyqVRKk89dMuUUkXxuc0LzQFsRXAp98j3OsZBG5PuO+pfPCAGelDwFuB3QbzgNkmdxDgwY07WW
	fmpixPKRHKObSyD6R0/G32AEBLi97IHStjwDodH1b6ODlRJ4GYkjmMNOnrqe0TdiBlvAS5Lz35N
	+LbETkf0XoJFlHI7twnWxCXCm
X-Received: by 2002:a17:906:1dca:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c56a35b7579mr166068566b.2.1797523505274;
        Thu, 17 Dec 2026 08:05:05 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net-next v2 0/2] nfc: nfcmrvl: fix error handling in nfcmrvl_usb_nci_send()
Date: Thu, 17 Dec 2026 19:04:58 +0300
Message-ID: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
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

This series is independent of the following two nfcmrvl patches.
I checked that they apply cleanly both together and separately.
Those patches target net, while this series targets net-next.

https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
https://lore.kernel.org/netdev/20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com/

Changes in v2:
- Retargeted to net-next, as suggested by Simon.
- 1/2: Reworked error handling to use goto unwind labels, as
  suggested by Simon.
- 2/2: Rebased on the updated patch 1/2. No functional changes,
  kept Simon's Reviewed-by.

v1: https://lore.kernel.org/netdev/20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com/

Bilal Yazıcıoğlu (2):
  nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
  nfc: nfcmrvl: drop tx_in_flight when URB submission fails

 drivers/nfc/nfcmrvl/usb.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

-- 
2.56.0

