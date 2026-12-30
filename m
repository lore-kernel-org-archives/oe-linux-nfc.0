Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590271;
	b=xW/285rYPN9bcOIzsBltDqPm/TCoRpYhQqgCKlQrL6H9qZR7hv5T7Taz9o2BwLE+1Y/u
	 iqEHdkAZoK+yXrokuAJrDMzlERqcJFni5mDGRX6mCOg6+MXLtsTKbsVRKTPG67MyeZ2Aj
	 04DAhoG8CYl2BHC6rZEXL/bTy3XRY58b8uPSeaRl/8pZQE4iV2HUa1FvKipAaBLTmm4st
	 k7QZ1xtt6Za+isJzx9Qb2QxfZiidnfWQTI1xrxTfgXN2TOUVpYTu+FjxX5zUuyWJyDw1I
	 NlqgMGHflO+8QNH5wD/+Q+xgKS4792fPKskasRLHWUX56ZmpGVC6NR9CxE2aSyVtCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590271;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qc3oY1cyKdyWXbFiuCZP17FoD4V7PEe2Mde/0gGfdIE=;
	b=RhuhWot+ZQ2giPo0jG2OFo3Z9obJl4yBFT6ymMyb2x9hh/kRfk61dmSAsrEmQIVcGi1T
	 xqEWh9euonhB9MIy0B1AxVCVCtov/bsIuBdGyN+3eNWNqry9e05ZtWuOfZyLFyHiLlF/2
	 gZgVCZgB+/Kw1QMqYhkI+HlxU8v6VsCJfiyBjSzylzHYXgWaPBiFqErozSPsytFbwM1CK
	 FTDtA2jnuZUPIBQ0jweGgyx1V10BoHwTs/3JtOrDDd3cS4WRutl91UoA3Ca9zarWoai4d
	 HlpNZrnkbnvQ6hFzEpcB0rxBYJ4bQFIBHBdmZQ1KQHd7mjYzg72COeEy2Ky/NyCm51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFtfcCmN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B78A606A68F;
	Wed, 30 Dec 2026 00:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFtfcCmN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7931F000D9;
	Wed, 30 Dec 2026 00:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590271;
	bh=qc3oY1cyKdyWXbFiuCZP17FoD4V7PEe2Mde/0gGfdIE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AFtfcCmN1CSJGn9zfgDF7E4tanaRNPnZgb7DlA6kEi7VVhEReaJ3gcOlshc4un3DJ
	 g1/UND0hQYpXdcjOrJJVcuNjf/PN3lAdDk9XA5qhUha/kZi9ZPcpFkrk0j7MqYpUr6
	 DWn8GPfHCpOIKRcm0hg6yG5tkTs7s6QQUfcVClKXHQhKHV4rRLh644yyOrnp84lZkg
	 xqS22UhWA/VxTIZM+/3Nb5+RiPyMtMSP3Syem2pLzRyWTdff1TlbyYH8TwYwPG/ZSs
	 KOlclBHfihuTSf+YOcCnsAVSXfXWGOlekEOlMIiax7jYqlszPOQEjjpqj148ozlt0I
	 mlqaDSPMi3+kQ==
Subject:
 Re: [PATCH net 2/2] nfc: nci: clear hci_dev->conn_info on connection close
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 00:24:29 +0000
Message-ID: <179859026985.2435140.17022094945193130569@kernel.org>
In-Reply-To: <20261227082229.4072512-2-congnt264@gmail.com>
References: <20261227082229.4072512-2-congnt264@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 3 (4) · Medium: 1 (4) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the use-after-free on HCI operations
  after a connection close is still reachable through cached pointers.
- [High] The patch lets hci_dev->conn_info return to NULL at runtime, but
  st_nci_hci_network_init() in drivers/nfc/st-nci/se.c is not updated…
- [High] conn_info has no lock, RCU protection or reference count, so the
  plain NULL store added by this patch narrows the use-after-free window…
- [Medium] nfc: nci: skb leak and false OK status in
  nci_hci_resp_received()
- [Low] The commit message describes the use-after-free as a consequence
  of closing a connection, but omits the condition needed to hit it in…
- [Low] nfc: nci: Fixes trailer cites wrong introducing commit

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but HCI responses
  received as NCI data packets are dropped before they reach…
- [High] This problem wasn't introduced by this patch, but
  nci_nfcc_loopback() in net/nfc/nci/core.c has the same lifetime bug on…
- [High] This problem wasn't introduced by this patch, but
  nci_hci_deallocate() in net/nfc/nci/hci.c frees hci_dev without…
- [High] This problem wasn't introduced by this patch, but
  nci_hci_send_cmd(), nci_hci_set_param() and nci_hci_get_param() assume…
- [Medium] This problem wasn't introduced by this patch, but
  nci_core_conn_create_rsp_packet() records a new connection as the HCI…
- [Medium] This problem wasn't introduced by this patch, but HCI response
  skbs stored in conn_info->rx_skb are leaked on several paths in…
- [Medium] This problem wasn't introduced by this patch, but the driver
  keeps its logical connection records across an NFCC reset or power-…
- [Medium] This problem wasn't introduced by this patch, but
  nci_core_conn_create_rsp_packet() publishes conn_info before it is…

--

nfc: nci: clear hci_dev->conn_info on connection close

This commit clears ndev->hci_dev->conn_info in
nci_core_conn_close_rsp_packet() when the connection being closed is the HCI
connection. Previously only ndev->rf_conn_info was cleared, leaving a
dangling pointer for later HCI operations.

> nci_core_conn_create_rsp_packet() stores a pointer to conn_info in
> ndev->hci_dev->conn_info when cur_params.id matches hci_dev->nfcee_id.
> When nci_core_conn_close_rsp_packet() frees conn_info, it clears
> ndev->rf_conn_info but leaves ndev->hci_dev->conn_info dangling,
> causing a use-after-free on subsequent HCI operations.

[Severity: Low]
This isn't a code bug, but could the commit message state what is needed to
trigger the use-after-free in the current tree?

nci_core_conn_close() is only called from drivers/nfc/fdp/fdp.c, which does
not use the nci_hci_* helpers. Those helpers are only used by
drivers/nfc/st-nci, which never calls nci_core_conn_close().

The described failure therefore seems to need an NFCC that sends a
CORE_CONN_CLOSE_RSP the host never requested. nci_rsp_packet() accepts it
because it dispatches on the opcode without matching an outstanding command.

> diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
> index 845d00a3d402e..45cab70489bda 100644
> --- a/net/nfc/nci/rsp.c
> +++ b/net/nfc/nci/rsp.c
> @@ -376,6 +376,8 @@ static void nci_core_conn_close_rsp_packet(struct nci_dev *ndev,
>  			list_del(&conn_info->list);
>  			if (conn_info == ndev->rf_conn_info)
>  				ndev->rf_conn_info = NULL;
> +			if (ndev->hci_dev && conn_info == ndev->hci_dev->conn_info)

[Severity: Low]
This isn't a code bug, but does this Fixes tag point to the right
commit?

Commit 4aeee6871e8c ("NFC: nci: Add dynamic logical connections
support") only added struct nci_conn_info and ndev->conn_info_list for
the static RF connection. Neither ndev->hci_dev, hci_dev->conn_info nor
nci_core_conn_close_rsp_packet() existed at that point.

The dangling pointer appears to come from commit 15d4a8da0e44 ("NFC:
nci: Move logical connection structure allocation"). That commit added
the hci_dev->conn_info assignment in nci_core_conn_create_rsp_packet().
It also added the list_del() and devm_kfree() of conn_info in
nci_core_conn_close_rsp_packet(), without clearing hci_dev->conn_info.

The wrong tag has no runtime effect, but it can misdirect stable
backports. Should it reference 15d4a8da0e44 instead?

[Severity: Medium]
This is a pre-existing issue, but can hci_dev->conn_info point to a
connection that is not the HCI connection?

nci_core_conn_create_rsp_packet() in net/nfc/nci/rsp.c binds it by ID alone,
without checking cur_dest_type or the NFCEE protocol:

		if (ndev->cur_params.id == ndev->hci_dev->nfcee_id)
			ndev->hci_dev->conn_info = conn_info;

nci_core_conn_create() sets cur_params.id to 0 when there are no parameters
or when params->length is 0. nfcee_id is also 0 until an NFCEE_DISCOVER_NTF
arrives.

fdp_nci_create_conn() in drivers/nfc/fdp/fdp.c passes param.length = 0x00, so
the firmware patch connection matches. A loopback connection created before
NFCEE discovery would match as well.

The fdp driver issues no HCI commands, so the effect there is limited to
incorrect state. Should the comparison also check the destination type and
protocol?

[Severity: Medium]
This is a pre-existing issue, but is conn_info published too early in
nci_core_conn_create_rsp_packet() in net/nfc/nci/rsp.c?

		list_add(&conn_info->list, &ndev->conn_info_list);

		if (ndev->cur_params.id == ndev->hci_dev->nfcee_id)
			ndev->hci_dev->conn_info = conn_info;

		conn_info->conn_id = rsp->conn_id;
		conn_info->max_pkt_payload_len = rsp->max_ctrl_pkt_payload_len;
		atomic_set(&conn_info->credits_cnt, rsp->credits_cnt);

A lockless reader running between the list_add() and the last two assignments
would see a zero payload limit and zero credits. With max_pkt_payload_len at
0, nci_queue_tx_data_frags() computes frag_len as 0 and its loop makes no
progress until the field is set.

I have not confirmed that a reader can be active in this window. Possible
candidates are the st_nci_se_wt_timeout() timer or nci_hci_msg_rx_work() left
over from an earlier session. Normal users wait for nci_req_complete() at the
end of the handler.

Could the fields be filled in before the object is published?

> +				ndev->hci_dev->conn_info = NULL;

[Severity: Medium]
Does clearing this pointer expose a broken error path in
nci_hci_resp_received() in net/nfc/nci/hci.c?

	conn_info = ndev->hci_dev->conn_info;
	if (!conn_info)
		goto exit;

	conn_info->rx_skb = skb;

exit:
	nci_req_complete(ndev, NCI_STATUS_OK);

When conn_info is NULL, the skb is neither stored nor freed, so every
such response leaks it.

The pending request is also completed with NCI_STATUS_OK although no
response was saved. A caller such as nci_hci_send_cmd(),
nci_hci_set_param() or nci_hci_get_param() that is still waiting with a
cached conn_info would take that as success and dereference a NULL or
stale conn_info->rx_skb.

Before this patch, hci_dev->conn_info was never set back to NULL after
nci_hci_dev_session_init() installed nci_hci_data_received_cb(), so this
branch was not reachable in practice.

Reaching it now takes an unusual sequence:

- an older HCI connection stays on conn_info_list with the callback
  installed,
- a second connection overwrites hci_dev->conn_info and is then closed,
- an HCP response arrives on the older connection while
  NCI_DATA_EXCHANGE is set.

That needs a privileged user or a misbehaving NFCC.

nci_nfcc_loopback_cb() in net/nfc/nci/core.c completes the request with
NCI_STATUS_REJECTED when it cannot find its connection. Should
nci_hci_resp_received() do the same here, and also free the skb?

[Severity: High]
Can this assignment lead to a NULL pointer dereference in
st_nci_hci_network_init() in drivers/nfc/st-nci/se.c?

That function checks hci_dev->conn_info once, runs the sleeping
nci_hci_dev_session_init() exchange, and then reads the pointer again without
a new check:

	if (test_bit(ST_NCI_FACTORY_MODE, &info->flags))
		r = nci_nfcee_mode_set(ndev,
				       ndev->hci_dev->conn_info->dest_params->id,
				       NCI_NFCEE_DISABLE);
	else
		r = nci_nfcee_mode_set(ndev,
				       ndev->hci_dev->conn_info->dest_params->id,
				       NCI_NFCEE_ENABLE);

The session init exchanges leave cur_conn_id set to the HCI connection. If
the NFCC queues a CORE_CONN_CLOSE_RSP with status OK right behind its final
HCI response, nci_rx_work() can process both before the requester reads
conn_info.

Before this patch the same sequence read freed memory, and now it would oops.

At this commit the path is masked by a separate problem, described further
down, where nci_data_exchange_complete() drops HCI responses. It opens again
once that is fixed, or on trees without commit 8265a626cc14 ("nfc: nci: fix
double completion race in nci_data_exchange_complete").

Could this use the nfcee_id already saved in spec_params.id, or re-check
conn_info?

[Severity: High]
Is a plain store enough here, given that readers on other contexts may
already hold the old pointer?

conn_info has no lock, RCU protection or reference count, and it is freed
right after this store. The missing synchronization predates the patch, but
it leaves the use-after-free on HCI operations reachable.

One example is nci_hci_send_data() in net/nfc/nci/hci.c, which checks the
pointer once and keeps using its local copy for every fragment:

process context                       rx_wq
nci_hci_send_data()
  conn_info = ndev->hci_dev->conn_info
  nci_send_data()  [first fragment]
                                      nci_core_conn_close_rsp_packet()
                                        hci_dev->conn_info = NULL
                                        devm_kfree(conn_info)
  reads conn_info->max_pkt_payload_len
  reads conn_info->conn_id

Another is nci_tx_work() in net/nfc/nci/core.c, which runs on tx_wq and holds
conn_info across nci_send_frame():

	while (atomic_read(&conn_info->credits_cnt)) {
		...
		nci_send_frame(ndev, skb);
		...
	}

nci_get_conn_info_by_conn_id() also walks conn_info_list without a lock, so
it can race with the list_del() above. nci_hci_dev_session_init() checks the
pointer and then writes data_exchange_cb through it.

Both examples need an NFCC that sends an unexpected close response.

st_nci_se_wt_timeout() reaches nci_hci_send_data() from a timer callback, so
a mutex would not cover every reader. Would a spinlock, or RCU or refcounting
with a deferred free, work here?

[Severity: Medium]
This is a pre-existing issue, but should hci_dev->conn_info and
conn_info_list also be cleaned up when the NFCC is reset or powered down?

nci_close_device() in net/nfc/nci/core.c and nci_core_reset_rsp_packet() in
net/nfc/nci/rsp.c leave both untouched, so entries with old connection IDs
and credit counts survive a device down/up cycle.

On the next bring-up, st-nci reaches nci_core_conn_create() again through
discover_se. nci_core_conn_create_rsp_packet() then allocates another
conn_info and dest_params and overwrites hci_dev->conn_info. The old objects
stay on the list and in devres until the nfc device is released.

If that create fails, hci_dev->conn_info still points to the old connection.
The NULL checks in net/nfc/nci/hci.c then pass, and data is sent on an ID the
NFCC no longer has.

nci_nfcc_loopback() can also find a stale loopback entry this way and skip
creating a new connection.

>  			devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
>  			devm_kfree(&ndev->nfc_dev->dev, conn_info);

[Severity: High]
Can the use-after-free still be reached through pointers cached before this
free?

nci_hci_send_cmd(), nci_hci_set_param() and nci_hci_get_param() in
net/nfc/nci/hci.c all copy hci_dev->conn_info into a local variable, sleep in
nci_request(), and then dereference the local copy:

	r = nci_request(ndev, nci_hci_send_data_req, &data,
			msecs_to_jiffies(NCI_DATA_TIMEOUT));
	if (r == NCI_STATUS_OK) {
		message = (struct nci_hcp_message *)conn_info->rx_skb->data;

Suppose the NFCC answers the in-flight HCI command with a CORE_CONN_CLOSE_RSP
carrying status OK:

nci_hci_send_cmd()
  conn_info = ndev->hci_dev->conn_info
  nci_request()
    nci_hci_send_data() -> nci_send_data()
      ndev->cur_conn_id = conn_id

nci_rx_work() -> nci_rsp_packet()
  nci_core_conn_close_rsp_packet()
    hci_dev->conn_info = NULL
    devm_kfree(conn_info)
    nci_req_complete(ndev, NCI_STATUS_OK)

nci_hci_send_cmd()
  reads conn_info->rx_skb from the freed object

Setting hci_dev->conn_info to NULL does not affect the local copy. The free
always comes before the wakeup in the same handler, so this does not depend
on a narrow race. It does need a malicious or malfunctioning NFCC.

skb_pull() then writes through the resulting pointer, and nci_hci_send_cmd()
and nci_hci_get_param() may hand it back to a caller that frees it.

Would it work to track the pending close ID separately and ignore unmatched
close responses, or to give conn_info proper lifetime protection?

[Severity: High]
This is a pre-existing issue, but does nci_nfcc_loopback() in
net/nfc/nci/core.c have the same lifetime problem without going through
hci_dev->conn_info?

	ndev->cur_conn_id = conn_id;
	r = nci_request(ndev, nci_send_data_req, &loopback_data,
			msecs_to_jiffies(NCI_DATA_TIMEOUT));
	if (r == NCI_STATUS_OK && resp)
		*resp = conn_info->rx_skb;

If a CORE_CONN_CLOSE_RSP with status OK arrives during the wait, this handler
frees the loopback conn_info and completes the request with success. *resp is
then loaded from freed memory.

st_nci_loopback() in drivers/nfc/st-nci/vendor_cmds.c goes on to read
skb->len and skb->data through that pointer and calls kfree_skb() on it.

[Severity: High]
This is a pre-existing issue, but is conn_info->rx_skb always valid when
nci_request() returns success in the HCI helpers?

nci_hci_send_cmd(), nci_hci_set_param() and nci_hci_get_param() in
net/nfc/nci/hci.c assume it holds a fresh response. However,
nci_req_complete() only checks that a request is pending, so any NCI response
with status OK, such as CORE_SET_CONFIG_RSP, completes the HCI request
without updating rx_skb.

If no HCP response has arrived on the connection yet, rx_skb is still NULL
and this line in nci_hci_get_param() would oops:

		message = (struct nci_hcp_message *)conn_info->rx_skb->data;

This can happen during st-nci session init if the NFCC answers both the open
pipe request and the following nci_hci_get_param() with unrelated OK
responses.

If an earlier response did arrive, rx_skb may be stale. nci_hci_create_pipe()
frees the skb returned by nci_hci_send_cmd(), but conn_info->rx_skb is never
reset. A later command completed by an unrelated response would then read and
pull the freed skb, and may return it to be freed again.

The stale case is currently limited because nci_data_exchange_complete()
drops most HCI responses.

[Severity: High]
This is a pre-existing issue, but can HCI responses reach
nci_hci_data_received_cb() at all outside an RF data exchange?

nci_data_exchange_complete() in net/nfc/nci/data.c drops the skb and skips
the callback when NCI_DATA_EXCHANGE is clear:

	if (!test_and_clear_bit(NCI_DATA_EXCHANGE, &ndev->flags)) {
		kfree_skb(skb);
		return;
	}

Only nci_transceive() sets that bit. The HCI send path,
nci_hci_send_data()->nci_send_data(), never does.

nci_hci_send_cmd(), nci_hci_set_param(), nci_hci_get_param() and
nci_hci_open_pipe() would then time out instead of being completed by their
real responses. On st-nci this makes session init and secure element
discovery fail. nci_nfcc_loopback() looks affected in the same way.

The early return came from commit 8265a626cc14 ("nfc: nci: fix double
completion race in nci_data_exchange_complete"). Before that commit the
callback was invoked regardless of the bit.

[Severity: Medium]
This is a pre-existing issue, but does freeing conn_info here also leak the
skb in conn_info->rx_skb?

nci_hci_resp_received() in net/nfc/nci/hci.c stores the response skb there,
and several paths in that file never free it:

- nci_hci_set_param() parses the response, calls skb_pull() and returns
  without freeing it.

- nci_hci_send_cmd() and nci_hci_get_param() only hand it over under this
  condition, so it is dropped on an HCI error or a NULL skb argument:

		if (!r && skb)
			*skb = conn_info->rx_skb;

  nci_hci_clear_all_pipes() and nci_hci_delete_pipe() both pass NULL.

- nci_hci_resp_received() exits without freeing the skb it was given when
  hci_dev->conn_info is NULL.

The next response overwrites rx_skb and the last reference is lost. At this
commit the leak is limited further because nci_data_exchange_complete() drops
most HCI responses.

[Severity: High]
This is a pre-existing issue, but can nci_hci_msg_rx_work() run after hci_dev
has been freed on device removal?

nci_hci_data_received_cb() in net/nfc/nci/hci.c queues the work on the system
workqueue:

		skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
		schedule_work(&ndev->hci_dev->msg_rx_work);

nci_unregister_device() only destroys cmd_wq, rx_wq and tx_wq. After that,
nci_free_device() calls nci_hci_deallocate(), which is a bare kfree():

void nci_hci_deallocate(struct nci_dev *ndev)
{
	kfree(ndev->hci_dev);
}

If the work is still pending or running at that point, it dereferences freed
hci_dev and ndev memory. Any skbs left on msg_rx_queue or rx_hcp_frags are
leaked too.

The HCI core in net/nfc/hci/core.c calls cancel_work_sync() on its own
msg_rx_work and purges both queues. Should nci_hci_deallocate() do the same?

>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227082229.4072512-1-congnt264%40gmail.com
