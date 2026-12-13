Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198917;
	b=T5XQmk3wvAcDc9uiwZSdVyxvu8hz+CvHuuPo9HoZ5HKUzyvBurswpxInQOmQEeI7SXnp
	 x+7PKvvnRgdc4p3JxcQCGxBIjO9zVKn5B2Biz5HrzaaNfWhxRBeU12Fcs3Bas+J6XciaX
	 g1zoVEv3znrP0J0OE4WaPA98fPQNl8hyQr+9DEczqsCOr8SA9FxZbsoV0xuk1N9M3ZcQ3
	 0ta12q40VfRlmk1cOHiaBu4msJsynPhMwtgOIJb5sUule1a36/GoslVuAbmthW8CNgKqj
	 eI9D0v7RL3io99Y5iMXDx4sJnoJdLYdhusb8WjAiXa3DFVKMc+MVt6WYB0fU2M3Owvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198917;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1n0qIzR+AwGnLuyXkVLlZJT7xRK4OnO6TnwTD4b5h5A=;
	b=MvFQl+uVPWyY91LIjZ/VvXQRSMcnFnDt/vtzn9t+p7XLsCWbP94fwtt4M1RzVwwD8MEA
	 oDkz+ZB5FE+19n/fUnUzHER/L45WXQm0pwcPIKRRdR5CX6Hdg2SQvB5a06qNdZ9rg7v+q
	 7SuheFnALhxgNudIlnW2fLCawVcrR8EtDSxTzlBTKsRVXz20jSRqk1dt+od4meh8hDXyw
	 ObzpmaGHrFCd+nEHTAxSv7K4lDSivKi0ujjqJ0bAC6xZat1kqgaCO6/8I9SjEH2zsSCM4
	 RvDZM+4s30hvGyGJa7RWpXbtYTCidbhGhSaEuLJ+JEDn9c98GyiAe0OEZ+khR23EOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6c3J2R+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6424606A327;
	Sun, 13 Dec 2026 21:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6c3J2R+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6EC81F00936;
	Sun, 13 Dec 2026 21:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198917;
	bh=1n0qIzR+AwGnLuyXkVLlZJT7xRK4OnO6TnwTD4b5h5A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i6c3J2R++4K15qtSXxQDMeVdmONOMbLWWmIS+qm//QTZ+pGnVuiOt7OaoeeYPhFGG
	 sMX3TdlIkSd0DP7VbMicYUCP/vXRIdD9IfFqp98aRL/VWxEOXKa5tADYAM5hQteRgZ
	 jT09dEkCHSBjZA1i6+1kjF86gLgK0CsJOlNGv9zUYlTCJUqzmoIYc5o4GrkyXzLhIv
	 kwhp/5sxJevvWrmUAEkMNao5QH7TkIh1J9agQwK1t1kAdRFw58PEvv7WwRdfiUxc3N
	 TM4eNX72kurF25Wi4J+663rZrXodsiMhzJXmfF6YjrfcAp6Lfuk7dgnrPIBU+XooCI
	 bhuuL/Kyo7Jlw==
Subject: Re: [PATCH net] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
From: netdev-bot+sashiko@kernel.org
To: ahmetbilalyazicioglu@gmail.com
Cc: netdev@vger.kernel.org, david@ixit.cz, oe-linux-nfc@lists.linux.dev,
 kuba@kernel.org, krzk@kernel.org, johan@kernel.org, horms@kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 21:55:16 +0000
Message-ID: <179719891632.3136.15374864600891617661@kernel.org>
In-Reply-To: <20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com>
References: <20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com>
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

- [Medium] nfcmrvl_bulk_complete() (drivers/nfc/nfcmrvl/usb.c:64) now
  dereferences drv_data->priv as its first action on every bulk-IN…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but:
  nfcmrvl_resume() (drivers/nfc/nfcmrvl/usb.c:409-424) tests NCI_RUNNING…
- [Medium] This problem wasn't introduced by this patch, but: in
  nfcmrvl_resume() (drivers/nfc/nfcmrvl/usb.c:412-417), when…

--

nfc: nfcmrvl: test NCI_RUNNING in priv->flags

This patch changes nfcmrvl_bulk_complete() and nfcmrvl_resume() to test
NFCMRVL_NCI_RUNNING in drv_data->priv->flags instead of drv_data->flags.
In drv_data->flags that bit is actually NFCMRVL_USB_BULK_RUNNING. The
stated goal is that deferred TX URBs get played on resume after an
earlier bulk-IN submit failure.

> diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
> index c9a6b59606cf2..f29fa4ba6c3f3 100644
> --- a/drivers/nfc/nfcmrvl/usb.c
> +++ b/drivers/nfc/nfcmrvl/usb.c
> @@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
>  	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
>  		urb, urb->status, urb->actual_length);
>  
> -	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
> +	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
>  		return;

[Severity: Medium]
Can drv_data->priv still be NULL when this runs?

nfcmrvl_probe() only stores drv_data->priv after
nfcmrvl_nci_register_dev() returns:

	priv = nfcmrvl_nci_register_dev(NFCMRVL_PHY_USB, drv_data, &usb_ops,
					&intf->dev, &config);
	if (IS_ERR(priv))
		return PTR_ERR(priv);

	drv_data->priv = priv;

By that point, nfcmrvl_nci_register_dev()->nci_register_device()->
nfc_register_device() has already called device_add() and
nfc_genl_device_added(). So NFC_CMD_DEV_UP can reach
nfcmrvl_nci_open()->nfcmrvl_usb_nci_open() and submit bulk URBs with
context drv_data while drv_data->priv is still NULL.

Before this patch, the first check here only read drv_data->flags. Some
completions returned without touching priv:

  - completions with a non-zero urb->status (URB kill, bus error)
  - completions that arrived before nfcmrvl_usb_nci_open() set
    NFCMRVL_USB_BULK_RUNNING

Now every completion dereferences priv first, in URB completion context.

The commit message says:

  "nfcmrvl_bulk_complete() already dereferences drv_data->priv for
  received data"

That is only true for status == 0 completions with BULK_RUNNING set.

The i2c transport guards the same probe window in
nfcmrvl_i2c_int_irq_thread_fn():

	if (!drv_data->priv)
		return IRQ_HANDLED;

Would it make sense to NULL check priv here, using READ_ONCE() or
smp_load_acquire() paired with smp_store_release() in probe? Another
option is to only touch priv inside the !urb->status branch.

>  
>  	if (!urb->status) {
> @@ -406,7 +406,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
>  	if (--drv_data->suspend_count)
>  		return 0;
>  
> -	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
> +	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
>  		goto done;
>  
>  	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {

[Severity: Medium]
This isn't a bug introduced by this patch, but does RX ever recover
after the resume-time bulk-IN failure described in the commit message?

In nfcmrvl_resume():

	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
		err = nfcmrvl_submit_bulk_urb(drv_data, GFP_NOIO);
		if (err) {
			clear_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags);
			goto failed;
		}

usb_resume_both() ignores the error, so the interface stays bound and
the NCI device stays open. Only nfcmrvl_usb_nci_open() sets BULK_RUNNING
again. Neither nfcmrvl_resume() nor nfcmrvl_bulk_complete() re-arms
bulk-IN while the bit is clear.

With this patch, the next resume skips the bulk-IN block and calls
nfcmrvl_play_deferred(). The deferred NCI commands now reach the
controller, but nothing reads their responses or notifications. Before
the patch the session was just as stuck, with the commands left on the
deferred anchor.

Should a later resume re-arm the bulk-IN URBs, or is a full close and
reopen the expected way to recover?

[Severity: High]
This is a pre-existing issue, but is nfcmrvl_resume() serialized
against nfcmrvl_usb_nci_close()?

nfcmrvl_resume() tests NCI_RUNNING and BULK_RUNNING without a lock, then
allocates and submits bulk-IN URBs. nfcmrvl_usb_nci_close() does:

	cancel_work_sync(&drv_data->waker);

	clear_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags);

	nfcmrvl_usb_stop_traffic(drv_data);
	usb_kill_anchored_urbs(&drv_data->tx_anchor);
	err = usb_autopm_get_interface(drv_data->intf);

cancel_work_sync(&drv_data->waker) does not cover a remote-wakeup resume
from hub_event. The usb_autopm_get_interface() call that would wait for
that resume only comes after the kill:

CPU1 (remote wakeup)                 CPU2 (dev_down)
nfcmrvl_resume()
  test_bit(BULK_RUNNING) is true
  nfcmrvl_submit_bulk_urb()
    usb_alloc_urb(GFP_NOIO) sleeps
                                     nfcmrvl_usb_nci_close()
                                       clear_bit(BULK_RUNNING)
                                       usb_kill_anchored_urbs(&bulk_anchor)
    usb_anchor_urb()
    usb_submit_urb()

The bulk URB now outlives close. Suppose the interface is then unbound
while the device is still attached (sysfs unbind or rmmod), before the
next autosuspend kills the URB:

  - .soft_unbind = 1 makes usb_unbind_interface() skip
    usb_disable_interface()
  - nci_unregister_device()->nci_close_device() does not call ops->close
    because NCI_UP is already clear
  - nfcmrvl_disconnect() frees priv, and devres frees drv_data

When the URB completes later, for example via usb_hcd_flush_endpoint()
in usb_suspend_both(), nfcmrvl_bulk_complete() reads the freed drv_data.
With this patch it also reads drv_data->priv->flags. After rmmod, the
completion would also run freed module text.

Here the flag test in nfcmrvl_resume() is doing the job of a lock. Would
a real lock close this window? Another option is to do the kill after
usb_autopm_get_interface() in nfcmrvl_usb_nci_close(), so that close is
ordered after any in-flight resume.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209213840.37140-1-ahmetbilalyazicioglu%40gmail.com
