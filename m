Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498641;
	b=U6uNEr/GRXIJda981L+pd5qpd8S35POo3YvyJUjacW02g9Cuw0/YUSJne16Zdzlj78pH
	 a98U4t6t01IIanv8qOuAZnW/RANPyeM6XFfMz69MBEbeCafsv1dJd9uCOeH/T50SKxrNZ
	 G/gr3ezD+Ch/c1BecoTRaGrGrOxH7/cshv1xpySz3z6VRxqZTK7GRvI+XkSsWWxE+B0lz
	 vXjJqdS0bYpxf7dsdSS6sKLtSOXVjRdwAEtHKnX8zLWYk0OkqFnEvtPI1ESniwVXD4KIF
	 1xl7wlyOqvMeNNYfxFrg/AWDAyQ20WJOlLh19n2KUIrihnw24xIjcPemxWJCOV/4h5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498641;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HoyXtajk2OtpmPVCveCVB3PrAV95UhT7xSQyt7JmYsg=;
	b=f4C6aKghfTEW7qW3SZFso0ZLTqLZncqxf0fqLH41fyl/I7o0/IWijarLxTfRwrkgqwWx
	 pQLTUjUwmLO/pibcWoSBYYO4fBL/aFWd84LA0p2zas7wh+xsnwxtNNzP486MHCZwNeITr
	 D4snfGpfDFvbsBz5KY+rDaF1RbVBUNsgKUL8t9i3bM0RiAl7EKQxEg6CCoifkAc8LEsyt
	 d1gjrucDrwuqSSKJVrGsJygDNctO2UN5jpRDN9VlynGlMiH5ckh/jui70DxPRp9rIQ70q
	 GkwFFmhjNxXoHGSkAoHNNJqipSIUk+RWnBKUblM6qZhIpj9MObMjAnP8WmeJrb1x3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="No/SPkaA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1739F606A33B;
	Thu, 17 Dec 2026 09:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No/SPkaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9511F01564;
	Thu, 17 Dec 2026 09:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498640;
	bh=HoyXtajk2OtpmPVCveCVB3PrAV95UhT7xSQyt7JmYsg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=No/SPkaA8ICz+1oxquMniRdTLbNzrSV5b86t8YtI6tyZN1kViq5wfeQZuZ4Qynu/B
	 erC0B/shxG1OzlbG3FA9FqFuuc16qLMr+BElXAMcyn4nyNhEfKJwio0Na5mD1xZ9YZ
	 OUz6O/Rc0NShRwh81ZGbo2iqrd+uIpQHM/07E6FFIbdxyxPl8HKOJmcmhCc04YTlMh
	 LnWS6HmgkaK/mv9U/NapQ4q3ZOO5mx1EFulpgP4xnclvuKfg1tcTJfdf2O3LKmJqLo
	 IseZqnZhrG6JpR0zPUVnInwIH8yUeuGOP1hdHv+C/u/BOsSLD/+W7UNdlib0zHq0VW
	 XaS67aoKuceuQ==
Subject:
 Re: [PATCH net v2] nfc: nci: stop queuing cmd_work when unregistering device
From: netdev-bot+sashiko@kernel.org
To: naveh.me123@gmail.com
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, ian.ray@gehealthcare.com, david@ixit.cz,
 willemb@google.com, oe-linux-nfc@lists.linux.dev,
 syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Date: Thu, 17 Dec 2026 09:10:39 +0000
Message-ID: <179749863951.3147.11941296812638078019@kernel.org>
In-Reply-To: <20261214210955.141285-1-naveh.me123@gmail.com>
References: <20261214210955.141285-1-naveh.me123@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch breaks nfcmrvl firmware download.
- [High] The fix leaves open the race it claims to close: a thread inside
  nci_send_cmd() can still queue cmd_work onto ndev->cmd_wq during or…
- [Medium] Unregistering an active NCI device now always waits out the
  full reset timeout and never resets the controller.
- [Medium] nfc: nci: cancel_work_sync() in nci_unregister_device() leaks
  cmd_q skbs

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the teardown
  race the patch closes for cmd_timer/cmd_wq is still open for…

--

nfc: nci: stop queuing cmd_work when unregistering device

This patch adds NCI_UNREG and NCI_UP/NCI_INIT state checks to
nci_send_cmd(), nci_cmd_timer() and the cmd_timer re-arm in
nci_cmd_work(). It also syncs cmd_timer and cmd_work in
nci_unregister_device() before cmd_wq is destroyed. The goal is to fix a
syzbot "pwq busy" warning in destroy_workqueue().

Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..b4661aea19183 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c

[ ... ]

> @@ -1329,6 +1334,9 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	nci_close_device(ndev);
>  
> +	timer_delete_sync(&ndev->cmd_timer);
> +	cancel_work_sync(&ndev->cmd_work);
> +
>  	destroy_workqueue(ndev->cmd_wq);
>  	destroy_workqueue(ndev->rx_wq);
>  	destroy_workqueue(ndev->tx_wq);

[Severity: Medium]
Can this leak skbs that are still sitting on ndev->cmd_q?

Before this patch, a cmd_work still pending on cmd_wq at this point
was run by drain_workqueue() inside destroy_workqueue(ndev->cmd_wq).
If cmd_cnt was non-zero, nci_cmd_work() dequeued the skb and handed
it to nci_send_frame(), which consumes it.

cancel_work_sync() removes a pending cmd_work without running it, so
the skb it would have sent stays on cmd_q.

nci_close_device() purges cmd_q only in the NCI_UP path, before the
reset request and ops->close(). The early return taken when NCI_UP is
already clear does not purge it. Nothing purges it after the final
flush_workqueue(ndev->cmd_wq) either.

nci_cmd_work() also sends at most one skb per run, and sends nothing
when cmd_cnt is 0. Commands queued while a response is outstanding
can therefore also remain on the queue.

Neither nci_unregister_device() nor nci_free_device() calls
skb_queue_purge() on cmd_q. Anything left there is never freed once
ndev is kfree()d.

Part of this was already possible before the patch in the cmd_cnt ==
0 case. The new cancel_work_sync() extends it to work that used to be
drained and sent.

A non-empty cmd_q also keeps the "trigger the next cmd" logic in
nci_rsp_packet() active, because it queues cmd_work whenever cmd_q
is not empty. rx_wq is destroyed after cmd_wq, and the early-return
path of nci_close_device() never flushes rx_wq. Is it guaranteed that
no rx_work can handle a response after cmd_wq has been destroyed
here?

Would it make sense to skb_queue_purge(&ndev->cmd_q) after the
cancel_work_sync()? Alternatively it could go in nci_close_device()
after the last cmd_wq flush. rx_q and tx_q are also not purged on
the teardown path when NCI_UP was already clear.

[Severity: High]
This is a pre-existing issue, but is the same teardown race still open
for data_timer, tx_wq and rx_wq?

Only cmd_timer and cmd_work are synced here. nci_tx_work() re-arms
data_timer every time it sends a frame from tx_q, with no flag check:

net/nfc/nci/core.c:nci_tx_work() {
    ...
		nci_send_frame(ndev, skb);

		mod_timer(&ndev->data_timer,
			  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
    ...
}

nci_data_timer() also queues onto rx_wq with no flag check:

net/nfc/nci/core.c:nci_data_timer() {
    ...
	set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
	queue_work(ndev->rx_wq, &ndev->rx_work);
}

In the NCI_UP path of nci_close_device(), tx_wq is flushed early, before
the reset. data_timer is deleted near the end. tx_wq is not flushed again
after that, because the "Flush cmd and tx wq" comment only covers a
flush of cmd_wq. rx_wq is flushed last, after req_lock is dropped.

tx_q can be refilled after the purge. HCI commands from the controller
are handled in hci_dev->msg_rx_work on the system workqueue, and NCI
teardown never flushes it:

msg_rx_work
  nci_hci_cmd_received()
    nci_hci_send_data()
      nci_send_data()
        skb_queue_tail(&ndev->tx_q, ...)
        queue_work(ndev->tx_wq, &ndev->tx_work)

rx_work handling CORE_CONN_CREDITS_NTF can also queue tx_work.

tx_work can run after data_timer was deleted, or during the drain in
destroy_workqueue(tx_wq). In that case it re-arms data_timer.

When data_timer fires three seconds later, can nci_data_timer() call
queue_work() on the already destroyed rx_wq? It could also run on a freed
ndev if nci_free_device() has been called by then. msg_rx_work could also
queue onto tx_wq after tx_wq has been destroyed.

With virtual_nci, the controller side can be driven from userspace.

[ ... ]

> @@ -1392,6 +1400,11 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
>  	struct nci_ctrl_hdr *hdr;
>  	struct sk_buff *skb;
>  
> +	if (test_bit(NCI_UNREG, &ndev->flags) ||
> +	    (!test_bit(NCI_UP, &ndev->flags) &&
> +	     !test_bit(NCI_INIT, &ndev->flags)))
> +		return -ENODEV;
> +

[Severity: High]
Does this break nfcmrvl firmware download?

nfc_fw_download() returns -EBUSY when dev->dev_up is set. So
ops->fw_download always runs on a closed NCI device, where NCI_UP and
NCI_INIT are both clear.

nfcmrvl_fw_dnld_start() is written to use the NCI core command queue in
that state:

drivers/nfc/nfcmrvl/fw_dnld.c:nfcmrvl_fw_dnld_start() {
    ...
	/* Allow first command */
	atomic_set(&priv->ndev->cmd_cnt, 1);
    ...
}

The state machine then sends every command through nci_send_cmd() and
ignores the return value:

drivers/nfc/nfcmrvl/fw_dnld.c:process_state_reset() {
    ...
	priv->fw_dnld.state = STATE_INIT;
	nci_send_cmd(priv->ndev, NCI_OP_CORE_INIT_CMD, 0, NULL);
    ...
}

The CORE_SET_CONFIG, CORE_CONN_CREATE, CORE_CONN_CLOSE and proprietary
boot commands go through the same path.

With this check, each of these calls returns -ENODEV before anything is
queued. Wouldn't every download then stall until fw_dnld_timeout() ends
it with -ETIMEDOUT and fw_dnld_over() halts the chip?

[Severity: Medium]
Does the NCI_UNREG test make every unregister of an up device wait for
the full reset timeout?

nci_unregister_device() sets NCI_UNREG before it calls
nci_close_device(). nci_close_device() then does:

nci_close_device()
  set_bit(NCI_INIT, &ndev->flags)
  __nci_request(ndev, nci_reset_req, ..., NCI_RESET_TIMEOUT)
    ndev->req_status = NCI_REQ_PEND
    nci_reset_req()
      nci_send_cmd(ndev, NCI_OP_CORE_RESET_CMD, ...)  <- now -ENODEV
    wait_for_completion_interruptible_timeout(...)

nci_reset_req() ignores the return value, so __nci_request() can't tell
that the command was never sent. nci_req_cancel() already ran at the top
of nci_close_device(), and no response will arrive. Nothing completes
the request.

The result is a 5 second wait while holding req_lock, followed by a
pr_err of "wait_for_completion_interruptible_timeout failed 0". The
controller is also never reset before close.

For st-nci, ops->close is ndlc_close(). It sends a proprietary command
through nci_prop_cmd() with NCI_CMD_TIMEOUT:

drivers/nfc/st-nci/ndlc.c:ndlc_close() {
    ...
	nci_prop_cmd(ndlc->ndev, ST_NCI_CORE_PROP,
		     sizeof(struct nci_mode_set_cmd), (__u8 *)&cmd);
    ...
}

Wouldn't that command be dropped the same way? That would add another 5
seconds, and the mode set command would never reach the chip.

This command is also no longer sent on the nci_open_device() failure
path, because NCI_INIT is cleared there before ops->close() is called.

The commit message doesn't mention this change in behavior.

[Severity: High]
Can a thread inside nci_send_cmd() still queue cmd_work during or after
destroy_workqueue(ndev->cmd_wq)?

The commit message says:

  another thread calling nci_send_cmd() or an expiring nci_cmd_timer can
  still queue cmd_work before destroy_workqueue(ndev->cmd_wq) runs.

This test_bit() check takes no lock. It runs before a GFP_KERNEL
allocation that can sleep, and the enqueue comes after that:

	skb = nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERNEL);
	...
	skb_queue_tail(&ndev->cmd_q, skb);
	queue_work(ndev->cmd_wq, &ndev->cmd_work);

nci_close_device() and nci_unregister_device() rely on req_lock as their
only barrier. Several callers reach nci_send_cmd() without holding it.
One example is the vendor netlink command:

nfc_genl_vendor_cmd()
  st_nci_loopback()
    nci_nfcc_loopback()
      nci_core_conn_create()
        __nci_request()          <- no req_lock
          nci_core_conn_create_req()
            nci_send_cmd()

nfc_genl_vendor_cmd() only holds an nfc_dev reference here. The exported
nci_prop_cmd(), nci_core_cmd(), nci_core_reset(), nci_core_init() and
nci_core_conn_create() helpers, used by fdp, st-nci and s3fwrn5, have the
same problem.

Suppose the caller passes the check while the device is up and then
sleeps in the allocation. Meanwhile nci_unregister_device() can:

  set NCI_UNREG
  run nci_close_device(), whose nci_req_cancel() completes the caller's
    pending request
  run the new timer_delete_sync() and cancel_work_sync()
  destroy cmd_wq

When the caller resumes, queue_work() runs on a workqueue that is
draining or already freed. ndev may also be freed if nci_free_device()
follows.

Would closing this window need the check and the enqueue serialized
against teardown? One option is a lock that nci_unregister_device()
takes before the cancel and destroy calls, instead of a flag test with
no lock.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214210955.141285-1-naveh.me123%40gmail.com
