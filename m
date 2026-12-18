Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599833;
	b=l4dAvoV6eEziUNEmS/2PIA/hSyEuondlIAPEjyiWwjAIzIEqM5vun3wHecRve0fi+j/T
	 vg0VKScyTzGy/uxlOyR9y19E+2raH8Za5sFrfQ/X31YmYKXIjKdaL1/hS36hX2T34HLS7
	 0/QwjezzZSuFj3dufi/aW+bmFjsjetli8/9e8TyX+kmGzGFJc/6/cRQScLxw2hng2bk5X
	 Aoip7PMKJH6DkeB0FX9kDnrOmm1HR8urFvkVm4c2lTF/aR41gByH0PCYqkxt5DVWT8A8o
	 DXvjqhHMXBhtI8TYnb3w7yCYAHiXe+5UzqME9Ff9o2q5DlseOLLsovv8WnoZzF4VKDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=whwHEqeF3TN2o8R9VbN4dH0nH1IuMFc+U931NS3r5tE=;
	b=4ybZpbyok5fAD29QYODDE0HJ/HVQ1FY4KMA1XHzCzQA33dUVYAvBrQG0EdCTivwoAvVY
	 8n2CnnHVKGo+cMvQqG+IuRW2+SS+vpx3drAt28s0eLgP/7Z8RedEkIhU7BQksxebxxZci
	 TPd0sS5aIsVjUiNI9vrZRzxyR8yr745YOhe5qMPx/nEcY3g7DSt4gZhNEXSuNJ1Sdf2Cf
	 rUV9iOufzEEVN+M+YTBTjG3WPaeNOX2QfJB7Lqo21g/RoMbyB+6Hr2itJQBYBTTr0guAw
	 Fjnyoy9MTYjczo5wVPCqPyDy36sN9cUvvrX+QAa8gPMOfOg7EGfLNSZ1GkwU+hyXbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5B1iaQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B72606A32F;
	Fri, 18 Dec 2026 13:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5B1iaQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97AF1F000DD;
	Fri, 18 Dec 2026 13:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599832;
	bh=whwHEqeF3TN2o8R9VbN4dH0nH1IuMFc+U931NS3r5tE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z5B1iaQwE9YDtF+znNIs/jP+++nnsKQf8fSBk9YpCwKdSOm6hWGQACXO8O2V+V8Q1
	 z/kkdbaPhDePVtyo+U24RwoD2Fu+7NPrf0uEcUym2ew7NUvixIszIz92lUSOasiOgv
	 BnIa3Z2aYirFvL2IeOQKEawTmigzLRFvQJ0Y7jieslncEWzTjvF5VGYZKTiOE0GeBs
	 akQ/jOjOJEcbhEO5K7pbN5Za5QEDAzUQi8ZdhV0U7LyxQTFwoDnzoI8BYklEadSEFA
	 6fZoGcu3Q94ljDtmr8+cI+EWxTzN/eeB9Fznu+dYl1SuxCSx9PcgGUvp12ZSPTjhaP
	 THqQAjN8Fzp0g==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH] nfc: hci: report driver failures to the NFC core from a work item
Date: Fri, 18 Dec 2026 08:17:10 -0500
Message-ID: <20261218131710.2916076-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179743666093.3294.674769071646320656@kernel.org>
References: <20261216155355.896552-1-sashal@kernel.org> <179743666093.3294.674769071646320656@kernel.org>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 03:57:40PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime).

It wasn't triggered at runtime. slockdep, a static lock-order checker,
flagged the inversion between msg_tx_mutex and the nfc device lock.
Lockdep can't report it since the device lock isn't validated.

-- 
Thanks,
Sasha
