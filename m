Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701413;
	b=KY96u4vMa3mCHEXB1lKVowxmB97zXN+V+fX29OrWEuBGm2FOOjNCCMJpjBGYb0bBFsj9
	 w7ufr3hTN2RgHoIBI0b1aODkwIIOioPR8o8GvT1SdOKGU2JMhkOSSDKkTq5BlhEhP3OLm
	 zJYQCXIDzxKlFH+vLXWJ6ZUvQ9ckLc04J6Tu4F9tRUHi4n+clPT7Zy7GnHWkTZgdKckAw
	 Zz+nyAQi8w9kY1xxl/wnoPIZFRfbdG7yPW/CxtyKfBTVM7rm+5TpWGod/MNsGbxxet7Ug
	 RgqJAK/+ydKsD2FwVnqmXrRlhr3seT7vvy61w+KONfNDNBZSLhhzsO9mBCu+tojVjWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701413;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WECDyc02ddKmEXLShHnfEXzlLuQsO86MNXH3mFdNajQ=;
	b=n2HfkgZhaJF0mM7X6QnvryPv19p9X6wWYWyirpYVLGwdSH0v0Zm3BKxk1b+wOILiYSI+
	 Bc/AQI4f6kYBkJjuYaCbFlSc+8/+nBflR+jW5lvnbBNn0h7o5DiIOTgrP2d0KIyHATjn6
	 xe63YWh2OCPm1CZISpr89HsTAudRlVYD5Iq9iFp8ZKs4fooImEMksgyctkh1/Bu9Dso8y
	 iM3FmQ5RqeNhOO9kAsK4sKQUmsYZ6BsPNnxBXbCBFQC21pkn3kl0PpM+84/DwlPkFrkTM
	 a0GVy+eY6wx12EQn8+0dC+qtvl4b32RV8DTvvLTVWg7R5xMbM5QaAAp+xDNKhk8q/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn0yOLm1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269E0606A681;
	Sat, 19 Dec 2026 17:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn0yOLm1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F351F000DC;
	Sat, 19 Dec 2026 17:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701413;
	bh=WECDyc02ddKmEXLShHnfEXzlLuQsO86MNXH3mFdNajQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qn0yOLm1s5TQyZvt8/fvU9Z32K2dm6FZ5gDzbEBaYY2OroCxcTrBufwj68UNk1VoJ
	 xijoYckGrfHYf0oD7myvEjOiYYGgH93JMZSZN/DgI3R4PriN3XBfKt9zc8i2LX445O
	 Tw17ZXOL22wOeulbeKLwPlYWZNj9RH1R8Jm3k5zNfV/ehYHP3IjGpxZHDqOeYPJUBJ
	 Wpls4QwgN8d79iXOTfVUo3TIn3Zg/WDy6XVENYirMnVRai3wx84yH5uqlOYEQYRAh3
	 LtLugoiK/9lWe/uOxjnS2fAP4zkzKOKR9Hjk3PxciF/JevTVAM/Vl8jPFvtOcoKqNB
	 ConITX+Q7swfQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D3939D0C37;
	Sat, 19 Dec 2026 17:30:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] nfc: nfcmrvl: fix error handling in
 nfcmrvl_usb_nci_send()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770141149.2409742.4235688582541279012.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:30:11 +0000
References: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
In-Reply-To: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
To: =?utf-8?q?Bilal_Yaz=C4=B1c=C4=B1o=C4=9Flu_=3Cahmetbilalyazicioglu=40gmail=2E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?com=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: netdev@vger.kernel.org, david@ixit.cz, oe-linux-nfc@lists.linux.dev,
 kuba@kernel.org, krzk@kernel.org, johan@kernel.org, horms@kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by David Heidelberg <david@ixit.cz>:

On Thu, 17 Dec 2026 19:04:58 +0300 you wrote:
> nfcmrvl_usb_nci_send() does not clean up correctly when it fails.
> Patch 1 frees the skb on its three error paths. Patch 2 drops
> tx_in_flight when usb_submit_urb() fails, so the device can still
> autosuspend.
> 
> Both issues were found by Sashiko while reviewing an earlier nfcmrvl
> patch. Compile tested only, with W=1 and sparse.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
    https://git.kernel.org/netdev/net-next/c/bf93be237fda
  - [net-next,v2,2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
    https://git.kernel.org/netdev/net-next/c/301cd3d24c24

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


