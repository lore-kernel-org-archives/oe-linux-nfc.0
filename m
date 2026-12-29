Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570001;
	b=C69voHRDxflbZZoRPTuS/0VVlnAi/Ki3/HeXgLptB685IZEzpoTRRcgGmIO3kUSNO64A
	 6GaYTRbd/rgks7wUXH8Ktccfv8GfEAKLzHDmbE3OPitm6mkeZpcyXqSK48mU5m4LpeqZP
	 /VIomCpfDcQcg48OXy64lbsGnbyxeRCWFdlLAZVJZOMgMj1ngjDgFjt7NJ5F4+cL6BpeC
	 7CEjA7+Zk1JlkRC0R5AaICwPkPE000E+GaSQHjG4hxVeyDwe3gXooW8dOKqUDdRVXAE5p
	 iJENeHGG+Yw5JaGlsbYOGujKK9LfSaZB0OT1vTTxkYGyCdTd1+DZKmRxM2XprpqJpCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570001;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eDpSPGPimKEGKAhhXH7uZ0m5R/7F8MmsQuDVGwG1vds=;
	b=yqYnaZ6gFKFo1emrnNNqlm10CHT8MnJoc+9mYxCYjUN3p0gz1Q/pYwZNLW73Zd2TgAbN
	 Pf2s8XLJekMDnJ+/V0Z6qjtNNS55hBfSWAeTeQxDepnbAK09LehAFkRyBCQ9pe48o6r7G
	 EgU4Rijr71WY3Z0b+R7gKXXbKV53OpeBRdQW7PRag2iV7CF++Kxlwtjj5Ae+tZnEBzEh2
	 aiKQvvvTNeO76DjbO958TEkMy2SjfiCui0PmALJhQn/HBn3lrblwx5AKd2W9Af8+TOGZI
	 XSHGPJrEhqntKLFlD12qpJeyiigcsiwnofenhEx3uj9Y63V3VwSjMgHVKamgqEpHFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gh6sdL39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86823606A68C;
	Tue, 29 Dec 2026 18:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gh6sdL39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A6F1F000E4;
	Tue, 29 Dec 2026 18:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570001;
	bh=eDpSPGPimKEGKAhhXH7uZ0m5R/7F8MmsQuDVGwG1vds=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Gh6sdL39x/60pxBNv5Ew80LXmfP6mDBpW/Ce4gZ91XVKuy5JjZSOLpIejQAvc1vpF
	 40vQWllIJbnf/2vb11uhNcf+jVYLOZp7uEo3ZYNfH8awsUU4yGlRr/vEClCU3V8gDa
	 rmI+2hzUi9fpBe2DXvEGHgLTFPKhJBtxcvy5jpEYenYRxIKZQ/D35ULQRIZWyKKeDF
	 oMN8iPdnRnSU7N2e1cUwh2A81hNy7RC8+gJ5AOVGlmL6wl9IaNuZd7noKUkks8uNva
	 mk1YYB/THZx9B16PNqt8SGpImhH7dUI4N7VDJXuTOuXI+ZirAmTZFjQo1uswXsBf2V
	 LHl0n1s3Zb6Cg==
Subject: Re: [PATCH net 3/3] nfc: nci: uart: handle error return from
 tty->ops->write()
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 18:46:40 +0000
Message-ID: <179857000000.2435140.17354235594558352551@kernel.org>
In-Reply-To: <20261227134418.612271-3-congnt264@gmail.com>
References: <20261227134418.612271-3-congnt264@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 (3) · High: 1 (6) · Medium: 1 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new error branch in nci_uart_write_work() frees the skb on
  any negative return from tty->ops->write() without checking whether it…
- [Medium] Dropping an NCI data packet in the new error branch of
  nci_uart_write_work() permanently loses a flow-control credit.
- [Low] The commit message justifies the new drop-on-error branch in
  nci_uart_write_work() as "matching hci_uart_tx_work()", but no…
- [Low] The commit message presents re-queueing the failed skb as the
  defect but never states what user-visible failure it causes.
- [Low] The new error path in nci_uart_write_work() drops an NCI frame
  with no log message, counter or error propagation.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  nci_uart_tty_close() releases everything nci_uart_write_work() uses…
- [Critical] This problem wasn't introduced by this patch, but when
  try_module_get() fails in nci_uart_set_driver(), the error path calls…
- [Critical] This problem wasn't introduced by this patch, but the
  NCIUARTSETDRIVER ioctl checks tty->disc_data in nci_uart_tty_ioctl()…
- [High] This problem wasn't introduced by this patch, but the same
  unchecked negative write() return exists in sibling transmit paths,…
- [High] This problem wasn't introduced by this patch, but
  nci_uart_write_work() tests NCI_UART_TX_WAKEUP before it runs…
- [High] This problem wasn't introduced by this patch, but
  nci_uart_set_driver() calls ops.open(), which registers the NFC…
- [High] This problem wasn't introduced by this patch, but the global
  nci_uart_drivers[] table is read, written and dereferenced with no…
- [High] This problem wasn't introduced by this patch, but attaching the
  N_NCI line discipline and registering an NFC device through…
- [High] This problem wasn't introduced by this patch, but
  nci_uart_write_work() calls tx_done() as soon as its software queue is…
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for tty_operations::write in include/linux/tty_driver.h says only that…

--

nfc: nci: uart: handle error return from tty->ops->write()

This commit adds a check in nci_uart_write_work() for negative or
out-of-range return values from tty->ops->write(). When the check fires, the
skb is freed and the loop moves on to the next queued skb, instead of passing
the bad length to skb_pull() and re-queueing the skb on nu->tx_skb.

> In nci_uart_write_work(), the return value of tty->ops->write() is passed
> directly to skb_pull() without checking for negative error codes or
> out-of-range lengths. A negative return value is converted to a large
> unsigned int in skb_pull(), which leaves skb->len unchanged and causes
> the failed skb to be re-queued on nu->tx_skb.

[Severity: Low]
This isn't a bug in the code, but could the commit message describe the
user-visible failure caused by re-queueing the skb?

Before this change, the re-queued skb was returned first by
nci_uart_dequeue() on the next tty wakeup or nci_uart_send(), so it acted as
an implicit retry. It was not leaked, since nci_uart_tty_close() frees
nu->tx_skb.

The new code replaces that retry with permanent loss, including for errors
that may be transient. For example, rpmsg_tty_write() in
drivers/tty/rpmsg_tty.c returns -ENOMEM when no buffer is available, and
acm_tty_write() in drivers/usb/class/cdc-acm.c returns autopm and URB
submission errors. The dropped skb may also be the unsent tail of a frame
whose first bytes were already transmitted.

Could the message mention this trade-off and explain why dropping is
preferred?

> Drop and free the skb when tty->ops->write() returns a negative error or
> a length larger than skb->len, matching hci_uart_tx_work().

[Severity: Low]
Is hci_uart_tx_work() the right name here? There is no function with that
name in the tree.

The matching code appears to be hci_uart_write_work() in
drivers/bluetooth/hci_ldisc.c:

	if (len < 0 || len > skb->len) {
		hdev->stat.err_tx++;
		kfree_skb(skb);
		continue;
	}

It may help to name the file as well, since drivers/bluetooth/hci_serdev.c
has another static hci_uart_write_work() without this check.

The match is also partial, because the hci_ldisc.c version increments err_tx
before freeing the skb and the NCI version records nothing.

> diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
> index aa20e8603f327..249b06d77db95 100644
> --- a/net/nfc/nci/uart.c
> +++ b/net/nfc/nci/uart.c
> @@ -85,6 +85,10 @@ static void nci_uart_write_work(struct work_struct *work)
>  
>  		set_bit(TTY_DO_WRITE_WAKEUP, &tty->flags);
>  		len = tty->ops->write(tty, skb->data, skb->len);
> +		if (len < 0 || len > skb->len) {

[Severity: Low]
This is a pre-existing issue, but should the kernel-doc for the write
operation in struct tty_operations (include/linux/tty_driver.h) mention
negative errno returns?

It currently says only that the routine "will return the number of characters
actually accepted for writing". In-tree implementers do return errors:
uart_write() in drivers/tty/serial/serial_core.c can return -EL3HLT, and
serial_write() in drivers/usb/serial/usb-serial.c can return -ENODEV or a
translated negative error.

The new check in nci_uart_write_work() is right to handle them. It is the
documentation that looks incomplete.

[Severity: High]
This is a pre-existing issue in other files, but could the same unchecked
negative write() return be handled in the sibling transmit paths in follow-up
patches?

slip_transmit() in drivers/net/slip/slip.c does:

	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
	sl->xleft -= actual;
	sl->xhead += actual;

and the initial transmit path in the same file does:

	sl->xleft = count - actual;
	sl->xhead = sl->xbuff + actual;

If write() returns -ENOMEM on the initial transmit, xhead ends up before the
start of the kmalloc'd xbuff and xleft grows by the same amount. Would the
next write wakeup then send out-of-bounds heap bytes to the tty?

slcan_transmit() in drivers/net/can/slcan/slcan-core.c has the same
arithmetic. Its xbuff is embedded in struct slcan, so preceding struct
contents would be sent instead.

hci_uart_write_work() in drivers/bluetooth/hci_serdev.c adds the negative
value to byte_tx and passes it to skb_pull(), which is the same problem this
patch fixes for NCI.

> +			kfree_skb(skb);

[Severity: Low]
Should this drop be reported somewhere? nci_uart_send() has already returned
0 for this frame, and nci_uart_write_work() discards the error code here, so
the failure would only show up later as an NCI command or data timeout.

Other callers record the same condition. hci_uart_write_work() in
drivers/bluetooth/hci_ldisc.c increments err_tx, and
drivers/net/can/can327.c logs the failure and marks the UART side as failed.

Would a ratelimited message with the error code fit here, similar to the
"corrupted RX packet" message in nci_uart_default_recv_buf()?

[Severity: Medium]
Can dropping a data packet here permanently lose a flow control credit?

When flow control is in use, nci_tx_work() in net/nfc/nci/core.c consumes the
credit before the frame reaches the transport, and it ignores the send result:

	atomic_dec(&conn_info->credits_cnt);
	...
	nci_send_frame(ndev, skb);

The controller never receives the dropped packet, so it has no reason to
return the credit through nci_core_conn_credits_ntf_packet(). The count then
stays one too low for each drop until the RF interface is next activated, or
for the lifetime of a connection made with CORE_CONN_CREATE.

Once credits_cnt reaches 0, would nci_tx_work() stop sending on that
connection?

> +			continue;

[Severity: High]
What happens if the skb freed here is the remainder of a frame that was
already partially sent?

On a short write, nci_uart_write_work() pulls the accepted bytes and parks
the rest:

	skb_pull(skb, len);
	if (skb->len) {
		nu->tx_skb = skb;
		break;
	}

On the next wakeup nci_uart_dequeue() returns that remainder. If write() then
returns a negative error, the new branch frees it and continues with the next
queued frame.

NCI frames are sent over this link without any extra framing, so the
controller relies on the plen byte in the NCI header to find the frame
boundary. Would it take the start of the next frame as the missing payload
and lose alignment on the host-to-controller stream?

This looks reachable with existing tty drivers. mos7840_write() in
drivers/usb/serial/mos7840.c accepts at most 32 bytes per call, so longer
frames are always split, and it can return a URB submission error on a later
chunk. mos7720_write() also splits writes and can return -ENOMEM.

If the frame was not partially sent, a transient error now silently loses the
command or data packet, where previously it was kept for retry.

A blind retry isn't fully correct either, since usb_serial_generic_write()
can return an error after queueing data in its fifo. Could partially sent
frames be handled separately, for example by keeping the remainder, or by
stopping transmission and resetting the controller?

> +		}
>  		skb_pull(skb, len);
>  		if (skb->len) {
>  			nu->tx_skb = skb;

[Severity: Critical]
This is a pre-existing issue, but can nci_uart_write_work() use nu->tx_skb
after nci_uart_tty_close() has freed it?

nci_uart_tty_close() releases everything the worker uses before cancelling
the work, and it does not clear nu->tx_skb:

	kfree_skb(nu->tx_skb);
	kfree_skb(nu->rx_skb);

	skb_queue_purge(&nu->tx_q);

	nu->ops.close(nu);
	nu->tty = NULL;
	module_put(nu->owner);

	cancel_work_sync(&nu->write_work);

	kfree(nu);

If a partial write left a remainder in nu->tx_skb and the NFC device is up,
closing the tty can schedule the worker again after that free:

nci_uart_tty_close()
  kfree_skb(nu->tx_skb)
  nu->ops.close()
    nfcmrvl_nci_unregister_dev()
      nci_unregister_device()
        nci_close_device()
          __nci_request(nci_reset_req)
            nci_uart_send()
              nci_uart_tx_wakeup()
                schedule_work(&nu->write_work)

nci_uart_dequeue() would then return the stale tx_skb. The worker would pass
its data to the tty and free it a second time, either at the existing
kfree_skb() or at the one added by this patch.

A worker that is already queued or running at close can hit the same free. It
can also use the driver's priv and ndev after ops.close() has freed them, or
see nu->tty as NULL. Any skb queued after the early purge is leaked by
kfree(nu).

Moving cancel_work_sync() to the top of nci_uart_tty_close() would not be
enough by itself, because ops.close() can schedule the work again. Could the
teardown order be reworked in a separate patch?

[Severity: Critical]
This is a pre-existing issue, but can write_work still be pending or running
when nci_uart_set_driver() frees nu after try_module_get() fails?

	} else if (!try_module_get(nu->owner)) {
		nu->ops.close(nu);
		kfree(nu);
		return -ENOENT;
	}

ops.open() has already registered the NFC device at this point. If a device
up request arrives in that window while the driver module is being unloaded,
nci_open_device() sends a reset command through nci_uart_send(), which
schedules write_work.

ops.close() does not flush write_work, so the worker could then access the
freed nci_uart, including the final clear_bit() on nu->tx_state. Skbs left in
nu->tx_q or nu->tx_skb would also be leaked.

Does this path need the same cancel and purge steps as the tty close path?

[Severity: Critical]
This is a pre-existing issue, but what prevents two concurrent
NCIUARTSETDRIVER ioctls on the same tty from both succeeding?

nci_uart_tty_ioctl() checks tty->disc_data without a lock:

	if (!nu)
		return nci_uart_set_driver(tty, (unsigned int)arg);

nci_uart_set_driver() stores it only after ops.open(), which can sleep:

	tty->disc_data = nu;

tty_ioctl() holds only a shared ldisc reference, so both callers can see a
NULL disc_data and each register an NCI device. The second store then
overwrites the first and orphans one nci_uart.

nci_uart_tty_close() would tear down only the instance disc_data points to.
If the orphaned NFC device is brought up after the tty is freed, would its
write_work call tty->ops->write() through a freed tty_struct?

[Severity: High]
This is a pre-existing issue, but can write_work run before nu->drv_data is
set?

nfcmrvl_nci_uart_open() in drivers/nfc/nfcmrvl/uart.c registers the device
first and assigns the pointers afterwards:

	priv = nfcmrvl_nci_register_dev(NFCMRVL_PHY_UART, nu, &uart_ops,
					dev, pdata);
	...
	nu->drv_data = priv;
	nu->ndev = priv->ndev;

If userspace brings the device up in between, the reset command schedules
write_work, and nfcmrvl_nci_uart_tx_start() dereferences a NULL priv:

	struct nfcmrvl_private *priv = (struct nfcmrvl_private *)nu->drv_data;

	if (priv->ndev->nfc_dev->fw_download_in_progress)

There is a second window after drv_data is set but before
nci_uart_set_driver() stores tty->disc_data. In that window
nci_uart_tty_wakeup() and nci_uart_tty_receive() return early, so the first
request could stall or time out.

[Severity: High]
This is a pre-existing issue, but is anything protecting nci_uart_drivers[]
against a concurrent nci_uart_unregister()?

nci_uart_set_driver() reads the entry twice, with a sleeping allocation in
between:

	if (!nci_uart_drivers[driver])
		return -ENOENT;

	nu = kzalloc_obj(*nu);
	...
	memcpy(nu, nci_uart_drivers[driver], sizeof(struct nci_uart));

If the driver module is unloaded between the two reads,
nci_uart_unregister() sets the entry to NULL and the memcpy() reads from
NULL.

The driver's ops.open() is also called before try_module_get(), so nothing
pins the module while its data and code are in use. Could that access module
memory that has already been freed?

nci_uart_register() has a similar unlocked check-then-set on the same table.

[Severity: High]
This is a pre-existing issue, but should attaching this line discipline
require a capability?

nci_uart_tty_open() checks only that the tty has a write op, and
nci_uart_tty_ioctl() calls nci_uart_set_driver() with no privilege check. If a
UART NCI driver such as nfcmrvl_uart is registered, an unprivileged user who
can open a tty could register a kernel NFC device, act as its controller, and
reach the NCIUARTSETDRIVER race described above.

Bringing the device up still needs admin permission over netlink.

For comparison, hci_uart_tty_open() in drivers/bluetooth/hci_ldisc.c has:

	if (!capable(CAP_NET_ADMIN))
		return -EPERM;

[Severity: High]
This is a pre-existing issue, but can a wakeup be lost at the end of
nci_uart_write_work()?

	if (test_bit(NCI_UART_TX_WAKEUP, &nu->tx_state))
		goto restart;

	if (nu->ops.tx_done && nci_uart_queue_empty(nu))
		nu->ops.tx_done(nu);

	clear_bit(NCI_UART_SENDING, &nu->tx_state);

If nci_uart_tx_wakeup() runs after the test_bit() but before the clear_bit(),
it sees NCI_UART_SENDING set, records NCI_UART_TX_WAKEUP and returns without
scheduling work. The worker then clears NCI_UART_SENDING and exits without
rechecking.

nfcmrvl_nci_uart_tx_done() sleeps for 1 to 3 ms when break_control is
enabled, which makes this window fairly wide.

Would the queued frame, or a partially written tx_skb, then stall until some
unrelated later send? The Bluetooth equivalent clears its sending bit first
and then rechecks the wakeup bit.

[Severity: High]
This is a pre-existing issue, but can tx_done() corrupt the last frame while
it is still being transmitted?

nci_uart_write_work() calls tx_done() once its software queue is empty, which
does not mean that the UART has finished sending. With break_control enabled,
nfcmrvl_nci_uart_tx_done() asserts the break condition straight away and only
sleeps afterwards:

	nu->tty->ops->break_ctl(nu->tty, -1);
	usleep_range(1000, 3000);

On 8250, serial8250_do_break_ctl() sets UART_LCR_SBC without waiting for the
transmitter to drain, so bytes still in the tty buffer or hardware FIFO could
be corrupted on the wire. The tty core calls tty_wait_until_sent() before
asserting break for its own ioctls.

The new drop path adds another way to get here, since dropping the tail of a
partially sent frame can empty the queue while the earlier bytes are still
being sent.

Should the transmitter be drained before break_ctl() is called?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227134418.612271-1-congnt264%40gmail.com
