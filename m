Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731208;
	b=iFsGvYo5AcvWZ59n7VdhKGHlc8ruPSzkEG58REu4pozLpLZdsLWOoINMozgiBwht6Uhj
	 /kDwOZhiTnAEoZ9sssxNsbY+GWr01pbkPYUNZ5tgpsX+/lZdkMDz5/wqiQ5i5ROuuJPal
	 Kv5E4EMWo7jrZJrRCmyvEp5jOfbdz3ZutX5aAzRdmiG2Hy1VDwvD1GbT3g5h8GN25H/L0
	 BZlo59cZpDQJEs7jut+s7fitqZ2DGqQ0JDUOlLC8WOc+KB2RTUQ0a1LiLl3dRD/tzbsdO
	 dMuXrzVvi2PvxHwd+CLYKHThOS8rNnyFIQ6VfHb08FG/OV/MEzK88TreiYhKBF7iWsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
	b=isxXxx2xYZbjiG1/9/1zJgwBTIWdQkJkqBcYLaZXn7Ok4FVlhEIo/wJP7e6ic9pMl+hv
	 B9XGxio6N6TPxmZnvO1py/5xNwh8MmeKoFU/LJUcEQjj+tt4TjGsPosPcaG182dpSiftH
	 akL0YrP3fVeXfrDBfVEcMZdsKR1ON9PJnAy26cprr11+W/fawsRxphdhuooPtI475cXUL
	 XcUjyu1U9QLqB5pxFRiws6u90O1hDPRJBARm4qOFQZI5Lv2/SH1EXFj+pwsYZSZJM6qiX
	 8Bn+umMQhpP8oP/YqMHm00WccoFuLzb4ffD8nlog82+BTNX+wdpIzmFbK/bPfiIN1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIebdZ+3;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF89606A339
	for <oe-linux-nfc@lists.linux.dev>; Tue,  8 Dec 2026 12:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF89606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIebdZ+3
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2016291b3a.3
        for <oe-linux-nfc@lists.linux.dev>; Tue, 08 Dec 2026 04:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731207; x=1797336007; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
        b=FIebdZ+3HSUiVtZ/MavZs/T6CI0zeTy9sXEruRZkxoZAlqFAN5ni77USxYFtdOn8Yl
         qprJwjK08D/9DwTATUuZNI+eO+bu+gh6pTI3VQXY9NvP8KADO65iDzmbqpO4ltVVKyXO
         u2eWORKyTFQJbcuJ2G31yl1L3wHAwKM9LMdPF/EkoTzjI0nH0OHjMX+FX42h0QqVZtyQ
         tOovYC7MmUAR0oB0ClkMCwhnZexN3ba7ikZpO4XO7NewxNl2EDnypCo2F3iIHVzrlbzH
         GjQBe/054jcT51lGjywvqkdIiWtSYedKhCCNZBroe6SyRloOH6rM9HRUzn4EPewqLJ1T
         AwHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731207; x=1797336007;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
        b=0FccyekIrnuGGHLuMteH1Prc53JjJfQ75ej1hl4HKwb8g743n5vEFkeXj4nL1ZoRQI
         2yPXc2imnbBoGx+rmD5qHDwkVGCdIEW0+TUKyIy7LzNSgtCksDRv3OSjRR1lbiAlBsxq
         TYYB6JCOJmZYbpfpRjjRV0dXF4NbXOPvJ9GA0FMjP4ilkH7oVE3hBynz74gFyp/7yP3f
         mG5UaRgh+ur6r+RzN4IkjFA2qXYRBrFQRHAkvxsTo5ugyBvygfQaKcoXzxWQeaY+m7Mm
         zNAc8w5GQLtFFxyaXuo/azVMdJwuh+mBrbuIYb8c42FNkiQmv2FeO5ohdtTU86U5wkrB
         NnPA==
X-Forwarded-Encrypted: i=1; AL+hErFwnPK42HmfYWUavLOk1W/UXkIxhLoErSAUciNCSjwzqjCy/IjRjmGqOm1OGe6DpUkBOBw48v90UloFXWc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZw8g/hEDgJzmqVrj5/7Wmo+/cUTtws6aVvlT68n3wTSIIoqL7
	pcsmacuCYhUbfHZ0szKUhGHZyujsacqiQbJzBFoVry2Fo4gYMUR5UMNb
X-Gm-Gg: AZFdTZf6jyiHSW4JOT4yI0oqi0gHYc8DYK25Yy/bb+CMMpcw1x2AwxIV1gsavsyv6q3
	g1ks2rRJ6oDbT1rQUg9bHkWXLiGygXDxWo8pGeQfp0J2/xorWPxD4xbknE3ftv/4/rKtv9RrFrs
	lY22uzfiwF+10MYuKs2SESP3mygwHchih+Lh/4S1ola8RwMs7BApOS0m6kNwmkx4yx8iq/HtO66
	sMGKLV4Hyi+59oQVG3w0KkNyOcSAX6HLE4XbdgAwaDSeA7y5KszGhBOyu9AZGACCFN3WEzf/gaG
	ZJ9BexB+IMLpUoCnI/RVTzL6pij8DLcmJNcmkVec2ojcaChL4IWaNZiE7/xI1A9sLCO65qVei9p
	TOIGwwka8n6v2Lan+LpEbhkCV+NX+W1hy1yCRANv6OF9h9nP/jBJXwSw3RoPPA/MtIRoTOQyiZL
	YrMiE9eUbd9Fk1ExwqljHKxt+U3gQEhbLFTgmM06EHUmbSqehL/aZPkBVq6lPvqyOF5GgI8Uhqs
	EXQAPgWu1cW0lxsrM/XZAY8+FSW7GGqXEOO/aDLJPS7HVkfau1vfp9Wal6DU1Ldld96eUBlpHRB
	Z1sm2RI39fnrBM4K7ROcLJcMEB9QwEVKVG84tq2mKp2eMT7QtbcZWbhBYTtdcnka66HQn5x7f/f
	lLfu5eu3JTS+NfZ2q3W44b4MGnlZ9
X-Received: by 2002:a17:90b:3d90:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b5e06370damr11651885a91.30.1796731207166;
        Tue, 08 Dec 2026 04:00:07 -0800 (PST)
Received: from reply.eml (n11212090147.netvigator.com. [112.120.90.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c8fasm4312088a91.5.2026.12.08.04.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:00:06 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com,
 Mark Greer <mgreer@animalcreek.com>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?=
 (The Capable Hub) <u.kleine-koenig@baylibre.com>,
 Ian Ray <ian.ray@gehealthcare.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Thierry Escande <thierry.escande@linux.intel.com>,
 Samuel Ortiz <sameo@linux.intel.com>
Subject: Re: [PATCH net v3 1/1] nfc: digital: fix use-after-free in unregister
Date: Tue, 08 Dec 2026 19:59:59 +0800
Message-ID: <20261208195959.18336-reply-xuyuqiabc@gmail.com>
In-Reply-To: <20261202153135.109610-2-horms@kernel.org>
References: <20261121181620.57904-1-xuyuqiabc@gmail.com>
 <20261202153135.109610-2-horms@kernel.org>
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

Hi Simon,

Thanks for the review.

> [Severity: High]
>
> This is a pre-existing issue, but with this change, can
> trf7970a_issue_eof() leave the driver stuck with a stale cb_arg when
> trf7970a_cmd() fails?

You are right. v4 returns from trf7970a_issue_eof() immediately after
each trf7970a_send_err_upstream() call. A failed FIFO reset or EOF command
therefore completes the command once, leaves the state at IDLE, and does
not issue the next command or re-arm the timeout for a command that is
already gone.

> [Severity: Low]
>
> Does this conditional store change anything?
> ...
> So ignore_timeout ends up true whichever branch is taken here.
> ...
> Could the commit message say that the abort and shutdown hunks depend
> on the trf7970a_send_upstream() change, so a backport does not take one
> without the other? Alternatively, could the redundant
> cancel_delayed_work() and conditional store be dropped?

Agreed. v4 drops the redundant cancel_delayed_work()/conditional stores
from trf7970a_abort_cmd() and trf7970a_shutdown(). The unconditional
ignore_timeout store in trf7970a_send_upstream() is the protection point,
and the commit message now says that the abort and shutdown paths rely
on it.

v4 is now sent as a new thread.

Thanks,
Yuqi

