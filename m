Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=XQzEPtWn1g1wBssyUD6mimc3fGpIOpX+VcXRSDWfJOWLEM0lO1DuBIoSDMFhqQx9BBkS
	 AYEOH2PgyBAuYPz+ly9U3Q6/+12qE2TqME61jDyH8ZgY22F3MhiK0IMZa+AedGmgOM98s
	 SsCqAF42KwUP6yf8rpEUNiVtw0WKjIVjhjQ0H2tdZwKe5z34eiEm23nqB4E536WtzyCdJ
	 DDSEUHPKMmNg4qAoqu9tPIFb68wSU0hU145HIJxBsC+r3/ahUqBCpWAmNsZbeHWK0bGcB
	 IcMdu3p9f6UkrfATTUYPy7NHDouYdGZ1hNON3kLsAEKDZ/3tMbL6hFNjUHo5QdMWvnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
	b=qo/gucjkADbH6wB+gZWs1xrQDbRbyaKOPDjw7Za8n5VseLWDVSdbvzRAvB66orpEx7dl
	 IBSFi0Chz02mk03o6MItYIJIWVecMYyUlCuSKstQNAY0Bo63R9nULQDb8Kue6dDY7Dflh
	 fZYrUp0ap9rqFe/rJ2jBmXROv479nWNzznA53SUlU5jD7jErdW46gJgamMUfHj3WyIp+k
	 OphoZN0eLBJJRedmxfD7j9lXp3RuF1f3IdvsjCe/3rq2dVFXdzqbOvNkE5mQ1UQHb7kSV
	 6lgPiv3TpBVWX3Z+TA02YzHWBmYo+uHgFSfxYK5iUScMYNEzygNkIYfW2ydLC9MsINA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmvXaIdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C742606A335
	for <oe-linux-nfc@lists.linux.dev>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C742606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmvXaIdA
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso1840274e87.3
        for <oe-linux-nfc@lists.linux.dev>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=apBvW5K0fhAPwoKNBVPFJu28DEQgaDZnbK5moEnqUQPDYnhJH3JGWhEs2rp2A+jG4O
         DWXM4wgEPLzBUcXCyGD8og7nhmNecAjpGeDmjst69RifpE9Mp9ZYjCKsiqPYjwOlXIjn
         gzu26HWxHdAvpxnCluaASKfMJiiknSu4KiNUxyDVQNcPAdMvYe9qtACfsAoqmIcQZi4W
         NYD8erLT8Q/L7Fvrh526CAq39gGC9th2nh4stfvJ+cJ5zLh3SX8ZzMEY7krLZ7P4z4sk
         BJBzgsi0xf9MrCeU080ZYYuo9NIKkSPMCZuHRv1rP1RFAJahjFUeSB3g9YXfkdSKYTZw
         UwHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        fh=DjUvpDW4ztIjB9Lkmkyt0raa3sGRZHIuB5k6+5tlWXo=;
        b=HlBri6FjR7o5QJxETkEPqzYI8TlzyRZRmbIc/CJxZbobG1h6AmDuwB0DEweGIsNLZL
         hX52TK76aExJsnxn56z6ub4Vg75hjzbMqcOwa92CIauvhWdICFl8x1bjCz9GQc17tkD4
         DXaSEGZm+PG1kw11CjnYeRGjNUFepkNOaQvjuHUaTtT+QOeE5vaJoSMkuJV9wgyd58sk
         nBPRN9JalE1MoDigNF0SHqxwauFkZvlTQTbLzsoPIl7NRG8dciqIPa+EV5fhO2qK00yw
         QG91wqfKGzWCdNOElCduQXJ26pTdgj300bOJpBAaXACIv+mrpYs9+0Ul/Gny7HHfzoqs
         XRXg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=BmvXaIdAmf4hYamD9NqhbXq82G/InT/asEAjfPFP75/bxsm8/FZxCgu7jMyV/zynwn
         yLjFX2aPhtq6pdOIP7zHJYBLFx+n1ABZim5HkmoEsyqGDWHKZDwIm2My1ZPneuFpxi1i
         8TnyxeIUGQj9f3BJsds8nHBHxlnKsfmfIIBO0TvLt333O1L4aMaeBhezDYfMTlFygqSG
         SSj67OGvpm6/3+zfl2dKqBBB1qQeX0dwdfMVgcpNuEqhfVXqagjQTpLY7i417eUh2Aw/
         xDXAkoybUv9Au/ui+PaeiWSRZR3JSdPIQokAXwrdAgmDJlxZKtpDaFiBrtNrJ/3jY0Es
         0v2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g7kQCg7z4TETNV1pkpv2hAHId5cFTJXz7kPUVFMLEOQ=;
        b=sshspgjgwEmXWih9O8/yfybpLUvoempiPYlLXbMGBk91wvofP9V8ThdSPZJuoBtIgd
         3/Rz21RDl/xM3iWWHfaPRBkZo5ZqBkzhXSBSIZO8SVnvu+wiOzokW6T24rgv4MKU1utk
         OCbg/CMkyj6t25ick2aWvda8lf5R5vN7rgdBYK0uOIyHsAPvZMM0+/xAHdrBxEKrJgwV
         55NEOZ66YHU21QAt3Z+xMpRpRsuGfu0fdR1/wn/o3ZTOIOYh3OR7yzbZv6OML9lvzo6K
         jA36qxWKVYIt30ktpq8EHrEvdJuQ/nZpCSqlwaQGFF0Wp0viGj/Wp5Xf5IyFATxb3Qtn
         ABSw==
X-Forwarded-Encrypted: i=1; AL+hErGSZ/A58ZbrPvhsghqOs3iNJdYaB5ZIaIWX8UCzwI+OujSTH16Q/fTSRqyRKyQvY2M/h3jis1gKMkQadRY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHgUqzYfkkw2t73UbwJM80wMN5HK4N1o6jSEz44DWfMJQmGTlLE
	ubFIish7o+HQD1+C0sFlt3X1utzJglJwfjbv0bEGfm1NYOQq1yNsLuYebU4VfwhB+M7HejwabT8
	f/gSVdH7p27JE0oe00DkkZelh6T4qeqs=
X-Gm-Gg: AZFdTZcMfMcEAjZJzuecwrL68PO9amXl1wAsg3buiGdVSICaGyBSFyNiTekYgpg5Smy
	DjpLCyH9lTkT9MVnJfIX3NTrKmxa1PhDR/uu/nsUqYGhRwENKUD+td7m6kCoNS78fO3z074Xp9C
	kXmelHXZtEovsH61y2o6edpzukhxXxay0+LWtw9X4x48i3IPZLvunlL8ikHzpqHvrsCVwrPQQBK
	b+3LQWx81IDZz7n/YsOJiYhDWmG1YA4qKHLiu6MfzRar8QvW8PlxmF+M2enty8zoUdeRnDfqo+R
	3rsf8IpGFJmMu/IjyycA7WOOz8I5q4JHgKsJ8vtSZcy78aYnMfB/IeZ62z9p7n345zSoUIAFGif
	S4489wzSjpYBzlOxg5LLP9JWbhc8swr0QJhg+OWkYP3NwMwkJycxqzzPbbUNPbkYliD0J4pYsQl
	wBZBaJb5C6oA/vD+L78HohX2TAei2m53mW3TmZ5z2WfXZmhREgb9Es/5O1Z38rGkY+RlCe2Wgn9
	xDSSlUNsAfjiNmdWuLL5w==
X-Received: by 2002:a05:6512:3d27:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c386188688mr1757075e87.32.1796555049083; Sun, 06 Dec 2026
 03:04:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:04:08 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:45 -0500
In-Reply-To: <179655462622.3307.9541314615601036808@kernel.org>
References: <20261206105215.479-1-luob87709@gmail.com> <179655462622.3307.9541314615601036808@kernel.org>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:04:08 -0600
X-Gm-Features: Aa3M54qv7kp-ccFgxEqgLCmWzNuo38hhQkEThhY56OSWnpCtonGYi48tE1qz5b0
Message-ID: <CALa7h7FbseMt91MpFfbreHfxiBuL96P_=-bExSWK6-JJObFZug@mail.gmail.com>
Subject: Re: [PATCH net v3 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/3 ("nfc: llcp: fix work and timer teardown order in
  local_cleanup()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: theoretical / not triggered into a standalone crash
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
    nfcsim load/unload cycles with active LLCP links and against
    tools/testing/selftests/nci/nci_dev (8/8 passed).

- Patch 2/3 ("nfc: nfcsim: stop link and works before unregistering
  digital device"):
  * Discovery: static analysis and live QEMU KVM testing.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    without delay injection while unloading nfcsim during active LLCP
    traffic:

      BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
      Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
      Workqueue: events nfcsim_recv_wq [nfcsim]

    Verified fixed across 200 nfcsim load/unload cycles (29s total,
    zero KASAN/LOCKDEP/ODEBUG warnings, zero teardown stalls) and 30
    rapid back-to-back insmod/rmmod cycles (1s).

- Patch 3/3 ("nfc: digital: stop works and drain commands before
  nfc_remove_device()"):
  * Discovery: static analysis and AI-assisted code review after
    observing nfc_llcp_recv() callbacks running during nfcsim unload.
  * Reproduction: the nfc_llcp_local use-after-free was not triggered
    into a standalone KASAN splat without delay injection; regression-
    tested across the same 200 nfcsim load/unload cycles and
    tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
