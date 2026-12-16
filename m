Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436437;
	b=n5p1y9J9tOghf5y/xYqApKrbJg+wlEnP0MxnY5QValzn49j3Fp7DJae55C66WFVlptlb
	 3CsOpUDBIrszAwtsPrBh+QmrcVDWvezmJWmTvaJdaIiFHr73WNPNilUcH3obsS9+fwnw1
	 TcgbipGbZbI1euShXZh7BoHeoFr5LRDuf3ROSnizIpIbNvHb7QF46V6M6kofRTOPHlcz6
	 Ub3YnDfeljJ8dEXoqk+tEQsu4MPCDTMX/z4gY5Hm2gtF/nONYHOtd7kFAC5h3LBzfMgx0
	 zZQh3n4H840WgQPUSkz8ps4yAmQgk6ul43EU2zqr+FyEiXmUhXyD4UZPY75gXgxYMLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/BCtQi6C3PUnRcLyeUQJzllu+pDrDilBqMywZbE6y4A=;
	b=DjXXwERdEgMlK5qcHIVGpr+W1Li4ZLxgKS9nnuYWMzOeF1dC3oDluJ6oobeoMfPb6G3A
	 6gV2Iei2UFBi1qn9+uo9ZW+1NdLbHaBGEBfoA8WMhZ6x8KGliNbS0fLtezQRqYjHMeuCR
	 iJkwlt35a7YBCPz4qceCZy7MHBKbot2tFZK1nsoMJlC06Ve43wVdIiIlmhqpT0xfubS9i
	 KYJS0YT6DEogujEMCeNFSntJxvnH6BLDloNm8C5SxxpcaWB0ARA37iXGb2yyC7Tatu8Bc
	 h+Owxaz8NSDPHDOs9oapKvhcXyN7tX24FFWJyuSm9Yayfk3r8Ej3pMvSX2yxUBCZ3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAgnHZXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B876F606A320;
	Wed, 16 Dec 2026 15:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAgnHZXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623C91F00936;
	Wed, 16 Dec 2026 15:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436437;
	bh=/BCtQi6C3PUnRcLyeUQJzllu+pDrDilBqMywZbE6y4A=;
	h=From:To:Cc:Subject:Date;
	b=SAgnHZXLyeYZXp7YVN3a18oabDSVa0AgqHxilDFKb+efhEBBm3VWCzkQqm49fCzlk
	 fixqqaHDS1LoTtSJuJ3vWnxEdujROcYgP4c0UX04gkErVF0nPfM0HIqlyP18AMrbOA
	 DvZLKUoFQum79w3xbimeW59CLfHQJCHqgIr8Ich7oi/2uAQ5GfwbjlDx7QZ72XK+te
	 VYTCKgNIVlmacx3QkIFKZl64U/nZBzeocGoCuZ7MIYq81VgAzUv6rS9MhyWHrS3/Ah
	 rrKUBHzpTJFjyAIft6U/GYRG1uEGr87sFcMKqfn9EurGQiTKOFBVBklbcNM1u8eyF7
	 EoMAgCLRQ46CA==
From: Sasha Levin <sashal@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [PATCH] nfc: hci: report driver failures to the NFC core from a work item
Date: Wed, 16 Dec 2026 10:53:55 -0500
Message-ID: <20261216155355.896552-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An HCI NFC device can hang for good when the chip or its link reports a
failure while the device is in use. nfc_hci_failure() calls
nfc_driver_failure() with msg_tx_mutex held, and nfc_driver_failure()
ends in nfc_targets_found(), which takes the nfc device lock. The NFC
core holds that device lock across its operations (dev up, start and
stop poll, data exchange and the rest), and those take msg_tx_mutex to
queue HCI messages in nfc_hci_hcp_message_tx(). The two paths take the
locks in opposite order.

The failure side runs from msg_rx_work when an event from the chip
fails: an unknown event, a TARGET_DISCOVERED event with a bad status,
or a target discovery that fails, for example because the tag left the
field. If another task holds the device lock at that moment and is
about to send an HCI command, both tasks block. That task can be a
netlink request, the core's periodic presence check of an active
target, or the transmit work of an NFC raw socket. A command queued
under the device lock but not yet sent also never goes out, because
msg_tx_work then waits on msg_tx_mutex, so the caller waits forever in
nfc_hci_execute_cmd().

On SHDLC links (pn544, microread and st21nfca over I2C) the failure
also comes from llc_shdlc_sm_work() with the SHDLC state_mutex held,
on an I2C read or write error or on an allocation failure while
reassembling a received message. nfc_dev_up() and nfc_dev_down() hold
the device lock and take state_mutex through nfc_llc_start() and
nfc_llc_stop(), and nfc_dev_up() waits for that same work to bring the
link up, so dropping msg_tx_mutex alone is not enough there. lockdep
does not see any of this because device locks are not validated.

nfc_targets_found() documents that it must not be called from a context
that blocks other NFC operations. Keep deciding under msg_tx_mutex
whether a command is pending, and when none is, hand the notification
to a work item that calls nfc_driver_failure() without any HCI or LLC
lock held. Skip it once the device is shutting down, and cancel the
work in nfc_hci_unregister_device() before the nfc device is
unregistered.

Found with slockdep.

Fixes: 9eb334ac1709 ("NFC: nfc_driver_failure() implementation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/nfc/hci.h |  3 +++
 net/nfc/hci/core.c    | 22 ++++++++++++++++------
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/include/net/nfc/hci.h b/include/net/nfc/hci.h
index 86ed63e5d5334..76fa52bd67b3b 100644
--- a/include/net/nfc/hci.h
+++ b/include/net/nfc/hci.h
@@ -118,6 +118,9 @@ struct nfc_hci_dev {
 
 	struct sk_buff_head msg_rx_queue;
 
+	struct work_struct failure_work;
+	int failure_err;
+
 	const struct nfc_hci_ops *ops;
 
 	struct nfc_llc *llc;
diff --git a/net/nfc/hci/core.c b/net/nfc/hci/core.c
index ba6f0310ffd7c..b1c22fa39b1e2 100644
--- a/net/nfc/hci/core.c
+++ b/net/nfc/hci/core.c
@@ -831,18 +831,25 @@ static int hci_se_io(struct nfc_dev *nfc_dev, u32 se_idx,
 	return 0;
 }
 
+static void nfc_hci_failure_work(struct work_struct *work)
+{
+	struct nfc_hci_dev *hdev = container_of(work, struct nfc_hci_dev,
+						failure_work);
+
+	nfc_driver_failure(hdev->ndev, READ_ONCE(hdev->failure_err));
+}
+
 static void nfc_hci_failure(struct nfc_hci_dev *hdev, int err)
 {
 	mutex_lock(&hdev->msg_tx_mutex);
 
-	if (hdev->cmd_pending_msg == NULL) {
-		nfc_driver_failure(hdev->ndev, err);
-		goto exit;
+	if (hdev->cmd_pending_msg) {
+		__nfc_hci_cmd_completion(hdev, err, NULL);
+	} else if (!hdev->shutting_down) {
+		WRITE_ONCE(hdev->failure_err, err);
+		schedule_work(&hdev->failure_work);
 	}
 
-	__nfc_hci_cmd_completion(hdev, err, NULL);
-
-exit:
 	mutex_unlock(&hdev->msg_tx_mutex);
 }
 
@@ -1033,6 +1040,8 @@ int nfc_hci_register_device(struct nfc_hci_dev *hdev)
 
 	skb_queue_head_init(&hdev->msg_rx_queue);
 
+	INIT_WORK(&hdev->failure_work, nfc_hci_failure_work);
+
 	return nfc_register_device(hdev->ndev);
 }
 EXPORT_SYMBOL(nfc_hci_register_device);
@@ -1060,6 +1069,7 @@ void nfc_hci_unregister_device(struct nfc_hci_dev *hdev)
 	cancel_work_sync(&hdev->msg_tx_work);
 
 	cancel_work_sync(&hdev->msg_rx_work);
+	cancel_work_sync(&hdev->failure_work);
 
 	nfc_unregister_device(hdev->ndev);
 
-- 
2.53.0

