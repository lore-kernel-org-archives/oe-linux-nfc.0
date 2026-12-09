Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848681;
	b=LO5kqdB3WFWHBZ+pID+dd6AYVCkge3rf0EsSO63mlHir2J/UIezWpqqXutLMfn+rhPb4
	 5rq0eWHbtdLZ9+rYTCkBtFDcpSTT0G11RP4Uex3uutv0r7mbC1cC0tBjKOoiIRJuhafHJ
	 ersZZs4XFon4i+3dY8qto2YXHoylzQKY1CGF+h/f2QUlWs7QOXsrxKbdjbAem5z1u7qB2
	 EabLJr8+tghsL77IVJDkmRMiS9FpOmwVJyDn0qoG7GtfSqWG+x1JCnoOOOQ6rw7yOVfgx
	 vIBcSSoweor+KO/533jh/uNJ3qnl+OHZeOspUFPTLj4+I23lUZs0jT1etI/0Qu0k9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
	b=TtrNZHVzPyEHouqDPlEDRaJIVpyeF1aE+FoSiahIapNXchHDyfeUnLFd8UF8n9HrWv0+
	 jQVI5XCs/njNL18BYPlS8SEOw9UqMf4G1QJUzfgdg2ZKas/D3radBPmbSpkgs1gqOTqjB
	 nkjlvcdbcXcG1kjdgd+6hsBvHOFHPtaGT8lKKq7IgMdXif27RhB14tulSXKUlOU8AnLwx
	 kW7KHKHkvuwPA5GCWeDSBjB/wjqap34APQcgtmepq1VhJ5ZBBajxDiN0Kalk1/CBhSIPb
	 wns5RnAe255m6QsaEGETADlFg02gj+XxsPjYG7yiVAxAmTQ8dVOQuWcYWeJkURrpmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1Ov09Z5;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564E0606A68A
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 20:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564E0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1Ov09Z5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so893945e9.0
        for <oe-linux-nfc@lists.linux.dev>; Wed, 09 Dec 2026 12:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848680; x=1797453480; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
        b=Y1Ov09Z5pfwsR43VpHKhp2bTjlbKyn3t98n948ROfSxPqxaUYwKLld9gbn1uUQZouy
         HIJjd8Vss9nr+fOvlA6GxWotgSrGoqfKwETHKWnwelOxj5nrP1zmrqqlZWa0wSNTl30T
         3jI5+H7qezE8E+0ePokr+vxD1UhLNaLq5RovIMHgdmbEGaatmgR4tR6SFdIW/DcIbuX+
         H1mV6VJCsTyvtGY7r36VlyOyGJNfoL4rbwLBW2ewvh+UCsApB2NoFE3/315R4npouOBb
         aUsFyRqo2PG0Qb21bFoPZKrbJ38zNpk5605gWBf3FGVW+Xm8yywfgtY2UUWK7k+nvP8/
         RKEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848680; x=1797453480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgfSFDFNgOX/azkXy/NmCSpiJmM5kHW1zaee3u/c6/E=;
        b=UrxcunAHMPMq50wx25JmHJB1QztxnWQwzp7I+BZN4acD85ztoFBhZSEaQLUnYb/3JU
         Zvw1Ty0bjNv1OmvUUmq/aMvLLrburOS+GtaINO4TyuBv7lJfpDYPQoateY9kSF+7ajYU
         42yoY1XICo7SUSuewe/T/ZRVC+PgHZ+Fr2NffU/sH01PMQlo5LpZ3ZD53RCUmv0BAuSR
         JBEq9PSg+CsMtk6F9Z+ABiAWNAUczyO4A6+w1amkVmA4mDf7fPRb52Uhkqybfq+rtFKV
         Ny4cbPa6eGhAY3Om9NY+BruKxFc9hKo30Pe6XJb6Q56QxgoLyFEkK6vvJjU9jZmtpTVX
         PyMQ==
X-Forwarded-Encrypted: i=1; AL+hErEh1cFPU7SIfO9HhiUN7jYgxuX4Vw3a1CyHVvOidBenKYr5QH5ogw1lz5RUhHUoI1mdzX3AtJlUgejK0JY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Rx0xhTVUgdhh2qIDQmHHCcJ8LTdpPiLzsdr3vDbsVRZse07wv
	3vUbiD+a1sp0KUDl7q0FYSjaia9/CqE+J0fUan/mOt1pBhWjwFIhSnoy
X-Gm-Gg: AZFdTZehDePDNZL58X1baQWk1A0ni4KCLQ9ZyoaGGfrPbH30XsFJ4hhZTSI9PU2PJ5v
	yxWPs0zJsOu0lOSuYbu+sqtlVlMub447guUAbqaafpHtngnhTXgeLY1JbqU5kpwJdUhRfiLtSqV
	jIwaWpXUM2D442fDV7zfUX0tewMhns4XCuauRKOOD4Al51S6aaMweoDQ3ZULb53Z2GGbxYID3cl
	YmWba0oW2pXGvCv7s5cwfcxDTLmK600s7qmvlv4VzuRXjUQWZkC+wbijrRb1vGRMSYDkv6cy79d
	escN0Zh+Vv75YaA1rx0hJXXRRR5mID3qENwitTlExBHjEAEaDZhEkLz0ZHLxJJLJh3WVBoXIR6t
	iPv0gh3vWMrK0hg9jNv9WD4g1jSOset7L/yZhx2bZTmwaGPIropIdK06mRbMyWxSMwpNjZdsdJX
	p9tfBjJWabiwFm7v35pSi7kYUj/KJKE9pHpHGWJGhzImzFD2IUcqqjLkx7+0/UvtFl3Bn5rkeGq
	2aDHndl0cNwRS0U1tvFHDk2ieQVADvpwS24qnyS7q/8EqtCXysGbnfXD+pt8y64IGUAxUfFcTyd
	BEWUEweKw5QtkBjHk357SbI6xuBBNzkLicRsRhj/8jrvs/OhEtPqSpuxCBgKGN4WPN/5LLzBHlU
	Kj6XOJM8G/GtbqMTWHsM0rlBS
X-Received: by 2002:a05:600c:6a9a:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bc0ef1e240mr49999625e9.2.1796848679701;
        Wed, 09 Dec 2026 12:37:59 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:68f2:6f42:948e:cabc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm1943875e9.4.2026.12.09.12.37.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 12:37:59 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Wed,  9 Dec 2026 23:37:56 +0300
Message-ID: <20261209203757.29128-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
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

On Mon, Dec 07, 2026 at 11:29:01AM +0300, Bilal Yazıcıoğlu wrote:
> nfcmrvl: free skb of deferred TX URBs

The Sashiko review [1] reports three issues. All three are pre-existing
and not changed by this patch:

- nfcmrvl_usb_nci_send() leaks the skb, and leaves tx_in_flight raised,
  when usb_submit_urb() fails.
- nfcmrvl_resume() and nfcmrvl_bulk_complete() test NFCMRVL_NCI_RUNNING,
  a priv->flags bit, against drv_data->flags.
- A TX URB can be anchored on drv_data->deferred after resume has
  already replayed the anchor.

The first two match the code. I will look at all three in separate
patches, so this fix stays small.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207082901.75050-1-ahmetbilalyazicioglu%40gmail.com

Thanks,
Bilal
