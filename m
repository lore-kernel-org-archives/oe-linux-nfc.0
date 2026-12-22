Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939210;
	b=C7QH2gprx7h/iGzn7etP86dWuh186McdhjXKpW88fZx7lgiNldGPub35ehv76AYFaAYy
	 rqguq3aDCC/VxoKGwve3hmdwexXHPWh+mzq5Vrj/0c1oXu88SuBb1w617CKzM8lfD2nTI
	 DzHheaD+X4Cx0tb+jzVGsR+h4DQp2lAFAz42WOaaRvkLZNH+okdsty4biN7dL9qtmEhCa
	 MZZTBf2RvcaNd3zGB/d4518c+KGxVmOngGRjqftb+P9LJwtJwvZXOSge00f3Ijy3iuQmE
	 UozN4ra2j+HyPLPwag/SzglRxHmdj1uco/XSPAiSQixjwYYcAx7UbX86hPLs/dQZFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939210;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MHfTMtK8iZlemNCKOgNdlISce8G6zhCcoohXdEty7B0=;
	b=WxQGK2rFhrt63z7Ev32KhJa0YlSKi2+h8G/cK/gDZb/Oaa17pRDcrR+djFX96hVQMvRj
	 bfDbNAmq5RtoP0AnxAtm7M2gWe0Sy50GKetUf/QdxDIqgcXr7pfLOSvXA8W6mrqNSFI3V
	 B4L6GkwEn6Y3L4NUPTGEuCnhioUF7PiqYDotCLgBvKmLPSVPRuvRctIiLDyjzp2mCoBfm
	 epZUymob+vW2baXCy/8VbQZ4ZokQEqIVYAIgy4VAudnSDhgUBjkjslkeEO8zNSTid4B+c
	 1+l8vRzqwU1UQ29tPcOzl3TLPQgQuIC1CASSL0pRabfZHo97HOApkd2mPPrvOTBidbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=gtnZBNn1;
	arc=none smtp.remote-ip=93.77.172.86
Received: from forward501e.mail.yandex.net (forward501e.mail.yandex.net [93.77.172.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B893606A336
	for <oe-linux-nfc@lists.linux.dev>; Tue, 22 Dec 2026 11:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B893606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=gtnZBNn1
Received: from mail-nwsmtp-smtp-production-main-78 (mail-nwsmtp-smtp-production-main-78.yp-c.yandex.net)
	by forward501e.mail.yandex.net (postfix) with ESMTPS id D231AC00E6;
	Tue, 22 Dec 2026 14:33:18 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-78 with ESMTPSA id CXdxq8weZqM0-t0RflXg7;
	Tue, 22 Dec 2026 14:33:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797939197; bh=MHfTMtK8iZlemNCKOgNdlISce8G6zhCcoohXdEty7B0=;
	h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
	b=gtnZBNn1k7DSYDtcg+KQFpCodLlHaSNlz8by8voCAl1rlu+LLh1VApoBCqTFtIvIt
	 tZK+kHTjj1Wac6zm4IaYj+JtT1mMm4/ybQvyDsGI1BxXB0HD9k4s5lkQ+EuaBhS/2W
	 2i9ypJ0miy1lwKT+1FKpA2XJPVMzjWw9MhB53Sv0=
Authentication-Results: mail-nwsmtp-smtp-production-main-78; dkim=pass header.i=@yandex.ru
Message-ID: <dd66f5f6-8fd5-4615-b53e-d356b4b1ef74@yandex.ru>
Date: Tue, 22 Dec 2026 14:33:11 +0300
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in
 nfcmrvl_usb_nci_send()
To: =?UTF-8?B?QmlsYWwgWWF6xLFjxLFvxJ9sdQ==?= <ahmetbilalyazicioglu@gmail.com>
Cc: David Heidelberg <david@ixit.cz>,
 Jinning Zhang <25031212117@stu.xidian.edu.cn>, Bin Yu <byu@xidian.edu.cn>,
 Haoli Zhang <26031212468@stu.xidian.edu.cn>, oe-linux-nfc@lists.linux.dev,
 lvc-project@linuxtesting.org, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org, syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
References: <20261221135756.427301-1-dmantipov@yandex.ru>
 <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
Content-Language: en-US
From: Dmitry Antipov <dmantipov@yandex.ru>
In-Reply-To: <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 1:28 PM, Bilal Yazıcıoğlu wrote:

> Both issues have already been addressed by the following commits in
> net-next:
> 
> bf93be237fda ("nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors")
> 301cd3d24c24 ("nfc: nfcmrvl: drop tx_in_flight when URB submission fails")
> 
> Your patch therefore no longer applies on top of net-next.
> 
> Could you check whether these commits also fix the issue reported
> by syzbot using its reproducer?

Yes, these two fixes this leak as well.

BTW get_maintainer.pl seems says nothing about netdev while
looking at patch that touches anything under drivers/nfc.

Dmitry

