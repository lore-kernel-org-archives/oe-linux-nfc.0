Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736516;
	b=3mTV51wXqzVxZT7tZRlwZok5ISLrGppDu4WthnLQANNLfxa+qUWklTGvPkTROY4IyQoI
	 rcZgxY88V/YOvretRdGgQZNObPk/S5mwgo9YRpCdXNL3Z89ZhLVEpworVqZ/rPE9ydN4U
	 JkxMgdt9KY1szurmAEK4639KSIlkTR+74QiF4mrT/r3aodS1Lu7vxxIcYpyoTz87bKFeP
	 SIdMi2paQLETFPhYZvpQTYGnm9pn73hiD3cOz+x0j+ND3nNsTL0DQqWJOd9Ba/Owcbq/E
	 CFtmOQ76vwm+y7c9Xxtts8MXornXIxIonA+gAFeJUhykU0DDBIJtgcgXfCgB06tCLJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
	b=qd80oyjTUkpzhSMJgkEIKSzp5gr1dw3Dd569I4fFtFkKKutcFig/XGohUBoPRXB7XPJv
	 c01HtfTSqRjHO8A743V7JroCYR+M9l+MkMR5AzslfGDGn94orTkwg0DVx2gqw2iHiWzGe
	 RX4Ei77T5N6nSuniHJdD4YtcyHJMMNYeNP4o77mDwgWMbOvhvMW+PZM4heZ49mMFeR7Ry
	 z/8aoZDuLw2ct1pCcSzdop0SLQJeI9O4jRBHW4rgfZxmbFFBaR2MWCobN8JUjLMim9UD6
	 H5NOg32Zf3qA20grsFb6nXnWgM19WWSV5kGZP8tdFhDbN//Eiv4tjKr4mGk77b/QQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VvApfdtB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A39606A31D
	for <oe-linux-nfc@lists.linux.dev>; Tue,  8 Dec 2026 13:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VvApfdtB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so6379830eec.1
        for <oe-linux-nfc@lists.linux.dev>; Tue, 08 Dec 2026 05:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796736515; x=1797341315; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=VvApfdtBG+/IN/ZA1LIhPRUBZUwaaTZk2nPDl6RQe8GPZEYbhBizZpMwZBk5pKTQcJ
         lW8HrjrNHc4RjELb1PUk75K0fVcK4ehpsGNQQhcUgZsNj2VhRjULNYyO4NuXPITiUlPx
         DQIZizntrcTR0iI3579dWqtjApsQhPRPa1Gq/thMXLaRpE2OLE68sna3JWpfjhUeQxxn
         iSW5np1MEKRWpYnLw3ZDgxC0bO3XNlT8oSH7mFtxZwvROWLjR31qwFj7l3SIJINZuxP+
         jvJLTmICp2fVrXxn0tpaV8ZJ0etk4O3Nq7t7O4iXraDZp7EyHfL/9soy10ptiFEVxr0G
         UhXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736515; x=1797341315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=xPs4Yh09hgjCYvndF6C7QbKKwFHsdlw6nM9Vt2NUqymLDIRv0km9dn62JcGk0dgi0A
         JJuoKrTt8mItF7jHbiJIRdsYurdtQAxj4AiAJsyiWw14B3a4/rZJR98sUbNnWrLhdoDT
         xJhoMveH+c0nUaftjUhrXcvuoQE/tP/oXUJZbQACiVOVLyJ+WvrJaJkandufzs1M1Ol9
         Sb+iO46XnGiMv5Fp0dN9HiSEbLEBaYSej8DMq5fmu4OsrD2pQJpRxFnJ9Yctb2uPEuao
         hbOqoi/6pv00+odAuNkXKjvkBxFTiUM8dGuMMgd8sbjiH2KykR93AO14AW7AK8yq+itf
         1dkg==
X-Forwarded-Encrypted: i=1; AL+hErHGggxRa4dxIMYF+4cwz+G42PAFgHpfxv1XwQf6k6A1PCWIgrXfG/nbxFlRtIcGhIYT6s0JuiOIiEZX29Q=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/lJGpG70nbTmIk3G2s/JfWK4AtrVKXSCbjyg3G1zjT7eXVlwq
	QsDJw2Hredxcsph66fgwwzDvW0HvUv2aD9M2LjzLb4nyIVFs9ZwvYsXNGKpdes13Fng=
X-Gm-Gg: AZFdTZdqueZSojC/dHmzHYs3GMG+yJQigJCEPC02BMblsIuKHaEfkwHvocmu1Wc41zJ
	8fHL64vlmiAW6ik+KHekcTKZ3SzswRcyPdQ1kMd6RcbgnXKLMqEFZs5JXLoKuY29hanwLuBwVzU
	sihIPlR0OWv/q7J8XeUqlkGcjVDOWuFr/LiZQy5EHb8lZWcVwuGhH+EoDNO/a/Vqiikoau9daJ0
	6Tsoc5sOg8y5/DS5BIkA3l3N2WDjTj4zFHjH+Voz4LfpFT8AiNKSIAFnDAAsBY9W+Xj7Vry/WN7
	02ZJq498Hv1wAX3hHfsfFVVkHjX4P5ib4OD4tJXd7r2jlLuCJWsJBF4P113qvWP32fbRYQFAKij
	c4GFh9Lg4tx7Li08VVJoz9i3cRlUDyqOK0XStMRLFwKuAyWVr+hJNdhPIuUfC3LvWah/BbajNuT
	VvuAd2MRQsGgUM713K6Mo9R0aO3v+rxnVyBrIPLl7qpd1RIPLILW22v4WOvuWkBUXzVQKBCtelk
	kGXcoIyIb86c1r4lSvqHFYESLpS5hDcOtrM8k0QozT4PCYrjvHNn59QJd7Mykpjqcx82nIMJaGQ
	I3aiXXuIA7S2siVKuf4n9tnCy2xd83JgnMNBzamP9tPhS0P56vR7JWv9xhtz02QykwQLOkacEQQ
	u3gtT2o4QzqXRwYCAZfGK5hF80ybEaV9oc1OlOEZOcl7DeuY=
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr13598985eec.40.1796736514616;
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm53667657eec.27.2026.12.08.05.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Message-ID: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
Date: Tue, 8 Dec 2026 06:28:32 -0700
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
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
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
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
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
> 
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?
> 
> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.

The goal is not specifically to use io_uring for tty connections, it's
to ensure that the kernel drivers are sane and predictable and allow the
use of proper nonblocking IO for any device type, really. We have a long
history of shitty and unreliable nonblock semantics, and let's not get
into the historical mistake that is O_NONBLOCK!

And while tty and model speeds are obviously low, there's no need to
equate io_uring usage with only being for the fastest and lowest of
lateancies. While it does do that, it's also just a generic async
interface that you should be able to use across any file type,
predictably.

I sent out 11 short series for this, with the hopes of closing all of
these gaps once and for all.

> Anyway, sashiko turned up a few issues, if you want to address them?

For sure, I'll take a look at them.

-- 
Jens Axboe
