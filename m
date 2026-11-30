Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043773;
	b=QiKUK+cX4GvCX3mIq3ri/u5sVFKYdNiamg3uqMX28dCECCqcayUxcLpncvhbfPEvuEWh
	 TG0A8pjIx2swH8vNaQ5iMktfMoXv7az6KEiD4oKReOtauIOC/J0b9nT8dAQd3WVEEtH4q
	 ad5Ttey9qdicegmTKV2CXrEJjVJo4ep3YIzcOapojKwCXIxS1wdcTgkhtUO2Fwr2lDW0C
	 stxIFONpLv+tNh9lzJPih8MIJT5ppGs67JqrIrOFQY2XljhN80OWJZTNEXrb+lpLkbfrf
	 Rivso5N6jtNh5LRmv9ffcMi4yT+33n7+Le6BeOQdGlDEJbyf1a/4G6D9GkIUkPyUKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qd3/MjPPhOSmwpnsRn8mpgT6fHJRZgAsiZqTVVWW7zU=;
	b=wx2QouVoRUXmrXkD/KQ96GxCBU4N5yuvEtzZ3GQKHg/w+jJxDZGJfl3MmNN0wrsVojHc
	 VfBdVF8bBizMDdgeY2iRz+nBrCXH7vkyCAHXKAHNIkpEzm3+fW1xEURtT3v/N2/lRem6A
	 1c4hv1voHwWypT7QuZR56w5M7ut+F0xWHKRWIT72J1PZ0oRrMsREdrtz7qfAB65cQt70x
	 qf0W5fpGHk5u/0bA5vdpPKBG/m0bo2EOa0HSfs9GkqlmQN72v443fFmbEBeB1+oLDKmNP
	 Sh+0y6kyWEfrt5eju5knaxwjVc5VxKQr+MI+dVXRi/RXZz/76wbaA+F24RcmE9nvmHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=exGZ5HBy;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7088606A33F
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 13:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7088606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=exGZ5HBy
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so15454479eec.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 05:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796043772; x=1796648572; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qd3/MjPPhOSmwpnsRn8mpgT6fHJRZgAsiZqTVVWW7zU=;
        b=exGZ5HBy1dMSZISjzCPoMkTqad1FIgJpK3mSGoYtxRzrdWtP9pw81tJ9tK6KWQt9oH
         XC9ePm8dkmN5kktpkV7p6iZKTpBo79mhwVTHM13QUgnBYg11xYxyDEVM93eUg1BUlqIQ
         4RzrSYTFyNtDu4LN641MyF50feODbfVUJoU6/lP7C0M89nKXDGjwibbSlOZ36/JzVtsN
         gF+D/g778joiIza3rC+wiwQmIZhRvItirsigk5TPHvB0y1TyV+wbwUemgdDIbNAfmik8
         xon8B/b2opc3Cz50VTgEDrCTDw8UH3+PdfVhlDZC7MCtuHR3eNoK+8F8ixzuTV23YiNi
         gVIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043772; x=1796648572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qd3/MjPPhOSmwpnsRn8mpgT6fHJRZgAsiZqTVVWW7zU=;
        b=h7/T3NsDDorjAwFe9zz7qJryp0AKRq53uHCHQLZNqiULfTP9rpDIWJAz18P8Cbkh4c
         szSx65Ga6rl3MsmCvXr62IaWd5DQrMxUd3j9DN+Z/CNH7plDhRlEwRHJPvXkrj3N7+nQ
         92o6tNd8wkXUBojgssxG/k3N8ObB4YNMVwL2kNXHeiwExscelaBb6J571VkDt17BwICo
         34ZjGSxAWFEyIp2PfGFCzYw7f3AgPCcRAKhqsvsf76+8Pp7q3RYlNGzNvEXV9EsbrxPR
         m0IncXdSwYuk2Q27oz01OMdrH04EwNnLABNkfmz9t7DwPNFzZ1+YvR9fLs0yQDOcxUHI
         ar8w==
X-Forwarded-Encrypted: i=1; AL+hErHnULky3T5xcvT2jrZEPiq0fITljwqAF8Npalv7nhfiE3HnKkNrGJMzXzChKyBHhPsB4sx10oAKmwQpiB8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/EiJbUq9eXiIBzYJAotgDHVE9uDdklphVZHXkHDXVgOEEogm8N
	4h4suuw43YtQ5+G3IhzTVZ9kt2/Wh3MNrW9xo/ntvgb84rh89+kuWWXpH8NHs/fauzs=
X-Gm-Gg: AZFdTZcvWMlQFRjHBUIxadxvx51M0Jdqw6gtwENDZrcMzxMzrQ4z03pKRkt+dVv5i0c
	OFr+aZdub6m7y2u3O0rKfiqIxXbT30H2JQXyderX3w/Y15L59BvfZjWgS8RlUmygHhTT3xnPduT
	+U6lDstLlF0rP+IuC0Jm0a29esIGcFQe2TZ+ikATEZc2/cSwtdwwPCBu3I1zgYdzVGtaA/DSje2
	ny9MkXITM7f1J18ymUOXlvJAxamNdhGGSL382dLK3vXsbbexBYxe9yrv6BqeIbT5xBt1lxgakZu
	/qZDiJNzrAbEbOpywov5W/bWxUiv4u/LG/Kdf176XCbPuOopiqPc3fvpnV0PGw+ozzb6vyaUl4z
	RwWiihwzfx0kUfgV1KrEgZ+jby494uoZx8zCy/EhWh6r4kI30+y2d+uIEtigARwttcTCKOC5r/0
	Mnt334f3vqV6bdrwPaTbkAGzGVkPeGVVVV+NepAZBjlvRap9MqVaEu0ZLJZgMIrziPnOPXDQPXP
	oF9oH8cYkN5BC53iudhGtpd/kGdkdlssBCbMC9JKHj+AhPxrARV809R70xjG6Jv3rswcU+NfQbR
	dk+u1SDCGJP25CnIBiKbws15vseCGwWrICC7Unla8rDYZUyYh/QxNPKsMrW11o8x0GWuxNvwdwO
	Th87BtQ6T/WBmLyLV4dbFsT4vSG7FX3arUIreEsU2C3Hbv2G9sA==
X-Received: by 2002:a05:7301:d809:20b0:386:b070:6f1c with SMTP id 5a478bee46e88-386b0707151mr24500087eec.21.1796043768760;
        Mon, 30 Nov 2026 05:02:48 -0800 (PST)
Received: from localhost.localdomain ([157.119.125.90])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm111829929eec.21.2026.11.30.05.02.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:02:48 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 1/3] nfc: nci: add a pre-unregister shutdown stage
Date: Mon, 30 Nov 2026 18:32:38 +0530
Message-ID: <20261130130240.65411-2-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130130240.65411-1-shubham@octane.security>
References: <20261130130240.65411-1-shubham@octane.security>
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

A transport may need to stop asynchronous producers while the NCI
workqueues are still alive. nci_unregister_device() currently tears those
queues down without giving the driver a point at which admission is
closed but command dependencies can still be drained.

Add a sleepable shutdown callback after core admission closes and before
workqueue destruction. Provide nci_cancel_pending_cmds() to delete the
command timer, cancel command work, and purge the command queue as one
dependency chain, including a second timer deletion for a detached
callback. Use the same helper in normal close paths.

Mark the close-time response path as closing, stop it from scheduling the
next command, and drain receive work before the final command cancel. A
response which passed the closing check is therefore finished before the
command work and timer are drained.

The callback runs without req_lock and must leave no command producer
behind.

Discovered during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol. The active-download detach condition was reproduced at runtime
by starting a firmware download and removing the N_NCI line discipline.
One hundred immediate detach iterations and timed completion-boundary modes
were exercised. No production incident or pre-fix sanitizer report was
captured. Patch development and test planning used the same assistant.

Fixes: 3194c6870158 ("NFC: nfcmrvl: add firmware download support")
Assisted-by: LLM (OpenAI Codex, gpt-5.6-sol)
Signed-off-by: Shubham Antil <shubham@octane.security>
---
 include/net/nfc/nci_core.h |  9 +++++++++
 net/nfc/nci/core.c         | 31 +++++++++++++++++++++++++------
 net/nfc/nci/rsp.c          |  3 +++
 3 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/include/net/nfc/nci_core.h b/include/net/nfc/nci_core.h
index 664d5058e..fd67dc1e9 100644
--- a/include/net/nfc/nci_core.h
+++ b/include/net/nfc/nci_core.h
@@ -28,6 +28,7 @@
 enum nci_flag {
 	NCI_INIT,
 	NCI_UP,
+	NCI_CLOSING,
 	NCI_DATA_EXCHANGE,
 	NCI_DATA_EXCHANGE_TO,
 	NCI_UNREG,
@@ -67,6 +68,13 @@ struct nci_ops {
 	int   (*open)(struct nci_dev *ndev);
 	int   (*close)(struct nci_dev *ndev);
 	int   (*send)(struct nci_dev *ndev, struct sk_buff *skb);
+	/*
+	 * Stop driver-private asynchronous activity after NFC admission has
+	 * closed and before core queues are destroyed.  This callback may sleep,
+	 * runs without req_lock held, and may use the still-live core workqueues
+	 * while draining.  It must not leave work which can submit new commands.
+	 */
+	void  (*shutdown)(struct nci_dev *ndev);
 	int   (*setup)(struct nci_dev *ndev);
 	int   (*post_setup)(struct nci_dev *ndev);
 	int   (*fw_download)(struct nci_dev *ndev, const char *firmware_name);
@@ -292,6 +300,7 @@ int nci_core_init(struct nci_dev *ndev);
 
 int nci_recv_frame(struct nci_dev *ndev, struct sk_buff *skb);
 int nci_send_frame(struct nci_dev *ndev, struct sk_buff *skb);
+void nci_cancel_pending_cmds(struct nci_dev *ndev);
 int nci_set_config(struct nci_dev *ndev, __u8 id, size_t len, const __u8 *val);
 
 int nci_nfcee_discover(struct nci_dev *ndev, u8 action);
diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..2373d9bf4 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -159,6 +159,23 @@ inline int nci_request(struct nci_dev *ndev,
 	return rc;
 }
 
+/**
+ * nci_cancel_pending_cmds - stop and discard queued NCI commands
+ * @ndev: NCI device
+ *
+ * The caller must first prevent command producers from submitting new work.
+ * This helper may sleep and must not be called from cmd_work.
+ */
+void nci_cancel_pending_cmds(struct nci_dev *ndev)
+{
+	timer_delete_sync(&ndev->cmd_timer);
+	atomic_set(&ndev->cmd_cnt, 0);
+	cancel_work_sync(&ndev->cmd_work);
+	timer_delete_sync(&ndev->cmd_timer);
+	skb_queue_purge(&ndev->cmd_q);
+}
+EXPORT_SYMBOL(nci_cancel_pending_cmds);
+
 static void nci_reset_req(struct nci_dev *ndev, const void *opt)
 {
 	struct nci_core_reset_cmd cmd;
@@ -589,6 +606,7 @@ static int nci_close_device(struct nci_dev *ndev)
 	set_bit(NCI_INIT, &ndev->flags);
 	__nci_request(ndev, nci_reset_req, (void *)0,
 		      msecs_to_jiffies(NCI_RESET_TIMEOUT));
+	set_bit(NCI_CLOSING, &ndev->flags);
 
 	/* After this point our queues are empty
 	 * rx work may be running but will see that NCI_UP was cleared
@@ -597,10 +615,12 @@ static int nci_close_device(struct nci_dev *ndev)
 
 	clear_bit(NCI_INIT, &ndev->flags);
 
-	/* Flush cmd and tx wq */
-	flush_workqueue(ndev->cmd_wq);
+	/* Drain responses which completed a close-time request before cancel. */
+	mutex_unlock(&ndev->req_lock);
+	flush_workqueue(ndev->rx_wq);
+	mutex_lock(&ndev->req_lock);
 
-	timer_delete_sync(&ndev->cmd_timer);
+	nci_cancel_pending_cmds(ndev);
 	timer_delete_sync(&ndev->data_timer);
 
 	if (test_bit(NCI_DATA_EXCHANGE, &ndev->flags))
@@ -612,9 +632,6 @@ static int nci_close_device(struct nci_dev *ndev)
 
 	mutex_unlock(&ndev->req_lock);
 
-	/* rx_work may take req_lock via nci_deactivate_target */
-	flush_workqueue(ndev->rx_wq);
-
 	return 0;
 }
 
@@ -1320,6 +1337,8 @@ void nci_unregister_device(struct nci_dev *ndev)
 	struct nci_conn_info *conn_info, *n;
 
 	nfc_unregister_rfkill(ndev->nfc_dev);
+	if (ndev->ops->shutdown)
+		ndev->ops->shutdown(ndev);
 
 	/* This set_bit is not protected with specialized barrier,
 	 * However, it is fine because the mutex_lock(&ndev->req_lock);
diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index b0ab4f5ac..da71bf4ec 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -458,6 +458,9 @@ void nci_rsp_packet(struct nci_dev *ndev, struct sk_buff *skb)
 	kfree_skb(skb);
 
 	/* trigger the next cmd */
+	if (test_bit(NCI_CLOSING, &ndev->flags))
+		return;
+
 	atomic_set(&ndev->cmd_cnt, 1);
 	if (!skb_queue_empty(&ndev->cmd_q))
 		queue_work(ndev->cmd_wq, &ndev->cmd_work);

base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
-- 
2.54.0

