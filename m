Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011393;
	b=DJ3q1uJVrdBazi/KC14lDKsTy8drro7wZNZe8tdgdpLW0Yf9S7Ljn9dOPthT6SjN88qB
	 vfXyEkFuej1vSN8PwQpJBr5QIEEP/2XHem8R6lhLkQI9rM24KDQ7+DsKcDExxCQjHtXQH
	 nGAfd4VO9OJMm6xce5eD8vUiHDRZEk9GJw04aEaVRdEdwWMaDgNmguDT/viq0K1V94an1
	 luZer2HuNQN/vl8XQ3U8XQhaP9zPHIDeLtuWPcLSVjU6pjiSHK4LhYcvEEZa0mrOUgyLH
	 QOrg4SV5aqUQupfk0jbwIqLdJIWwVSb634LzOw7E1UDA+ELiFHHeGsD/10CDDyK8VUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=oWBnprlS3yA45ESCQAQ79FrFAhV0Hn9yDPYalqGAjkFivDOvsxzWllgAA7gfBSUCvlUZ
	 BskhlZc/BQGpfikWVjFNu2VGvt5OjvEHS0yvxf6zjkzsyh+pcnhjuYjkuPshYJJsKt1wA
	 nwi7Bm5325TepXOQkZJd+2mJY3JNXokazJtnUJPAooHzVm5lj3qzGUZM7H2euNS0Rmcby
	 To4e2Q8os4WuiiaP/KIuXESXE66Fetfbk1AdctQfhrDw5cVI4bTj6cgxnK7u+iHa4EKCA
	 gzdSCpF2YYoWV203mmGb3lP7rn/3hoFi7InTB3lcHuR1qGje2rc7UPw59/tv/qaXmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cws7Ywkr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B5D606A325;
	Mon, 30 Nov 2026 04:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cws7Ywkr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61931F00897;
	Mon, 30 Nov 2026 04:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796011393;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cws7Ywkr0gwvcO3JEMlfmffP3VpAD3yc89PyKotHf6E9UjPPDhkmEIavwdW3aQZEx
	 fHnz+PuOKNeYFeL/dgnwOmLsq9K5J6GJnYSb6SvcAbpoU8k4d9rfbe4mbuaW0hge4M
	 oXxE90blB6Lmpd+GlzYiqbK/eRQxbWlIb5eCVsLqb4IWP6AriWYn8XBWvKfCg3IGMR
	 7HT/jXAhfvZCo50G7fuUo6LVP7KAKkn8HwEgdzf6OFFc/ybf2WqAt4mSJAtChXquEb
	 yX7jVc6Pf232izCPqbxoaye6IVKN84XOT8urjf2C/yO+iY+Blg6IyRx4p5X7AbJMUF
	 Qqt2zq9nuukug==
From: netdev-bot+sinfo@kernel.org
To: Shubham Antil <shubham@octane.security>
Cc: netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
 gio@octane.security, David Heidelberg <david@ixit.cz>,
 oe-linux-nfc@lists.linux.dev
Subject: Re: [PATCH net v9 0/2] nfc: nci: uart: split driver selection fixes
Date: Mon, 30 Nov 2026 04:03:12 +0000
Message-ID: <179601139230.3305.17038678641072106672@kernel.org>
In-Reply-To: <20261130040045.41928-1-shubham@octane.security>
References: <20261130040045.41928-1-shubham@octane.security>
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
