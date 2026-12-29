Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570000;
	b=woe4Ej8eOY6inDGVeo63e2Z8qUTYAT1ZvWgmJiRN6SeVoK12M/GwINydmhH1hzQ4okWS
	 7R9IVv/ZEzE7BZHE3+LJnwNooDiHOen49oAKyf2bawc2CNnGDRC1X5sHmhF26xSQW6kAU
	 Yn7x5p2f9A++Wkwl8Hj+Guoy7IxrCb82iQ5Ng48mPj+auoZwXxdahR+2bPHmU5o73NIFj
	 WIN8eURHXnjOhBWM7Nd15vr2M2s/4Opa2LeH4psQLeh607CZMQgwEFZhoUFIqgi9/cu6n
	 aCvLo0d9aABlDAOlGlV0uoojEBDpLiCDpPqcfdPgUMocIbBv9eKyQ3kUVpU9yt4fhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570000;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ys2d9XP2NYqm+M5TVUXizooUwx+g64+mD61iern+gig=;
	b=zh3iWzXoiHh/CFJWI9gcVOaGaYF/wd27hVg3csjAsmy+FH9Sl3zqUnt5O9L+KRIA08+7
	 m/fZYqebEyUT+r0pbeZT/RGmIk/nype9g+tVXUSX9HSqY8ff7QIqz+QxmsJCcUyo28Vxv
	 RMNh8Emc9y/wg1MiMsuz9oJxvcMM2htLSDUF4RhOFuEj7IxS1+UApk+xiOnAZVlMOScQw
	 OMvNg4RsuzoqnJSXZNc94ebZ2nobyVRuHbOSc/4Q5xQVn+cWCFPQ03ydnr6SjqePhi4mB
	 ru+l0oKZq+r4q15sTh12KvoGMIhk86vjyZgNYeFwPY/uVQIEbEJMzIyfMkpttJIeZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJ4EywUh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF13606A68B;
	Tue, 29 Dec 2026 18:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJ4EywUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2731F000D9;
	Tue, 29 Dec 2026 18:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798569999;
	bh=Ys2d9XP2NYqm+M5TVUXizooUwx+g64+mD61iern+gig=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZJ4EywUhAK+hYgK669r9YPAeKFyAUvCYNJLS7og3O6kSUvCW0ApJe5Py8dpxJ+eOI
	 f6yg2Sc0zz6DSp4/IBcu0ooymc6HnexxE2HtwTZ4y1dRUCDCky/IF3FkfIrm/cd83z
	 eLTbM0cz0VTo9HyxB0RJLP6xmvO/snIqjUFxfynBz7CMB2RCUbMHoCQgjfE8AHzsgs
	 4JAR3aSUETavTi6Cts+nPJamm5THVtQR0mBU9CuoEmiVcB+pNBR2AKPkZWMLfM96N7
	 hodhndti19QuOQU4FMGFI9t7wSrOD+QM4MyQXBaNrngAWg86YbwR5pLY1MjHVlyvt4
	 niY26CVSSxhnA==
Subject: Re: [PATCH net 2/3] nfc: nci: purge rx_hcp_frags on reassembly
 allocation failure
From: netdev-bot+sashiko@kernel.org
To: congnt264@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 18:46:38 +0000
Message-ID: <179856999880.2435140.12845514386045665839@kernel.org>
In-Reply-To: <20261227134418.612271-2-congnt264@gmail.com>
References: <20261227134418.612271-2-congnt264@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (2) · Medium: 0 (4) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  nci_core_conn_close_rsp_packet() (net/nfc/nci/rsp.c:357-376) frees the…
- [High] This problem wasn't introduced by this patch, but it determines
  whether the patched branch can run at all.
- [High] This problem wasn't introduced by this patch, but
  nci_req_complete() completes whatever request is pending, with no lock…
- [Medium] This problem wasn't introduced by this patch, but
  nfc_hci_recv_from_llc() in net/nfc/hci/core.c has the same defect.
- [Medium] This problem wasn't introduced by this patch, but
  nci_hci_data_received_cb() leaks the skb it is given when err is non-…
- [Medium] This problem wasn't introduced by this patch, but HCI response
  skbs stored in conn_info->rx_skb are leaked whenever the requester…
- [Medium] This problem wasn't introduced by this patch, but HCI event
  skbs are leaked when the driver handler does not consume them.
- [Low] This problem wasn't introduced by this patch, but the -ENOMEM
  passed to nci_req_complete() on the patched branch…

--

nfc: nci: purge rx_hcp_frags on reassembly allocation failure

This commit purges ndev->hci_dev->rx_hcp_frags in nci_hci_data_received_cb()
when nfc_alloc_recv_skb() fails for the reassembled HCP message. Before this
change, the queued fragments stayed on the list and were prepended to the
next HCP message.

> diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
> index 98fcb4b919100..57fac07c6d9af 100644
> --- a/net/nfc/nci/hci.c
> +++ b/net/nfc/nci/hci.c
> @@ -464,6 +464,7 @@ void nci_hci_data_received_cb(void *context,
>  		hcp_skb = nfc_alloc_recv_skb(NCI_HCI_HCP_PACKET_HEADER_LEN +
>  					     msg_len, GFP_KERNEL);
>  		if (!hcp_skb) {
> +			skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);

[Severity: High]
Can rx_hcp_frags still be left populated through the other exits? The commit
message says the aim is to avoid fragments being "prepended to the next HCP
message", but two earlier returns in nci_hci_data_received_cb() keep any
fragments that are already queued:

net/nfc/nci/hci.c:nci_hci_data_received_cb() {
    ...
	if (err) {
		nci_req_complete(ndev, err);
		return;
	}

	if (!pskb_may_pull(skb, NCI_HCI_HCP_PACKET_HEADER_LEN)) {
		kfree_skb(skb);
		return;
	}
    ...
}

With a non-final fragment queued, the err branch can be reached on the HCI
connection from:

  - nci_add_rx_data_frag() in net/nfc/nci/data.c, with -ENOMEM when
    skb_cow_head() fails. This is also a reassembly allocation failure.
  - nci_core_conn_intf_error_ntf_packet() in net/nfc/nci/ntf.c, with -EIO.
  - nci_rx_work() in net/nfc/nci/core.c, with -ETIMEDOUT when cur_conn_id is
    the HCI connection.

The next complete message then finds skb_queue_len() != 0 and is merged behind
the stale payload, so its type and instruction are parsed from old data.

nci_close_device() and nci_hci_dev_session_init() don't reset the queue
either, so stale fragments survive a device down/up cycle. The later commit
"nfc: nci: cancel msg_rx_work and purge queues on HCI teardown" only adds
purges in nci_unregister_device() and nci_hci_deallocate().

Would it make sense to also purge on the early returns, and at close or
session init?

[Severity: High]
This isn't a bug introduced by this patch, but can this branch be reached
without an unrelated RF transceive pending?

nci_data_exchange_complete() only invokes the connection callback when the
device-wide NCI_DATA_EXCHANGE bit is set:

net/nfc/nci/data.c:nci_data_exchange_complete() {
    ...
	if (!test_and_clear_bit(NCI_DATA_EXCHANGE, &ndev->flags)) {
		kfree_skb(skb);
		return;
	}
    ...
}

The only place that sets the bit is nci_transceive() in net/nfc/nci/core.c,
for the static RF connection. The HCI transmit path, nci_hci_send_data() ->
nci_send_data(), never sets it.

With no transceive pending, it looks like every HCI response, event and
fragment is freed before nci_hci_data_received_cb() runs, and requests such as
the one in nci_hci_open_pipe() time out.

With a transceive pending, the HCI packet stops data_timer and clears the
transceive's bit. The real RF response is then dropped and the transceive
callback never runs. For rawsock, that skips the sock_put() in
rawsock_data_exchange_complete().

Multi-fragment reassembly would need a separate pending transceive for each
fragment. The commit message doesn't mention this dependency.

The check appears to come from commit 8265a626cc14 ("nfc: nci: fix double
completion race in nci_data_exchange_complete"). Should it apply only to the
RF connection?

[Severity: Medium]
This is a pre-existing issue, but does nfc_hci_recv_from_llc() need the same
purge? It also queues the final fragment before an allocation that can fail:

net/nfc/hci/core.c:nfc_hci_recv_from_llc() {
    ...
		skb_queue_tail(&hdev->rx_hcp_frags, skb);
    ...
		if (hcp_skb == NULL) {
			nfc_hci_failure(hdev, -ENOMEM);
			return;
		}
    ...
}

nfc_hci_failure() doesn't touch rx_hcp_frags, so when nfc_alloc_recv_skb()
fails the fragments stay queued and are prepended to the next HCP message.

Could a companion patch add skb_queue_purge(&hdev->rx_hcp_frags) there?

>  			nci_req_complete(ndev, -ENOMEM);

[Severity: Low]
This is a pre-existing issue, but does the waiter ever see -ENOMEM here?

__nci_request() in net/nfc/nci/core.c converts the stored result:

	case NCI_REQ_DONE:
		rc = nci_to_errno(ndev->req_result);
		break;

nci_to_errno() takes a __u8 NCI status code, so -ENOMEM is truncated to 0xf4,
matches no known status and is returned as -ENOSYS.

The negative errno values passed from the err branch at the top of
nci_hci_data_received_cb() go through the same conversion.

[Severity: High]
This isn't a bug introduced by this patch, but how does nci_req_complete()
know that the pending request is the one being completed? It takes no lock and
completes whatever is pending:

net/nfc/nci/core.c:nci_req_complete() {
	if (ndev->req_status == NCI_REQ_PEND) {
		ndev->req_result = result;
		ndev->req_status = NCI_REQ_DONE;
		complete(&ndev->req_completion);
	}
}

In this branch, a pending request fails with -ENOMEM even if the lost message
was an event or a command.

The opposite case looks worse. nci_hci_send_cmd(), nci_hci_set_param() and
nci_hci_get_param() treat NCI_STATUS_OK as proof that a response was stored:

	if (r == NCI_STATUS_OK) {
		message = (struct nci_hcp_message *)conn_info->rx_skb->data;

Unrelated completions with an OK status can come from:

  - nci_core_set_config_rsp_packet() in net/nfc/nci/rsp.c, for an unsolicited
    response.
  - nci_rf_deactivate_ntf_packet() in net/nfc/nci/ntf.c.
  - the unconditional nci_req_complete() at the end of
    nci_hci_hcp_message_rx(), which runs for every HCP type and is a second
    completion for responses.

rx_skb is NULL until the first HCI response arrives. If the controller answers
the open-pipe request and then the nci_hci_get_param() request in
nci_hci_dev_session_init() with CORE_SET_CONFIG_RSP status 0, can
nci_hci_get_param() dereference a NULL rx_skb?

Nothing in hci.c clears rx_skb after nci_hci_create_pipe() or
nci_hci_dev_session_init() frees the skb. Can a later unmatched OK completion
also lead to a use of the freed skb?

[Severity: Critical]
This is a pre-existing issue, but can ndev->hci_dev->conn_info be left
pointing to freed memory?

nci_core_conn_close_rsp_packet() frees the conn_info for cur_conn_id and only
clears the cached RF pointer:

net/nfc/nci/rsp.c:nci_core_conn_close_rsp_packet() {
    ...
		if (conn_info) {
			list_del(&conn_info->list);
			if (conn_info == ndev->rf_conn_info)
				ndev->rf_conn_info = NULL;
			devm_kfree(&ndev->nfc_dev->dev, conn_info->dest_params);
			devm_kfree(&ndev->nfc_dev->dev, conn_info);
		}
	}
	nci_req_complete(ndev, status);
}

nci_send_data() sets cur_conn_id to the HCI connection when an HCI request is
sent, and nci_rsp_packet() doesn't check that a close command is outstanding.

If the controller sends an unsolicited CORE_CONN_CLOSE_RSP with status OK
while an HCI request is pending, the HCI conn_info is freed and the request
completes with success. The waiting nci_hci_send_cmd(), nci_hci_set_param() or
nci_hci_get_param() then reads conn_info->rx_skb from the freed object.

Later HCI calls also pass their !conn_info check with the dangling pointer.

Should hci_dev->conn_info be cleared here in the same way as rf_conn_info?
Clearing it alone wouldn't cover a waiter that already loaded the pointer.

[Severity: Medium]
This is a pre-existing issue, but does nci_hci_data_received_cb() leak the
incoming skb when err is non-zero?

nci_add_rx_data_frag() in net/nfc/nci/data.c can forward a valid skb together
with an error:

	if (status) {
		err = status;
		goto exit;
	}

nci_data_exchange_complete() passes both to the callback and doesn't free the
skb afterwards. The err branch in nci_hci_data_received_cb() then returns
without calling kfree_skb(skb).

This can happen when target_active_prot is MIFARE, JEWEL, FELICA or ISO15693
and a transceive is pending. nci_rx_data_packet() then takes the last payload
byte as a status without checking conn_id, so a non-zero last byte in an HCI
packet is treated as an error.

Since kfree_skb(NULL) is safe, could the err branch free skb unconditionally?

[Severity: Medium]
This isn't a bug introduced by this patch, but who frees the response skb
stored in conn_info->rx_skb?

nci_hci_resp_received() in net/nfc/nci/hci.c overwrites the pointer without
freeing the previous response:

	conn_info->rx_skb = skb;

Several requesters never free the response or hand it to their caller:

  - nci_hci_set_param() parses it but doesn't free it.
  - nci_hci_open_pipe() ignores it.
  - nci_hci_send_cmd() and nci_hci_get_param() only pass it on when
    (!r && skb), so it is lost on an HCI error or when the caller passes NULL,
    as nci_hci_clear_all_pipes() and nci_hci_delete_pipe() do.

Does each of these leak one skb per delivered response?

[Severity: Medium]
This is a pre-existing issue, but are HCI event skbs leaked when the driver
handler doesn't consume them?

nci_hci_hcp_message_rx() hands the skb to nci_hci_event_received() and never
frees it. For a hot-plug event on the st-nci admin gate, the call chain is:

nci_hci_msg_rx_work()
  nci_hci_hcp_message_rx()
    nci_hci_event_received()
      st_nci_hci_event_received()
        st_nci_hci_admin_event_received()

Nothing on that path calls kfree_skb().

Other paths in drivers/nfc/st-nci/se.c look similar:

  - st_nci_hci_event_received() has no default case for unknown gates and
    ignores the return values of its sub-handlers.
  - st_nci_hci_apdu_reader_event_received() and
    st_nci_hci_connectivity_event_received() return 1 for unknown events
    without freeing the skb.
  - st_nci_hci_connectivity_event_received() also returns -EPROTO and -ENOMEM
    without freeing it, although its comment says the skb is consumed for
    return values <= 0.

nci_hci_event_received() also drops the skb if ops->hci_event_received is
NULL, though no in-tree driver appears to reach that case.

>  			return;
>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227134418.612271-1-congnt264%40gmail.com
