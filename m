Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423977;
	b=XxUEVRlCCGbbUhsBMG/NwNbmvmPpSWYtRjVxa8s6a+1reIqGC8ocB67xwAyrXSf6Dvxi
	 PnOR6Xzl2eY/R2eWVTT6Xgjal6FaMxKLoAA24YtSEWS8IGI3Q4uzsAPXsKpTdG1Gn5iR1
	 qhoFOiHVa9+7pD21YTl1wPZ1Re0QmPuNFVw8rq/suRirEvxM6HRK22h3H7lXoDkXd3QK4
	 eX1xkTnjhNrb5q/Myu6higPAh+IZxHUWYuLk2yE0IGI2KUlpF24MwKxWDF43ZA0FOh2ct
	 yIBwSWWxC7QexKtfatsUXJwqVq5d4ZLx5GdQay6UmzKCBqbXRIQlk7BSqTPTwGKUzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423977;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dARPktbHF11lO4zYxLMujgDYqe8JcVCreaEkZ8sB8u0=;
	b=4OpyZWS+6x6R17G278tGVb9RKJ+Zz3Sa8p3g1Om8lXjDTexuwBXMizqWycbSKjkv8q2y
	 /rPGfofFxK8HdYnK5TkAsOSYY/SqYAPn1/suMZKr/D0CS0YX6P8DjBQtL0kOksrxMyaNn
	 B6lMBHf1lQ63YFNfmHl+CEv97FYG2C7OtxGbPBQmJYZgFRtM267p73CTObDtme3bN6nOV
	 TV0FjImr6Jl128/pN1xHtsTiuD9o1iOe6N6DexkALQVgWV3mXzXdIpMqtWKsyCdDY6uEN
	 Qi9DBmx17QYG3vtPSKD838/xUR3QLHUFlYNh48VJc5aMVMwmj/+WGNV3BH2JgtL3RZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAl3LXNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853C2606A33C;
	Wed, 16 Dec 2026 12:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAl3LXNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7731F01562;
	Wed, 16 Dec 2026 12:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423977;
	bh=dARPktbHF11lO4zYxLMujgDYqe8JcVCreaEkZ8sB8u0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BAl3LXNhENmf/MFVPzayQ+zi7B1BAMTa6x5EUI3d1sYQ4rQibjOKt00NaBhcS0rJN
	 ukur0HYDY1YK0eVoc76Br28RZFDsKypYXl4VOsrOSwy/5ejKSGk0swSD3JAsFnXwoh
	 igGSwvt/eveBqRdNLiLl8pvG8TYMWwmPcQRuDWzD/TrcWZXZiTCSAFACpdXPcrppm3
	 OxzfLNpDkTwCXDpv/yx5A2bjO/8jJ4Ga4XEQu2SmFytS2qjEDkevcWsUi2O1vHzH5C
	 bdODCOiwFEJs8sx3wDb38UneBivuwcSd4g9ZntoWbTZa0MW+hG5OMzuAAKJZY8Ihd8
	 WZ2hr1NBjxiCA==
Subject: Re: [PATCH net v2 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
From: netdev-bot+sashiko@kernel.org
To: ahmetbilalyazicioglu@gmail.com
Cc: netdev@vger.kernel.org, david@ixit.cz, oe-linux-nfc@lists.linux.dev,
 kuba@kernel.org, krzk@kernel.org, johan@kernel.org, horms@kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 12:26:16 +0000
Message-ID: <179742397615.3136.1671063153717709448@kernel.org>
In-Reply-To: <20261212212514.38464-3-ahmetbilalyazicioglu@gmail.com>
References: <20261212212514.38464-3-ahmetbilalyazicioglu@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch does not repair the state it was written for.

Pre-existing issues:
- [High] nfcmrvl_resume() tests NFCMRVL_NCI_RUNNING (priv->flags, line
  411) and NFCMRVL_USB_BULK_RUNNING (drv_data->flags, line 414) without…
- [Medium] The USB transport leaks the skb that nci_send_frame() passes
  to the driver whenever a TX URB is discarded instead of completed.

--

nfc: nfcmrvl: test NCI_RUNNING in priv->flags

This patch changes nfcmrvl_bulk_complete() and nfcmrvl_resume() to test
NFCMRVL_NCI_RUNNING in drv_data->priv->flags. Before, they tested
drv_data->flags, where that bit number is NFCMRVL_USB_BULK_RUNNING. The
goal is for nfcmrvl_play_deferred() to still run on resume after an
earlier resume failed to resubmit the bulk URBs.

> diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
> index 42e878df0c1d0..f847c9943fd91 100644
> --- a/drivers/nfc/nfcmrvl/usb.c
> +++ b/drivers/nfc/nfcmrvl/usb.c
> @@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
>  	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
>  		urb, urb->status, urb->actual_length);
>  
> -	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
> +	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
>  		return;

[Severity: High]
This is a pre-existing issue, but the commit message says it is safe to
dereference drv_data->priv on every completion. Can a bulk-IN URB outlive
nfcmrvl_usb_nci_close() and then complete after priv has been freed?

nfcmrvl_resume() tests NCI_RUNNING and BULK_RUNNING without any lock it
shares with close. It then submits two bulk-IN URBs, and the second
submission has no check at all.

The close path kills bulk_anchor once, before it takes the runtime PM
reference:

nfcmrvl_nci_close()
  test_and_clear_bit(NFCMRVL_NCI_RUNNING, &priv->flags)
  nfcmrvl_usb_nci_close()
    clear_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags);
    nfcmrvl_usb_stop_traffic(drv_data);
    usb_kill_anchored_urbs(&drv_data->tx_anchor);
    usb_autopm_get_interface(drv_data->intf);

Suppose the interface is runtime suspended and a concurrent runtime
resume runs (a remote wakeup or a power/control write):

CPU0                                   CPU1
                                       nfcmrvl_resume()
                                         NCI_RUNNING test passes
                                         BULK_RUNNING test passes
nfcmrvl_nci_close()
  clear NCI_RUNNING
  nfcmrvl_usb_nci_close()
    clear BULK_RUNNING
    usb_kill_anchored_urbs(bulk_anchor)
                                         nfcmrvl_submit_bulk_urb()
                                         nfcmrvl_submit_bulk_urb()
    usb_autopm_get_interface()

A later unbind does not kill these URBs. Because nfcmrvl_usb_driver sets
.soft_unbind = 1, usb_unbind_interface() skips usb_disable_interface().
nci_close_device() returns early because NCI_UP is already clear.
nfcmrvl_nci_unregister_dev() then calls kfree(priv), and devres frees
drv_data.

A leftover URB can still complete, either with device data or through
the endpoint flush when the udev autosuspends. nfcmrvl_bulk_complete()
would then read freed drv_data and, with this change, freed
drv_data->priv->flags. It can also call usb_anchor_urb() on the freed
drv_data->bulk_anchor.

The old code already read freed devm drv_data on this path, so the
window itself is not new.

>  
>  	if (!urb->status) {
> @@ -408,7 +408,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
>  	if (--drv_data->suspend_count)
>  		return 0;
>  
> -	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
> +	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
>  		goto done;
>  
>  	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {

[Severity: Medium]
Does this actually recover the state described in the commit message?

If the first nfcmrvl_submit_bulk_urb() in nfcmrvl_resume() fails,
BULK_RUNNING is cleared:

	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
		err = nfcmrvl_submit_bulk_urb(drv_data, GFP_NOIO);
		if (err) {
			clear_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags);
			goto failed;
		}

On the next resume, the NCI_RUNNING test now passes, but the
BULK_RUNNING test still fails. No bulk-IN URB is resubmitted, and only
nfcmrvl_play_deferred() runs.

The only place that sets BULK_RUNNING again is nfcmrvl_usb_nci_open().
nfcmrvl_bulk_complete() cannot re-arm RX either, because no RX URB is in
flight.

The deferred NCI commands now go out on bulk-OUT. Would the controller's
responses, notifications and credit packets on bulk-IN ever be read? If
not, the NCI core would time out, and the device would stay unusable
until it is closed and reopened.

Should resume resubmit the RX URBs and set BULK_RUNNING again whenever
NCI_RUNNING is set? Or should it report the transport as failed rather
than replay TX?

[Severity: Medium]
This is a pre-existing issue, but when deferred TX URBs are thrown away
instead of completed, are their skbs leaked?

nfcmrvl_usb_nci_send() fills the URB with skb->data and passes the skb
as the URB context. Only nfcmrvl_tx_complete() calls kfree_skb(). In
nfcmrvl_play_deferred():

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

Neither path frees urb->context. Three other paths have the same
problem:

- usb_scuttle_anchored_urbs(&drv_data->deferred) in
  nfcmrvl_usb_nci_close()
- the failed: label in nfcmrvl_resume()
- the usb_submit_urb() failure path in nfcmrvl_usb_nci_send(), which
  returns an error without freeing the skb

nci_send_frame() returns the result of ops->send() and does not free the
skb on error. For comparison, nfcmrvl_i2c_nci_send() frees the skb on
its error paths.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212212514.38464-2-ahmetbilalyazicioglu%40gmail.com
