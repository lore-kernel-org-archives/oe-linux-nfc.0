Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436662;
	b=4cwjEvVHWzkH5vBuPdB0nhI+3bBluxqf3OIexXIfRUMa2gNylRcylv0XUW5nW5kE44uI
	 +t93f1aHXa7wIph8xDPzt3MV3/WLi0I1TswumkajLjXjRXNI8xr1CVXrsZf1/qPa6T7rh
	 9rTBx+YQuCuO09oPqk0Mz0O5B+aMeszcsFuk+KTuwtQmymilxIpcPMr5aLv4gGO86UkCW
	 ZjpQ1fpwQYBMOOwruva00bYVMYwuzgpUujVxcbuh0vVmDjs9iZ7HNMdbT8qG64lODyxbS
	 RBedVa8eWjJyq7pd/fIDX7PrdRSixiaGn0v8FfoEhlSx8g4r22OkBfckj6PrTtaP0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=UEwWoEfqIUhpPxzmhn8vJnYqqj/fZKRQxKQ7UyIY1U10W6fvg1gvoLBA1V0vXPUSXuwn
	 ZScXvQRodR7/eoia7oKysiZ4lSbT2HzKMykBOVpBTnE7gGq1LESCkxCpDkUyIuYlY2ckU
	 K6B0lVEuvFWvGLQyCCRCfs7Yp7wF2yZ3zCJKrG7sz8qvtzv85U+RbGsXn4t7ypfJmmCY0
	 ZE/AM0m0CW9E/VvtGFxwSdW6PRnbPgZsrZmGZDfDF5U6x1oxvczSFJC+nXscRw+AqgmRq
	 CZTQbCiTUwcKN/XP0O4+1x0F0IbsN/KMnBQJE22XltvRy1r//KE3BwR33xyZOFJQOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jydg0Doa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C72D606A31D;
	Wed, 16 Dec 2026 15:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jydg0Doa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613E51F00936;
	Wed, 16 Dec 2026 15:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436661;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jydg0DoarYa6dmc6LXC7NXmTZL1smJIv2HDbDx9Rybd+xs0Av8iXZWvRgNS3I1yPB
	 T9j+4SU13kVYjicN5a+noS6tlhX4//mhGY3u102/IfUWfuHrh0JK6BOyG6Brrv+BnX
	 9Ap8UcwAtOCQmpItGgVM+vEcHS4DeU/Xt6smXcL9lATJBCviuxp6p8U1czKKCSJR79
	 GRq7Qz8qynQm7dJCHOMeA7yOiuqkJ7vC9Pz8htOqYAeY3G8bXlLPHhYTLsl9HHOXzc
	 1Y1msIHL7exznHq2nJinPALI84SH08qouF57T/Cw4UgkKbmMCLVsL2AUhVlzT0g3hv
	 AEZdiq9sGFmKw==
From: netdev-bot+sinfo@kernel.org
To: Sasha Levin <sashal@kernel.org>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH] nfc: hci: report driver failures to the NFC core from a work item
Date: Wed, 16 Dec 2026 15:57:40 +0000
Message-ID: <179743666093.3294.674769071646320656@kernel.org>
In-Reply-To: <20261216155355.896552-1-sashal@kernel.org>
References: <20261216155355.896552-1-sashal@kernel.org>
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
