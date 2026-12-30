Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624462;
	b=yYL89DtA7m57cbYyk5HpyK5KS0sAsCnMZm2A7lslLRF07y4keuKh5oOis6icS7101F6+
	 aaL8t2wtaHwCRdcEWEPwz7xXKa3+29QyUcvKMatUrTKl+0pqOSWGA7PbQwls55oJvUbq8
	 7WjTgj5wd1M5Dnzx4lPtfhUF4iO/54Ouwoy+L/FQaafUm9sD+wTLJ1gpydgMsUzORJKhq
	 sbezDDf+OF85G6krePbHkYs8UFeTQFXwH7XgCBMX9gI9YDMRyCaei+XRRvmO7I6aWFE2t
	 0A43uU+iyDLbIDDVj1CEa+QBElBesfb9PcGX3YAtYO2jiT+2A7XOUXkl3LXPEgiOGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
	b=vzliWdhS659j4b3eZAo7XKQG+7xc/b4AG16iuXP7OaRJP+YoW1QSz1s9kLW0Y1SHYKGO
	 tB6koVYK6ieKlAeqdXZjFyEi2d1jPg1LWtbNpKOWnyvqsdZHvCkPFebeoQslTQIAuii21
	 H3QVk8g95izK7nLbHsUB5lDbyK3pIMyjp0jkwUEw3tgWytz9aZDTFmkJ1m6IQIyleG6w0
	 XkNAzUYo2HXRCXXfe3UyznXGmvtAEOkfE8hP5TdVvmdgbL/hyM0eeMTMkWzDlprNTRbYH
	 QydzP4WqQ4N/f+qdnmsL1law7MTMHbDfXhvvJvF0aMrGxyGooPqhIkS2ibeh1xRaWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqOZy+3F;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864B4606A31F
	for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 09:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqOZy+3F
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so2446983eec.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 01:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624462; x=1799229262; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
        b=AqOZy+3FaKgqoARwl/tRqcTiR45aZV2n0Wp7KBGx3oKO4r7mJ38dvTmUTSAOaOWwtm
         SQQR5NxVF88NsY9OW0AKj9SQWcISgUS0cQmqhz6CaEC/kUt9LegkD8ZpfpUwndYw/uPt
         WxYwJ43z88q5gdnXeSJfsPg0H9K99cqCY4f+6GlApe7JFjzCwls916hbT4lUwSqXENBz
         SridWkYpwtNSWnKF7IpEiPiaU9WskR/1JKZPCmxEv4uvSmTcVf7oRKF1Ur0qXl/V8uAD
         Vm+qUyceC5fwBzAktwkXOMy0rozpkm7EPgDx/hroj9n2q3UMg6bfwbyF9+mM/ZcjgBXp
         mkKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624462; x=1799229262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ht9IEssjD/wMi5Ug/oLbThQUnUDiSHskbcBbKaIHmG0=;
        b=pcy/9/DZmUhDXOqmc0n0MtnIsQsRC9f5Dg4C65ePIPEo2l0NwjEjchr2ESYHSMlQ+U
         /utrbqXowSJECk7pYQADhL+PHgIaLrlBK3f2eIGs+GE02YUlOFllppp7eJo9rFd6Ms2o
         FEzvhNzryNs4F/O98iOq5fU2QUIgbrgsbaWFQkRifeq4rVk8+gxRMYhIoczexlrNE8HJ
         ls4+mKQNQVnUzfQwFT+eaYfIIkI2Fx5hd9kGoAwSzFpjsRRRIHsJC5miP3jTYYRKvfVY
         AutlvoSWr007MXBzx2y5YorKoJkbatBcSImhBfC9cNT7xHEdEL2cZLLxU4ZX4GlB/OhM
         kehQ==
X-Forwarded-Encrypted: i=1; AL+hErEg/9w2VNE7v3e6inSppT1+wHcF2Bw0sSFTIDhRAUIXar+3bNF7wXbXY3RhtSnAWyfBYkYOnboUGFbaS0E=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmJH1oiwC5QG7dgMnm6Pc5Uk+Tud/oLNrVCAOQIC/OzKka+KRR
	dbDA4DKwyvR4S4x+8V5ml9YJJ+m+cJ5SC/bvmkI1hmDTaHsGyQE0Hw8k
X-Gm-Gg: AZFdTZdbZbWQD89g5hCOWEvFZu9lITj9R2RXMQa0ZL4yt0L6KtsT4So/yHOFtGtwSr4
	gHj4oad8+4RghWGphwxCk9Clz3YNKpo8IEXzOt34CproLmCG6+wr9gK8bQdHayjpSc+TdFK8GPL
	dj8WIiqzeM7SKtymm0COcTU8ILL2jOcVfLeGsgvaoR7KTWOtxBil6D1kZ8NQS7y/R3eUDJqeEh5
	eSf9Tt9btIU1/Fwz4asFB43ttstx4VY2rZfuZ1Pkz7sFmxfdtl3++KB3KSTBmfMS8YQz+qeECC5
	SkCYZ4aUgUPKIQNoUJSIfstM5xWwUPzsqLJAZH2YQ4ZMj2VFdDYXElgu3ctuJHIf79nSshhKJRY
	LJafWzY1PpoHW+7wC16m/yrX6rxv9iKLdTedCllRiONiJK2O4C2k1VPk7nTOqLBj8hsdZAlSCj0
	smpTDbVYziEtQxlSfjB/+PrbZs0vbKhwPagG3Ef4sh4Qif5iT1uX+X4Krrb/QBonJ1uZ7MpPwLp
	g5FG/ENaxS//AmoHDBs5+vZRN3X4zUvudIYEZwwkKupq111xRBtYw7i5g1AcG4vcmuPXWvS1f59
	foO42M5GsTO1sjaTU95i3mXR2/VcTnuSUCaCFtq+bQpeRw==
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr39623530eec.10.1798624461580;
        Wed, 30 Dec 2026 01:54:21 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59839432eec.20.2026.12.30.01.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:54:21 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core  response handlers
Date: Wed, 30 Dec 2026 16:54:14 +0700
Message-Id: <20261230095414.195095-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179859026847.2435140.3572804867177510136@kernel.org>
References: <20261227082229.4072512-1-congnt264@gmail.com> <179859026847.2435140.3572804867177510136@kernel.org>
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

Hi,

Thanks for the review. The untrimmed plen validation in 1/2, the
!conn_info handling in nci_hci_resp_received() for 2/2, and the Fixes
tag (15d4a8da0e44) are legitimate findings. I will wait for any
additional reviewer feedback and address them in v2.

Thanks,
Cong

pw-bot: cr
