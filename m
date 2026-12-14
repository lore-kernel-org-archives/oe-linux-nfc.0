Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282641;
	b=SYtTDmGaH/pOFP971kt6wvX71Ry60SFdo3dxWZvNmAbE/4vln/4nYksLC98sJzSfGiNC
	 T0YShRk2behctSLjjDyHUKxFyRorR44M5sIQrfdzKYp4e9DGPSv6e1lcUGf1NKg4Ev/gh
	 KIvPd8VYbF+RI0JTh7gPhBxie2GNRTB5LgW8W7utn9QxU2naqw3uLw25NKZO4PKIgFTK2
	 oMfHImwbeTTVXDrxKty9cUR0g5Op7Guvm7EtBWs8L71Ye80NVCLrzcQ9spn1au1BmDDp5
	 cjSiB9neb8/OEm3GlsdxJbhXO5YIj/7H2D5WBST0KgPq144tV2zpq0NZKmjILSKbk+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
	b=YqQYSYLEQMPJomd06viGTuy0JdjW3iGelBQAZvWoPTJ5T//CJ9S/bnvtqc2tctSJ3wX1
	 YgCgY4I8nTBnk5MVF9buCfC+tbrcwrijZ/WcPW+ht2PbMyNlE/7Iiz/UceKTqtX0cYU9z
	 8G2o/vrbWxbT10opb4XAiaxcLSYqOaw+Hx2dv8kbNgNlW3TQdhsiZXtIAzhqkKlkZpqZg
	 xPQWVjNkhBpTeXxDNpnIxKEWZkEQIVpL1JsTLB9e1b68fansfcDo4uH5kccdmkiqxcqmS
	 mjUNWAqZdnT84Q9f6Lj5KW9vtfp6cRV3+JniaS5ZlE8s57DPoc3iF9eT8psdztxLbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJXrmVsc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D245606A31F
	for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 21:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D245606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJXrmVsc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so774725e9.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 14 Dec 2026 13:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282639; x=1797887439; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
        b=UJXrmVscWLypMjnv/kXzlz2WcD2Jfmx0yrYN4fRUe/U0zWz7XuonYy2sOBtjctCDbz
         cacplOR9rzb6Vy5/BQnNUkGkgjMM7OjNz6XpwzRf64Sm69kes232zVGnqqZ46Lug6lIo
         sXbguUY57KyBV3VEZEJJtJYQ0Wa6slPKZwswu3LZtezXFu7SEBiEmU7TugqIwjmnUazv
         wkJs4Ykmmr7gsiHE1QqjDuUc1mK6gYKoCBbQy37pa4mrlgApwxY4vli1/1gO/qW/gRiG
         9iJ3IPAhcEXnYfnM0GuR4DIcZJfMpjfTGjFO6nWu+4FKkf+eI2nCagsmdHy1X/QSnO6F
         zq3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282639; x=1797887439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YillbIko9s/HI/CoTuOmJvHEYCxiMFKdU6vUlXKSIeo=;
        b=uK2ExAnJ9pdvSGIqZPkcG6Kg1nEMrpLNXRD6b4jTxHKJ1mTk3AJ+AOqB5X+FmKB1mJ
         /s8+PgJvqrzgJs5Y8+8Wn05OfOmGLcTk9ZLgHXitXOpUKUaocO9G8ofrVIRVug5LoGZO
         j7W60XYvD7OqEaNLhZJINSYFdzvp566WXtyVXMqAiiWu2l4itPTMHDqnJr/vFr6i33GU
         hrbH9EdRoAdaKrNzzoFlUylzOdiuuOqm+orvderYi3MsglxadBmWdyze1oUwY02O6Yga
         WM5dlfrAHChAi63CJGeDxUvjPvNkx17f5PlSogJunU3DNlaBAvN1zJA9/7+ukRS1Pow6
         pS6w==
X-Forwarded-Encrypted: i=1; AL+hErFqAnfH4q5vzNctuViU9RY43wONSl8QYWxsW7+ctKOwysxClJR9lDenodOf2PkoNhGBhI1G/Pc0mJvg4so=@lists.linux.dev
X-Gm-Message-State: APuU4Z/LKAEmIVCZjjUEbBS9974JHSYxB0hoO2ZRLGMijJ8AVfEP7hwF
	PEZmfofxVs81oqhfeYiJMB2zsyvm9X+mtRDgpR9I7sGgTpdO6QGIUYoD
X-Gm-Gg: AZFdTZeIHS8dshuFqjO7Bk/4OljH+nHmOWERllweQlVV3xupEqCBoCoLt2nYRpUhUeF
	y4G7zk6fn3ByQk+mf+FqAn8WhgiMqhvPc8Af63j9bT9UPIMCi2Mpotl24mEYkwgnHgHNR7HRKDe
	bNUz8DdR/rRzgZn8bLsOSBaaVkivWZGUO59Swlr92BSD8lbBMnQROy7k9Mby2h4p7q0+Jy7ILKT
	bKrQVQq+0Qq23VJ6XdbwQg8Tvlfdp5hE61DQdNaDIw3RM8gMCqgQGh9de9E7O5Q3U898c+fm2Gs
	YaYifAmCw0a8xzS+Id72kIAmzlX606MI4nnxl+DpoEA9IbSJ8VBTKaisSu9JP19hkzIdG3+qz1g
	jwo/NYjMSGsZmMElLxU2NGnJiI2bvpujM0ywobu4AbgsQKeXdSzPIrRV66mGv4kRyVN5JvQAFDe
	NIPSK0ZTCF+yy/24ZaTngTReX23TC29IhFjYOuS3Sem/NZsJPAbvfNx+a5PHbnHEvgI+rIIlUDa
	F8VBWpaesjl8sKxxUJdnzD2M5HnCixTrkvFVemg5chlCCTG8YwSqeYpJxgp3reQoOP5QLlkKkXN
	By/9eu2BWiZp26TpMxeJxUDO5VjNnLFkpfN1qZpqKMX3Q0iD8AlrePVSoeV7AMF+GH58PaEpRbT
	nv5p0XQmvN8a9w5y+dhMiO5x00QodVDtjA0oehK4rUkR0p0oMxCpgDF+Y
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bc368dfe08mr144418575e9.32.1797282638873;
        Mon, 14 Dec 2026 13:10:38 -0800 (PST)
Received: from kali ([95.86.84.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm25819595e9.11.2026.12.14.13.10.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:10:37 -0800 (PST)
From: Nave <naveh.me123@gmail.com>
To: krzk@kernel.org,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ian.ray@gehealthcare.com,
	david@ixit.cz,
	willemb@google.com,
	oe-linux-nfc@lists.linux.dev,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: [PATCH net v2] nfc: nci: stop queuing cmd_work when unregistering device
Date: Mon, 14 Dec 2026 23:09:55 +0200
Message-ID: <20261214210955.141285-1-naveh.me123@gmail.com>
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

syzbot hit a "pwq busy" warning in destroy_workqueue() when removing an
NCI device in nci_unregister_device().

After commit 4527025d440c ("nfc: nci: fix circular locking dependency in
nci_close_device"), there is a small window where new work can still get
added to cmd_wq during teardown. Even after nci_unregister_device() sets
NCI_UNREG and nci_close_device() flushes cmd_wq, another thread calling
nci_send_cmd() or an expiring nci_cmd_timer can still queue cmd_work
before destroy_workqueue(ndev->cmd_wq) runs. Also, nci_cmd_work() can
restart cmd_timer after the device is already closing.

To fix this, check that NCI_UNREG is not set and the device is active
(NCI_UP or NCI_INIT) in nci_send_cmd(), nci_cmd_timer(), and before
restarting cmd_timer in nci_cmd_work(). Finally, cancel cmd_timer and
cmd_work in nci_unregister_device() right before destroying cmd_wq.

Reported-by: syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a
Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")
Signed-off-by: Nave <naveh.me123@gmail.com>
---
v2: add missing CCs, specify net tree in subject, and wrap lines under 80 chars
v2: add missing CCs, specify net tree in subject, and wrap lines under 80 chars
 net/nfc/nci/core.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a9647..b4661aea1 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -623,6 +623,11 @@ static void nci_cmd_timer(struct timer_list *t)
 {
 	struct nci_dev *ndev = timer_container_of(ndev, t, cmd_timer);
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) &&
+	     !test_bit(NCI_INIT, &ndev->flags)))
+		return;
+
 	atomic_set(&ndev->cmd_cnt, 1);
 	queue_work(ndev->cmd_wq, &ndev->cmd_work);
 }
@@ -1329,6 +1334,9 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	nci_close_device(ndev);
 
+	timer_delete_sync(&ndev->cmd_timer);
+	cancel_work_sync(&ndev->cmd_work);
+
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
 	destroy_workqueue(ndev->tx_wq);
@@ -1392,6 +1400,11 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
 	struct nci_ctrl_hdr *hdr;
 	struct sk_buff *skb;
 
+	if (test_bit(NCI_UNREG, &ndev->flags) ||
+	    (!test_bit(NCI_UP, &ndev->flags) &&
+	     !test_bit(NCI_INIT, &ndev->flags)))
+		return -ENODEV;
+
 	pr_debug("opcode 0x%x, plen %d\n", opcode, plen);
 
 	skb = nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERNEL);
@@ -1632,8 +1645,11 @@ static void nci_cmd_work(struct work_struct *work)
 
 		nci_send_frame(ndev, skb);
 
-		mod_timer(&ndev->cmd_timer,
-			  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
+		if (!test_bit(NCI_UNREG, &ndev->flags) &&
+		    (test_bit(NCI_UP, &ndev->flags) ||
+		     test_bit(NCI_INIT, &ndev->flags)))
+			mod_timer(&ndev->cmd_timer,
+				  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
 		kcov_remote_stop();
 	}
 }
-- 
2.53.0

