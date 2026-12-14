Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261890;
	b=mDcYb3at6bisRBOjIOBVzDfXd1cTwsisDVchNBslH1lU88BkXhb649WumA/TMsvsrVYv
	 nfnQhMTRr+74Hn1SSrSuRadHWwVne14zx401gaUHgTBzmrM+lkWXjIRn2yiGIp9OrZ8w3
	 sAFjv47uEMMLSvSdwWN7htJIEbOC9SZWVoXVZrqU/QOHuOfbRDkZrIJWK9fYTzCKwaeHJ
	 /gpwjPDG0UOB4HQGuRVzAJSVRFnJk49VYqB2xYFWFOiZHTfXtENcJMJIjaLhW4fm76cpx
	 49ZCNuuOtI8EV7r7M3f9MJkyowqadC0IuW3mqFEdyRr0RzZuYVImaTXm2Hz0q136DGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261890;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kcerNWqyNqaiWv2BNdmpFrZMGn22DwJyGrVcjYGM4i0=;
	b=2qn+QJJBYAJ+W3UhqvI2Ycgk+/WCe1hnCZ2MPgLUz3pa2UIV5vWk5pso9Dj43GZ0TdSh
	 H/CFUAZJ+bkQqU9tpWT+nr9cqg5k657mB01xQ8ti5u+VrkLv9HGEu0rPBhDdhTbfJRoca
	 V9DPf/1Ch2NthJwyEZV9tlld1CkwYPxxfWZFxxtMORGTdr+UM9IEb6wCXuTkwPcbz6r9Q
	 Bpc3ubN3wqhNIvHWPklnOHR+/78yTPOuTPE0OPTpOlLsGQpqssSNRJzP1kGmPG/KgzXrE
	 rwifbz+8LtpcPbdQQcfInfbG9nUHI8xhdF0/dlpc5dF3S3B8hD857BUk1Sim9wq0YUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjsJJbNP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA45606A31D;
	Mon, 14 Dec 2026 15:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjsJJbNP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD5F1F00936;
	Mon, 14 Dec 2026 15:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261889;
	bh=kcerNWqyNqaiWv2BNdmpFrZMGn22DwJyGrVcjYGM4i0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UjsJJbNPssDcU0Cjivx5AaoFMFyak4r2WrCw6USkV3In15fXYkOSdSbvUNfmmto2y
	 CzKwJCYb9FnvXvz1YrTmhjR0FwzJD9sRAj0PPeU90DG7/963pp+aOLwIkvP8B5GCI1
	 /ZMW76au5lBTRQC1sIvAven5aFy3iz3DVDpM7I//2ngQcbMPYhmfC0M3BcSk3H68kJ
	 QnilRD7/MgIQouUqcd2KAn0lD3N3GrOiBkdlcRKrqEZUlAgkOnuQ5BZJm0RmVzg5VC
	 5bRRTOrJLnYqhX8i7O6kAhfz8Cqp22vMmvjx+7bM0geu6E7MVqQUJjM0LKfmbcCwPK
	 dpxgA74SaxgqA==
Date: Mon, 14 Dec 2026 15:24:46 +0000
From: Simon Horman <horms@kernel.org>
To: Shubham Antil <shubham@octane.security>
Cc: netdev@vger.kernel.org, gio@octane.security,
	David Heidelberg <david@ixit.cz>, oe-linux-nfc@lists.linux.dev
Subject: Re: [PATCH net v9 1/2] nfc: nci: uart: protect the driver registry
Message-ID: <20261214152446.GT192805@horms.kernel.org>
References: <20261130040045.41928-1-shubham@octane.security>
 <20261130040045.41928-2-shubham@octane.security>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130040045.41928-2-shubham@octane.security>

On Mon, Nov 30, 2026 at 09:30:44AM +0530, Shubham Antil wrote:
> nci_uart_set_driver() reads a transport template before pinning its
> module, while unregister can remove that template concurrently.
> Registration also indexes the global table without validating a negative
> enum value.
> 
> Serialize lookup, registration, and removal with a mutex. Pin the
> transport module while the template is protected, copy it only after the
> pin succeeds, and validate the driver index before accessing the table.
> Drop the module reference if transport open fails.
> 
> Discovered during an AI-assisted source audit using OpenAI Codex,
> gpt-5.6-sol. Patch development and test planning used the same assistant.
> 
> Fixes: 9961127d4bce ("NFC: nci: add generic uart support")
> Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
> Signed-off-by: Shubham Antil <shubham@octane.security>
> ---
>  net/nfc/nci/uart.c | 49 ++++++++++++++++++++++++++++++++--------------
>  1 file changed, 34 insertions(+), 15 deletions(-)

Hi Shubham,

This patch is complex and does more than one thing.
Please split it into discrete changes, one per patch.

And in doing so please direct any changes that are not critical bug
fixes to net-next as follow-up once the fixes land there (via net).

-- 
pw-bot: changes-requested
