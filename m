Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644888;
	b=tfZ8hNzsTJm5GA94JzXWnwtqci/bXO3cjbYQJLl0kWT4oUzWg2HuJffE6qqPC3w8jUvd
	 EWJRfPvqy7EQ1Lu0cE4kRhFiuxJFWEzHmKwnti+097lphZYzlIWJIX0s4OAxY+GxzLmUU
	 ZI6KS+tiwacUR/7eDk47MraR5DIzp2w6cf+vUJE3pTCIHTd3gMb8AVEwEXlTG51Oehw4h
	 U8lbjI7zPZwtNcnOa4u32qALk3vneHpWge/rvVSfdYiIbvyZU92udTuWQIfs04+ox6ptg
	 CT9DJTId6wc6/TNp4tSfC/+fsTlZ+XUCh/yhBxcGCQXgjw6rerWGuJtu9N/82yFHcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nsuMjwuVcBmQg765iJrvxw3PGP+ANXd7KMOaeBBcPvk=;
	b=Eaht0dSnXWuGgGIMkbEuUInIK5v5JDrdy37vGu+oaFBYBYB0TnAYxL6Bv2W4x17PpJTn
	 CfunazSenlkhZDHmjkqqK5epKxgIa9bCz39KPl7SSw5pq/45bGpQp/7sK6i5OyKooKY4H
	 fjPL+61KVC27Fcylf/hM36DDcaDhzw+GW7TFtg8lhDd+o4IZN1g6IJm31PEZxFvE5egtQ
	 sicMHpHLmWanVmUN/sBJU5GRcMdN5mNA1uYAWuxfyVrDBzhqOBiZ7tPMvSyoHOWpSgbyi
	 wYSA/Lv8WLV+GJJPCtz5FI453lxRYq/au0y6qxRY88jYrM9jd44x/4KHyutvDOp6+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j+/Oqftr";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDB8606A683
	for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDB8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+/Oqftr
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3524828a91.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 30 Dec 2026 07:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644887; x=1799249687; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsuMjwuVcBmQg765iJrvxw3PGP+ANXd7KMOaeBBcPvk=;
        b=j+/Oqftr0mF5U2dY8VnsLMp6a3H8GBOUjifXuVvwSkWYtqPDOIX0s7axHV8phFfWH6
         Sxc/VfJI8k86j3bZmtput8U9fkQ90cJk7uNE1nkqLGKz5fzyfn+7bb4LP/6uHAgUVVev
         ARhkabm6wzYR30ImqUDVI1450f/gWC9+LGpPjhvxZj6enDEDZfv3178/6EmISme+QFUG
         XDLyMpei4d+NQoM+zuDfdcOwHHl9HTzrwIXVlXb3UyVag7O77vpvxUMrXzzEcEdQt1pn
         4LErdXeCAgjWZG4fpU7uj9/8pYN6Qe5z3u1t11pjmDSLeNpt/Ft0m22KlQWPC9HJwAi0
         Qv9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644887; x=1799249687;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsuMjwuVcBmQg765iJrvxw3PGP+ANXd7KMOaeBBcPvk=;
        b=hn/r2DHMRsJi2ceJPz8AsMDMQhIrCoT+Q2GbptZlhstzpYKRgXwv6dBLsGhoXAg8iA
         YkJkNNHi3zAjKgeCXljSFLrV3u9R8rrpSF3Xygu+RBB/YgGG8JkZkzlyQ+QYw0BDVIad
         18hQfdmb8iIIZu8kpiQYTu9S/vNGjM4XM8JB5D8IblmDGKn4jIf7OLuTEWkzWg1l9Bfm
         bSMUGGOktV+LZAnefy0ca24PVB0DMyZsJh2ud5/hQV68XxRNB2QARVH8sYWoZal8H/+N
         fZKOJgx1s53UOX8K9FFG3zEdZ2qbxjHCHz+Tpeo3886gKJ8+9gnAz4HqK39cKGeX+urp
         oTZw==
X-Forwarded-Encrypted: i=1; AL+hErH7OHpru27xRw1Tj0F8fkG8TSG2U6r6nXJxnvP8z4UsOVFw1ZlG/gslSpGCz1DsJA3GD9MDcx3HqdgUYVI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEefkeA9w9d8pkq2XIk4KnqfQxiS7tTjMP7oFndqnkFYVl00t+h
	UKOGSRCjSnsM5livG11RyvSGGNpTvwrNEdeyBaHR0KjexSf8OUSCFElj
X-Gm-Gg: AZFdTZdljhabsK3CfX8cZVNmfy9beqPXIPH0NuUbd7doMD6lEDh7LT2xQI++ZJZ57Zd
	T7QserTiHb0z5Wj0DDHcXzaomOz7nN2vurifIWYp1YACbG6+8rETtrblqTC+Ey2bd38EIrc7DfT
	IMa9BaXvLsam9rJMNziLt3SN3BaXunyr2TS3WrLOwu2hX9Ao5HhBbGxBWakQsT4XHjvlJzphBv2
	XUTQOf/Trt5lp6zVXlIpoLEDAfkFH166Tm740vt2VvFRPCPgbKGLh8PJUEqJUHK6vMK5xhGQrtM
	xyiTxIvL/pwvwLSo1O56+sL3BgXoN4MAGd7Fr0UVY8tZhr0AKekjK4Ym/Up0m65TCNxTnE5Fz0G
	h/52VSPKUKrMUwj1cmQxEYig9Ebk5tm3qP78EhaDLqEgiMRydTaEVRPXZZDrXDy0IvWn8qLRd8k
	+wATw7u1CzipaFuuCF0g1rBLbJad8794+uzxTLqY8j2YMFjYBxUs2UlCdmBCpZM1+EfunYY97Zk
	PESbO45Caa3NQVyhS3aHBtJD/fKyPhsZYkdzNi4jhyssKmI5Dg2QLQceAs+FtJUrkkR7e3lXTGm
	Xr2IItNz/cjpahCbihUXsVZtJ+HgyZDVw1K96C787YlolasRrz14ckDy
X-Received: by 2002:a17:90b:17c5:b0:3bc:66cc:e1dd with SMTP id 98e67ed59e1d1-3bc66cce2f1mr8998285a91.64.1798644886606;
        Wed, 30 Dec 2026 07:34:46 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm26180966a91.0.2026.12.30.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:45 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Zheng Wang <zyytlz.wz@163.com>,
	Tristan Madani <tristmd@gmail.com>,
	oe-linux-nfc@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] nfc: st-nci: fix IRQ, timer, and work teardown order in ndlc_remove()
Date: Wed, 30 Dec 2026 23:34:41 +0800
Message-ID: <20261230153441.1757311-1-0xbeac@gmail.com>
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

ndlc_remove() currently cancels t1_timer and t2_timer with transient
timer_delete_sync() before cancel_work_sync(&ndlc->sm_work), and only
then calls st_nci_remove(ndlc->ndev). This leaves three reactivation
paths open during device removal:

- llt_ndlc_sm_work() re-arms t1_timer and t2_timer via mod_timer(),
  and the timer callbacks re-schedule sm_work, allowing the timers and
  work item to outlive transient cancellation.
- st_nci_remove() invokes ndlc_close() -> nci_prop_cmd() -> ndlc_send(),
  which schedules sm_work and re-arms t1_timer/t2_timer after they were
  already cancelled, immediately before nci_free_device(ndev) and devres
  release ndlc.
- st_nci_i2c_remove() and st_nci_spi_remove() do not free their
  devm-managed threaded IRQ before calling ndlc_remove(), so
  st_nci_irq_thread_fn() -> ndlc_recv() can re-schedule sm_work on
  freed ndlc. Probe error paths after devm_request_threaded_irq() also
  fail to unwind ndlc_probe().

Unregister the NCI device first in st_nci_{i2c,spi}_remove() so
st_nci_close() closes the chip while the IRQ is still registered and
flushes sm_work before NCI workqueues are destroyed, then free the
threaded IRQ with devm_free_irq() before calling ndlc_remove(). Guard
st_nci_{i2c,spi}_disable() with phy->irq_active, bail out of
llt_ndlc_sm_work() when !ndlc->powered, and unwind ndlc_probe() on
probe IRQ failure. In ndlc_remove(), permanently stop t1_timer,
t2_timer, and sm_work with timer_shutdown_sync() and
disable_work_sync(), purge all SKB queues including ack_pending_q, and
call st_nci_remove() to free ndev last.

Fixes: 5000fe6c2782 ("nfc: st-nci: Fix use after free bug in ndlc_remove due to race condition")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  This supersedes an earlier unmerged timer-only patch that converted
  t1_timer/t2_timer to timer_shutdown_sync() without fixing the
  st_nci_remove() reactivation, sm_work disablement, or devm IRQ
  lifetime (Tristan Madani is CC'd):
  https://lore.kernel.org/lkml/20261111140746.375923-1-tristmd@gmail.com/

  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_NFC_ST_NCI=y,
  CONFIG_NFC_ST_NCI_I2C=y, CONFIG_NFC_ST_NCI_SPI=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  __run_timers and llt_ndlc_send_queue and verified 10/10 clean
  iterations post-fix in QEMU with an I2C DT-overlay harness; not
  tested on physical hardware.

 drivers/nfc/st-nci/core.c |  6 +-----
 drivers/nfc/st-nci/i2c.c  | 17 +++++++++++++----
 drivers/nfc/st-nci/ndlc.c | 18 +++++++++++-------
 drivers/nfc/st-nci/spi.c  | 17 +++++++++++++----
 4 files changed, 38 insertions(+), 20 deletions(-)

diff --git a/drivers/nfc/st-nci/core.c b/drivers/nfc/st-nci/core.c
index 1ad3275..012bfbd 100644
--- a/drivers/nfc/st-nci/core.c
+++ b/drivers/nfc/st-nci/core.c
@@ -52,6 +52,7 @@ static int st_nci_close(struct nci_dev *ndev)
 	ndlc_close(info->ndlc);
 
 	clear_bit(ST_NCI_RUNNING, &info->flags);
+	cancel_work_sync(&info->ndlc->sm_work);
 
 	return 0;
 }
@@ -161,11 +162,6 @@ EXPORT_SYMBOL_GPL(st_nci_probe);
 
 void st_nci_remove(struct nci_dev *ndev)
 {
-	struct st_nci_info *info = nci_get_drvdata(ndev);
-
-	ndlc_close(info->ndlc);
-
-	nci_unregister_device(ndev);
 	nci_free_device(ndev);
 }
 EXPORT_SYMBOL_GPL(st_nci_remove);
diff --git a/drivers/nfc/st-nci/i2c.c b/drivers/nfc/st-nci/i2c.c
index b80e648..20bb390 100644
--- a/drivers/nfc/st-nci/i2c.c
+++ b/drivers/nfc/st-nci/i2c.c
@@ -14,6 +14,7 @@
 #include <linux/delay.h>
 #include <linux/nfc.h>
 #include <linux/of.h>
+#include <net/nfc/nci_core.h>
 
 #include "st-nci.h"
 
@@ -61,8 +62,10 @@ static void st_nci_i2c_disable(void *phy_id)
 {
 	struct st_nci_i2c_phy *phy = phy_id;
 
-	disable_irq_nosync(phy->i2c_dev->irq);
-	phy->irq_active = false;
+	if (phy->irq_active) {
+		disable_irq_nosync(phy->i2c_dev->irq);
+		phy->irq_active = false;
+	}
 }
 
 /*
@@ -168,7 +171,7 @@ static irqreturn_t st_nci_irq_thread_fn(int irq, void *phy_id)
 	if (phy->ndlc->hard_fault)
 		return IRQ_HANDLED;
 
-	if (!phy->ndlc->powered) {
+	if (!READ_ONCE(phy->ndlc->powered)) {
 		st_nci_i2c_disable(phy);
 		return IRQ_HANDLED;
 	}
@@ -243,8 +246,12 @@ static int st_nci_i2c_probe(struct i2c_client *client)
 				st_nci_irq_thread_fn,
 				IRQF_ONESHOT,
 				ST_NCI_DRIVER_NAME, phy);
-	if (r < 0)
+	if (r < 0) {
 		nfc_err(&client->dev, "Unable to register IRQ handler\n");
+		phy->irq_active = false;
+		nci_unregister_device(phy->ndlc->ndev);
+		ndlc_remove(phy->ndlc);
+	}
 
 	return r;
 }
@@ -253,6 +260,8 @@ static void st_nci_i2c_remove(struct i2c_client *client)
 {
 	struct st_nci_i2c_phy *phy = i2c_get_clientdata(client);
 
+	nci_unregister_device(phy->ndlc->ndev);
+	devm_free_irq(&client->dev, client->irq, phy);
 	ndlc_remove(phy->ndlc);
 }
 
diff --git a/drivers/nfc/st-nci/ndlc.c b/drivers/nfc/st-nci/ndlc.c
index 267436f..e7ae7a6 100644
--- a/drivers/nfc/st-nci/ndlc.c
+++ b/drivers/nfc/st-nci/ndlc.c
@@ -47,7 +47,7 @@ int ndlc_open(struct llt_ndlc *ndlc)
 {
 	/* toggle reset pin */
 	ndlc->ops->enable(ndlc->phy_id);
-	ndlc->powered = 1;
+	WRITE_ONCE(ndlc->powered, 1);
 	return 0;
 }
 EXPORT_SYMBOL(ndlc_open);
@@ -65,7 +65,7 @@ void ndlc_close(struct llt_ndlc *ndlc)
 	nci_prop_cmd(ndlc->ndev, ST_NCI_CORE_PROP,
 		     sizeof(struct nci_mode_set_cmd), (__u8 *)&cmd);
 
-	ndlc->powered = 0;
+	WRITE_ONCE(ndlc->powered, 0);
 	ndlc->ops->disable(ndlc->phy_id);
 }
 EXPORT_SYMBOL(ndlc_close);
@@ -197,6 +197,9 @@ static void llt_ndlc_sm_work(struct work_struct *work)
 {
 	struct llt_ndlc *ndlc = container_of(work, struct llt_ndlc, sm_work);
 
+	if (!READ_ONCE(ndlc->powered))
+		return;
+
 	llt_ndlc_send_queue(ndlc);
 	llt_ndlc_rcv_queue(ndlc);
 
@@ -283,16 +286,17 @@ EXPORT_SYMBOL(ndlc_probe);
 void ndlc_remove(struct llt_ndlc *ndlc)
 {
 	/* cancel timers */
-	timer_delete_sync(&ndlc->t1_timer);
-	timer_delete_sync(&ndlc->t2_timer);
+	timer_shutdown_sync(&ndlc->t1_timer);
+	timer_shutdown_sync(&ndlc->t2_timer);
 	ndlc->t2_active = false;
 	ndlc->t1_active = false;
 	/* cancel work */
-	cancel_work_sync(&ndlc->sm_work);
-
-	st_nci_remove(ndlc->ndev);
+	disable_work_sync(&ndlc->sm_work);
 
 	skb_queue_purge(&ndlc->rcv_q);
 	skb_queue_purge(&ndlc->send_q);
+	skb_queue_purge(&ndlc->ack_pending_q);
+
+	st_nci_remove(ndlc->ndev);
 }
 EXPORT_SYMBOL(ndlc_remove);
diff --git a/drivers/nfc/st-nci/spi.c b/drivers/nfc/st-nci/spi.c
index 95ef01a..0e955da 100644
--- a/drivers/nfc/st-nci/spi.c
+++ b/drivers/nfc/st-nci/spi.c
@@ -15,6 +15,7 @@
 #include <linux/nfc.h>
 #include <linux/of.h>
 #include <net/nfc/nci.h>
+#include <net/nfc/nci_core.h>
 
 #include "st-nci.h"
 
@@ -62,8 +63,10 @@ static void st_nci_spi_disable(void *phy_id)
 {
 	struct st_nci_spi_phy *phy = phy_id;
 
-	disable_irq_nosync(phy->spi_dev->irq);
-	phy->irq_active = false;
+	if (phy->irq_active) {
+		disable_irq_nosync(phy->spi_dev->irq);
+		phy->irq_active = false;
+	}
 }
 
 /*
@@ -180,7 +183,7 @@ static irqreturn_t st_nci_irq_thread_fn(int irq, void *phy_id)
 	if (phy->ndlc->hard_fault)
 		return IRQ_HANDLED;
 
-	if (!phy->ndlc->powered) {
+	if (!READ_ONCE(phy->ndlc->powered)) {
 		st_nci_spi_disable(phy);
 		return IRQ_HANDLED;
 	}
@@ -256,8 +259,12 @@ static int st_nci_spi_probe(struct spi_device *dev)
 				st_nci_irq_thread_fn,
 				IRQF_ONESHOT,
 				ST_NCI_SPI_DRIVER_NAME, phy);
-	if (r < 0)
+	if (r < 0) {
 		nfc_err(&dev->dev, "Unable to register IRQ handler\n");
+		phy->irq_active = false;
+		nci_unregister_device(phy->ndlc->ndev);
+		ndlc_remove(phy->ndlc);
+	}
 
 	return r;
 }
@@ -266,6 +273,8 @@ static void st_nci_spi_remove(struct spi_device *dev)
 {
 	struct st_nci_spi_phy *phy = spi_get_drvdata(dev);
 
+	nci_unregister_device(phy->ndlc->ndev);
+	devm_free_irq(&dev->dev, dev->irq, phy);
 	ndlc_remove(phy->ndlc);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

