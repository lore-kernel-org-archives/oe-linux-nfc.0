Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208022;
	b=COZ3+5LQ34gNcWFEaLfkfglyRG55Gq2JsaVNrUyV2PKDZ4mmtm3+tM3EdaE7SlcTFN/R
	 ZWk4g+V31zfGTSFht9ZrJHJw6VUQadatbqjzkDcI0HlkX7mx61w61buc2GA6evX4I6Yz8
	 GrzMUkqkWN7O9dfqw5mRo4w1brHqwuCMWX2TXr+IRawehTF01gJgQNzU4Rb/dpEFRxWeU
	 3a87Y4BdqFPxCrp2CGC9gr24VxxBFNCXZD5M0TO269kCkJ44gI7kK2iFEKotypOZ4m6N3
	 mzPDkMLP9SMNHcewdfKkL1CdANoTlFrDQROX6MAMxNGCIxRnQe2QCTOXGZz9cbsQzuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208022;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vAlVoJHeI4BNHoXE3MleGWfNLjoE5GiG3I6Kd/RrrAs=;
	b=nlVKK46hH6coBrdE5EnrUzhG9D6dw66/Kix/bBSuAy4rP4jA6DUo7af/oJTSW6E9iAKm
	 0WUrUjHAETqTtnC+5/iap9yHm8mkU+TyZVEcIP25cKO6kShrA7KMxMU67PQmhk8WyHSr4
	 SQrI9Jie9tQSkIlxy0xBJwN2CZ4N9o55yDHZKhMso0RwVS/g/KBdRXTgwbaGulGCNohP2
	 1qp4APWMH7VsZ6O+azes36Pg0LOH7ZzBCx1capC4Wt2rIGQ7BE44pltfrWi10WQDCV3ki
	 BYj+CedxXOrWExE6dQv8theFvRjbO/jBkB29X/SLaD3inN0e8hPTon+izLoxu21H6uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGsb9Ewg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DECD606A31A;
	Fri, 25 Dec 2026 14:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGsb9Ewg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493D71F000D9;
	Fri, 25 Dec 2026 14:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208021;
	bh=vAlVoJHeI4BNHoXE3MleGWfNLjoE5GiG3I6Kd/RrrAs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nGsb9EwgV+NjmpbW5Ae1vbEZQkVelmXG1915646a7TAgJbJw4OG8u7OuRRgJm8ms3
	 tRyUhPkN75IpnFwkLQXIb6fYme+0ZZzZD+QqPRYEvkCKozxiz6bTH/EENzoSSgYotQ
	 2nMe9+zNxMp8+V8aI1PtUoL93OJZjpcP24Ywh8Z/hMhiLCbNjOIu56yXLXOU8NkSYN
	 yJpCWtGrqpYtuzoJTfyVzF2Jvmbwo2psuGvvH7RKbtXIQnzOMR70zE2GYIW0Zuk5/6
	 /UGKvEq1XSFSVw1RzSIP9qRlw7yLwL6CJGtAjzFR0n/6Ue/pPUM4KE8WZHNYOaHn9w
	 IiXLfEjVxZOag==
Subject:
 Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
From: netdev-bot+sashiko@kernel.org
To: dmantipov@yandex.ru
Cc: david@ixit.cz, 25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn,
 26031212468@stu.xidian.edu.cn, oe-linux-nfc@lists.linux.dev,
 lvc-project@linuxtesting.org, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org, syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 14:13:40 +0000
Message-ID: <179820802083.179043.15728231442495961957@kernel.org>
In-Reply-To: <20261221135756.427301-1-dmantipov@yandex.ru>
References: <20261221135756.427301-1-dmantipov@yandex.ru>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: TX skbs placed on the `deferred` anchor
  still leak whenever those URBs are dropped without being submitted.
- [High] nfc: nfcmrvl: recursive txlock deadlock in
  nfcmrvl_usb_nci_send()
- [Low] nfcmrvl_tx_complete() (drivers/nfc/nfcmrvl/usb.c:148) now calls
  consume_skb() for every completed TX URB without checking urb->status.

--

nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()

On error paths in nfcmrvl_usb_nci_send() (missing bulk endpoint, urb
allocation failure or urb submission failure), the skb is now freed with
kfree_skb(). nfcmrvl_tx_complete() now uses consume_skb(). The
tx_in_flight increment moves under txlock and happens only after
usb_submit_urb() succeeds.

Closes: https://syzkaller.appspot.com/bug?extid=6ff33f5523299c56d363

> diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
> index c9a6b59606cf2..383b6d1385d0b 100644
> --- a/drivers/nfc/nfcmrvl/usb.c
> +++ b/drivers/nfc/nfcmrvl/usb.c

[ ... ]

> @@ -159,7 +145,7 @@ static void nfcmrvl_tx_complete(struct urb *urb)
>  	spin_unlock_irqrestore(&drv_data->txlock, flags);
>  
>  	kfree(urb->setup_packet);
> -	kfree_skb(skb);
> +	consume_skb(skb);
>  }

[Severity: Low]
Should nfcmrvl_tx_complete() check urb->status before choosing
consume_skb()? The commit message says consume_skb() is used "to denote
successful completion". This handler also runs for TX urbs that failed or
were killed.

usb_kill_anchored_urbs(&drv_data->tx_anchor) in nfcmrvl_suspend() and in
nfcmrvl_usb_nci_close() completes in-flight urbs with -ENOENT. A stall,
protocol error or disconnect mid-transfer completes them with -EPIPE,
-EPROTO or -ESHUTDOWN.

Those NCI frames never reached the controller. After this change they
are reported as consumed rather than dropped by the kfree_skb tracepoint
and drop monitor.

Would something like this match the intent better?

	if (urb->status)
		kfree_skb(skb);
	else
		consume_skb(skb);

[ ... ]

> @@ -237,11 +228,12 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
>  	usb_fill_bulk_urb(urb, drv_data->udev, pipe, skb->data, skb->len,
>  			  nfcmrvl_tx_complete, skb);
>  
> -	err = nfcmrvl_inc_tx(drv_data);
> -	if (err) {
> +	spin_lock_irqsave(&drv_data->txlock, flags);
> +
> +	if (test_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags)) {
>  		usb_anchor_urb(urb, &drv_data->deferred);
>  		schedule_work(&drv_data->waker);
> -		err = 0;
> +		spin_unlock_irqrestore(&drv_data->txlock, flags);
>  		goto done;
>  	}

[Severity: High]
Can nfcmrvl_tx_complete() run while this lock is still held?

The patch now keeps drv_data->txlock held, with interrupts disabled,
across usb_submit_urb(). nfcmrvl_tx_complete() is the completion
handler for this urb. It takes drv_data->txlock unconditionally to
decrement tx_in_flight.

For host controllers that do not set HCD_BH, usb_hcd_giveback_urb()
calls urb->complete() directly in the caller's context. Some of those
drivers give back the urb from inside their .urb_enqueue() method:

  - renesas_usbhs: a short bulk OUT transfer can go through PIO, for
    example below pio_dma_border (64 bytes by default). In that case
    usbhsf_pio_try_push() finishes the packet immediately, and
    usbhsf_pkt_handler() calls usbhsh_queue_done() ->
    usb_hcd_giveback_urb() before usbhsh_urb_enqueue() returns.

  - r8a66597-hcd: when the FIFO is not ready, packet_write() calls
    finish_request() -> r8a66597_urb_done() -> usb_hcd_giveback_urb()
    with -EPIPE.

In both cases nfcmrvl_tx_complete() is entered from within
usb_submit_urb() on the same CPU. It then spins on txlock forever with
interrupts off. With lockdep enabled this shows up as a recursive
locking splat.

The NCI commands sent during bring-up, such as CORE_RESET_CMD and
CORE_INIT_CMD, are well under 64 bytes. On renesas_usbhs this looks
like a hard lockup on the first small frame sent after the device is
opened.

Before this patch, nfcmrvl_inc_tx() dropped txlock before
usb_submit_urb() was called, so this could not happen.

Could tx_in_flight be incremented under txlock, together with the
NFCMRVL_USB_SUSPENDING check, and the lock dropped before
usb_submit_urb()? The counter would then be decremented under txlock
only if the submission fails.

nfcmrvl_suspend() would still see a non-zero tx_in_flight while the
submit is in progress. A failed submit would no longer leave the
counter elevated. And the driver would not call into the HCD with
txlock held.

[Severity: High]
Does the skb still leak for urbs that take this deferred path?

Here err is 0, so the new kfree_skb() at done: is skipped. After that,
urb->context is the only reference to the skb. Only nfcmrvl_tx_complete()
can free it, and it runs only if the urb is submitted later.

nfcmrvl_play_deferred() has the same submission failure pattern that
this patch fixes in nfcmrvl_usb_nci_send(). In both loops the urb is
freed but urb->context is not:

drivers/nfc/nfcmrvl/usb.c:nfcmrvl_play_deferred() {
	...
		err = usb_submit_urb(urb, GFP_ATOMIC);
		if (err) {
			kfree(urb->setup_packet);
			usb_unanchor_urb(urb);
			usb_free_urb(urb);
			break;
		}
	...
	/* Cleanup the rest deferred urbs. */
	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
		kfree(urb->setup_packet);
		usb_free_urb(urb);
	}
}

Two other places call usb_scuttle_anchored_urbs(&drv_data->deferred):

  - the failed: label in nfcmrvl_resume()
  - nfcmrvl_usb_nci_close(), which also runs on disconnect through
    nfcmrvl_nci_unregister_dev()->nci_close_device()

usb_scuttle_anchored_urbs() only drops the anchor's reference. That is
the last reference, because nfcmrvl_usb_nci_send() has already called
usb_free_urb(). The completion handler never runs, so the skb is never
freed.

The trigger is nfcmrvl_suspend() setting NFCMRVL_USB_SUSPENDING. This
happens on system suspend, and on autosuspend when tx_in_flight is 0. An
NCI send in that window anchors its urb on the deferred list. The skb
then leaks in any of these cases:

  - usb_submit_urb() fails during resume, for example with -ENODEV after
    an unplug
  - bulk urb resubmission fails in nfcmrvl_resume()
  - the device is closed or disconnected while urbs are still deferred

Should nfcmrvl_play_deferred() call kfree_skb(urb->context) before
usb_free_urb()? The usb_scuttle_anchored_urbs(&drv_data->deferred) calls
could also be replaced with a usb_get_from_anchor() loop that frees each
skb.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221135756.427301-1-dmantipov%40yandex.ru
