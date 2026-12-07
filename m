Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629455;
	b=BDBiEj3qwMhOGTvc+lh2xfT9Be/yMyrEgFSavzwMmwhlpWIntrdC6SkLNpcvTE07ItXz
	 0CnKIGUTLLc3J2XN47CWsVcWI8ELZBgi+hMrW6KptWU5WM+LdUiXZM/dkE+mZtVJWQ97b
	 ESIGTcB5KFOXAnUaKq7wPHJHc3xnkQ0dQ5D13lHoyd14N7JhgLOZmw5+VGVu9neyNheuF
	 mIjoiVisU7I5yH+yeNLXebBOIcBbud5tG66l6eXSMUKYUCb+uFZcQ2qODCvRMXKn3zxJM
	 8py6zkmOwCs6j5QhjgCry9WJYnSsZmXYKZXnIjOoZkDt4lYOv/7gB8TErmaWAbBHd0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
	b=dEESPsK7h46tZV6wQ6/XWHx7Ylrvaw9RpDfCd5YSETnr2MGGac1acobpc0zgE+lTBRA2
	 4lo9gvOgyoDvz2nLwL1Hmohfis35bA9aR1xHDcZBJx64SGP1L//TlL4CtcUurBVU47cgZ
	 wD4jzGAjosAmD5GssA42/muvzyB3RdNc1wj7zf3jATcBYDHJt1l5UfoKEF/5m2evj6dCf
	 Ex6Oanzc9YdHY5203NvNFPlDPT+habGlXv0+nOfzxEts2mXajWlkAcEJiU93V5H0fTFCr
	 wBF5eOr+4xu5BKP3HcUDLjH09IKbc8nSaHaSsFGEGva4A4G4eshPgvBuPyejydIeGSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAtWAAIt;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A3B606A31F
	for <oe-linux-nfc@lists.linux.dev>; Mon,  7 Dec 2026 07:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAtWAAIt
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso1845805e9.2
        for <oe-linux-nfc@lists.linux.dev>; Sun, 06 Dec 2026 23:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629453; x=1797234253; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
        b=nAtWAAItTkg7oEM6QcHhr8X9Bm0O70C+PjNhTOqWTl/8/1IV9GzScu61vLJCJSucMx
         RYKEYaveUOpbfu27H6mq2zr5YkMil0YW8pxwihcUeXxDKWzTfO865IUqzokUlexELXWs
         8ukx+tdwjMMIFUUp4Q5/NaFG2TU215k1AkM8vAi8ESv5w6tzcXVzhdREs+JRRi0cfKWJ
         15fd4oR0trars4HzCrSzHr0G6WY69NMwA0Whk0uIGn3MTJzybqXYdtOuBPiPI2P/tqsl
         6LMez7bGfPxCbtnxyLjxy1LPDeJGfTacwBLj/ohwwmOgaK1IMogAnj8L2d33DYWGDSgi
         0R4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629453; x=1797234253;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hddAGFKwGA0Sy/t17ischmS5FfT4NVWYr6EgM9QJe0U=;
        b=aXnMYyq2lU07FnYEe58nx+lyzSk2iJ7fx/xZb+haMycREDZ2aAsAMcILWlovkz1aLi
         BYnYEAHSDkgrZjWhIFUCxiP6w8t5RpQpxGnR5QHRPj10UmBZefsfCCgdAHlBF/dd+ERK
         VQdFZKVA/LHAhbcPEqbhshjEVQsHvjMPLCQRD66rBoMWjlBr0aTYqxiu79No2f5nSZlH
         4fbp2q/DuF8XR0wZ6agNwoG8EX+oFGil7GVobN053XLD2t071OSgG2hiQWMB044rPsfr
         jjn3r513g0YY/3RgG6H4E7LodoWilQJxZtJ1Xw3wjOia03nO5OgYEK8Zey37BRhTsXZ3
         0NVg==
X-Forwarded-Encrypted: i=1; AL+hErHOiYQSqMdWnPRMjXaUV3EPB8e5BuU25K8fEzBOnkdRv/jC+3/Bsicll13BCdyOV/n7q9UELYBdxRhoIKY=@lists.linux.dev
X-Gm-Message-State: APuU4Z98RNd1xqx37nbaV2QuMDNBc4Viwl1XeAMYdddAPj8n6MIqwEqe
	yB4SRDiT12CGk8EJK8HmPUXmREzyrF9XaeQnpVSdrVpN+6JUbWJTjbzN
X-Gm-Gg: AZFdTZeTpbNFOy7dzFoTQr2gR6t8TA3eEExH1RqmmLlDusYz2FmvUlpX7CsfIJbbO5r
	GCU94lpHN61ABaqFvCPYtLyfqUPmgK7/nekmmHVLfTtVCtF19mCrLK06DlHfb2dyAzJtHrNm4iY
	zOYqjbfWLUByA1NnTWFzCVONWp9robdP6Dz0GqXKb7yx8QNVO8wgnkt59O/wRoP9+hATNPmkvbJ
	71GVNHUO0unmYqJCkDUcOITWVNwdyZpkVeplzF4AwvlFVvFPoOBIpUOHFr8HlMsD7wNeg6akvkH
	QxocShddqg0zg+i4aFQnABKnvonYoUDPJFYqri0ewp/CBqShr+BEnpOflmyL6+mroYOgOh5pT2S
	RkYV9oCm9Rwi+2F7XFIctl/2DxwKv1sH4mSSILNdxlZt3wLqKmLQ0GUCpTK8NSimlpYywSBYIn9
	KPTAYJUgiP5GadqV91oQTtgHayf3hobl+1KGXQieDzRfj26uHnXBTwPpX55EJPF+PWKQ+xn8i3F
	AqoXa3nwwDxNQnzzgQtX1dtB61AqoOANozZiOUKo2IfzCffK/XPhSDxOCWv/dW6/0lJa08FNDgl
	1ibabDAvLSL9NiZbhjhPGX4+18wFwRICzHcNq8za6m4df9xWrPdHUWxwru1J/gAjNuadqn0O10i
	T5LeYIfDvHlOExDEvWns=
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr148547715e9.1.1796629453290;
        Sun, 06 Dec 2026 23:44:13 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm22969014f8f.59.2026.12.06.23.44.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 23:44:13 -0800 (PST)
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
Subject: Re: [PATCH net] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Mon,  7 Dec 2026 10:44:09 +0300
Message-ID: <20261207074411.67912-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
References: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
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

On Tue, Dec 01, 2026 at 10:29:22AM +0300, Bilal Yazıcıoğlu wrote:
> 		err = usb_submit_urb(urb, GFP_ATOMIC);
> 		if (err) {
> 			kfree(urb->setup_packet);
> +			kfree_skb(urb->context);

The Sashiko review [1] points out that this kfree_skb(), and the ones
in nfcmrvl_free_deferred() reached from here, can run with interrupts
disabled: nfcmrvl_resume() calls nfcmrvl_play_deferred() under
spin_lock_irq(&drv_data->txlock).

Thats correct, and this patch introduces it. It is probably harmless
today, as nci_send_frame() orphans the skb before ->send(), but I will
use dev_kfree_skb_any() in both places in v2.

pw-bot: cr

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201072922.16127-1-ahmetbilalyazicioglu%40gmail.com

Thanks,
Bilal
