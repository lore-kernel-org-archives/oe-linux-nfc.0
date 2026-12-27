Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379462;
	b=VZ/pxSHZFgrNAFikMtqOSgyCbeNY4U3pAIXxX2wzpZcG9HaCCfNweWVw9G3T+lnjxZ9S
	 OPilBkcwphkjmhVMnBtkzToK2xUoKOWRdHsIiQE+T/++YMDM6EF+d3KSdhrrWOAMwwSoP
	 ULhWIkLHXv6D2vkNHgTk7f0iCh/DtKrXPK42FlkcV4W7pbJCTFWkePDynGP6/9hrBef6F
	 0AZsWkjydx7dXWSCiC9TBfnfro1kRespNoy80wc8Nb44Lmnrqz7OpUXuqFsRP8PnlZ5ll
	 pNTtQ1w4Ln6sKfZwpr3Kcg1mMWEXDfataiTvuymmPjXKh7kMKmp3gN6gAb1qRyObWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=oEfa05r8B03bBGKgdaDs42kQnfe/9ZWLsBsn38pFW/vG112sziVpFTT+C10fIpVdZ25W
	 YXMfVd9lC4n/KPMO3kjIXMyqFJhz9Q1VzWQKvyCGE77qpsqLGkAHcaU7ZFnegGT5Zmpe2
	 TVWtBVs7Esl2a+OI+L1VzQA41Z9Nyuh/ggqb6EOwik6cqy8d09t/etJ8jtbneNvalWCuU
	 /UZX2CoxE5qK+TjGTR6CIqGheJfXWRH1EIVdlaEeKZdoA0jrto6ga/9vHrzCQDXGU27HE
	 lWLdvffGkTn9mgbZzSDIbieCa7KLIf5dp540JJxkv4+JGrMMePZlBo7qbFHKzHngecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkCSTojX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63438606A31A;
	Sun, 27 Dec 2026 13:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkCSTojX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2131F000DA;
	Sun, 27 Dec 2026 13:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798379462;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LkCSTojXuQ1isy3piD3QqjUFLyMOvniD6+oqXhTFdwzgkUY8pL08QUd1f2X5M3aOo
	 wVVdRnbryAd2QW42CyhcNv4WeiL0Z4bBQd/aNpU1AC93pH1etbMD/QUsVR0qKk50gr
	 OFMt7D2jRMczv5PdfpCQH8o5T5k64eVqzJpYpVif92oJqSUF9tbaclrMBHuN796uKl
	 Z3V7wplYTW0LwGBonYE+x5K2hlaZ8d/eFSfhab+I7pZxkerfz3D2el5J8+ZNiUE7CZ
	 dntscyywNgmvbwh4EWshE7mLJ3n5pnH0gW9zb+z7qQLODK+9H5JX7J+VkPeEaEpQa/
	 fr3KmbMoORJkA==
From: netdev-bot+sinfo@kernel.org
To: Cong Nguyen <congnt264@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on
 HCI teardown
Date: Sun, 27 Dec 2026 13:51:00 +0000
Message-ID: <179837946084.3287.4778937420723909026@kernel.org>
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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
