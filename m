Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121334;
	b=VI1Kg9UQPqjg4aJevMrORVs5JefrqXFi/tdJqW3GkjirmjCV4AhpGGDJee8ZxDD2XlRD
	 5GSkNz06YpB7eCNHpsBLD82ORjaapIlbnzEvkJrctcuZvinQL2mplhFYUL57K69Hd41C7
	 M7DIJ5pMD/RS2cI9AB1j/N6MqgawGIuvqbs0uRQ2wYsB9HIdttxZTgSn0Uupp4h0EJ/ZM
	 ciQUJ7F+fovNly1uPfkyYWtjAckTGxN6D6CAIrLo3P8+DeJqRNsgYQvhhIPsblEXPrmgE
	 8wtPs47ZHJFXViQonIvXy/UsJCrkXpALVr0OZHc/5lqI68toIpbpCqVATLBkhI/6LKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=mLyDmY3moiE3CCFwbnIU/rWkDTwVbgtoOqPwUMSN2UtrLxXH8MjIhmddnknZOvZyB1hf
	 py0kq5RSgr9pveML6j+xkp5SxHOcF5DmkxnPVvYSNWfgmvEu9cWPlxeKDAVuUsNFbAgtu
	 Ng7CL76Yq+pTjuw2kOwszbeJ+FR/yY7Ww2LRscb3LafqFFhvGTwESvAvO39wU6jFjRfsh
	 HD1Iw1jbCWK97xu2YtN+OmVLI7sS+VP4ZxpD9CVRmDtGczydQ87kn+eLCgJlbc0DRXfAj
	 FgekQH/UmDt0Ej1dRfc0Bcw6hCpMAfZ762il1fCTOYPzaMaGF+rjUIt2Bp6lYblfcfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMCsjyYY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2CE606A31A;
	Thu, 24 Dec 2026 14:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMCsjyYY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116791F000D9;
	Thu, 24 Dec 2026 14:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121333;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XMCsjyYY3b+y4nvBZ5mIKAi/dOig8NnuNnaDX/VEPsurRX1aVY+fxa5iwnQ9IcNJo
	 HBzgez0X4BOV+SFgEx2x8q4r0Guc8/PuCBnkdLTBc6YMmqy0nRslwTxS/fcGn8PGNU
	 13Aobm9fOzAMa9Cx+A3WFD7m/wAYcHy7ECfOebE0jyMd+SVg49NQLWWvxCtNEifw2Q
	 X9ig1WBV55PNWy7Srf+lmupapmeGNB+vasAMALOk67MVp1+wfGPamom9TrHsun0GSz
	 C4r2KohTGWFV152j/sNISWhTdil0p8YF9mY1OvYxzPmadT9Eep/kO0Mr6cDjCqpjA0
	 1WpnsvmkeUI6Q==
From: netdev-bot+sinfo@kernel.org
To: Cong Nguyen <congnt264@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink
 message allocation fails
Date: Thu, 24 Dec 2026 14:08:52 +0000
Message-ID: <179812133260.3287.123287774755421506@kernel.org>
In-Reply-To: <20261224140550.1456835-1-congnt264@gmail.com>
References: <20261224140550.1456835-1-congnt264@gmail.com>
Auto-Submitted: auto-generated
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
