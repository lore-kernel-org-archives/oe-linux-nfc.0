Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336447;
	b=BT39S9Pv0JxjTQtFpWonhjQMT7XHKKvX0nQydxjPvfo08e6oyXJwEBEfXWv6KXyIzREi
	 1/CkUbMSZGwggtMmYL0aUR8HTwsP0aasvt6foEXUmf5GMZ7ky84+sHY1Ux4yItmqWIRuy
	 F8ogTIy14PgrzSFIT7gvnU/RuMwVQhHrkABI9OsFUL6OvC+9R4yTlfGPQ8QlTnwK4hKB2
	 Kj0zxTjJElSwG88LmI/9PagRqCaij4mFt21j6U4+wd2eLzBrlZcLyWOeOvJ1ByVU9/Fu9
	 iO/I5b0ThNBDIhr/Uuni+gBFXf2qsXMutB5qttgTG293SZp7SlgQUbbQzb38r5jqgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=RU5FCqfpw+SA3Hf5TnvZh5E/HnsspVmsbX4qQgjde5z78c8YxnNFHbHK4eWIDjy8gpVE
	 212n4aiMF+/LGdd8vVJYPUaW0KpmnU55vqcp1lc2DP0q51N4kbqJ0JTlOmh0+Xpzd7x+5
	 VbqWA66SWXiIDjXImIlqFfaCd9cKnsUFWl3XgCWETnqh9y93kiKKsHQnQvW9nSrW7IxQy
	 Ubq0z6duVxqFmEH5x9P1P1emZ+9XULRaeECRTHI6HFpa7eTnAdSaIQEWsJG1IY1M92pxZ
	 3bmyl1qNPUp5lBmIMOYXxRYu+FbbgN+ZQ6UQEdnErRsJU5gYcmFnfDdZ32s3tVBPjZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ioDK9zle;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E68606A321
	for <oe-linux-nfc@lists.linux.dev>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E68606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ioDK9zle
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0621eec70so6288755ad.2
        for <oe-linux-nfc@lists.linux.dev>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=ioDK9zlev4E49PrwDVJOK/FD0S6Xbwz4+kr97kbdxHZaUDGcsb8fmvEzC4mNy/tA1z
         idHvQytjtIuxREX0XuAK4VefavD+Em1aVX1tyZzWXRq9tOgFHMAs58U1i4PQhPOCBrJW
         bh1TaMjpTgsTPL7dCkUeDiWROXmuqEdx5Vi8Wi/WKtuPDDp9VXH35rj9SIrDyb+8Yqvg
         N2pS/LFnGAZizrjNMUgWlPOzr1VTP03uFIav5oePPgfkD7GU8xFg1TUrJizn08GSLPeY
         h5sKbIQBvxty2l0c1QzgHY018fSEHQSVGGiHC5GR+DYQaARZnI5P4uDHb825vjN/DVN2
         K6AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=Ss6pVN0njL/pm0Co2PER80npD9483uRnklqCAYabt4g4FaOmwjOygSgiNcCfXe2gNI
         3zL7uztdSn/ZHpWys3f4JgUQREytOzDW0uss4NgP+r+FkKVoTGcSFzAoyd29Gv0U7xLw
         SD0tpbaI3VqjC6/VzUCC0nt+rvalL53RuXbm5MVOh+CH0+8sFP6fvm51jm8d8rBg8WKC
         o202l7dBSZN8tGE/xSaOtUGfouvfyuM2rYUS/kfJFj+8PajSTjHH7aQ1GyCvcH9QMkcC
         dvu+2sF4DgBnqKEKIjAU1akLxiFbpkXTRSs4UW5pbSv9AM4uJnRT3UXB1bo33fiaIqQ6
         sLVg==
X-Forwarded-Encrypted: i=1; AL+hErH86Vq3ouTxUnInfUlolevGDiWyMVBj6wo7aQSNJAwELiisXWNa0n1zC6tixJTKo+JxDHIQok4h1NWjgvM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFA3KBkJlyodDl7ZT6etKJwSEe1kG/aS77CeNOut6UKSDC9jE04
	q4M9aA2mJr0+Vd/ZMehL1IV2WUw9Z+axGX+19w1YTHMo0iykpDSP2pTZ272rCpTa9z5D3qoCwWC
	HwkXZ2Mw=
X-Gm-Gg: AZFdTZdU9Wi/tDJ23tVkG7QWU8OEoqh412U3oIg92B8y6Bl1F23b9GxPJpBV2JRt/7x
	D8o+CQ+r8RTpHDHcBQxF/xWO62vYWh69zAIqj8BDepSvNTjlBVk/ggAix+MdqOaKN+XbPWvSPvS
	gFRXDQnqbnu8FP0WUuxIWgODaT5vCF06afP90myHlXEvsjFlFj2YP/Ulcvw7UQ3BBzUpZd4gxpE
	hsS3ztDuRZMYdQz7hABhEh5PtEumlu6vOAQ+9bDfdCJxRfxXrvp6uEKYYxoBsLDmnqH/vKuL1b9
	iVY6RQLVAW8WFloIYaWK7G4yJGyD9GRq4M6/gmp0RiaR6OwoLE8RGT9/aMriiGVn+FvyYOwq+yN
	JoZBAgFJuUuSaiC6J3ckez81RSABJFwZLWDyqZNPTdMr1i2Jp7oPJtFO3ewxW4ybEzolj+jgQW2
	UZTN4o0HoaxqfTxaZrKu5sYYK+rQQyC2k8Qq616sdotcGwVkHK5sRkIoYWWPkcnIY8izPhhkFLZ
	W5qZ3QGN4YSPUoWKc2dfbHV5Zu3/kLiYOSnAs90pzJxVacogFJaAWlDXDATeYbOLJhr9xKuzmUC
	+UaWEJYrGeTL7ZfK2NxQbuoHN/RLwNBoqXurXA08jsPtzxa5YKVCr0ynSvpvPpTSAxPuoR92888
	rSCKqCY4ahttLPX8uEZe2mipYPO0bYdIWvNRSuuD8/qEVlo2V
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
