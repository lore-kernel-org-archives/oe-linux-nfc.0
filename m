Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359885;
	b=OsSfM+rcMtOcqe7v3aZ152Fgf4ssGg/WrsoEZPuDowA/XfUq7+327oHCA7aUx342Xp67
	 Sk4WHcdeq6CXFTdurt6jkoBzE+OoLU6ZK7a+xdwq7Iw8b/nU/ym0woODHTRjOyHO6TaQX
	 ls4wC+aaKiKdd0Rx+q7PaX0cN5BicV/3RTKKJnpSg87b7go+4DL+z5HSuYVV2WAFlASL8
	 GhcEziT4qRbfLDMZdFbo5FVsOVsfNVCqY3wu0+6HMmgrmw0fPkVD2hKOt68Y6g1yzvBoz
	 IoR1ttNj/Kjg+Edo2Ta0wQVxcAqqecQwrB7uVlhuI3hMB5M3dF6Eop4jfq0oWyV8gww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=NY9ENM2RNB9U96+7kNgTw324AupNq/M31W2BoevVTwHfB4h6kViQtK6EJuYBaUX68BiO
	 SNA244KRthJ6/ZsvtMHZZ91uBpEpKYXmaBFE5fMLxllqTOzjj+oy52hjT90o/IWSd5Daf
	 ciR2Ni48PG0SXCd6Cf3Jcu0XODu+xGheeO51WLATi9upPQfbEa+eyWmVoEetjaYmPMV+q
	 OZEbzKPEg9DUxKXU2RiSQErVBe73gWBNetuCr9QHGGfbvEpfZDsPBejs244/rxQlqppBA
	 dHMq+FAOPeUhmBu3t8xcJcMZqeXDH0zfSQb8tB4K7C6US1U+xzaOGrKiGo0zehdUeDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5dVhhTZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE44606A31A;
	Sun, 27 Dec 2026 08:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5dVhhTZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022411F000DA;
	Sun, 27 Dec 2026 08:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798359885;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S5dVhhTZfvweej47PxPSFlQic7RtImau5lJrTslBUssSnq6f7G1CAbtUDqAy2ZyLh
	 bKzSkQyRn3EwIri7sMDgkHkYq+jrdpECg01xWcekB1wbSYuvJQDX0K/2SUfSIbxke4
	 KjvGB/mze5124KJ6KvnOC0TpOMtzq2EoZdWU82pf2jyIVo5D3GmaNyi1tNIGb0VyFg
	 J6CJu3dSwHDiprzC7RRdEFr4x/SdFumjqG/AIldHDaZK23an44TIongjJURGQWLizX
	 JJvkxR201ZYmz3f+ps4o6nGVjytsIIeea/rFSPumBrwar2AUKLIHuC0ccRYWYXbTGl
	 CqXk9BgJhaJKA==
From: netdev-bot+sinfo@kernel.org
To: Cong Nguyen <congnt264@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core
 response handlers
Date: Sun, 27 Dec 2026 08:24:44 +0000
Message-ID: <179835988453.3287.15715701097308518776@kernel.org>
In-Reply-To: <20261227082229.4072512-1-congnt264@gmail.com>
References: <20261227082229.4072512-1-congnt264@gmail.com>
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
