Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264499;
	b=Oyo8O0AgnKG5Jt1ZUKKyAbYyCr/o9STdJdPNyKahbDnYRived7YuHgRB3mp6iP+FIyQ5
	 wCZKji/jdBFs3LausNmMbe41Wog76Hvd/7rXVVMuooDoZ3N2m98ycyhiehZiMtRcFvgQb
	 Ik6WCjmQNLZyhOGgUIo4OtHu4zy6LbO9Ga3VEsX5IkDvRgDJI/t5GpZcVrio3I+2cM7Cf
	 XqjJVTWsnFGUHxee+hcHybkZkowQ8fqa6DX8P7gAB1xzICEWRWmmoQDneDtNCQGa7wTls
	 PPEGf4OwmIj6GsugiUaD8+rCuHilrLH7XBQUmEYauGVN9s+o0phWPGbD085ccdfpn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264499;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8nTceZOiGBieqmHU/A3F3C9svkqiixFcoN8aq3psi+4=;
	b=ekxCUbaDQ0tBwAG4tBYl5EGClrNRQGdlS4lD2yE34ARN86gp+m4RbX3rskLRTAIzuDiy
	 89zSUoQAWfeakm5qNQLwfEW6eWsTByis7tEw1qErcPC8qSNTxit0wCc1vnVj4FePKHKZ8
	 8WOrypFHXVgrWG6FYKg19rah5wjqACMZ06EH7Ft9zd7TbjFeT7P8vipDCrRIbvB5+pUFf
	 b5Vq2pzfP+8BUocmYsPg4PqZkdsuI7wKhRCktUe0Jqzkqdkf7UFhImd9rIjx4J1ZpvM08
	 lGgWFW5NtRIKMBu0OB4N0dhFaBG1fqjC7Wqxh7ftOHQf2iBPJztUyenNvOH7INHH7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dp/hx522";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E46C606A6B3;
	Mon, 14 Dec 2026 16:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp/hx522
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C63A1F0156E;
	Mon, 14 Dec 2026 16:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264499;
	bh=8nTceZOiGBieqmHU/A3F3C9svkqiixFcoN8aq3psi+4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dp/hx5226YxvJRF4hkdfO+q5azVAacOFCZRw9QK1WfLXErPmhlDtfcvtLaQYkcl+v
	 gpdb1ZEkuYgTn//70SoJwLv6Gy27A21YHbMotIYoeoDtOOtJ6OLLGQ5ZrYmKmWDvp8
	 3o2y1Mu7x1Ysmy5OMuHNorZyqsgpbxUiP/NYFyV97WozXYS2Z6CBB+jEBoT46CFniD
	 JOMobBIuLVScnrw4aHGSsxTqUFUM/DGwy1/da/b6EQbDn2JPArc+tssbErwOj3yzlf
	 mjxq8QUb5IdoRYlepQPRXe382Qz4M4kdAsedvS013SpyV5wJiwCGs8Dl5RrnDhzxWl
	 /HLkykPagBGYQ==
Date: Mon, 14 Dec 2026 16:08:16 +0000
From: Simon Horman <horms@kernel.org>
To: Shubham Antil <shubham@octane.security>
Cc: netdev@vger.kernel.org, gio@octane.security,
	David Heidelberg <david@ixit.cz>, oe-linux-nfc@lists.linux.dev
Subject: Re: [PATCH net v9 0/4] nfc: nci: uart: split lifecycle teardown fixes
Message-ID: <20261214160816.GU192805@horms.kernel.org>
References: <20261130091456.62379-1-shubham@octane.security>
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
In-Reply-To: <20261130091456.62379-1-shubham@octane.security>

On Mon, Nov 30, 2026 at 02:44:52PM +0530, Shubham Antil wrote:
> The v8 series combined core lifecycle work and its Marvell implementation
> in one large patch.  This submission keeps the UART lifecycle work
> separate from the other reported bugs and divides it into four reviewable
> steps:
> 
>   1. keep NFC request admission closed until registration completes
>   2. coordinate NCI command shutdown and transport flushing in the core
>   3. serialize and quiesce the generic NCI UART callbacks
>   4. adopt those lifecycle helpers in nfcmrvl
> 
> This series depends on the two-patch NCI UART driver-selection submission.
> Its patch IDs are recorded below so tooling can resolve the prerequisite.
> 
> The issues were found during an AI-assisted source audit using OpenAI
> Codex, gpt-5.6-sol.  The UART teardown issue was reproduced on a clean stock
> v7.3-rc1 kernel with 318 KASAN slab-use-after-free reports in
> nci_uart_write_work() after nci_uart_tty_close() freed tx_skb.  A separate
> high-concurrency pre-fix run hit a general-protection fault in
> nfcmrvl_nci_uart_tx_start() with nu->drv_data still NULL.  The remaining
> core timing condition was exercised through repeated lifecycle and
> incomplete-RX close tests, but no separate pre-fix failure was isolated.
> Patch development and test planning used the same assistant.
> 
> The prerequisite mail patches and each patch in this series were applied
> to the base below on the Linux test host.  The affected NFC objects built
> after every patch with W=1 and sparse.  A KASAN, UBSAN, and lockdep kernel
> completed 20 concurrent driver-selection races, five publication tests,
> five open/down/reopen/unregister lifecycle tests, and a partial-RX
> close-time regression test without a diagnostic or leaked device.  No
> physical Marvell controller was available.
> 
> Changes since v8:
> 
>   - move the UART lifecycle work into its own submission
>   - split NFC admission, NCI core, generic UART, and nfcmrvl changes
>   - declare the driver-selection series as an explicit prerequisite
>   - avoid a receive gap while NCI_INIT transitions to NCI_UP
>   - drain close-time responses before the final command cancel
>   - combine UART queue admission and wakeup under one transmit lock
>   - preserve frame boundaries through ordered tty queue acceptance
>   - reject a close-time reset when an RX frame is incomplete
>   - reject firmware download on a poisoned UART transport
>   - add the requested AI-assistance trailer
> 
> Shubham Antil (4):
>   nfc: keep devices shut down until registration completes
>   nfc: nci: coordinate transport shutdown in the core
>   nfc: nci: uart: quiesce callbacks during teardown
>   nfc: nfcmrvl: adopt the NCI UART lifecycle helpers

Unfortunately our CI was not able to apply this to net.
Please rebase and repost.

-- 
pw-bot: changes-requested
