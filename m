Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902952;
	b=aPLdKvpFP52gxndKdvlNQJ1yJBSQbL6jpv9zziyVie6C8vwddEtCdacKWZXHNS5mbsoZ
	 b9hfV8k47p08RycK+cycQE1/ietTM2J6To3JqFFNoPpVFZieBvWavKmhPmiLEDN7K8kqI
	 30EdGU0m4bXi3f4vzfMHD7n5NJZYK077tmKxlVHILaYm+fWiOWp3a1dJeEb0h++i5rNmq
	 4ihmvq+dyTpQ8oaB76FNe9xb5GGubeVZR/Kg91DW/OGflauyYFBQ7USI5/ipABsR+QgCI
	 Yje4h9yofk28edhxSEbnz4ZFssW7XqLVChcUYeG5RrMF0BThWY3CouTGwNLU42OnmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902952;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=KeVS4Zxk2CS4f6V1ekVS/hdvbEDLKONO4rD5rFwwFK0=;
	b=F6ouhP17CFLu1F8utD9VurVS44A5Oqw6ZmoeEhxULMiycR2MkuZRUIM8zmS5KkedGjYS
	 EmJRbmlKBYH6q4IyXkWXN9ItaO7QsbiJP+KLllwMnmtL0pdmSPgRLqTz0Dh0vFmp57MLm
	 VGQMrysddQ1vKVmUov5/iolC/Hqjs7IkkiUcsZY/1zqT3ZKcD8Ru7aiDN5fHNNhhiKlkb
	 gILUUvOEbDbg6vyYKykx+EhF6g5ovN1ODZAJ3WsZEV7o3ucUE6IZfaL+QE84RO8FvwxBr
	 Js7wfGkMqBOzOo3q4RBIXbRUN+JK8jXbwHdH6NUpzh3nZCGoqTpBGIr5SusIciEHJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lefteros.com;
	spf=pass smtp.mailfrom=fe-bounces.lefteros.com;
	dkim=pass header.d=lefteros.com header.i=@lefteros.com header.a=rsa-sha256 header.s=fe-e48e289c54 header.b=ubEr0pUQ;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=Ss0rpTA6;
	arc=none smtp.remote-ip=121.127.44.66
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0967606A333
	for <oe-linux-nfc@lists.linux.dev>; Tue, 22 Dec 2026 01:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0967606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lefteros.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lefteros.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lefteros.com header.i=@lefteros.com header.a=rsa-sha256 header.s=fe-e48e289c54 header.b=ubEr0pUQ;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=Ss0rpTA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lefteros.com;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: Message-ID: Date:
 References: In-Reply-To: Subject: Cc: To: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-e48e289c54; t=1797902951;
 bh=KeVS4Zxk2CS4f6V1ekVS/hdvbEDLKONO4rD5rFwwFK0=;
 b=ubEr0pUQcNxfGHfOUGlWSAuop8M8xhGzQ5lmX04NinYHwthD/qvmh3D75Tds3ei97UpClJRCm
 RrgjDJfimfY3ccOtG9Mu2VLbJEiLwRed2sQgs07b+4+qxKd1cNryBBqED6duuD2AebXNJUUhzYF
 fOt0hEpprxpFfJcsNtpBopg=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: Message-ID: Date:
 References: In-Reply-To: Subject: Cc: To: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1797902951;
 bh=KeVS4Zxk2CS4f6V1ekVS/hdvbEDLKONO4rD5rFwwFK0=;
 b=Ss0rpTA6un7JW422AdLeS1gpWpyVxwbGH5aol3zkfMemCqKUPCfjbWN18igRbjQkk6OLQCeWs
 KaKaHs+b1Z6I8vcHodFoIXBGter+0qxM2grsitVESdz+xfZwGH/rK8q1+mi0nlVbmCGiThsairM
 dMeAB4G1PqFN9eKrg43BLKU=
CFBL-Feedback-ID: 6b29d26419735296b14b8def:ce11aedbc251f67f03a028b5cefd7b19
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b29d26419735296b14b8def
X-Forward-Email-Sender: rfc822; me@lefteros.com, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lefteris Iliadis <me@lefteros.com>
To: Erik Peterson <emcp@enser.io>
Cc: David Heidelberg <david@ixit.cz>, oe-linux-nfc@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 =?utf-8?q?Cl=C3=A9ment?= Perrochaud <clement.perrochaud@nxp.com>,
 Samuel Ortiz <sameo@linux.intel.com>
Subject: Re: [PATCH v2] nfc: nxp-nci: i2c: Don't treat an interrupt in cold
 mode as a fault
In-Reply-To: <20261221-b4-nxp-nci-cold-fault-v2-1-017a4c58a2f1@enser.io>
References: <20261221-b4-nxp-nci-cold-fault-v2-1-017a4c58a2f1@enser.io>
Date: Tue, 22 Dec 2026 03:29:05 +0200
Message-ID: <179790294582.3756514.15323874697958384323@lefteros.com>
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

Hi Erik,

Thanks for the v2 and for pointing at my patch. Yours went out first,
so I'm happy for yours to be the one that goes in, and I'll consider
mine superseded.

I ran the same code change (only the comment differs) on a Pixel 8 Pro
(ST54L, nxp-nci over I2C) when I posted mine: 100 of 100 plain power
up/down cycles and 41 cycles with RF polling running at power-down, all
fine, no -121 read errors and no timeouts. To be fair, I couldn't make
the original wedge show up on that phone without the patch either, so
this is a no-regression result there, not a confirmation of the fix.

Tested-by: Lefteris Iliadis <me@lefteros.com>
Reviewed-by: Lefteris Iliadis <me@lefteros.com>

Thanks,
Lef
