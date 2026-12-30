Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590270;
	b=kj953RyS7Ro0eUlqZuJ6kHXNWfQuYvF8OKtvkTI20Ve2I8s+lEO8SgN9tnX6nrA6gt8f
	 Y40XDjP3BnLojMo8BAAaCr4M52TZphpm2jciEeB1IwnG5CodcHDKX+/sUoEdXnhIfT8ws
	 FJZAM5mB7PrQqHuC5Nr8yR+qXonlwz/rQ27MInwX5Oh/Uxinf+FwuNn04jLwFu4F9FKIl
	 CrLTkPUgvUA6f7MHkTupMRigQrkSMn/CFWow9k87XrVAb68ru7LbkDFnpkraybBtGvx9C
	 H4moT6pVK0nVAp/rV1470w15QYta5erWSnpRQil2HBcEiofVEUqAixm/fG1ItyASB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590270;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Bb+8UivPuVAmwgK8yoobWLWLlbeRO09RzIcnDcJWT5c=;
	b=XzhQCa4jb0VhqqdEYCnCM/Yz+6uI6mq5UcdPd+xx0qkHCRpee/MUrtahfq0HXZhcMdYY
	 JjGJobXP8FkwnWeWvxVqm3N+M+Au3pPgI5t9qkHgIPKCcekQ6kVQzAThM/QsQoROhG2X/
	 gshgBpbbZjYoZ3JlmjJ7grw9JhDhBv7ri6xc7+AA+JJQEMTbFUbYN8Z8+sfKekzz9wYXu
	 8C7pC5r8pnnhxwplW3fxQUW/jTKNTHssZkinZJEkRFxeQIk0wgKIaZ9rZ7xVUCWuvg+NB
	 c9ZgCljmyvEwLDZ6K6ZceMjzAoQVcG9ngXF0A+MuT+2Dc5GGsTmXaTsfFLj0zQbFSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq8ewMTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5F6606A31F;
	Wed, 30 Dec 2026 00:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq8ewMTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19141F000DA;
	Wed, 30 Dec 2026 00:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590269;
	bh=Bb+8UivPuVAmwgK8yoobWLWLlbeRO09RzIcnDcJWT5c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dq8ewMTuhF9w36aDPjSfJt28+3TNiFp+psv2v1bWBdoAj9SiiGDK912mBNHU0BP52
	 T56Dp2ji5qTpEgKeQJrIGkbxwXHVyNCA1dz/OPW2khid4IpWjwGpMLklSqduHuTf0c
	 VD8785YqpUysKpNCwqWK+KkiizzvJduOAVIs7199HoQ2HFBNjRauyjAKAXBgIs7sQv
	 2+fhueHq2xhSjsfKZjbzuf7VgOG/V1Dey2cx3NYHA8GA9bL+MK8wfkFp5vgqsMVdsX
	 7BzCbQ6d3ZvvpZcqzjopgCzWIjZ26zzc+gBr6AtFVxthHwScG0G6aFk1ao9UtSTgOz
	 i9hvBHJZPr2Wg==
Subject: Re: [PATCH net 1/2] nfc: nci: validate payload length in core
 response handlers
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 00:24:28 +0000
Message-ID: <179859026847.2435140.3572804867177510136@kernel.org>
In-Reply-To: <20261227082229.4072512-1-congnt264@gmail.com>
References: <20261227082229.4072512-1-congnt264@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 (3) · High: 0 (1) · Medium: 1 (3) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch says it validates the payload length, but both new
  checks use skb_headlen(skb), not the payload length declared in the…
- [Low] The commit message overstates the CORE_RESET_RSP defect.
- [Low] nfc: nci: wrong Fixes trailer for
  nci_core_conn_create_rsp_packet()

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but an
  unsolicited CORE_CONN_CLOSE_RSP with status OK causes a use-after-free.
- [Critical] This problem wasn't introduced by this patch, but
  ndev->conn_info_list and the conn_info objects have no lock, RCU or…
- [Critical] This problem wasn't introduced by this patch, but NCI
  responses are processed without checking that they match the…
- [High] This problem wasn't introduced by this patch, but
  nci_core_conn_create_rsp_packet() accepts max_ctrl_pkt_payload_len ==…
- [Medium] This problem wasn't introduced by this patch, but
  nci_core_reset_rsp_packet() does nothing for a 1-byte CORE_RESET_RSP…
- [Medium] This problem wasn't introduced by this patch, but
  nci_core_conn_create_rsp_packet() allocates a new conn_info and…
- [Medium] This problem wasn't introduced by this patch, but
  nci_req_complete() does an unlocked check-then-act on ndev->req_status…

--

nfc: nci: validate payload length in core response handlers

This commit adds skb_headlen() checks to nci_core_reset_rsp_packet() and
nci_core_conn_create_rsp_packet() so that truncated responses are not read
past the end of the received data. Truncated responses now complete the
pending request with NCI_STATUS_SYNTAX_ERROR.

> - nci_core_reset_rsp_packet() reads the 3-byte struct
>   nci_core_reset_rsp whenever skb->len != 1 (e.g. skb->len == 2),
>   reading uninitialized memory past the payload.
> - nci_core_conn_create_rsp_packet() casts skb->data to the 4-byte
>   struct nci_core_conn_create_rsp when status == NCI_STATUS_OK without
>   checking skb_headlen(skb) < sizeof(*rsp).

[ ... ]

> Verified with KMSAN over /dev/virtual_nci: a truncated 2-byte
> CORE_RESET_RSP triggers BUG: KMSAN: uninit-value before the fix and
> fails cleanly with -EPROTO after.

[Severity: Low]
This isn't a bug in the code, but does this overstate the CORE_RESET_RSP
problem?

nci_valid_size() in net/nfc/nci/core.c already rejects zero-length responses,
so for linear skbs the new check in nci_core_reset_rsp_packet() can only fire
at skb->len == 2. At that length, status and nci_ver are both inside the
payload.

The only byte read past the payload is config_status, and its only use is as a
debug argument:

net/nfc/nci/rsp.c:nci_core_reset_rsp_packet() {
    ...
	pr_debug("nci_ver 0x%x, config_status 0x%x\n",
		 rsp->nci_ver, rsp->config_status);
    ...
}

If so, the KMSAN report can only come from this handler when that pr_debug()
is enabled through dynamic debug or DEBUG. Could the changelog state the debug
configuration and include the splat?

For nci_core_conn_create_rsp_packet(), the message notes the missing check but
not its effect, which is that bytes from outside the payload were stored in
conn_id, max_pkt_payload_len and credits_cnt. It also doesn't report a test of
that path. Could the impact be described as well?

> diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
> index 02024c94237f3..845d00a3d402e 100644
> --- a/net/nfc/nci/rsp.c
> +++ b/net/nfc/nci/rsp.c
> @@ -34,6 +34,10 @@ static void nci_core_reset_rsp_packet(struct nci_dev *ndev,
>  
>  	/* Handle NCI 1.x ver */
>  	if (skb->len != 1) {

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but what
completes the request when nci_core_reset_rsp_packet() in net/nfc/nci/rsp.c
receives a 1-byte CORE_RESET_RSP with an error status?

Every nci_req_complete() call in this handler is inside the skb->len != 1
branch. If an NCI 2.x controller rejects the reset and sends no
CORE_RESET_NTF, __nci_request() waits for the full NCI_RESET_TIMEOUT and
returns -ETIMEDOUT instead of the error matching the received status.

If a notification does arrive, nci_core_reset_ntf_packet() in
net/nfc/nci/ntf.c completes the request with NCI_STATUS_OK, and the earlier
failure is lost.

nci_rf_disc_select_rsp_packet() also defers success to a notification, but
completes immediately on failure:

	if (status != NCI_STATUS_OK)
		nci_req_complete(ndev, status);

Would the same handling work here?

> +		if (skb_headlen(skb) < sizeof(*rsp)) {

[Severity: Medium]
Should this check, and the matching one in nci_core_conn_create_rsp_packet(),
use the payload length declared in the NCI header (plen) rather than
skb_headlen(skb)?

nci_valid_size() in net/nfc/nci/core.c only rejects frames shorter than the
header plus plen:

	if (skb->len < hdr_size ||
	    skb->len < hdr_size + nci_plen(skb->data)) {
		return false;
	}

nci_rsp_packet() then strips the header with skb_pull() but doesn't trim the
skb to plen. Transports such as virtual_ncidev_write() and
nfcmrvl_bulk_complete() pass up the raw length without comparing it to plen.

With plen=1, status OK and trailing bytes after the payload, can the following
happen?

- CORE_CONN_CREATE_RSP with 3 trailing bytes passes the new check, and
  max_ctrl_pkt_payload_len, credits_cnt and conn_id are taken from outside the
  declared payload.

- CORE_RESET_RSP with 2 or more trailing bytes takes the NCI 1.x path, sets
  nci_ver from a trailing byte and completes before CORE_RESET_NTF arrives.

- CORE_RESET_RSP with exactly 1 trailing byte used to complete with OK. It now
  fails with NCI_STATUS_SYNTAX_ERROR, so nci_open_device() fails.

The trailing bytes are inside the skb, so this is misparsing rather than an
out-of-bounds or uninitialized read.

Would trimming the skb to NCI_CTRL_HDR_SIZE + plen before dispatch make both
the skb->len != 1 test and the new checks correct?

> +			nci_req_complete(ndev, NCI_STATUS_SYNTAX_ERROR);

[Severity: Medium]
This isn't a bug introduced by this patch, but the two new error paths also
reach nci_req_complete() in net/nfc/nci/core.c, which does an unlocked
check-then-act on ndev->req_status and ndev->req_result:

	if (ndev->req_status == NCI_REQ_PEND) {
		ndev->req_result = result;
		ndev->req_status = NCI_REQ_DONE;
		complete(&ndev->req_completion);
	}

Can a completion be lost in __nci_request()?

	ndev->req_status = NCI_REQ_PEND;

	reinit_completion(&ndev->req_completion);

If a late response is handled between those two statements, the request is
marked NCI_REQ_DONE and its completion is then wiped. The real response is
ignored and the waiter times out.

Responses are also not matched to the pending command, so a stale or
unsolicited response can complete an unrelated request.

Finally, nci_close_device() calls nci_req_cancel() before taking req_lock. Can
that interleave with nci_req_complete() and mix one path's status with the
other's result?

> +			return;
> +		}
>  		if (rsp->status == NCI_STATUS_OK) {
>  			ndev->nci_ver = rsp->nci_ver;
>  			pr_debug("nci_ver 0x%x, config_status 0x%x\n",
> @@ -311,6 +315,10 @@ static void nci_core_conn_create_rsp_packet(struct nci_dev *ndev,
>  	pr_debug("status 0x%x\n", status);
>  
>  	if (status == NCI_STATUS_OK) {
> +		if (skb_headlen(skb) < sizeof(*rsp)) {
> +			status = NCI_STATUS_SYNTAX_ERROR;
> +			goto exit;
> +		}
>  		rsp = (struct nci_core_conn_create_rsp *)skb->data;

[Severity: Low]
This isn't a bug in the code, but does the second Fixes: tag point to the
right commit for the nci_core_conn_create_rsp_packet() change?

The changelog cites 4aeee6871e8c ("NFC: nci: Add dynamic logical
connections support"), but in net/nfc/nci/rsp.c that commit only touched
nci_rf_disc_rsp_packet(), to track the static RF connection. It neither
added nor modified nci_core_conn_create_rsp_packet().

That handler was introduced by 736bb9577407 ("NFC: nci: Support logical
connections management"), which already cast skb->data to struct
nci_core_conn_create_rsp and read conn_id, max_ctrl_pkt_payload_len and
the credits field without checking the payload length.

Stable maintainers and backport tooling use this tag to decide which
trees need the fix, so it should name the commit that added the unchecked
read. Should the second tag be this instead?

Fixes: 736bb9577407 ("NFC: nci: Support logical connections management")

The first tag, 6a2968aaf50c, looks correct for
nci_core_reset_rsp_packet().

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but should
nci_core_conn_create_rsp_packet() in net/nfc/nci/rsp.c also reject a
well-formed response with max_ctrl_pkt_payload_len == 0?

The value is stored without validation:

	conn_info->max_pkt_payload_len = rsp->max_ctrl_pkt_payload_len;

A later nci_send_data() on that connection with a non-empty skb calls
nci_queue_tx_data_frags():

net/nfc/nci/data.c:nci_queue_tx_data_frags() {
    ...
	while (total_len) {
		frag_len =
			min_t(int, total_len, conn_info->max_pkt_payload_len);
    ...
		total_len -= frag_len;
    ...
}

With max_pkt_payload_len == 0, frag_len is always 0 and total_len never
decreases. Does each iteration then allocate and queue another GFP_ATOMIC skb
until allocation fails?

nci_hci_send_data() in net/nfc/nci/hci.c has a related problem. When
max_pkt_payload_len is 0 or 1, this unsigned subtraction wraps and all the
data is treated as the last fragment:

	if (i + conn_info->max_pkt_payload_len -
	    (skb->len + 1) >= data_len) {

No later patch in the series changes this.

>  
>  		conn_info = devm_kzalloc_obj(&ndev->nfc_dev->dev, *conn_info);

[Severity: Medium]
This isn't a bug introduced by this patch, but can these conn_info and
dest_params allocations accumulate until the nfc device is released?

nci_core_conn_create_rsp_packet() in net/nfc/nci/rsp.c allocates both and
links a new entry for every CORE_CONN_CREATE_RSP with status OK:

	list_add(&conn_info->list, &ndev->conn_info_list);

It doesn't check for a pending create request or for an existing entry with
the same conn_id.

nci_close_device() doesn't release these entries, and nci_unregister_device()
only unlinks them, leaving the devm memory in place.

st_nci_hci_network_init() in drivers/nfc/st-nci/se.c also creates a connection
on each SE discovery, with no matching close in that path.

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but what
protects ndev->conn_info_list and the conn_info objects on it? There doesn't
appear to be a lock, RCU or a refcount.

nci_rx_work() and nci_tx_work() run on separate workqueues. If a
CORE_CONN_CLOSE_RSP with status OK arrives while data is being sent, is this
use-after-free possible?

CPU0 (tx_wq)
nci_tx_work()
   conn_info = nci_get_conn_info_by_conn_id(ndev, ndev->cur_conn_id);
   while (atomic_read(&conn_info->credits_cnt)) {

CPU1 (rx_wq)
nci_rx_work()
   nci_rsp_packet()
      nci_core_conn_close_rsp_packet()
         list_del(&conn_info->list);
         devm_kfree(&ndev->nfc_dev->dev, conn_info);

CPU0
      atomic_dec(&conn_info->credits_cnt);

nci_core_conn_create_rsp_packet() also publishes conn_info before it is fully
initialized. It is added to the list, and possibly stored in
hci_dev->conn_info, before these assignments:

	conn_info->max_pkt_payload_len = rsp->max_ctrl_pkt_payload_len;
	atomic_set(&conn_info->credits_cnt, rsp->credits_cnt);

Can a concurrent reader see zeroed values there?

The later patch in the series adds no locking, so this remains at the end of
the series.

[Severity: Critical]
This isn't a bug introduced by this patch, but can an unsolicited
CORE_CONN_CLOSE_RSP with status OK cause a use-after-free of the conn_info
created here?

nci_core_conn_close_rsp_packet() in net/nfc/nci/rsp.c doesn't check that a
close command is outstanding. It frees the nci_conn_info for
ndev->cur_conn_id, then completes whatever request is pending:

	devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
	devm_kfree(&ndev->nfc_dev->dev, conn_info);
    ...
	nci_req_complete(ndev, status);

nci_hci_send_cmd() caches conn_info before sleeping in nci_request() and uses
it after the wakeup:

net/nfc/nci/hci.c:nci_hci_send_cmd() {
    ...
	conn_info = ndev->hci_dev->conn_info;
    ...
	r = nci_request(ndev, nci_hci_send_data_req, &data,
			msecs_to_jiffies(NCI_DATA_TIMEOUT));
	if (r == NCI_STATUS_OK) {
		message = (struct nci_hcp_message *)conn_info->rx_skb->data;
    ...
		skb_pull(conn_info->rx_skb, NCI_HCI_HCP_MESSAGE_HEADER_LEN);
    ...
}

The free happens before the wakeup, so no race window is needed.

nci_hci_set_param() and nci_hci_get_param() follow the same pattern, and
nci_nfcc_loopback() in net/nfc/nci/core.c also reads conn_info->rx_skb after
the wait.

The later patch "nfc: nci: clear hci_dev->conn_info on connection close" fixes
part of this by clearing the dangling ndev->hci_dev->conn_info pointer for
later lookups. It doesn't cover the conn_info pointers already cached across
nci_request(), so the use-after-free appears to remain at the end of the
series.

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but should
responses be matched against the outstanding command before they are processed?

nci_req_complete() in net/nfc/nci/core.c only checks that some request is
pending. While nci_hci_send_cmd() in net/nfc/nci/hci.c waits in nci_request(),
an unrelated response with status OK, such as CORE_SET_CONFIG_RSP, completes
the HCI request although no HCI data arrived.

nci_hci_send_cmd() then dereferences conn_info->rx_skb unconditionally:

	message = (struct nci_hcp_message *)conn_info->rx_skb->data;

If no HCI response has been received yet, is rx_skb NULL here?

On later exchanges, rx_skb can point to an skb the previous caller already
freed, because it is never cleared after being handed out. For example,
st_nci_hci_load_session() in drivers/nfc/st-nci/se.c calls nci_hci_send_cmd()
in a loop and does this after each success:

	kfree_skb(skb_pipe_info);

If the next iteration is completed by an unrelated response, does skb_pull()
write to the freed skb, which is then returned to the caller and freed again?

nci_hci_hcp_message_rx() also completes the pending request with NCI_STATUS_OK
after HCI commands and events, without setting rx_skb.

Separately, repeated CORE_CONN_CREATE_RSP packets grow conn_info_list without
bound. New entries go to the list head, so they can shadow existing conn_ids.

No later patch in the series changes this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227082229.4072512-1-congnt264%40gmail.com
