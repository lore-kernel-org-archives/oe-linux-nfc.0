Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624519;
	b=45JWP9Ww5RVPX4pCBmGE3K5y+yo9AaNo/4z1/JRvGvWY6WHK+ExQFpxzGW1uk5B8GI7d
	 LYpBwGPTQlFOxC/VPGDR42kbSqzg4Fj52ISzuNabUEswORsc095B5XDMFDfJCCOTtcQ3S
	 kLQ3Ar/R9BOeMcDNKwJ12zkiDRU4Tlnqhfz6e4xOP+y5KWuFlU1DQu7+MOCCauDAFHNpo
	 3ITiVkUQWqDVNIn/TbH23DTXBItduCj7iKRBYQZ2NsbUy06u39MyHxD4Q9WBori8FDH4h
	 RG8P6g6uK/aEHdVmn0503Qe0qhZ9Y8iNcPugZ1dC9Rva+sfzpKfG8TjGgzbqqtPXwVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
	b=zrANafmCLn8jxepy/q5jF9H71m0IZchzNNd3RNI6qeoDzKxF3GU81CqPkO5f720ukm8+
	 u79aowoVIN2jQ6t7J4aYWKiWbHfbaseh/vWzY4nZxAzsynwq7/7CbsacsYZ4j/ShJawrW
	 xq2cSh90lCccGtY4exkFGs5NaRiZj/xDsic/i8i0ipPpMSPzs/AjofwRsxEjOHSnjeYhQ
	 3m7D6elqsZlWh9XrQ3otkYjUUP7tuTe7B5+oMNx3U6Ku9MOOpQ9YBkkGir9qCtiYWIJUC
	 7GBQynDGvOQgeowbuGWHYO8qaobdVTZpnsB+aLrRtHmPNaxdAA7ZTXwiWzbqRDtv/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GW8HVNKp;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D42606A335
	for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 09:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D42606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GW8HVNKp
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso13439552eec.0
        for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 01:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624518; x=1799229318; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
        b=GW8HVNKp8BYA0dizRDM59qcLjatgyfdIXsaYhyqFxlY0uRhBvmEy0Mtgctm/XWWmb0
         ZoGjTMckP473QcJ12UA/LlGx1f4dsSX+ZCP7/dFWLPVOnEmXozjUrw610ehHEt9c9nLj
         SXxaxki/PzUHwcdWElfr3caX8+HQOc8pNMKO+yRs9zUcXQ8aG81JoMl++plviFgq9WB9
         UV5DVAPYRqDnqJKnGZfgmo193Bte7GkhNR6z6lMyurbTOqu4qa3uwVX54P8UOZQyjRni
         uZnFS1nz8jCQKKLoIDnBpgik12tSJNs9dfCnepRImhE23iARt+MSYUHtmdszCyON+POt
         qfhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624518; x=1799229318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7oTC50MZMQrsbG7bTveHyyyDTi/AlJGxZSZI4VD2S4=;
        b=rgT+oMj48Tw1s/cyaoodLaWkrQab/5suDIBluUohKlg/l7ytrE+8UbKHzvmUNp2gVt
         bZFTJiK4UuBGQvhWwQhmpV5D7zLG9WXS0MQfVJvK5aNjcGiq2H6hwmhSaou8i3WkpJoG
         V3XwWC1tSINaFqDK1h7uwWmamAWGftOCrNdP2A1l6CMEK3SYsbvqw2900GLfQbu+cg/5
         K+hwI1wKVFmj7mnYf8qEtf1VoN1hXH8UWm1vZSHbYsuvFxBoTvKnNDsTP78uDsWD7WkG
         5q82ptJ9DVxG0CQGkW/QP3ppLL2FnWvO6Qgh/mm91Cy4D0U/S3dv0aqx/umjU55CqLSL
         QuYA==
X-Forwarded-Encrypted: i=1; AL+hErE1S7ZiWg5IVRdTibv7fIfho+aBmdazsfVuBNm9nSB7Bl6JnsR1FZSAwZUMh5dXDzkcYcWZF4377qzRdG8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPt2et5OCpBvi4MtEoNWFVutJVfkFGJS2yKLHcgoVELSf/98i2
	3SkowPWniaMSyDbCgMoZ+g+GXgvXuMBByTPalbN8XRKshTCp4uWK9oNV
X-Gm-Gg: AZFdTZfil6UVuFBoLzRyiIOWezbZhZc37S+S42qZCUb7uPW2ZgPrrUoPJ2wshn/UdM/
	gnllGqxLKniaS+ygJt/EmtU3OwxOMqSEKpt0OwrQjeXDg5LCN5EbcnywSX+omlY6TUDrnwgu4c/
	74KDdJNPQIeC6cNxRZ1tE2BXZeBOa8mM/CBUsqQpIdurcwgGgSr+5kN2AJtqrLm6BIypiMZuYhc
	gB/nwoC5jkk75/XCX178t7f4UeeKMXf6cySkkyRl6RudsOQHSbRI5bU1nRZpmIsmus/91bZ5/BQ
	2AO+zZbc9FFy5HPmbLyUG+7ifLt0BKmr0uClvRWVIAW/i9ihdzrSMOtjYcLGf0K1k0MyBNEB9fG
	8JuRO7r3XenpaG3UtOngK9q4rp76QgOVbHiQbt2hL+2FgURUfcP8XyJxWmh21cdXcs4GuCFOPAK
	LfYUP2SWfW+jx+5acWcTKZ3I3YGWpAK27ofXyiq2BDUPX8FMDuCv4/PbgmgGlnpswKFNWK/20hG
	nhKSrlO5Y/I2EyOh6weNulZSHHw6Wk3JYhz1F0VZeXXcDr151nz65yL5TogMh0xxu1CHCaCsSEz
	MTJVuARrk8ubHYeVNDhKtymQY2H/s74DUbW+TU3GKTsaCg==
X-Received: by 2002:a05:7300:434b:b0:386:b494:864e with SMTP id 5a478bee46e88-38b277e6304mr36867201eec.15.1798624517039;
        Wed, 30 Dec 2026 01:55:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm68383119eec.11.2026.12.30.01.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:16 -0800 (PST)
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
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on  HCI teardown
Date: Wed, 30 Dec 2026 16:55:10 +0700
Message-Id: <20261230095510.195881-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179856999764.2435140.15593998066686844261@kernel.org>
References: <20261227134418.612271-1-congnt264@gmail.com> <179856999764.2435140.15593998066686844261@kernel.org>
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

Thanks for the review. The data_timer / tx_q teardown gap in 1/3, the
additional early error exits in nci_hci_data_received_cb() in 2/3, and
the hci_uart_write_work() / error-handling points in 3/3 are legitimate
findings. I will wait for any additional reviewer feedback and address
them in v2.

Thanks,
Cong

pw-bot: cr
