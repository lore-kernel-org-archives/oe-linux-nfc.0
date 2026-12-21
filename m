Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859262;
	b=z3B9r7s2UWqucs+XmeEZ0YIrQDOdedpP6uwqzxiFwDNEnr8TFETt3SaxuZukTCgS4pOx
	 fLYNLi5Seu5oYYe7x0HYC7xVZoobT0xE1cEAQ5iwFUUsEWsUQGWIwtgEK4LWCytfiHQyB
	 a1dWc+n4ha57F4VH83iDSRdLYYj7J4xlz9atoIPNtLcWd/DgVVPjpMAlxxZFgSYI7ZL4w
	 mADdcJq/SHngrh/EtponLRkdXVrb5pWSCnq2HegCsJvjt2oFD+H0Gw9xloHXYJN5YYa0v
	 kGQOCQ3pnSEBIJBEwtO/xrNncS4BYNxSgUuBZT94xznrlISyGP1GDf8e9tI+on1IkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Broig7l8bmLKDEvFCr2mWRHeHsF9n9hAPrwJ9dscoA0=;
	b=0rMgUOXmXlyJHK4ByVvObrC3NCk44rxI9JZ8KUvMMM83tMDgluBDvxrRFqRpQl4FzIva
	 0nHf7KnfAmxH+MJpXyPjQAPjGGEyR1S6XS1Qcf5q4HviQABGfVXhnYdwefAVlK2VNSBzu
	 tZr7SnfXLjAt0rrjELrQtfiS4J95XVZzo5dbjxcOUU5uP8lCpteAO7nB4jEzGbEvyAoNg
	 oz8nt/YhT/XSrmT8fmG0vX0/cGV9wFZhayTW1pvdlVd5W70U7bMw5VrJDWtxYiqsIIycH
	 4mL4hLQScXbu6l5ebbA+p6ewdzQaWAs+mTQh4yC9BdQM2hEaw3fJQZKRTQEVp6YuSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGVZe579;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9775606A31A;
	Mon, 21 Dec 2026 13:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGVZe579
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971871F000DB;
	Mon, 21 Dec 2026 13:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859261;
	bh=Broig7l8bmLKDEvFCr2mWRHeHsF9n9hAPrwJ9dscoA0=;
	h=From:To:Cc:Subject:Date;
	b=OGVZe579hZUHEEvrLgxdLelZePr/N9SiV+k1mDoa30oU02GQuHTSZOfJ2QxckWx7Q
	 ikCewQB0oaCiOV6X/LLncXlk6XybBWdKlbwQpzgh7baR5bWL5GvnTeLPJbIA/CskrT
	 pOPDnL+rjXkzVIUc8BJbkArRyYSf0LQH+agityXzSbn1sBZPSLWH9JhsRKHA6WikgO
	 HW6AaRJyVfSfKPm8J4WDzBdlYNeHniPPIpsqbNl3kE9hv+9LacfuqPSNPvKvGdkXwf
	 Z4JCWhnX7tNM3EHZpog9lSIsPMayELvndikq46GL3H15/vdYclc0opszoq6c14pikS
	 q58/eGZJ3EwIg==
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
Subject: [PATCH net v2] nfc: hci: report driver failures to the NFC core from a work item
Date: Mon, 21 Dec 2026 08:20:59 -0500
Message-ID: <20261221132059.1885946-1-sashal@kernel.org>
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

nfc_hci_failure() calls nfc_driver_failure(), which takes the nfc device
lock, with msg_tx_mutex held, and on SHDLC links also with the SHDLC
state_mutex held. The NFC core holds the device lock across its
operations, and those take these mutexes, so a failure reported by the
chip or its link while the device is in use can hang the device for good.

Report the failure from a work item that holds no HCI or LLC lock.
nfc_start_poll() now numbers polls, the failure records the current
number when it is queued, and nfc_driver_failure() ends the poll only if
no poll has been started since then. It also sends the TARGETS_FOUND
event, which clears the poll's netlink owner, before it releases the
device lock, so that a poll started right after keeps its owner.

Found with slockdep, a static lock-order checker, and confirmed by
reading the code; lockdep cannot see it because device locks are not
validated. It was not reproduced at runtime. The fix was only build
tested, not on hardware or with selftests.

Fixes: 9eb334ac1709 ("NFC: nfc_driver_failure() implementation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- nfc_start_poll() numbers polls, and the deferred failure ends the poll
  only if no poll has been started since the failure was queued.
- The failure's TARGETS_FOUND event, which clears the netlink poll
  owner, is sent before the device lock is released, so a poll started
  right after keeps its owner.
- nfc_driver_failure() takes the poll number instead of the unused err
  and is no longer inline.
- Shorter commit message, with how the bug was found and tested.

v1: https://lore.kernel.org/all/20261216155355.896552-1-sashal@kernel.org/

 include/net/nfc/hci.h |  3 +++
 include/net/nfc/nfc.h |  3 ++-
 net/nfc/core.c        | 17 +++++++++++++++--
 net/nfc/hci/core.c    | 23 +++++++++++++++++------
 4 files changed, 37 insertions(+), 9 deletions(-)

diff --git a/include/net/nfc/hci.h b/include/net/nfc/hci.h
index 86ed63e5d5334..e05e4461a9047 100644
--- a/include/net/nfc/hci.h
+++ b/include/net/nfc/hci.h
@@ -118,6 +118,9 @@ struct nfc_hci_dev {
 
 	struct sk_buff_head msg_rx_queue;
 
+	struct work_struct failure_work;
+	u32 failure_poll_gen;
+
 	const struct nfc_hci_ops *ops;
 
 	struct nfc_llc *llc;
diff --git a/include/net/nfc/nfc.h b/include/net/nfc/nfc.h
index bcafab5c53e51..09f14267db0e9 100644
--- a/include/net/nfc/nfc.h
+++ b/include/net/nfc/nfc.h
@@ -175,6 +175,7 @@ struct nfc_dev {
 	bool fw_download_in_progress;
 	u8 rf_mode;
 	bool polling;
+	u32 poll_gen;
 	struct nfc_target *active_target;
 	bool dep_link_up;
 	struct nfc_genl_data genl_data;
@@ -291,7 +292,7 @@ int nfc_tm_activated(struct nfc_dev *dev, u32 protocol, u8 comm_mode,
 int nfc_tm_deactivated(struct nfc_dev *dev);
 int nfc_tm_data_received(struct nfc_dev *dev, struct sk_buff *skb);
 
-void nfc_driver_failure(struct nfc_dev *dev, int err);
+void nfc_driver_failure(struct nfc_dev *dev, u32 poll_gen);
 
 int nfc_se_transaction(struct nfc_dev *dev, u8 se_idx,
 		       struct nfc_evt_transaction *evt_transaction);
diff --git a/net/nfc/core.c b/net/nfc/core.c
index f521669293f05..87bcebed609e8 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -222,6 +222,8 @@ int nfc_start_poll(struct nfc_dev *dev, u32 im_protocols, u32 tm_protocols)
 		goto error;
 	}
 
+	WRITE_ONCE(dev->poll_gen, dev->poll_gen + 1);
+
 	rc = dev->ops->start_poll(dev, im_protocols, tm_protocols);
 	if (!rc) {
 		dev->polling = true;
@@ -861,9 +863,20 @@ int nfc_target_lost(struct nfc_dev *dev, u32 target_idx)
 }
 EXPORT_SYMBOL(nfc_target_lost);
 
-inline void nfc_driver_failure(struct nfc_dev *dev, int err)
+void nfc_driver_failure(struct nfc_dev *dev, u32 poll_gen)
 {
-	nfc_targets_found(dev, NULL, 0);
+	device_lock(&dev->dev);
+
+	if (dev->polling && dev->poll_gen == poll_gen) {
+		dev->polling = false;
+		dev->targets_generation++;
+		kfree(dev->targets);
+		dev->targets = NULL;
+		dev->n_targets = 0;
+		nfc_genl_targets_found(dev);
+	}
+
+	device_unlock(&dev->dev);
 }
 EXPORT_SYMBOL(nfc_driver_failure);
 
diff --git a/net/nfc/hci/core.c b/net/nfc/hci/core.c
index ba6f0310ffd7c..81fa8e44948e8 100644
--- a/net/nfc/hci/core.c
+++ b/net/nfc/hci/core.c
@@ -831,18 +831,26 @@ static int hci_se_io(struct nfc_dev *nfc_dev, u32 se_idx,
 	return 0;
 }
 
+static void nfc_hci_failure_work(struct work_struct *work)
+{
+	struct nfc_hci_dev *hdev = container_of(work, struct nfc_hci_dev,
+						failure_work);
+
+	nfc_driver_failure(hdev->ndev, READ_ONCE(hdev->failure_poll_gen));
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
+		WRITE_ONCE(hdev->failure_poll_gen,
+			   READ_ONCE(hdev->ndev->poll_gen));
+		schedule_work(&hdev->failure_work);
 	}
 
-	__nfc_hci_cmd_completion(hdev, err, NULL);
-
-exit:
 	mutex_unlock(&hdev->msg_tx_mutex);
 }
 
@@ -1033,6 +1041,8 @@ int nfc_hci_register_device(struct nfc_hci_dev *hdev)
 
 	skb_queue_head_init(&hdev->msg_rx_queue);
 
+	INIT_WORK(&hdev->failure_work, nfc_hci_failure_work);
+
 	return nfc_register_device(hdev->ndev);
 }
 EXPORT_SYMBOL(nfc_hci_register_device);
@@ -1060,6 +1070,7 @@ void nfc_hci_unregister_device(struct nfc_hci_dev *hdev)
 	cancel_work_sync(&hdev->msg_tx_work);
 
 	cancel_work_sync(&hdev->msg_rx_work);
+	cancel_work_sync(&hdev->failure_work);
 
 	nfc_unregister_device(hdev->ndev);
 
-- 
2.53.0

