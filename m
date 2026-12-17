Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506199;
	b=jCDiIry4gWq6s7e+agkM3yojk2HFih/WytAHDLzm6ixZHwUH5huJMQ6oMVey2fwL134D
	 qk9Fj5nnfHBb/IP20YbpqX0Xfr+w2TaQKHy8HGqf2cfsf9H4Iw/vawYFbCU6c5JnUYWD9
	 XyxIoRh4h2Zx15jDTVq3J1p0BSgp3PZl8ix2WQg2evFfPjZ/7Z15SjxumCTnoYWDan9SG
	 Pa2Wxt5YsUvsClhxi273RkZVIHSxc1A8pSp7rYEH//YcAaQJ8IvDz+uberwu40U7TSYJT
	 CvRLryza4mQOkJBoc3GQGO7yUwqnNUlWnTfAFao7FyRVyB6QRdGJhSgzr9MzXgNk/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506199;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mU+LoBakH6wSkxE5YGXG1wGhGjgU+5XmkzZl5nygrxs=;
	b=OJaij8if3yaBVI8j1Qj2H1AoBAcM3nJM1Sbu807jn1ojUlyrtZ+abhXZGXxMq8l4iLkI
	 Yeic3zezkJacThGcPHLNRM4+x9E1Atyi2fZU6vQol+tKByyeeEZrN4c/SY8/CRnWqFf96
	 0gZ2dZlQAH9Zfo9yMp4LZ0d7crvD57OMX49TmC3GmVmHXLNnKU0kSiWXA3g7e/pmYVUok
	 l6tBPJmY9vNZMAt0Arw3bVdw+DZSR9s9ftufcgXUYZnRa0/5Bu9niisCX07l5TqZVE+LL
	 U8XqUAdIXnTB7bbWgY0BqNSQ+ojwOCXgjTpvaBidtQKw7W5lLtlWfdo9Laag2WDEAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaBVSqWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C8C606A32C;
	Thu, 17 Dec 2026 11:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaBVSqWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2628C1F01569;
	Thu, 17 Dec 2026 11:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506199;
	bh=mU+LoBakH6wSkxE5YGXG1wGhGjgU+5XmkzZl5nygrxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NaBVSqWbp9o/Wu7vrgte8Ulfu2i3TfGvFgmAuQDC+cOz3HZCVGIWUMwWsIjdDRQbe
	 7IevfwBRvD+GQvQr61bRF2RlQOXwWvV59cqxA3rj+cGNBiQKYhb/DLfLKViJJ15RI0
	 nbiqveGZKOBQ/hnjbbtBZzIxaWU8GUE6q+hNoRK9vbwk5IMqeEpyOes9rtejzVHdNX
	 +IyNmbbG+CxBuHwiN09I+dX0HhA/NPgtoZWAgsVSmMhCdei9Jrlko94D01eFwQaqFz
	 YqJSqM8ZRy0J8seelWgKKFlndi1r2Uh0gr0HvpIL8vFWTEvCOdNnxrErE5tDMYsqjt
	 3K69iEl3sULkQ==
Date: Thu, 17 Dec 2026 11:16:36 +0000
From: Simon Horman <horms@kernel.org>
To: Bilal =?utf-8?B?WWF6xLFjxLFvxJ9sdQ==?= <ahmetbilalyazicioglu@gmail.com>
Cc: netdev@vger.kernel.org, david@ixit.cz, oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org, krzk@kernel.org, johan@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/2] nfc: nfcmrvl: drop tx_in_flight when URB
 submission fails
Message-ID: <20261217111636.GM192805@horms.kernel.org>
References: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
 <20261210215701.55858-3-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210215701.55858-3-ahmetbilalyazicioglu@gmail.com>

On Fri, Dec 11, 2026 at 12:57:01AM +0300, Bilal Yazıcıoğlu wrote:
> nfcmrvl_usb_nci_send() increments tx_in_flight through
> nfcmrvl_inc_tx() before submitting the URB. Only nfcmrvl_tx_complete()
> decrements it, and it never runs when usb_submit_urb() fails.
> 
> The counter then stays above zero until the device is disconnected,
> since nothing else resets it. nfcmrvl_suspend() returns -EBUSY for
> runtime suspend while tx_in_flight is not zero, so the device can no
> longer autosuspend.
> 
> Decrement tx_in_flight under txlock on the submission error path, as
> nfcmrvl_tx_complete() does.
> 
> Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
> tested only, with W=1 and sparse.
> 
> Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
> Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>

As per my comment on patch 1/2, I think this is more appropriate
for net-next rather than net.

The patch itself looks good to me.

Reviewed-by: Simon Horman <horms@kernel.org>
