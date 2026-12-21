Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832281;
	b=QIMx6REJXGOLCzuf5LuE1mcC/a0pDCQQsx6xmkmuCqu2Jn0m+0kNC5jGCDlTY68kHeX5
	 xONLudH04Iz4T1t4qqH7CkE3ZTzjMOB6A2zFv07I+dRKpNTO/2VjSg2PD0JEAZ79g9M+z
	 +TZM1N/48UMQDWCt19XQUl6Hbd3Fp80klI8C+0734LoIjZqfZJ2wvY8etKsbWxfkbShFs
	 DNhcAAPm9uifb5f8MpgP33IHVpKnbUjorffz+Z3cVRACEKQWgYf+YGrYQm7H8Xj+kqtoU
	 VoENiaVs9YkaPITS10B1OISJ1LdoTv7TQym0YcWTLGeCJNmThKnGdoVpDN2Sl8BXfYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=heQhgZZlZfkTpzSVyVdC8u4Y+uokqciYIQs8hpWtweU=;
	b=xPovK/w4poYXb7TNOYw3c7RXhKLUHOsQsI99/4icVnKp3wECJKQ+GegQdzXqRTGhYbDE
	 zLetTzQrxV3QYbJDWYpGmOEQVOz5lN1iom50wgC16boA58hq9gdqoYET6PtKzO56dYT/e
	 av5A6PYQVF4cQe9SzbWPQ3zTCDkl9zjvxPyrApq6yeEs4ds1acq+vIyISmxuNVKcb197a
	 NhE8NiwSIg290D7j5FoBmIt4mz71npCD/ubvhyzdbRjHQmHRsaMYcFske2WUO7/FGNTA5
	 wji/Rx2wuJbaSnJhDCbgGzpr7KFmFEU2yIBdeHA4YucPClXbOKa70FfISDOyyCBKIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnvQ7FtH;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CE3606A335
	for <oe-linux-nfc@lists.linux.dev>; Mon, 21 Dec 2026 05:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CE3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnvQ7FtH
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2778644b3a.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 20 Dec 2026 21:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832280; x=1798437080; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=heQhgZZlZfkTpzSVyVdC8u4Y+uokqciYIQs8hpWtweU=;
        b=GnvQ7FtHUGAbxMh6Q3TohukZTkiVm86LvtJNraW0G0MgrhzW3k1iXG0cOYqkG8Xj8K
         W/BpnJ1alnumCzMH78+LH1PxVMGnSFX/KEFNI/joUeklRwRU2HbcJPCEtVdw975p1Fxa
         i3oY2czxR9ezruX9iSSsurPPUydKG/jIY5K0TTUIi44ZuhDkdlLGqbhZP0tgDwkC/wJ5
         OZdl778ri/UQm/1W5/M10YxfSfUM1Di/GnZllRuRHxcyphk5FuITGFq8NuL/QC/jHsAc
         +6o8a00LayOpeBcMTMTU54JWCV1w3ISYaBzQJC8YmmmKGksrWgfyngjBOcaxsMHspzEP
         h35g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832280; x=1798437080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heQhgZZlZfkTpzSVyVdC8u4Y+uokqciYIQs8hpWtweU=;
        b=SkdMctbdK9YLTvqPpGvn+PzmWwerez/+ZCyGZ74EUcgRBh7cIxMqF1kbNYYNUnNyCa
         N3/qydAC3wTAwjgGdVDb5DgZFpENRrQuOZDq9GJwwP8W5KOtBZ+8VF8+tB98V7UOb57g
         tcr9fvjdXTcMJ4eR7MbtL4BHggnf8NZLNY/3tRd3jgMHTi6/LUyfP5lKSuxdIAPtUH+p
         LvC5O8ZlTPPCnNtRIPJsSNHq6zqbMFxwIy7ZrN9pN/ON+JevkGl6etWiSqn5efCxDmL9
         dfYZabEGgBNnu2Z+/wD+E1XD66ByYNIo7mCHZegwnEr6pbnretHONU5CMykNyNU+4WiR
         x/AA==
X-Forwarded-Encrypted: i=1; AL+hErGcLub8QNhigugxz3JZ0Qi0oF6LhBKgPagHlTgCvC1+3nza44nL1JbZXLW3JrnMXYGtvcdUsGpotFp1X3o=@lists.linux.dev
X-Gm-Message-State: AB4q+uFoU+KTVe+n6LgNAzS2jae29YdBuUoj026acya62ZT76hsFHRWx
	VO42IGuP1+Sb2dFzGFyPvZhzzoMbEbU0XthfawTPd7T83RbtTmpu+yFu
X-Gm-Gg: AZFdTZfUn2fllcu9KGSo2KPiTp7dfk9VnqqTxg1RBitcYdkFqxgYn5ujJcWOTKKqhQI
	g7unTIc/Op6p1MQJy6ZR49nhHIncGcYWhieV4bmW57N+3HjUbU/lgZi4Hiuj9y78RUPPKIqyEzT
	XI5mt4pcJ0wSjw5So3224ac1seoAtz8oZvSZx1+Zt3LcI1gH0eCXYnsRmWR90J9wSyYKv+u5kJ5
	s8R5+P93IUPG4kmfS+3GRdauKEYKv0K4pB+e+gYhRlqDbhxEghQsLUkT1Ys+rvj97yYxuno11bn
	YtzNoXmkpHyxnYdubMIcAlm2FWhz3JZkP1Pccl8298g97t0QDwQavWTGBTkofFfpCnbMFjDFilN
	yCdgC7KWCxL6PAlsR1Cp04JK0OylvTKKyKaEPd3HChQMH/6LfII3EfBFArlYSuSIxtt1uh+2zIs
	K7klQAjTKI1ZY2//vvqPhKaRG7FQHkDZrII9I1mfNVLEoja/ozQ/fO8RfeybUTJsmmBCilbeEcN
	WdDXW9JJjU/V8KpsYGx57LQI5EpT7lDeWCEEWe57fVhNolYdNtytJ6rmiv7Qba7lZ92rZmmS6qV
	ZPfwt00BmezDzRbAo77UIhwckoLluTelayx8zHVtlWdnkNOogcCw3S5EnWU=
X-Received: by 2002:a17:90a:d2c7:b0:3b9:497c:9dc7 with SMTP id 98e67ed59e1d1-3b9b5ef8c1cmr4046418a91.0.1797832279500;
        Sun, 20 Dec 2026 21:51:19 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3997877a91.1.2026.12.20.21.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:51:19 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Ilan Elias <ilane@ti.com>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH net] nfc: nci: avoid flushing rx_wq under device_lock() in nci_dev_down()
Date: Mon, 21 Dec 2026 13:51:09 +0800
Message-Id: <20261221055109.1866352-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device") moved flush_workqueue(ndev->rx_wq) outside
ndev->req_lock in nci_close_device(), but nfc_dev_down() ->
nci_dev_down() still calls nci_close_device() while holding
device_lock(&dev->dev). Meanwhile, nci_rx_work() processes notification
frames via nci_ntf_packet() -> nfc_targets_found() / nfc_tm_activated(),
which acquire device_lock(&dev->dev), deadlocking with
flush_workqueue(ndev->rx_wq). Because device->mutex uses
lockdep_set_novalidate_class(), lockdep does not report it and both
tasks hang in state D:

  sysrq: Show Blocked State
  task:kworker/u8:3    state:D
  Workqueue: nfc0_nci_rx_wq nci_rx_work [nci]
   __mutex_lock+0x77b/0x1090
   nfc_targets_found+0x4d/0xe0 [nfc]
   nci_ntf_packet+0x763/0x11b0 [nci]
   nci_rx_work+0xf1/0x140 [nci]

  task:repro           state:D
   __flush_workqueue+0x167/0x4d0
   nci_close_device+0x19e/0x210 [nci]
   nfc_dev_down+0x57/0x90 [nfc]
   nfc_genl_dev_down+0x2b/0x50 [nfc]

Move flush_workqueue(ndev->rx_wq) from nci_close_device() to
nci_unregister_device() (outside device_lock() and before destroying
cmd_wq). In nci_close_device(), purge ndev->rx_q after clearing NCI_INIT
so frames received during the reset phase are dropped instead of being
processed after nci_close_device() returns, and guard nfc_tm_activated()
with dev->dev_up and dev->shutting_down so any already-dequeued
notification completing after nfc_dev_down() releases device_lock() is
ignored.

Found by static analysis and reproduced on Linux 7.4-rc7 in QEMU with
virtual_ncidev (not tested on physical NFC hardware).

Fixes: 6a2968aaf50c ("NFC: basic NCI protocol implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/nfc/core.c     | 5 +++++
 net/nfc/nci/core.c | 7 ++++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/nfc/core.c b/net/nfc/core.c
index f521669..cbc1b80 100644
--- a/net/nfc/core.c
+++ b/net/nfc/core.c
@@ -670,6 +670,11 @@ int nfc_tm_activated(struct nfc_dev *dev, u32 protocol, u8 comm_mode,
 
 	device_lock(&dev->dev);
 
+	if (!dev->dev_up || dev->shutting_down) {
+		rc = -ENODEV;
+		goto out;
+	}
+
 	dev->polling = false;
 
 	if (gb != NULL) {
diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a96..08eed90 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -596,6 +596,7 @@ static int nci_close_device(struct nci_dev *ndev)
 	ndev->ops->close(ndev);
 
 	clear_bit(NCI_INIT, &ndev->flags);
+	skb_queue_purge(&ndev->rx_q);
 
 	/* Flush cmd and tx wq */
 	flush_workqueue(ndev->cmd_wq);
@@ -612,9 +613,6 @@ static int nci_close_device(struct nci_dev *ndev)
 
 	mutex_unlock(&ndev->req_lock);
 
-	/* rx_work may take req_lock via nci_deactivate_target */
-	flush_workqueue(ndev->rx_wq);
-
 	return 0;
 }
 
@@ -1329,6 +1327,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	/* Flush rx_wq outside device_lock() and before destroying cmd_wq */
+	flush_workqueue(ndev->rx_wq);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
-- 
2.34.1


