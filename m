Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785315;
	b=NUir0gjv+pPvNkBZ/hODWTTBkQlHhffVTBnXIo5gNxWIrWYGf73u28gp4ujOLfeCumY6
	 PX6uuI0Hgbmd6Tx7f9eT59v5uGBO9wef/9OH4g4GDuj95ZVu18d6nqbEsj6AcJQjNwq3n
	 NNqC6N3v1S4/SlRNvqR6hiGk19MeFlmRtHbEfUQ+c/0Om9I60SAkBp5V6aJlB4CwzpNZW
	 kgECJpQrHBbZ6gqGse7vP2pvmgU8/UabKq5QROMBDiF9YWMMx2EPiZdobEszaPmefJt/9
	 Z3ekvtfZ9f3Yfv3EoIwOPRENjW4a3+nTMayI5nZRVq4a8s00S6U8pHmbpm4M+Bt/u5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785315;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7u9rJtYyUGBPmIw+HS35/5Ob3FA38BdhC6MDfGKwhiM=;
	b=SyQlfT4C9IjDsIRj1yyKLCDYQWRO8+Mf7bf9jJzeEh+DCblB4QvbLx1nbsihw5C3Mfsx
	 vJjop4h+86p7c4kOZBqkikbqs9GDmqKpn+PG4qfTeNDYZ26OORsJrNnmJ/iJ4hseFa9cP
	 nw1mAfYHERofiFA2Ht6rN8S+H2QUwwum/WKq4QnVl+6p6eswRtn8ECLJph038EBvDDF0X
	 LAuYBD+WSUhTIhM0GNsf6M6l0h1BMjGh3kpvupPmqrl3IAfd3gmwwe3tjaM40ImV/ZljN
	 1h2GuqGIrLP1meZh0OELrD0baOFGQi0X0LuKynx5R/hT7t7SlX00pVJWfxWpbu0Da8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDiEcRKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08C6606A31A;
	Sun, 20 Dec 2026 16:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDiEcRKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553641F000D9;
	Sun, 20 Dec 2026 16:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785314;
	bh=7u9rJtYyUGBPmIw+HS35/5Ob3FA38BdhC6MDfGKwhiM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kDiEcRKFaVXhN6roWaqmoxQhyvmTomzi+G1q51rHZbOiUfTa5yUlcQci04bQOFZb4
	 O/4Do2xHvfM9aPPMviAwAAal/G75OOKqsvxjR4Y5as5fdXHlpR7tSde7pJIaCAfIqP
	 DQ4SwJSLvQi4loCRwArY9ZSjJZZYWceKmrbyAVs1CYKcpoWPZki6ZIfPtdFHmFq+wA
	 HjQvYlLd2MwP/s9SHcd7pzHKmbfjxHKNrXXEuIsYKSio/8xqquaOYCS39YV17jq3Xh
	 OfhZePEeXxDbHxva1eh/DQHpNqalwnPcvmXptaP9//m6RdpHyAljt/bhWb/DBKER91
	 XNnhvY+szpnNA==
Subject:
 Re: [PATCH] nfc: hci: report driver failures to the NFC core from a work item
From: netdev-bot+sashiko@kernel.org
To: sashal@kernel.org
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org
Date: Sun, 20 Dec 2026 16:48:33 +0000
Message-ID: <179778531384.3147.14816343748499465403@kernel.org>
In-Reply-To: <20261216155355.896552-1-sashal@kernel.org>
References: <20261216155355.896552-1-sashal@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch defers nfc_driver_failure() to failure_work, and
  nothing ties the deferred failure to the poll it came from.

--

nfc: hci: report driver failures to the NFC core from a work item

This patch moves the nfc_driver_failure() call in nfc_hci_failure() into a
new failure_work item, so nfc_targets_found() no longer runs with
msg_tx_mutex or the SHDLC state_mutex held. The work is skipped once the
device is shutting down. It is cancelled in nfc_hci_unregister_device().

> diff --git a/net/nfc/hci/core.c b/net/nfc/hci/core.c
> index ba6f0310ffd7c..b1c22fa39b1e2 100644
> --- a/net/nfc/hci/core.c
> +++ b/net/nfc/hci/core.c
> @@ -831,18 +831,25 @@ static int hci_se_io(struct nfc_dev *nfc_dev, u32 se_idx,
>  	return 0;
>  }
>  
> +static void nfc_hci_failure_work(struct work_struct *work)
> +{
> +	struct nfc_hci_dev *hdev = container_of(work, struct nfc_hci_dev,
> +						failure_work);
> +
> +	nfc_driver_failure(hdev->ndev, READ_ONCE(hdev->failure_err));
> +}
> +
>  static void nfc_hci_failure(struct nfc_hci_dev *hdev, int err)
>  {
>  	mutex_lock(&hdev->msg_tx_mutex);
>  
> -	if (hdev->cmd_pending_msg == NULL) {
> -		nfc_driver_failure(hdev->ndev, err);
> -		goto exit;
> +	if (hdev->cmd_pending_msg) {
> +		__nfc_hci_cmd_completion(hdev, err, NULL);
> +	} else if (!hdev->shutting_down) {
> +		WRITE_ONCE(hdev->failure_err, err);
> +		schedule_work(&hdev->failure_work);
>  	}

[Severity: Medium]
Can a deferred failure end a later poll that it doesn't belong to?

Nothing records which poll or power session the queued failure came from.
failure_work is only cancelled in nfc_hci_unregister_device().
hci_stop_poll(), hci_start_poll() and hci_dev_down() don't cancel or flush
it. When the work runs, the only check is dev->polling:

net/nfc/core.c:nfc_targets_found() {
    ...
	device_lock(&dev->dev);

	if (dev->polling == false) {
		device_unlock(&dev->dev);
		return 0;
	}

	dev->polling = false;
    ...
}

The window seems to open in the very case this patch fixes. Suppose
nfc_stop_poll() holds device_lock when the failure is raised:

msg_rx_work                        netlink
                                   nfc_stop_poll()
                                     device_lock()
nfc_hci_failure()
  schedule_work(failure_work)
failure_work
  nfc_driver_failure()
    nfc_targets_found()
      device_lock() <blocks>
                                     dev->polling = false
                                     device_unlock()
                                   nfc_start_poll()
                                     device_lock()
                                     hci_start_poll()
                                       EVT_READER_REQUESTED
                                     dev->polling = true
                                     device_unlock()
      dev->polling = false
      TARGETS_FOUND, 0 targets

The mutex allows lock stealing, so nfc_start_poll() can take device_lock
before the woken worker does.

The same thing can happen in two other ways:

- A failure queued while idle wins the race against start_poll. Examples
  are the default case in nfc_hci_event_received() and a failed target
  discovery.
- An SHDLC failure from llc_shdlc_sm_work() is queued before a
  dev_down/dev_up cycle.

Before this patch, a failure raised while idle saw polling == false and did
nothing. There was already a smaller window between the HCI send in
hci_start_poll() and device_unlock(). The deferral now lets failures from
earlier polls or sessions apply too.

In the stale case, userspace gets a zero-target NFC_EVENT_TARGETS_FOUND for
a healthy poll. ops->stop_poll is never called, so the reader gate keeps
polling. A later nfc_stop_poll() then fails here:

net/nfc/core.c:nfc_stop_poll() {
    ...
	if (!dev->polling) {
		rc = -EINVAL;
		goto error;
	}
    ...
}

So EVT_END_OPERATION is never sent. The polling check in
nfc_targets_found() also drops any EVT_TARGET_DISCOVERED that arrives in
this state, even though the chip has activated the target.

Should the queued failure be tied to the poll or power session it was
raised for, so a stale one is ignored once that poll has ended?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216155355.896552-1-sashal%40kernel.org
