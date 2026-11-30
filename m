Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001737;
	b=R7opUSSUcx3BWS9x44DNt2EesHFAPCL5nOmsLicvL05KuKqZ8QU9HKWGgVypXFQfa709
	 A+6wWeetaGP7+ilZcaUhPxVIU3KcgaeskHUxQCjoehPVSzNZoMRkR0hv6gd4qDw4bdHWc
	 Fw7VhJnpa5isNCX3EvsPWrdZLIk2mKWIJzykqzlyMsj9HCSmNI5dw7wB5pn5dwmIeegk8
	 cPW5hWNudUM+S6CXPzS0VmiBhIkpBGsMh9CKIcB+KJRQ8JusWfPrKOKtOCP/D/WPtA0nf
	 BtbLbC7ZWpqE+njcX13gZJdndNwTthxs4lIMDkeYao5ZDz9kFXsUS0MAlecctKgxiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w7ScXhhVUJLD5+8kwUWjkN5ehgvCmjdgphNR1DWoGNE=;
	b=zlQxKfc05UE/XSxJikfGLck8m/NagfzZXXWDVwkhmUxH4GfogpV7XMcPa+yTmj2/zY/8
	 Caf7GhYFwwsitCINLcYnNjMZyboMBkUHpBU9WfMSrJz1jFW5evFex9Mug5TXhVGS1M5G/
	 bv+unSog79bGxdQ+A54BPkqC06cMB03RpM9HtdAmL4NakjQ6fZboKxjrPyApZKxnAhbcl
	 Rvgc2CJCoteqH17Yh8ZVpXsWH8v92BkKcqcnfGDjKEMohp3t0EcMiUlUr/XdpioHLEb7B
	 NVHiIYpgLuz+BeSNey5Q8xb2xs2tvYUYzJpYj0MsFvUC5x0fHZdgziADgcWSjpPhFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hJ5+rrKD;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D21606A31C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 01:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D21606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hJ5+rrKD
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03920c4a0so59813855ad.3
        for <oe-linux-nfc@lists.linux.dev>; Sun, 29 Nov 2026 17:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796001735; x=1796606535; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w7ScXhhVUJLD5+8kwUWjkN5ehgvCmjdgphNR1DWoGNE=;
        b=hJ5+rrKDC93VE582toSDsWUr+yaCAhZ2LpASyZYqBU1xh2JfaUwZaXvms5YBrwdzDq
         C3jFXABJ9RrxnFCR+P3jqLtTY0pNq1aLRQUQA6ERlh8cgGXO8EgOGe6UUGBaB34fpSVX
         u1X12BjPloS2Tcvc0tbHYrX0UtS4S/GaRnORc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001735; x=1796606535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w7ScXhhVUJLD5+8kwUWjkN5ehgvCmjdgphNR1DWoGNE=;
        b=EefqSs6EgnyxmgCfCStCPTxVqy3AldePg01pSUJpFlZSqb7B4n6JFkMHX6zJqYzhyC
         ZdX8rH23tpS9JID1wxpV0OUPD7/D9MmEYBxoKs4MAVq8pbIucd48ZlfrwrWN94uTcjui
         U7lcmcP0V928OeDGihiF05dDhzJWbs243u3c+JmoJBg36DS8M0txKjSpwmzJlu32yEnk
         YCqE7+hcei+n0HA8eSODR9iLMvlLweAVgtvL0oByQwMtJFXO1w535PH9wEgza+iFQxrl
         awDtFWN5t6V/ZW8VoPW8j3no/XdjQtxgmsRzRLTzGb8TZLKRyejRAWmbNhc00qw/I9zb
         ipqw==
X-Gm-Message-State: APuU4Z+fk/4ggdfMcKcK6TvVMPX/EGBm4jL7eHUoi6i+v/jMFddg7D73
	J97Jwwds0njGQdpHNq+NIaolHRC4NqrhvUmpWca8uvX8mtoKyVkRpCj65xhNIIIhgdA=
X-Gm-Gg: AZFdTZfEJ1fl3/Y0srorUayPm73+kSs9MDvqmlL94ZDMFkSuBJmctGf/nZ+JXyuP9a6
	ucS6C7CrgEl7mfknSZU7alI1XasUtx7hmHv6Js2DIhcaVr31++30mEaYJocaioUiJTtiiRV45mq
	Uf44A7uJiesm0Ww7XEr/uMXb3nJfOWi5ZY5sq7sIXweDf742PBcBQZWYKyNcqO10sWTRssKF8sL
	LhI6xo4u08pJYGk9qa4TCh8HL1N42sjlHMyrsLYwjOwZ9QlCMc9xSXMi8K57KK6jBc022u8Z4nC
	TlvCbfuC4Fi6Y1cJIlMCMwgHxG/4VNF1eRG6ZR5bT49Gx20N6V18EnXGkqjvv5JKMfha+Z40VZW
	kLYV4YtG/sO/AZmCGT46FfijDQpYTF+0CQggjJzaFlQu5WwTIwIPiA8amwV9dQVPXtE8R6pYp7C
	KyRe302EkABp1R3LuxnldohBbSvAytxom48T4ajSACbYtt1IwzZwChtuI3DiU8M4blSjPLvsZLv
	SUt0jsELuR5xjywtt41e/iTz61USATYj0l0iBYcfmWVNxImB9c2QCcHtj9d9Tv3Z5hylHcsfGvC
	7jP754ElGgnhEmaBh82XfWaKImC4p2Nfr8o2ia3H88Xffxm3M6KEZTKEwegdE/PyGqNqCktKuWL
	xlW4Y4nrtZ4LzZnc9uCLBT1w1mMt/mAu0cdGT7bWRuVaI4j6nvS7uUp3XLyS9v91e
X-Received: by 2002:a17:903:41cc:b0:2ef:ed4d:d69a with SMTP id d9443c01a7336-2f03ef3d432mr337751495ad.6.1796001735016;
        Sun, 29 Nov 2026 17:22:15 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm98858205ad.49.2026.11.29.17.22.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:22:14 -0800 (PST)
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
Subject: [PATCH net v2 0/3] net/nfc: three peer-reachable skb bugs in LLCP and NCI
Date: Mon, 30 Nov 2026 06:52:05 +0530
Message-Id: <20261130012208.1962491-1-piyus@iiitd.ac.in>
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

Three independent bugs in the NFC receive paths: a 16-bit truncation that
overruns an skb and panics, a use-after-free on a received frame, and a
NULL skb handed to the nfc core.  They touch three different files and have
three different causes, so they can be taken in any order; they are posted
as one series only because v1 went out as three numbered patches in three
threads, which is what the review objected to.

1/3 holds the SNL allocation size in a size_t instead of a u16, so a large
    SDREQ burst cannot wrap it and make skb_put() trip skb_over_panic().
2/3 takes the skb reference before sock_queue_rcv_skb() publishes the frame
    on the receive queue rather than after, and releases it on failure.
3/3 stops nci_add_rx_data_frag() forwarding a NULL skb to the nfc core
    after it has freed it on the reassembly error path.

Each was reproduced on net.git main under KASAN, and the patched kernel is
clean on the same reproducer with ordinary NFC traffic unaffected.  Found
by AI-driven fuzzing built on top of syzkaller; every analysis was then
checked by hand against the code, as each patch records.  The reproducers
are not posted - they go to anyone who asks for them.

Changes in v2, all of them from Willem de Bruijn's review:

 - a Fixes: tag on each patch.  v1 had none because the clone we were
   working from does not reach back that far; from a full one they are
     1/3  e0ae7bac06cc - gave nfc_llcp_allocate_snl() a size_t length to
          add into the u16 that was already there
     2/3  1727cf937401 - put skb_get() after sock_queue_rcv_skb() in both
          handlers
     3/3  122c195872e9 - added the target-mode exit that forwards the skb.
          The NULL itself dates to 2011, but until this commit the shared
          exit path only reached nci_data_exchange_complete(), which
          accepts one.
 - this cover letter, and one series rather than three numbered threads
 - the full get_maintainer.pl recipient list
 - a Link: to each bug report in the commit message, instead of threading
   the patch under the report with In-Reply-To

v1 of the three patches, each threaded under its own bug report:
  https://lore.kernel.org/netdev/20261123023548.3351531-2-piyus@iiitd.ac.in/
  https://lore.kernel.org/netdev/20261123023519.3350997-2-piyus@iiitd.ac.in/
  https://lore.kernel.org/netdev/20261123023446.3350387-2-piyus@iiitd.ac.in/

The review:
  https://lore.kernel.org/netdev/willemb.360aecefa3166@google.com/

Piyus Kedia (3):
  net/nfc: llcp: fix the 16-bit truncation that overruns the SNL
    response skb
  net/nfc: llcp: take the skb reference before queueing it to the socket
  net/nfc: nci: do not hand a NULL skb to the nfc core

 net/nfc/llcp_commands.c |  2 +-
 net/nfc/llcp_core.c     | 33 +++++++++++++++++++--------------
 net/nfc/nci/data.c      | 15 +++++++++++----
 3 files changed, 31 insertions(+), 19 deletions(-)


base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.34.1

