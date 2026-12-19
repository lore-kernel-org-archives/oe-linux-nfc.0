Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701414;
	b=csT6A0quEvuR1xTK/WMTjllyIHhWQo9VdB2/Kv//q+CYwfDegXhvZeUc4wsbfDTL+rvu
	 qvA3C7RnxV3o/P+36zMzkF24V2/2JiDGksNtOmKY8nMIyoxAzaymTlULJYZddFYtOyqG8
	 gBODlyReFsGYcwFBu/HKJPGU70MXRI9UXI17C0dIQ4b3ZWsbCEyu8OkQOi8xJ5+IwKYrM
	 LQVVVgUdY07yVPPYC7FtA9TjGrW+OltLKynQxXL7vt7kvN2+LeodJu4SZ1wTSIn02Yzyq
	 AdXA2LlWGKqtBZtcs4NzliK4CVlFz8Tt9J09a0hrdnDJmyHH2aHjatWjeS+AeHECpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qwFlSAsk6vcR+cC2hfdRpPt9PUBukLH1De44nvFy1bA=;
	b=MiEkYISrstq/p4CJwGNaEsUjiRnbz1CzcC1yQX1iMfzTeaB0oM8b5E9h7g4itdUewuS7
	 UGHYwI2BayfN5tUQS/KxoxVdwtdFj772FTmtan0iWK31r8op7pS+JW+Dc6HnHpI3ScACX
	 TaAyOXfp6ze8HhwY8FOCRba7TAz9BVP/kfj+/7dQfB6RaBfloahXOGfC/NsP5gWsy9Gvv
	 Ccf2qCFoEGM3/hKCK1/V3gXi4oVEKUu84TjeEdMSRF4qO2IqwC9uNm3eWIOkc9T3Wxo9F
	 oDWPn1s89riowM1D0ki5dtjZqfAUIOxsIDsRRnfpDp0DrNON1fg3kgG6NnlnZD+WhYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxLySn3R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA416606A333;
	Sat, 19 Dec 2026 17:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxLySn3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784011F000D9;
	Sat, 19 Dec 2026 17:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701414;
	bh=qwFlSAsk6vcR+cC2hfdRpPt9PUBukLH1De44nvFy1bA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VxLySn3Rj02EUEhJwnVk1S6QOEvIo8zVppx2+CLoCMSaD3lDeiwzbxcNFnpMjBpBP
	 xbQUt4qvBolUJGeUBGRrN8DLVtpnussLfbn1wz/zrqVOIRl4ETXNRChSbDdBfSHe7N
	 G9mtKkWVMnpDq/pojDV1SxxcyF6CW9ANK+8kzI3u2w7kEqacDKqtVBKvAwmr9yY9ZQ
	 Felz9MudoDkYfni1bz9DoarTdxwJq5v8DOpjenp/tH14kUU9S1y6i2M2T/yhW2hyKg
	 JwRWpNll4SCEse9oxAu5v0GtdxGvD4hzLH+c2nPS0LePx5SgY50LaNTGnx8dcEDG1G
	 Vqr4XpuJMCrLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB5239D0C37;
	Sat, 19 Dec 2026 17:30:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [pull-request] NFC updates for next-next 2026-12-19
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770141299.2409742.14937126314379955656.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:30:12 +0000
References: <30ce6b4d-65fa-4fdd-91a2-334d5500441c@ixit.cz>
In-Reply-To: <30ce6b4d-65fa-4fdd-91a2-334d5500441c@ixit.cz>
To: David Heidelberg <david@ixit.cz>
Cc: kuba@kernel.org, pabeni@redhat.com, davem@davemloft.net,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev

Hello:

This pull request was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 14:17:45 +0100 you wrote:
> The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:
> 
>    Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
> 
> are available in the Git repository at:
> 
>    https://codeberg.org/linux-nfc/linux.git tags/nfc-net-next-20261219
> 
> [...]

Here is the summary with links:
  - [pull-request] NFC updates for next-next 2026-12-19
    https://git.kernel.org/netdev/net-next/c/62a24ae5db76

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


