Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569999;
	b=Oyp51brkFuBzGcRj0iaA884VJZAc7unroSQgjMMmYzi4dy/lWTF7gmSH9AmEGm8e/HLh
	 dwVw8cE9B3jU+ZL3Ga4sfbtz7U/C3UFjX1iclCiVgdt3ZNPEE394vL0y197A5CmFCf/SS
	 WzYgiOuZ4KmgYsMYe4VxZYuYCKjP/qPlkL5/SytIZSIQTKI8K80Ci8UZqDgJPHxa2Iii5
	 32/IbVLZ4mHR2GBV8fx5DjUEs8VJmH53VX45wtF9L+STf4lAYwsMlFVlcpp9psbM/Xl3A
	 i10Wy6vekYneqYKNCR+xiJ018eqyvtbOoI7QJq7RnIP1d9B1szrwIG2dEdUaSftBMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569999;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WOkYXwAo1HPVg/lOaTV0Ecph9U32hTwXwIKyq+jlLVg=;
	b=Ul2zy/h2S1Dg42FnEK51aeqL2tkR0Lg/9fO9LS6J1ctE41fkJFBBP66ve2iySw4JTp8H
	 TvXLgd1uzDa3mRu+Ngnve6TDbDWZUASUQaPHYlHOR2iKmiG2GWsthXL+ibKhIy6mrE/hm
	 8Ayp/nlhAnrqYxDW+swGgPiYuqvWpt5UlvP1BEaBtb/t/8Ll6R9WD1k+mgjdeXnvfDtz1
	 Gg80J3GBevsEQojTtTCskXuf1PcFUZK+L83x5ZrLeKMkvtJa3S2l9nZqfJnSCK0cVfpqa
	 v0lGa5eqCreLV0IiGlHJhP1ZG9laD4oWwhgAstv7ESDjXBk5d2ttmNWLnExIeaW10iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NET8aZz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A954606A31F;
	Tue, 29 Dec 2026 18:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NET8aZz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B201F000D9;
	Tue, 29 Dec 2026 18:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798569998;
	bh=WOkYXwAo1HPVg/lOaTV0Ecph9U32hTwXwIKyq+jlLVg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NET8aZz9fXERO6xgGlEtdDxs03w/77DYZaY1wJzLmvhTvlFDcHNSipZrNyKgQcrS0
	 aK1qqvbdf8keD58g1XZqja+PBH3vxLgn6kJzKlK/u7+wPdGSCw8X6yVIMdjbjNYRYr
	 tUAjnY9wwoDyDrFI8ZIvQ+5h1LWI9zmhKI1pgiTGkgcgV5of/idhSJLX3W/KsSddjP
	 RD/2JPMbgrH2/0CeP+BHUO1XSu3N4QHYVG1MYfkaaZY3szaG9Zf4lUHazKqtBSqL2K
	 8cfDL4vA75v3+ztT5kiYapwYgYm5VpLDR4XncgJ0HH/WgGnLxp761OCHL1BqtS3OxD
	 lraLoghdd5xcg==
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on
 HCI teardown
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 18:46:37 +0000
Message-ID: <179856999764.2435140.15593998066686844261@kernel.org>
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

Critical: 0 · High: 1 (4) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not close the use-after-free it targets.
- [Medium] The new teardown code purges msg_rx_queue and rx_hcp_frags but
  not ndev->tx_q, which msg_rx_work feeds.
- [Low] nfc: nci: duplicated HCI teardown and direct hci_dev access in
  core.c

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but HCI over NCI
  reception is gated on a flag that HCI requests never set, so HCI…
- [High] This problem wasn't introduced by this patch, but the st-nci
  driver never stops its secure element timers on removal, so they can…
- [High] This problem wasn't introduced by this patch, but
  nci_core_conn_close_rsp_packet() (net/nfc/nci/rsp.c) frees the HCI…
- [High] This problem wasn't introduced by this patch, but a pending HCI
  request can be completed successfully by a message that is not its…

--

nfc: nci: cancel msg_rx_work and purge queues on HCI teardown

This commit cancels hdev->msg_rx_work and purges msg_rx_queue and
rx_hcp_frags in nci_unregister_device() after rx_wq is destroyed, and again
in nci_hci_deallocate() before hci_dev is freed. The goal is to prevent
msg_rx_work from touching ndev, conn_info and hci_dev after they are torn
down, and to avoid leaking queued skbs.

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..baebfb5b5c556 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c
> @@ -1331,6 +1331,11 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	destroy_workqueue(ndev->cmd_wq);
>  	destroy_workqueue(ndev->rx_wq);
> +	if (ndev->hci_dev) {
> +		cancel_work_sync(&ndev->hci_dev->msg_rx_work);

[Severity: Low]
This isn't a functional bug, but could this teardown live in a helper in
net/nfc/nci/hci.c instead of being open-coded in core.c?

The patch adds the same sequence twice, once here in
nci_unregister_device() and once in nci_hci_deallocate(): the hci_dev
NULL check, cancel_work_sync() on msg_rx_work, and skb_queue_purge() on
msg_rx_queue and rx_hcp_frags. If another work item or queue is added to
struct nci_hci_dev later, both copies have to be updated, and missing
one could bring back the kind of use-after-free or skb leak that this
patch is fixing.

Before this change, core.c also never touched those struct nci_hci_dev
members directly. Their setup and lifetime were handled in hci.c, through
nci_hci_allocate() and nci_hci_deallocate().

Would a small helper, for example nci_hci_cleanup(ndev), work here? It
could be defined in hci.c, declared in include/net/nfc/nci_core.h, and
called from both nci_unregister_device() and nci_hci_deallocate().

[Severity: High]
Can a msg_rx_work instance that runs before this cancel_work_sync() still
lead to a use-after-free of ndev, through data_timer?

The last deletion of data_timer on the unregister path is in
nci_close_device():

net/nfc/nci/core.c:nci_close_device() {
    ...
	timer_delete_sync(&ndev->cmd_timer);
	timer_delete_sync(&ndev->data_timer);
    ...
}

msg_rx_work is on system_wq and is not stopped at that point. If it then
handles a queued HCP command, it always sends a reply:

nci_hci_msg_rx_work()
  nci_hci_hcp_message_rx()
    nci_hci_cmd_received()
      nci_hci_send_data()
        nci_send_data()
          skb_queue_tail(&ndev->tx_q, skb);
          queue_work(ndev->tx_wq, &ndev->tx_work);

There is no NCI_UP or NCI_UNREG check on that path, and cancel_work_sync()
does not undo the queued tx_work.

The tx_work then runs on its own, or is drained by
destroy_workqueue(ndev->tx_wq). conn_info_list is still populated, so with
non-zero credits nci_tx_work() re-arms the timer even if the send fails:

net/nfc/nci/core.c:nci_tx_work() {
    ...
		nci_send_frame(ndev, skb);

		mod_timer(&ndev->data_timer,
			  jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
    ...
}

Nothing deletes data_timer after this, and nci_free_device() ends with
kfree(ndev). When the timer expires, nci_data_timer() would do a set_bit()
on the freed ndev->flags and a queue_work() on the destroyed rx_wq.

Would it make sense to call timer_shutdown_sync(&ndev->data_timer) in the
unregister path before rx_wq is destroyed, so later mod_timer() calls have
no effect?

Alternatively, once rx_wq is quiesced, could msg_rx_work be cancelled and
tx_wq flushed before a final data_timer deletion, while rx_wq still exists?

[Severity: High]
This is a pre-existing issue, but can the st-nci secure element timers fire
after ndev and the driver data are freed?

msg_rx_work can arm bwi_timer when the controller sends a WTX request:

drivers/nfc/st-nci/se.c:st_nci_hci_apdu_reader_event_received() {
    ...
	case ST_NCI_EVT_WTX_REQUEST:
		mod_timer(&info->se_info.bwi_timer, jiffies +
			  msecs_to_jiffies(info->se_info.wt_timeout));
    ...
}

st_nci_se_io() also arms bwi_timer, and se_active_timer is armed by
st_nci_control_se() and st_nci_hci_admin_event_received().

The new cancel_work_sync() stops msg_rx_work from re-arming these timers, but
not a timer that is already pending. On removal, ndlc_remove() deletes only
t1_timer and t2_timer, and then:

drivers/nfc/st-nci/core.c:st_nci_remove() {
    ...
	ndlc_close(info->ndlc);

	nci_unregister_device(ndev);
	nci_free_device(ndev);
}

If bwi_timer expires after that, st_nci_se_wt_timeout() passes the freed
info->ndlc->ndev to nci_hci_send_event(). The timer is also embedded in
info, which is devm-allocated and released after remove.

st_nci_se_deinit() looks like the intended cleanup, but it has no callers.
Calling it as written would not be enough, because it deletes bwi_timer only
if bwi_active is set, and the WTX path does not set that flag.

Could both timers be shut down unconditionally after msg_rx_work is cancelled
and before ndev is freed?

> +		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
> +		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
> +	}
>  	destroy_workqueue(ndev->tx_wq);

[Severity: Medium]
Should ndev->tx_q be purged here as well?

nci_close_device() purges tx_q while msg_rx_work can still run. If
msg_rx_work handles an HCP command after that purge and before the new
cancel_work_sync(), nci_hci_cmd_received()->nci_hci_send_data()->
nci_send_data() appends a reply skb to tx_q.

nci_tx_work() dequeues only while the connection has credits:

net/nfc/nci/core.c:nci_tx_work() {
    ...
	while (atomic_read(&conn_info->credits_cnt)) {
		skb = skb_dequeue(&ndev->tx_q);
    ...
}

If the controller has not returned any credits, the reply skb is still on
tx_q when destroy_workqueue(ndev->tx_wq) returns. Neither
nci_unregister_device() nor nci_free_device() purges tx_q after this, so
does the skb leak when nci_free_device() calls kfree(ndev)?

Adding skb_queue_purge(&ndev->tx_q) after destroy_workqueue(ndev->tx_wq)
would address this.

>  
>  	list_for_each_entry_safe(conn_info, n, &ndev->conn_info_list, list) {
> diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
> index c03e8a0bd3bd6..98fcb4b919100 100644
> --- a/net/nfc/nci/hci.c
> +++ b/net/nfc/nci/hci.c
> @@ -801,5 +801,11 @@ struct nci_hci_dev *nci_hci_allocate(struct nci_dev *ndev)
>  
>  void nci_hci_deallocate(struct nci_dev *ndev)
>  {
> +	if (!ndev->hci_dev)
> +		return;
> +
> +	cancel_work_sync(&ndev->hci_dev->msg_rx_work);

[Severity: High]
This isn't a bug introduced by this patch, but can a pending HCI request be
completed by a message that is not its response, leaving the requester to
dereference a NULL or stale conn_info->rx_skb?

nci_hci_send_cmd(), nci_hci_set_param() and nci_hci_get_param() all use
rx_skb without a NULL check once nci_request() returns NCI_STATUS_OK:

net/nfc/nci/hci.c:nci_hci_get_param() {
    ...
	if (r == NCI_STATUS_OK) {
		message = (struct nci_hcp_message *)conn_info->rx_skb->data;
    ...
}

For HCI connections only nci_hci_resp_received() sets rx_skb. However,
nci_hci_hcp_message_rx(), called from msg_rx_work, ends with
nci_req_complete(ndev, NCI_STATUS_OK) for commands and events too.

NCI control responses such as NFCEE_MODE_SET_RSP also complete whatever
request is pending, using a status supplied by the controller.

If no HCI response has arrived yet, rx_skb is NULL. For example, during
nci_hci_dev_session_init(), one unsolicited NFCEE_MODE_SET_RSP with status 0
can complete the open-pipe request, and a second can complete the request
sent by nci_hci_get_param().

If an earlier response was handed out through *skb and freed by the caller,
as nci_hci_create_pipe() does, rx_skb is dangling. Would the next false
completion then call skb_pull() on the freed skb and return it to a caller
that frees it again?

Could rx_skb be cleared before each request and when ownership is handed
over, and checked for NULL, with only a matching response completing the
request?

> +	skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
> +	skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);

[Severity: High]
This is a pre-existing issue, but are HCI responses being dropped before
nci_hci_data_received_cb() can add them to these queues?

HCI data packets go through nci_rx_data_packet()->nci_add_rx_data_frag()->
nci_data_exchange_complete(). Since commit 8265a626cc14 ("nfc: nci: fix
double completion race in nci_data_exchange_complete"), that function
returns before the callback if NCI_DATA_EXCHANGE is clear:

net/nfc/nci/data.c:nci_data_exchange_complete() {
    ...
	if (!test_and_clear_bit(NCI_DATA_EXCHANGE, &ndev->flags)) {
		kfree_skb(skb);
		return;
	}
    ...
}

The only place that sets the bit is the test_and_set_bit() in
nci_transceive(), for RF exchanges. nci_hci_send_cmd(), nci_hci_open_pipe(),
nci_hci_set_param() and nci_hci_get_param() all wait in nci_request()
without setting it.

Their responses would be freed here and the requests would time out. For
st-nci, nci_hci_dev_session_init() would fail at its first open-pipe request,
and secure element discovery would fail with it. Unsolicited HCP commands and
events would be dropped in the same way.

If an RF exchange is in flight, does an incoming HCI packet consume the bit
instead, so that the real RF response is discarded and its callback is never
called?

>  	kfree(ndev->hci_dev);

[Severity: High]
This isn't a bug introduced by this patch, but can hci_dev->conn_info point
to freed memory while hci_dev is still in use?

nci_core_conn_close_rsp_packet() frees the conn_info matching
ndev->cur_conn_id. It clears ndev->rf_conn_info on a match, but not
hci_dev->conn_info:

net/nfc/nci/rsp.c:nci_core_conn_close_rsp_packet() {
    ...
			list_del(&conn_info->list);
			if (conn_info == ndev->rf_conn_info)
				ndev->rf_conn_info = NULL;
			devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
			devm_kfree(&ndev->nfc_dev->dev, conn_info);
    ...
	nci_req_complete(ndev, status);
}

nci_rsp_packet() accepts a CORE_CONN_CLOSE_RSP even if no close was
requested, and nci_send_data() sets cur_conn_id to the HCI connection on
every HCI transmit. That seems to allow this sequence without a tight race:

nci_hci_get_param()
  conn_info = ndev->hci_dev->conn_info;
  nci_request() sends the request and waits

rx_work
  nci_core_conn_close_rsp_packet() with status OK
    frees conn_info
    nci_req_complete() completes the request with success

nci_hci_get_param()
  reads conn_info->rx_skb from freed memory

Later HCI calls would also load the stale hci_dev->conn_info, and the NULL
check in nci_hci_send_data() does not catch it.

msg_rx_work has the same exposure. nci_hci_send_data() reads
hci_dev->conn_info and nci_send_data() walks conn_info_list, with no lock
against rx_work, which runs on a different workqueue.

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227134418.612271-1-congnt264%40gmail.com
