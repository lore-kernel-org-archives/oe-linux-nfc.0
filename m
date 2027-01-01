Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787774;
	b=CkQNB+9P6JRCU6S65MpaqBoyTsVEV6ydUasDsToXA4NkSwzlpbsc2gN6iludMd4Mb3Q1
	 Sk5BV4CUkcV0+u9H0TtDt5hlWprIx1CAgIbk56Hcq+8YqqlnFyy3EE0WxFLrdloqDysUR
	 lOsZ55oAmWP3GHghuxgWyKYtpKvfyJsY8pG2R8Imp5ndNWk5tHdSBCmJW1f9J+VVP2PYX
	 HU5HjwT6oMXmHP16u3/luxI9dybNvipARX2vtObdwTbt/CacgbFZlTkI/la2OtUClSXuv
	 e6gI5fVcnZ/nbwudnXMaI1kbEFPicswxdHo2hJJAe9KNU7OvnbDSVe4P10PJYQuElnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787774;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BdZFNQ9qOJ85U5cAQeVt8CdRx+Wa5JVPJ0O1J5aiX6s=;
	b=Pve6GgPHCt1o+4XEBfZw08meZi2fjQk06rHbPemrvdatwcMi9LmiBAWCIyeXi0JbyLnN
	 0XvHEO5J4yGyb8KOUygwYGBB36wLBtN0yVH2v1AYUJBkhNb/kkphwXAy2lhY9agq8/4mU
	 Bjev3bD0G66POvWZkOD/4nCC8/wLzh/cyW40E7crO29AVU+8eXYS2ZNiTuv9s1nxIPhzz
	 BalgJOW/F3F9V86sRtYZaXy0bIQK+HTdJ5705GCZKoSFSPKfKamRAXVQSpeHHIFGt74VO
	 X83FPtCSL1wlfq7WRa76bzqRMpcqC6KcayfPkJPavNurUTP6iXajGKjDMtR3p4zD29Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8gX+zIF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD1D606A31F;
	Fri,  1 Jan 2027 07:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8gX+zIF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1761F000C4;
	Fri,  1 Jan 2027 07:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787774;
	bh=BdZFNQ9qOJ85U5cAQeVt8CdRx+Wa5JVPJ0O1J5aiX6s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q8gX+zIFkZKXFxxE6OuHBCU94tfBKmE+XFArNFIijM2OTWxfFbWLccaOh/Wp6sMcD
	 eoNo3Y88qEXysz7atj3oaegexgJp2zNUfrd1ZLiEaOg3sj6KWhxT0YeGLrZNJ6Qa3Y
	 P/93F8X0BAmx6uZURpCqmo/FfUIxW4LsnRZYTI0UbTXXimOfEQImOABHl/4rYAEIN7
	 IU99zp3FjijzHLOb3TiCZueWAZ1muX9Lc7zmxFRT5rS6YYyuAKecjV47S8ybZAGZjT
	 UaS2N4yEWzubHJIZPK0ngCR9dgf6crUsMeGvkL3/FgBd5kYEah20b9L3PH7x0z5CqM
	 qmEbWafrSs0mw==
Subject: Re: [PATCH net] nfc: st-nci: shut down SE timers on remove
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 01 Jan 2027 07:16:13 +0000
Message-ID: <179878777316.2435140.849790600917693265@kernel.org>
In-Reply-To: <20261230151556.827283-1-congnt264@gmail.com>
References: <20261230151556.827283-1-congnt264@gmail.com>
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

Critical: 0 (1) · High: 1 (7) · Medium: 1 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] st_nci_remove() calls st_nci_se_deinit() only after ndlc_close()
  and nci_unregister_device() have returned, so bwi_timer stays live…
- [Medium] st_nci_se_deinit() shuts down a pending bwi_timer without
  completing the outstanding se_io request.
- [Low] The patch removes the only read of st_nci_se_info.bwi_active.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the secure
  element or NFC controller can make the driver invoke se_info.cb with…
- [High] This problem wasn't introduced by this patch, but the st21nfca
  driver has the same deinit logic that this commit message calls…
- [High] This problem wasn't introduced by this patch, but ndlc_remove()
  cancels t1_timer, t2_timer and sm_work before calling st_nci_remove(),…
- [High] This problem wasn't introduced by this patch, but
  st_nci_se_wt_timeout() is a timer_list callback running in softirq…
- [High] This problem wasn't introduced by this patch, but
  st_nci_i2c_probe() and st_nci_spi_probe() return the error from…
- [High] This problem wasn't introduced by this patch, but
  nci_hci_dev->msg_rx_work is queued on the system workqueue and is…
- [High] This problem wasn't introduced by this patch, but nfc_se_io()
  does not check dev->shutting_down, unlike nfc_enable_se(),…
- [High] This problem wasn't introduced by this patch, but several HCI
  response parsers in drivers/nfc/st-nci/se.c trust lengths and indexes…
- [Medium] This problem wasn't introduced by this patch, but
  ndlc_remove() purges rcv_q and send_q and not ack_pending_q, so frames…
- [Low] This problem wasn't introduced by this patch, but st_nci_probe()
  calls nci_register_device() before st_nci_se_init(), so the device is…

--

nfc: st-nci: shut down SE timers on remove

This commit calls st_nci_se_deinit() from st_nci_remove(), between
nci_unregister_device() and nci_free_device(). It also makes
st_nci_se_deinit() shut down bwi_timer and se_active_timer unconditionally
with timer_shutdown_sync(). The aim is to stop either timer from firing
after ndev and info have been freed.

> diff --git a/drivers/nfc/st-nci/core.c b/drivers/nfc/st-nci/core.c
> index 1ad3275e6c14e..f535c8ecc3ff4 100644
> --- a/drivers/nfc/st-nci/core.c
> +++ b/drivers/nfc/st-nci/core.c
> @@ -166,6 +166,7 @@ void st_nci_remove(struct nci_dev *ndev)
>  	ndlc_close(info->ndlc);
>  
>  	nci_unregister_device(ndev);
> +	st_nci_se_deinit(ndev);

[Severity: High]
Can bwi_timer still expire while nci_unregister_device() is tearing down the
resources its callback uses?

The timer stays live until ndlc_close() and nci_unregister_device() have both
returned. If an SE_IO request or ST_NCI_EVT_WTX_REQUEST armed it shortly
before removal, this can happen:

CPU0
st_nci_remove()
  nci_unregister_device()
    destroy_workqueue(ndev->tx_wq);
    list_del(&conn_info->list);
    nfc_remove_device()
      device_del()
        devres_release_all(dev);    <- frees conn_info

CPU1 (timer softirq)
st_nci_se_wt_timeout()
  nci_hci_send_event()
    nci_hci_send_data()
      conn_info = ndev->hci_dev->conn_info;
      conn_info->max_pkt_payload_len
      nci_send_data()
        queue_work(ndev->tx_wq, &ndev->tx_work);

nci_hci_send_data() in net/nfc/nci/hci.c only checks conn_info for NULL, and
hci_dev->conn_info is not cleared when devres frees it. Depending on timing,
the callback could use the freed conn_info, walk conn_info_list while it is
being emptied without a lock, or queue tx_work on the destroyed tx_wq.

Would it make sense to shut down bwi_timer before ndlc_close() and
nci_unregister_device()?

Moving the whole st_nci_se_deinit() call earlier doesn't look safe as is.
st_nci_control_se() relies on se_active_timer to end this wait, which has no
timeout:

	wait_for_completion_interruptible(&info->se_info.req_completion);

So se_active_timer needs to keep working until nfc_unregister_rfkill() has
synchronized on device_lock.

[Severity: High]
This is a pre-existing issue, but can a new SE_IO request still enter
st_nci_se_io() while nci_unregister_device() is running?

nfc_unregister_rfkill() sets dev->shutting_down under device_lock, and
nfc_enable_se() and nfc_disable_se() check it. nfc_se_io() in
net/nfc/netlink.c does not:

	if (!device_is_registered(&dev->dev)) {
		rc = -ENODEV;
		goto error;
	}

	if (!dev->dev_up) {
		rc = -ENODEV;
		goto error;
	}

nci_close_device() doesn't clear dev_up, and device_is_registered() stays true
until kobject_del(), which device_del() calls after devres_release_all().

With an SE enabled, an NFC_CMD_SE_IO request in that window could reach
st_nci_se_io()->nci_hci_send_event()->nci_hci_send_data() and use the freed
conn_info, or call queue_work() on the destroyed tx_wq.

Should nfc_se_io() also reject the request when dev->shutting_down is set?

>  	nci_free_device(ndev);

[Severity: High]
This isn't a bug introduced by this patch, but can hci_dev->msg_rx_work still
be pending or running when nci_free_device() is called here?

nci_hci_data_received_cb() in net/nfc/nci/hci.c queues it on the system
workqueue:

	skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
	schedule_work(&ndev->hci_dev->msg_rx_work);

nci_unregister_device() only destroys cmd_wq, rx_wq and tx_wq. Nothing in
net/nfc/nci cancels or flushes msg_rx_work, and nci_hci_deallocate() is just:

	kfree(ndev->hci_dev);

If an HCI command or event arrives shortly before removal, could
nci_hci_msg_rx_work() then run on the freed hci_dev, ndev and info?

The separate HCI core calls cancel_work_sync() on its own msg_rx_work. Is the
same needed here, after rx_wq is drained and before these structures are
freed?

>  }
>  EXPORT_SYMBOL_GPL(st_nci_remove);

[Severity: High]
This is a pre-existing issue, but does st_nci_remove() re-arm the ndlc timers
and work that its caller has just cancelled?

ndlc_remove() in drivers/nfc/st-nci/ndlc.c does:

	timer_delete_sync(&ndlc->t1_timer);
	timer_delete_sync(&ndlc->t2_timer);
	...
	cancel_work_sync(&ndlc->sm_work);

	st_nci_remove(ndlc->ndev);

If the device is up at removal, ndlc_close() and nci_close_device() then send
commands through st_nci_send()->ndlc_send(), which calls:

	schedule_work(&ndlc->sm_work);

llt_ndlc_send_queue() arms t1_timer and t2_timer for each frame written. The
first ndlc_close() has already disabled the chip interrupt, so no
acknowledgement can arrive to stop them.

Nothing cancels the timers or sm_work again before ndev is freed and devres
frees ndlc. Can they then run on freed memory?

Could they be shut down after nci_unregister_device() and before
nci_free_device()?

[Severity: Medium]
This is also a pre-existing issue, but does ndlc_remove() leak the skbs left
on ack_pending_q?

After st_nci_remove() returns, only two of the three queues are purged:

	skb_queue_purge(&ndlc->rcv_q);
	skb_queue_purge(&ndlc->send_q);

llt_ndlc_send_queue() moves every frame it writes to ack_pending_q, so any
frame not yet acknowledged at removal is never freed.

[Severity: High]
This isn't a bug introduced by this patch, but what happens if
devm_request_threaded_irq() fails after ndlc_probe() has succeeded?

st_nci_i2c_probe() in drivers/nfc/st-nci/i2c.c only logs the error and returns
it, and st_nci_spi_probe() in drivers/nfc/st-nci/spi.c does the same:

	if (r < 0)
		nfc_err(&client->dev, "Unable to register IRQ handler\n");

	return r;

ndlc_remove() is not called, so st_nci_remove() and st_nci_se_deinit() never
run. The nfc device stays registered while devres frees info, ndlc and phy.

Would a later NFC_CMD_DEV_UP then reach st_nci_open() and use the freed info?

	if (test_and_set_bit(ST_NCI_RUNNING, &info->flags))

[Severity: Low]
This is a pre-existing ordering question rather than a confirmed bug, and it
was not introduced by this patch. Could st_nci_probe() call st_nci_se_init()
before nci_register_device()?

	r = nci_register_device(ndlc->ndev);
	...
	return st_nci_se_init(ndlc->ndev, se_status);

The device is visible to userspace before req_completion, both timers and
se_status are initialized.

No crash was confirmed from this. The paths that use se_info need a response
from the chip, and the I2C and SPI probe functions request the interrupt that
delivers responses only after st_nci_se_init() has returned.

Swapping the order would remove that dependency.

> diff --git a/drivers/nfc/st-nci/se.c b/drivers/nfc/st-nci/se.c
> index 607ec768eb7b4..8ab18cb23386d 100644
> --- a/drivers/nfc/st-nci/se.c
> +++ b/drivers/nfc/st-nci/se.c
> @@ -751,10 +751,8 @@ void st_nci_se_deinit(struct nci_dev *ndev)
>  {
>  	struct st_nci_info *info = nci_get_drvdata(ndev);
>  
> -	if (info->se_info.bwi_active)
> -		timer_delete_sync(&info->se_info.bwi_timer);
> -	if (info->se_info.se_active)
> -		timer_delete_sync(&info->se_info.se_active_timer);
> +	timer_shutdown_sync(&info->se_info.bwi_timer);

[Severity: Medium]
Does this leak the struct se_io_ctx when an SE_IO request is outstanding at
removal?

nfc_genl_se_io() allocates the context, and st_nci_se_io() stores it in
info->se_info.cb_context and arms bwi_timer. After that, only se_io_cb()
frees it.

If the device is removed before a response or timeout, timer_shutdown_sync()
dequeues the timer without running st_nci_se_wt_timeout(), so this call never
happens:

	info->se_info.cb(info->se_info.cb_context, NULL, 0, -ETIME);

The context is then never freed, and userspace gets no NFC_CMD_SE_IO
completion or error.

Should st_nci_se_deinit() complete the outstanding request exactly once? A
pending timer alone doesn't show that cb_context is still owned, because
ST_NCI_EVT_WTX_REQUEST can re-arm bwi_timer after the context was consumed.

> +	timer_shutdown_sync(&info->se_info.se_active_timer);
>  
>  	info->se_info.se_active = false;
>  	info->se_info.bwi_active = false;

[Severity: Low]
This isn't a bug, but is bwi_active still needed?

The check removed from st_nci_se_deinit() was its only reader in st-nci. The
field is still declared in struct st_nci_se_info in
drivers/nfc/st-nci/st-nci.h and assigned in several places in se.c, but
nothing reads it any more.

Could it be removed, or used to track whether an se_io callback is still
outstanding at deinit?

[Severity: Critical]
This is a pre-existing issue, but can the secure element or NFC controller
make the driver call se_info.cb with no request outstanding?

st_nci_hci_apdu_reader_event_received() in drivers/nfc/st-nci/se.c calls it on
every ST_NCI_EVT_TRANSMIT_DATA:

	timer_delete_sync(&info->se_info.bwi_timer);
	info->se_info.bwi_active = false;
	info->se_info.cb(info->se_info.cb_context,
			 skb->data, skb->len, 0);

st_nci_se_wt_timeout() also calls it on every expiry. Neither function checks
for a pending request or clears cb and cb_context, while se_io_cb() frees the
context on every call.

Wouldn't any of these sequences use cb_context after it was freed, and then
free it again?

  - a response that arrives after st_nci_se_wt_timeout() has already run
  - two ST_NCI_EVT_TRANSMIT_DATA events for one request
  - ST_NCI_EVT_WTX_REQUEST after completion, followed by bwi_timer expiring

If no SE_IO was ever issued, cb is NULL and is called anyway.

Could cb and cb_context be claimed and cleared atomically before the callback
is invoked?

[Severity: High]
This isn't a bug introduced by this patch, but can st_nci_se_wt_timeout()
sleep in softirq context?

It is a timer_list callback and calls se_info.cb directly. For netlink SE_IO
requests that is se_io_cb() in net/nfc/netlink.c, which does:

	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
	...
	genlmsg_multicast(&nfc_genl_family, msg, 0, 0, GFP_KERNEL);

This path is taken whenever the secure element doesn't answer within
wt_timeout.

Could the timeout handling move to a work item, as st21nfca does with
timeout_work?

[Severity: High]
This is a pre-existing issue in a different driver, but does st21nfca need the
same change?

st21nfca_se_deinit() in drivers/nfc/st21nfca/se.c still has the conditional
deletes that this commit message describes as insufficient:

	if (info->se_info.bwi_active)
		timer_delete_sync(&info->se_info.bwi_timer);
	if (info->se_info.se_active)
		timer_delete_sync(&info->se_info.se_active_timer);

st21nfca_se_wt_work() clears bwi_active, and ST21NFCA_EVT_WTX_REQUEST re-arms
bwi_timer without setting it. A WTX request received after a timeout therefore
leaves a pending timer that st21nfca_se_deinit() skips.

st21nfca_hci_remove() in drivers/nfc/st21nfca/core.c also runs the deinit
before unregistering the device:

	st21nfca_se_deinit(hdev);
	nfc_hci_unregister_device(hdev);
	nfc_hci_free_device(hdev);
	kfree(info);

Since timer_delete_sync() doesn't prevent re-arming, an event arriving in
between could queue the timer again. Can info be freed with bwi_timer still
pending in either case?

[Severity: High]
This isn't a bug introduced by this patch, but do the HCI response parsers in
drivers/nfc/st-nci/se.c trust indexes and lengths supplied by the controller?

In st_nci_hci_load_session(), pipe_info[2] is copied from skb_pipe_list->data
and used as an index without a bounds check:

	ndev->hci_dev->pipes[pipe_info[2]].gate =
				st_nci_gates[j].gate;
	ndev->hci_dev->pipes[pipe_info[2]].host =
				dm_pipe_info->src_host_id;

pipes[] has NCI_HCI_MAX_PIPES (128) entries. Would a pipe id from 128 to 255
write past it into the adjacent gate2pipe[] table?

The same function reads a struct st_nci_pipe_info from skb_pipe_info->data
without checking the skb length.

In st_nci_control_se(), the loop can end with i equal to sk_host_list->len
when se_idx is not in the list. Does this then read one byte past the received
data?

	host_id = sk_host_list->data[i];

In st_nci_se_get_bwi(), i can be incremented twice after the loop bound check.
With i at 32 and both the TA and TB bits set, does this read atr[34] of the
33-byte atr[] array?

	return info->se_info.atr[i] >> 4;

>  }
>  EXPORT_SYMBOL(st_nci_se_deinit);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230151556.827283-1-congnt264%40gmail.com
