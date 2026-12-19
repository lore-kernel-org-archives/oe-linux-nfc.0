Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665847;
	b=IkREX4ro7ynR5eo3SY1zOX/yD+5dNgi+IEB+Uhwwh5ROuG3u/YDCEU0aMxt7G0zsU+Ui
	 C3c2enwtS6CdEvy9Y7yqCOuu4sSg8XKoRreEyNlc820D5YbEr1m+dFEWRsWcOJ5LK2Y14
	 kPzO1XvJGBgsz7ohvDlVrKWndqa7y0W+Gzegtwt99Em17a5nVHcLSchCA1ghlhs3eTAf+
	 Gah/up24H2lqVgzqWVNsp3x2nhXmhaM0dhbV/ARuEKdefPp1oJlHBs3PURmJbjSOvrs/Y
	 snGWo1wb21IALhoAe3CYe2HBbSa4zjrBPyjjUOKXJOYGwuEyzjhVHzoV9p4wqI12xyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
	b=174QXsulyD1PujUUz83XsQG8x6Aw3k35jCHN7Rketdtff9lk/Pdtnxg3Sk2uY/XhCDGG
	 ZQrIXm1aNhsz+bAk0EBVT/QCOasOG7is3rH159ATDWvvagb4DzhLpz14abLCOK52qi2vJ
	 17jx0hNbSvPT9COTcoHvPF0rTLMebvcjDds++8nmajhqlDYpPGI3aGAxbvQ4laqyw6Yyn
	 f6x2koHgoVq3C1Be/jIDZ9ltEZjLSIRtc9o31dWHKWzhFJkh7bbA4PkrSVavpsEAlbvzF
	 7/WEo7k05KzsJej+NCm/VXODsKxKDmkoxI02KLu6YpDRweftjuzcO7tWwBmuZs5pq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6URpX4i;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6577E606A332
	for <oe-linux-nfc@lists.linux.dev>; Sat, 19 Dec 2026 07:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6577E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6URpX4i
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so20657395e9.0
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665846; x=1798270646; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=Y6URpX4iP6e36E/kMZM5ivcmM3X7IgM9WeiLn/RuobLvCC+cj2bj38hJ0gyV2gNZLq
         dJDVX4D1ULob30S6uI93Ddilt+6nlhA9ITWnjSPK5hp2+E1MnAWq4hWYE0OhFEbyZMC4
         qwcEywuk176NHdBSFpy6236C3bdasZReXujW4CdPxRvMMuk9Oh9jlX3HEoXMV2iFU8+H
         WbjP1a3Vbz5sDeH5QNcCbN+4eIPRultlUsqIkRiIZ4Eb3DrzJM4OyzhTgPhIsXdH4VoP
         kslpa0VBtIHhbG4wgSWKzGkyga5n/l8L0L/ToXJTi2ZzyEe1FNetwFbaiAUWZ3S/3acI
         bsHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665846; x=1798270646;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=eWs0qpZY7v0wKBRxb1FmUdaXw28RMK5rjaluPG+WVqG55lkjLgB8Jx+KLstPFZxqd+
         tPXoi8zTn8enk7HGRXKuNDVy9S2J4qwFuK5qHR3GCqWKlebqyCzxYertxmQ7zHsTF+xP
         jvs/JXjLBY8vmzXB/oSHR4rHYQL5Nr/hzAqLxw06lQpYe2x+AKYCCTrL2ZcGbWYSytgi
         8staqj3Q+doMSMDwZ6Qr4pyrChDCVCqpOnpeIVyA+yrFQ8jjmm2HlbLq3gjN/H0HKLqB
         57A1+xBejMLFXuSa48HSkk6WkcXMwo6QoSuBw9/j2IaOAoCbFXi3L5rZ+YAIyLOZiR4q
         Dzdw==
X-Forwarded-Encrypted: i=1; AL+hErF7u9Pdj5S36+r+l0hNOtKloUUgPYv/ZUb0eX2Hrqg3Wz013rtCoL24zuG3ZIUJvUt18PvCrYi4MNNf+RQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEwHNWk3wB1wwsH216ys2ZfIecmKeJMs8s7DvlJeo0bWX8i6n5x
	lGpqq9Mvcbijk4/nZ8UcPYys56Ktw4qZYGphywTIJM0/c/p26uncBU75
X-Gm-Gg: AZFdTZd4T7RbG1Rkg20GaW9cWhGeJv+kI2ZnK3PeAXtmLLimTi86HVLlohch1coa/5L
	IiX/ljxgr+FikoUD+T/3goEEk1l/cXgmgxd3cneOuDLqvgjz/LnxaePsDYOMYlHMzCUuwWVIf3r
	LXTAK+8LHzW2dkTMOVNvHvB362sp4sehnRhYLWj/hge4zwV2AeGj080Fh23CF4Oz7POvFvD96VK
	HOGpubj/m3LYBn+ByZ5Xl+TrDC9320U5865jyBGccFb+fFmHbkvpMMyd6JsxHarPgpmJj+XgcbM
	qAZN/3Y3AaxhHKyH7zcB03QhV8/ChNH70a5mz2DZx7m/HaEjr1syROy3oO9O9LRUR9Krwg5gowf
	iERzB0G3VFWP00oABfaEsFgzvz+RtIhH+knl5nNl0e5qWpnF+J3RmSa0coLrBvGR72NUqAeiLoU
	0ZTWhQUQSM0772Edz7rmY5qCC12m37795HImvesbSyuGrOOiccLBf2p3XuElnKioyVkmQkuj0+l
	lvdVyvbs2Pz+gsWDTz72p89GtM3OzZFBn6eflVkfeYU+pX2zOTfkjNPB4JlW1VO/vNGLtE5ogVi
	hVtjUlLaGkrca5IUh4tRtJK/rttu8IJArP6tE/uYGXo6YP94Xsv7M0uE939i4plT+d+36y6EFCK
	5xRZk5o9GdNW91age
X-Received: by 2002:a05:600d:82f1:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bdb28ca311mr9993945e9.25.1797665845596;
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm49335465e9.13.2026.12.18.23.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Sat, 19 Dec 2026 07:37:03 +0000
Message-ID: <20261219073703.2066053-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com> <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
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

Resending to the lists in plain text. The original reply went to the
individual recipients with an HTML part that the lists rejected.

On Fri, Dec 18, 2026 at 03:56:48PM -0500, Luiz Augusto von Dentz wrote:
> Looks like there is already something similar sent as an RFC.

Thanks, Luiz. I found Jishnav's RFC [1]. Both series check
skb_headlen() in skb_pull_data() and convert the same ACL, SCO and
ISO receive handlers.

Jishnav, would you like to take the shared helpers and Bluetooth
changes forward? I can follow up with the NFC conversions once we
settle on the interface. Three of the four NCI handlers can use a
const pointer directly. The interface error handler also writes the
masked connection ID back into the packet.

Both test patches use alloc_skb_with_frags_test_tail() as context.
That function is missing from bluetooth-next. Moving my test after
the IP tunnel flag tests and registering it before
netmem_ref_test_page made my series apply to both trees.

[1] https://lore.kernel.org/netdev/20261218180609.52-1-deepspace185@gmail.com/

OpenAI Codex compared the series, checked patch application and
drafted this reply.
