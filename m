Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969451;
	b=Eo8P5xUowAfuXRjJiC6C7kgcWv3rit4u7w8HP3RwxxoroOTY4hoXAnzdOOMoeJmtaUpP
	 0rhfO3Mt996QOgWAASlQjaYeNFoAIUO11JChrJu9bMIc5CDSdgrt/EiNdiMnji3Ll7GSN
	 0J4lzW718eEhGyH/X2apbKvLpTNpreI51nfeEc1efIjASI999ZHIJ72mGLG4zgOifBfuZ
	 aFSAaYawMXNZojFmILrMGOJk5zfWEPSWP4M7AeJA2Zl7tA5mZfTBJaiEFvkDldQSvBf++
	 2NhJEHQ/CRIbZb1g0pG7oLGnMO8mHVEVOGkz+qI3/K5WnQt/7NFeczAI4mAslryERRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969451;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gZ4oFk6bNbMVp28sLeCzl4t/xHp/0GTE2WhgiLrGnKY=;
	b=Me3yFncJglxEHT7XYRXNvHHzyPUAA4iSio7wTmJShoUHhPvFlMCIb/IuKo5SnMKpJOTd
	 yEwkCU7XU07GP+YTliGkVYOS9Dy/R7tlg5HkZdqQtoTaT3SWMsUHmKYeoLYy1GWJRlmXQ
	 ERb21brHbBu+FyliSBj/oec5gF+SgKgvC1BUIwtYmniwlcTBp5y/JdW8Gvwx/d19pVvS6
	 F0aVhZh1/c9aEtSttw6Vzu4zMjPCZjRoBZCD6D25sGPpoYY92bqZKwQnQChynloVrnf63
	 SGo+CaLsQLvNju0HVRceTFar8V2fefjgd9vQ0ea4Tpa8tXUdCVEIB4gxXOOnnGZss5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="r/yltGWi";
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120B9606A699
	for <oe-linux-nfc@lists.linux.dev>; Fri, 11 Dec 2026 06:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120B9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=r/yltGWi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796969445; x=1797228645;
	bh=gZ4oFk6bNbMVp28sLeCzl4t/xHp/0GTE2WhgiLrGnKY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=r/yltGWi1TAa477CNBF7eD2eEGIzXdc9nYHJlgUxuwAEQp5dJny84CY0F4bzxu5jv
	 xj8iGsPqjh8A6xD9KIoDGn+s1LzOMhYMmwDcoyMVj2TTm41eJVCoj1RY8oJuMjP7Sj
	 KIV1qW/h8YbLOIPOuyVS3I5reQAFs2yeRBFwl+C3Bx32N0MvwdAkhxuQfBEjP7eIUF
	 H/ZYM34ZFu1Qv7nNsaz7V78CEKmpH13vk9HanmTSx/x81aPm306vsROyIgtsCsm4gQ
	 257M8gWJx1Fer8oheC5Spsg+GFnzRUq9SxbETwrGN2X8PsA+C+AX884KpnjcBTBEgM
	 qsQR+DJ4URS+w==
Date: Fri, 11 Dec 2026 06:10:41 +0000
To: Luca Weiss <luca.weiss@fairphone.com>
From: hexlabsecurity@proton.me
Cc: David Heidelberg <david@ixit.cz>, linux-kernel@vger.kernel.org, Robert Dolca <robert.dolca@intel.com>, netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev, Samuel Ortiz <sameo@linux.intel.com>, Kang Chen <void0red@gmail.com>
Subject: Re: [PATCH] nfc: fdp: reject an oversized device-reported packet length
Message-ID: <GQ9msGIN-qbHP9-U2Sr5DzHCz9oXLJxa3bq91dAsow29UVTGv2jnAxIEkY6rYjyAeU-LzZ-EUcSm0jjJhuKE7Pb2wJGyf5q1deGOBzOxjFs=@proton.me>
In-Reply-To: <DMWJOF3M99U0.3G5IY77AS4CWQ@fairphone.com>
References: <20260615-b4-disp-f42dce2d-v1-1-186ff3dcbf37@proton.me> <DMWJOF3M99U0.3G5IY77AS4CWQ@fairphone.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 57b347970813d7a15bdfb5b02077edbc0358d594
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon Nov 16, 2026, Luca Weiss wrote:
> Would've been nice if they would have shared it back then...

Thanks for the link, I had not seen it. Agreed, nine years is a long time f=
or a fix to sit in one vendor tree.

Bryam

