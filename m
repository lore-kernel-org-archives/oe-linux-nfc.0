Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962269;
	b=1Xl4CmN1X42v7XiO8vissfdLp/v7WgSkuxEA/1IpvP5kZdGMOvgSAUkJpyL28vwfhPZr
	 e9OdBeys/UAD18nJErzfjwd+VYhY80uPPtwPL6M04Q8yW9PH+b+6ix5xM34aSCl8cd55j
	 3sBVyChJAQzISpbaku8zwoJORTkGMebJP4yw82NGYKr0KvtwO1IV6BJw1PRr5dVTaeP6A
	 JTOPpFl5HxHtWcr3T3AjtcPOLZsM26K/tDF2OmyQl7xD5W1Ngwxi+pM7aVV6LPxG1sxX3
	 0E2Bq14PetGAIwFNrh5tTnA6lJMPEPiow3i+YWkCFKZBqSDp0i82pjhkAM2YgT0K71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eqLg2H4/Tf/Vbltle5aE9vABgi3SNh7y9jE7w2tnPqA=;
	b=pwA9rf9lCGiduyFmZClgeGQ5fd0n+C+OgGJYo+7FOZzYG5sfsePx4vq1he8RGLg21Ds5
	 CtdT7pwogQ08nzPOQAIV5fgyJplnFxGdb4vjhTKuiSFZOkdy354ahZVXhyB+ljHyNaOfF
	 jCWHI03M+W4z72DxgbAFY1GxOmxFJHW133wfVb8GzFmIZTLzWu+bbT+mYbGd+K+b6sDNr
	 6IDiSCQuu6toPfvYP402ugqK8GoCdMm0HfY7P30jPbGAlOhdGr+evTpry4x5p4Qo71Xap
	 B8ntWcAcLO/6Pf3l2grqVltqrJvo+zRW6v8pJOJO6+FfZLm441HSJBW2Z3JCc358Wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pMuKOtHk;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013E3606A31C
	for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 14:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013E3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pMuKOtHk
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92125693bc6so187988026d6.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 06:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795962268; x=1796567068; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eqLg2H4/Tf/Vbltle5aE9vABgi3SNh7y9jE7w2tnPqA=;
        b=pMuKOtHkkBLrBFHSgolhYyik9E0hU6Pf8cEKaJTc3LYE8wp95LPnJ7ty8D0oFnNcOb
         aUphPZyiKtO0ecppwEU5XKpfaUMUpiZOM6vBhdZTYgNMuiaUtS0j46TS3Df8ASoCbPsS
         VWea/ieNoA/Pn8BYXEqlFet4te6ed0AQyBiku2/2LQjt9a8nv/PmOwXhOGGp7SJTMv0Z
         hkYOKO0ys5Px4omooreRBy3Q8TZkim+iQLGHxA89XfnWC2Tbz2mhOb7zLqhYAliUnw6X
         YmJiEwRt9ChER9g+dIXKX3rPcttCDRKIjV26F0Nk8+mRfEskzp+m2/i2njObK1lG9o4G
         ASOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962268; x=1796567068;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eqLg2H4/Tf/Vbltle5aE9vABgi3SNh7y9jE7w2tnPqA=;
        b=QXOguoEXlZV1W8U4ODxh4LBdQsyaqB5NB+94vnJ6piER3LquZ/56CDr/cJ3ZmKIxUO
         792pe2F1INceCPPBNWLtOyNTH3AFaYvZeSjF4MziTgaDApoZLgI4YGiKOcvZQxWe7ES0
         t0tPrckRrLI6XZncT500nlkli2FbLaRqZngvZwknoQsFUO6Kxry7nq7ali+jAxovUd6Q
         AJvarN2Jb66DICaqKpwj65uFeqNpxF5KkAbLw4/CqKHqbw/4wRpCBg97ow/m9G23pNaZ
         mHBSCweODlWq8SHLu6ua/8aFRKMXEHnuqVgVu+wbqzS4UAEs9by4Ip1TZ1Z/SF4MuB4V
         elNw==
X-Gm-Message-State: APuU4Z9wzt1X1NVTJ9DgK6uMivkUf2seA6VEYPTMT01u7v+EZ+wUlfZs
	0+6E2a/PpLMQ/j7/bRecCHOPHF7tLPSOuTQOcbXrjnWg/6qdpOF0kgxSJKfcb3WMYCpGiABzn8X
	Jg/7h0SO1YA==
X-Received: from qvbne1.prod.google.com ([2002:a05:6214:4241:b0:921:1d17:172e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:3d01:b0:921:6588:53ef
 with SMTP id 6a1803df08f44-92165885458mr361090096d6.27.1795962267776; Sun, 29
 Nov 2026 06:24:27 -0800 (PST)
Date: Sun, 29 Nov 2026 09:24:26 -0500
In-Reply-To: <20261123023548.3351531-2-piyus@iiitd.ac.in>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261123023548.3351531-1-piyus@iiitd.ac.in> <20261123023548.3351531-2-piyus@iiitd.ac.in>
Message-ID: <willemb.360aecefa3166@google.com>
Subject: Re: [PATCH net 1/3] net/nfc: llcp: fix the 16-bit truncation that
 overruns the SNL response skb
From: willemb@google.com
To: Piyus Kedia <piyus@iiitd.ac.in>, David Heidelberg <david@ixit.cz>, netdev@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>, Piyus Kedia <piyus@iiitd.ac.in>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Piyus Kedia wrote:
> nfc_llcp_allocate_snl() accumulates the allocation size in a u16 while the
> length it is given is a size_t:

> 	u16 size = 0;
> 	...
> 	size += tlv_length;

> 	skb = alloc_skb(size, GFP_KERNEL);

> nfc_llcp_recv_snl() builds one SDRES TLV for every SDREQ TLV of a received
> SNL PDU and passes the total as tlv_length.  Each inbound SDREQ costs  
> three
> bytes - type, length, tid - and each SDRES it produces is four, so the
> total
> is four thirds of the PDU and about 48 KiB of SDREQs drives it past 65535.
> The sum then wraps, alloc_skb() reserves a fraction of what is needed, and
> nfc_llcp_send_snl_sdres() puts every entry of the list into it anyway:

> 	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
> 		skb_put_data(skb, sdp->tlv, sdp->tlv_len);

> skb_put() runs out of tailroom and trips skb_over_panic().  With 16400
> SDREQs the accumulated length is 65600, which truncates to 64:

>    skbuff: skb_over_panic: text:... len:382 put:4 head:... data:... tail:0
>    kernel BUG at net/core/skbuff.c:215!
>    RIP: 0010:skb_over_panic+0xcd/0xd0
>     skb_put
>     skb_put_data
>     nfc_llcp_send_snl_sdres
>     nfc_llcp_recv_snl
>     nfc_llcp_rx_skb
>     nfc_llcp_rx_work
>     process_scheduled_works

> Hold the size in a size_t so the value that reaches alloc_skb() is the one
> the caller computed.  A request that large may now fail the allocation
> instead, which the existing IS_ERR() path in both callers already handles.

> How this was found: by AI-driven fuzzing built on top of syzkaller.  Its
> analysis was then checked by hand against the code, the fault was
> reproduced
> on net.git main under KASAN, and the patched kernel is clean on the same
> reproducer with ordinary NFC LLCP traffic unaffected.

> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

For all three patches in this series:

https://patchwork.kernel.org/project/netdevbpf/list/?series=1219102

Patches targeting net must include valid Fixes tags; please add Fixes tags  
to all three patches, include a cover letter for the series, and CC the  
maintainers listed by get_maintainer.pl before respinning.

Also do not play games with the In-Reply-To. Use a Closes: (or Link:) tag  
to point back to bug reports.
