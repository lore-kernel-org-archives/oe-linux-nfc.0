Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365759;
	b=oVTcBZtcMWxvLn3WDKZ7tO2SA1yJz9YwHvpnRDKi6lLe5lMztxplduNTLzjrSj1B/DZI
	 xx42LOLmU1KkMmlkfHXWDLv5AG0Y2NNb6kGKsT/j78gd7jaDC0GMql/tT1CaeiJG3ZwFU
	 h8sDuB0bX+KLyhRPIOallmB/dJMoZlp7ZyYx7fJS8R+UX4tMebJ0pfam/04zG5SBhRHVs
	 aPI37MgADQjfMsND9fxhqLgEO5gobsBJ62v7SrFT6y/gBtkr435Y/ue2dEoslkbh3ziH8
	 So+gRYu9WRimq5hKl9rnqEq2sngB7Yc14/TI8KPdMJuAR5REarzkKD0LK21Q5XJPUXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oaW9UAHp4Vzl1FDFXnRYg6NPZyVhpYtU8VbhaBuYKm8=;
	b=IzQ4nqaIl5Rd5RskNh/sXdZOEItvz+dhp3uF9YRVSUfqekhqPFhV5rsHVGvLKG2A7alo
	 iMxqnHHV1BOX2daGsoRai7UcJiVQnNBGAuNMXsb9jskcYlZ3E6+4SQSIgcY3KxuiXFIxc
	 0aBMdBPVGh7ZkSBg192/QkuFd/gKHO9qeNxBQ/gH2PXcptlbilbl/rjlY/FW5ENaPHLdo
	 uLL89NLbI51ETznO3AlDfhI4pbq4J0tFpw07YS4oZy4sjOzPnpZ4cyZ2GElGimotSpYqs
	 v2ZAZfuHsESZ3z7TFKqUHUv3hntlwD3J5TDRBgOZMut/PRvmYqIPP1v8j2ezkn9Jafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMZLKMGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85F4606A31D;
	Tue, 15 Dec 2026 20:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMZLKMGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7A81F00936;
	Tue, 15 Dec 2026 20:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365759;
	bh=oaW9UAHp4Vzl1FDFXnRYg6NPZyVhpYtU8VbhaBuYKm8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aMZLKMGgGnhgDmj99TRNNlQqMIMXMKweSej9zrJet+tXa5T3x/u3EcFqBzs56ndsN
	 ycjLC+daMEvfZbwOMaeJB5DO3SLAsHsPhVvLCXwaGmCTc4D8wmAzxp+T79m8TvoYhb
	 NSAWPEdVdLOoehF7E5pFkf139HZa+69qgKCoJ5jU0rgiIfmlRpIpu2XeCtxv7bHMlQ
	 ZTtao2Y9oV50KjRbXEWNvdHIwJpWfjr4p0IJOU9yQ1s78VW0qjcv+L16kP2AeepUU8
	 RcmWdhDuTUSEgKxsOZjrqbWw2VklMTOg+ubLaPz+8lZ6w5ja0c0/iMHzsBt4/7ltyJ
	 mZxF9Ft3n5Ccw==
Date: Tue, 15 Dec 2026 20:15:55 +0000
From: Simon Horman <horms@kernel.org>
To: Bilal =?utf-8?B?WWF6xLFjxLFvxJ9sdQ==?= <ahmetbilalyazicioglu@gmail.com>
Cc: netdev@vger.kernel.org, David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>, Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] nfc: nfcmrvl: free skb of deferred TX URBs
Message-ID: <20261215201555.GZ192805@horms.kernel.org>
References: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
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
In-Reply-To: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>

On Mon, Dec 07, 2026 at 11:29:01AM +0300, Bilal Yazıcıoğlu wrote:
> While the device is suspended, nfcmrvl_usb_nci_send() does not submit
> TX URBs but anchors them on drv_data->deferred, so that
> nfcmrvl_play_deferred() submits them on resume. Until then the driver
> owns the skb in urb->context, which is normally freed by
> nfcmrvl_tx_complete().
> 
> When these URBs are dropped instead of submitted, only the URB itself
> is freed:
> 
>  - nfcmrvl_usb_nci_close() and the failed path of nfcmrvl_resume()
>    discard them with usb_scuttle_anchored_urbs(), leaking the skb.
>  - nfcmrvl_play_deferred() frees the setup packet but not the skb,
>    both when usb_submit_urb() fails and for the URBs left on the
>    anchor after that.
> 
> This driver was based on btusb and has the same leak that was fixed
> there by "Bluetooth: btusb: free skb and setup packet of deferred TX
> URBs" (in bluetooth-next). Commit 8a4d480702b7 ("nfc: nfcmrvl: Fix
> memory leak in nfcmrvl_play_deferred") already ported the earlier btusb
> play_deferred() fix to this driver, without the skb.
> 
> Add nfcmrvl_free_deferred(), which frees the setup packet, the skb and
> the URB of every URB on the deferred anchor, and use it in
> nfcmrvl_usb_nci_close(), nfcmrvl_resume() and nfcmrvl_play_deferred().
> Also free the skb when usb_submit_urb() fails in
> nfcmrvl_play_deferred(). nfcmrvl_resume() calls nfcmrvl_play_deferred()
> with interrupts disabled, so free the skbs with dev_kfree_skb_any().
> 
> Compile tested only, with W=1 and sparse; I do not have the hardware.
> The same fix in btusb was verified on a ThinkPad T480 with kmemleak.
> 
> Claude Code pointed out that this driver shares the btusb leak. I wrote
> the fix.
> 
> Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
> Fixes: 8a4d480702b7 ("nfc: nfcmrvl: Fix memory leak in nfcmrvl_play_deferred")
> Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
> ---
> v2:
> - Use dev_kfree_skb_any() instead of kfree_skb(), as nfcmrvl_resume()
>   calls nfcmrvl_play_deferred() with interrupts disabled (Sashiko review).
> - v1: https://lore.kernel.org/netdev/20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com/

Reviewed-by: Simon Horman <horms@kernel.org>

