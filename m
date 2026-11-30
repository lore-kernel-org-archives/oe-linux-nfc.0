Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001747;
	b=FtyP/cp9fHfgpgpRycNX6RqzEeHKaD+NWg/yAwOwjR71bb5Ld2oYC9M8pEP4N/Md4gRH
	 c0Uny2CQLOdRoXH/TTUvQHQG0zdT0fgH8+ptzzJ1+WyUIAFmvB3H2K7O09FkTsEmPRECi
	 XGwGIItposges1P6MmCqHjOdSK3eB7FeLfKGw3FsSkncC78fnvNs0hILdaK5LDzTJKAIW
	 lSAtyG36925kt+Az+jiky1qZ1sB27vSmeWpO6ZQvXXd7+YI3NUbEnZeDWllG1QyNV49GC
	 gqsGV5tmJYC/WjkStIKI2QJeTeFnPY84RE7wOWxbi5qWoT29AUjEj9BeYmoUVMJoz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+SN+OvbyoeT8Kw+1MqPcvg5pvFq/ygGLyHg5fuC7W48=;
	b=YtbjTzJsPyA6u0abGsc/QFJYgilDC16QuCUcaA5+Ik5fDFJTk5f6699zE48SkgEfN0OA
	 WUGhlN0abprabjmGmONiUABuh38qulPyoteR5ztLmUs1lWn16oc679ZR1/XNNqPHtli2P
	 CUibroNUPLXXecvfJx3Ec42qu1D5/fH5vJ0yLFG1gFxMmVDNs50J43VQkrjSqLR4FoXsB
	 q6uYIjp8QI3Z7dScJRz+Gdl77zeotrV92E8mceXtIafkcRaXst48HEhIRFYOZpEwwsLOi
	 MhMpE5cmMkCecB5lwhYkRiQ7UFhqc6KHJQ57PKgD9nHJReJN4oU0SQeQkYiWy56fJHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F8T802C8;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737F4606A32D
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F8T802C8
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso66302175ad.0
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 17:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796001747; x=1796606547; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SN+OvbyoeT8Kw+1MqPcvg5pvFq/ygGLyHg5fuC7W48=;
        b=F8T802C8E6zHa9ZxiFRn9PS733mWXHDxg93MAkHDBphyVehNckkBdxsWNr6iWGUKDa
         KTiVaBavXpD/yqWbqv4ZGDHt3UxazHFht0h37twGRiKFGu2+o1thafN6QNf7H3AbcqCE
         rP2JY2mB3W0ijH8ezDeaUT88prwNbQY0wpkpQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001747; x=1796606547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SN+OvbyoeT8Kw+1MqPcvg5pvFq/ygGLyHg5fuC7W48=;
        b=yUiCpeniKLZIM7F1JAA4FYvxYbGfVyjdb4j9D+JXB+sP6aNEE+PYE4jI8VOaPwtuRR
         ov25XgUJVpb3f9cIeeJe1+4nVFJHiFShhnsMyeY4LYDoFrPcSIhJS5SXmnwo74CGcPGm
         exjRtH7gEDC9LfPhVzOBv7JHzl5tgIH2h3Oms7PUSyxMiXeRXltYc6mRaraUMQwXw2ex
         hOApwFu8AzlCgSiqyIK38MCz2yWQSyE1U+hYMWuTXMIQl0SN5cjU1+1+stJCFILvUd8j
         5mRmT89CM1vOj395Ke3tDvEkz9FhyJQ7BuR/d4C5VrHSNB+lYf0gUzrUuNh7LkB4IZjN
         6PKw==
X-Gm-Message-State: APuU4Z/Rd7laFXeicKi3HFFRo/4RYjW5t+1oBsc0AhneJKK/ldUyUUzh
	9ZKOoi5okV/LLQyFHKH1iaFCj8UIutn2n6nbl0l0yIZwwlhEShf09Xgm2fxO68k2ito=
X-Gm-Gg: AZFdTZeMTF9yFQHG+GuaBIAktsYvUDne7vXntVMF+y0RKAld2rY+3T5SJWTN31Sooik
	X8uIR9NoK2YVGPiLQCpQH/6BasGwN61V08mb7nXkGKFy3eS/bB3rA8vUb4PrmCTfacKXY5MvIo6
	W5M6qAg6yCoBldnRN3FqTqhxgYQmbat29LoHEnoOhy1F/USKjsH4vbToTfDUWq8PwZmBQksf2s3
	IfgqfntgXJa126nHVqrvdVyyLFyH5FeDxp21OyIqAlHeztz+Q328qTjYwhrEYTnPVOdd3WhPBjG
	28qAWBlhsXuzzf3ZKRZIlyaS4jEG6EkbRzV8z76h2KDNXvoVL5jvNgQzayl0L3u0MYrUHHcVmI2
	qImuBSZe59vdcGYsY4L1LcOBLx4h1/yKRGMpbv1JBkkp64lfgu4wVj3m1kxyGfUB/b0RAyIR44Q
	JVmCv88r7iOCAAOf4dKOhwBpNT66dL7gvf7IN/Xa5L0u0HjeD1O4tFRhvuYeK5djNv+fZ7IWUTf
	qnysKTHSEtLjb+SZUm+9950AljJL5mPs7CF+n2cg9dS9FwLlLBhm382v9VZ6d5O8UiteBGrQjs3
	VUJTnLGM73zQCXegtnwZN1MgVbTOnbaZLb4TDkQVgu2jUjEaCsovTb2go78Masn6sl43JN+IfTH
	ugtwxmWEg32kFgSaBbCeGv5C8tT4wJqtTiAWysFiFrUzDm6vHiPDTi0N/VheqXZ78
X-Received: by 2002:a17:903:228b:b0:2e8:3a42:7edf with SMTP id d9443c01a7336-2f031e4847emr261947395ad.12.1796001746804;
        Sun, 29 Nov 2026 17:22:26 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm98858205ad.49.2026.11.29.17.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:22:26 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v2 3/3] net/nfc: nci: do not hand a NULL skb to the nfc core
Date: Mon, 30 Nov 2026 06:52:08 +0530
Message-Id: <20261130012208.1962491-4-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012208.1962491-1-piyus@iiitd.ac.in>
References: <20261130012208.1962491-1-piyus@iiitd.ac.in>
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

nci_add_rx_data_frag() frees the skb and clears the local pointer when it
cannot make room for the data accumulated so far, then falls through to the
exit path shared with the success case:

		if (skb_cow_head(skb, reassembly_len)) {
			pr_err("error adding room for accumulated rx data\n");

			kfree_skb(skb);
			skb = NULL;
			...
			err = -ENOMEM;
			goto exit;
		}
	...
exit:
	if (ndev->nfc_dev->rf_mode == NFC_RF_TARGET) {
		/* Data received in Target mode, forward to nfc core */
		err = nfc_tm_data_received(ndev->nfc_dev, skb);

In target mode that NULL reaches nfc_llcp_data_received(), whose own NULL
test is on the LLCP local and not on the skb, and __nfc_llcp_recv() then
dereferences it in pskb_may_pull():

  BUG: KASAN: null-ptr-deref in nfc_llcp_data_received
  Read of size 4 at addr 0000000000000070 by task kworker/u8:0/13
   skb_headlen
   pskb_may_pull_reason
   pskb_may_pull
   __nfc_llcp_recv
   nfc_llcp_data_received
   nfc_tm_data_received

Test the skb before forwarding it.  The other branch,
nci_data_exchange_complete(), already accepts a NULL skb and reports the
error to the pending data exchange, so only the target-mode call needs it -
and returning early instead would leave that exchange uncompleted.

A peer reaches the failing branch by growing the reassembly with PBF_CONT
fragments until the GFP_ATOMIC head expansion for the accumulated length
cannot be satisfied.

How this was found: by AI-driven fuzzing built on top of syzkaller.  Its
analysis was then checked by hand against the code, the fault was
reproduced on net.git main under KASAN, and the patched kernel is clean on
the same reproducer with ordinary NFC LLCP traffic unaffected.

Fixes: 122c195872e9 ("NFC: NCI: Forward data received in Target mode to nfc core")
Link: https://lore.kernel.org/netdev/20261123023446.3350387-1-piyus@iiitd.ac.in/
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/nfc/nci/data.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
index 4253edea5c8d..d7597fbd2a64 100644
--- a/net/nfc/nci/data.c
+++ b/net/nfc/nci/data.c
@@ -258,10 +258,17 @@ static void nci_add_rx_data_frag(struct nci_dev *ndev,
 
 exit:
 	if (ndev->nfc_dev->rf_mode == NFC_RF_TARGET) {
-		/* Data received in Target mode, forward to nfc core */
-		err = nfc_tm_data_received(ndev->nfc_dev, skb);
-		if (err)
-			pr_err("unable to handle received data\n");
+		/*
+		 * Data received in Target mode, forward to nfc core.  skb is
+		 * NULL when the reassembly above could not make room for the
+		 * accumulated data; there is nothing left to forward and the
+		 * core would dereference it.
+		 */
+		if (skb) {
+			err = nfc_tm_data_received(ndev->nfc_dev, skb);
+			if (err)
+				pr_err("unable to handle received data\n");
+		}
 	} else {
 		nci_data_exchange_complete(ndev, skb, conn_id, err);
 	}
-- 
2.34.1

