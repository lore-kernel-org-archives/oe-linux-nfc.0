Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182244;
	b=BnWO7l3r+nXNlEfrP416a8zeDqGoxGdpZw53iLoFtDTSDrKeb9JUcf6G8skD3FQzvF+H
	 ieep2vMP5yVpxhsewH+SUI7uWNR+vV3ayjP9PGCe9jw26K91NdPwzGkRo/2TIZU4AE672
	 wgW76wc/HHQfXo6ck0p29IcYSG1HkjiLQbums6zIshIXX3tAqgk1juDNcpfonQaVgQYjy
	 qRKRFb1qVm8VVUdTzyNlP/vqUYQv03q61bR+5RakFHzm/x2QxzS2AkdYhiTjHaVfQEvaT
	 QQOy0u9nlm+M1298Bs9/3Wb2H6lEUkpQ3QXvVVo+Lhex+GJBYjol8TMS4TeXPLYfgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182244;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=EMetO+0IlJ4V2aZONE200sMBtpu2W74VyHZ2OKEoNck=;
	b=DnRD780wMoNbFa0cuK4sIYnD0FWyvV4rtKdXF0K1GNkwXhxNRYbGyFNOC/HyNC0E7Lh6
	 IcX67EG0beBfiyfXPjeFBvhGb8RF5xZig2VS2BWVNBGQgruL1nrDBgXlbSVeimCmZixHc
	 TFvXy+tcGJ6ywrVnj4CJwxzCo23Jyhhk7jQ+Q+ADnsDMpJng0OD1HiRzK3hfhP1xseYDT
	 lhZ669KoEbVhuMx29QMMt80pRmWGjg2/1CkAGcIlhYvZfLkNfV1ukp9ncEUcPt1mMRpc7
	 rG4IZpJ8PxlijhgZSQbY1IxLHOOsi/9wTrSNujvmDBoUNsluc2b8jFuo4MdsmObQ3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90371606A325
	for <oe-linux-nfc@lists.linux.dev>; Wed,  2 Dec 2026 03:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90371606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpgz7t1796182213t61ccf4d6
X-QQ-Originating-IP: y+BOYWV5UJc48RIEAfTt79T1RhVO+51GY75Y+b5JjBY=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:30:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 972106913253624
EX-QQ-RecipientCnt: 11
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: David Heidelberg <david@ixit.cz>,
	Jakub Kicinski <kuba@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: [PATCH net] nfc: rawsock: prevent tx_work re-arming during socket
 release
Date: Wed, 02 Dec 2026 12:30:11 +0900
Message-ID: <52206D3F42758A16+1796182211.53619-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NpRRfpiBdKfJ49goGmFF5Zw41bCb4/D+9qDrW6GkBG6fuHvV1/gc3T9p
	Wh/7p7ul9D/Ek9YtKSgnoztXO6C0AJjUALT4RoqUjYqPo58Z90AGf0bCIhMoCuKOzY4ftJb
	sKTkdLcz6n5IQxRMrKbl5M+z0kk8L8NJj6YdHAMMfq/xvan3muex/JkoTCtiQdUUaTtRk8o
	VFCjqn6ZyYVX5AGCEsgpJNqnY3H3V3oA6CuQOll09G6ackoJ/REOdFxlRHv/rcKmuLgPsY2
	komo9tD1uoCZyFXX5TqMBP5CcgIHwK6I/NFc81Iv9kX7wdgwoYNdZ8YU0N6VOuZQ7HzcuUC
	F56W+rJPaII2abNSF1aArVD356WOD3uNmicqZyIbaihN6a+PxlXz6vD6vEUbolADoe2dc2B
	7dRmIOvtquGnMN2rCADOka8Z+jSpRenkjm+3tGehonHIR7o/14yIjJKPjOwD6iz6eXyz/R2
	cfWcl9TMu1R4ZwAId4bXX+pbvPyqwsmvUjW/r9GddTUTNC0iO9pKOXJPWuCmeij3zwrT8zB
	gJrYI27s6Liriu2XI1TSHccMuJL7Hd1ioh5DiPdEoU4/wy+2i0Jwc35HicQ2nih80AP1Ht4
	OrG+OuMUJ1z/UOPQpkajciIf0IpJkTl7v+N+DuslgNtOctaPPtonBoNf0iWgQXrWUEgEbRl
	s8/4IwvITbgJL7SPfrTGEZCI1jAZrQ8zL38bQ9D9w4a40K6AfI4pTm9y6/8Jc9Js/4T+h1S
	aDzAIflkQAtLNh190o6c7U0fa5zeS35uAaa8kRWI/ligunJ14HX3BGENxzIlKxp0HF0Bkna
	KU0F/uFnODXMGjLJgKyq3Y8J+0SYhqBl2XOBl4s8mawbM0r08w3AYD4c9BSG70+/7RNiA7W
	7Vlx3ozEza1Dg6pimvaV3eyl/qOc1cuMtzr+Pj7vD4MSL+FJcC2tOory+TzDT8qFdWY4Ao4
	M6SaeTWGPiary3n2c6EXjCV669iSxgDhnkzlyzeHqPrKPY2OrRxNFiWNizyjgHaLcxhRZQ/
	L1lZzzYvkm7c4YofmExxcPE/l99w1fQZMTQQXIP7ADc/LcTzL/ubmZgFJ6T0udhSMDTCl4W
	A==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Commit d793458c45df ("nfc: rawsock: cancel tx_work before socket
teardown") added SEND_SHUTDOWN and cancel_work_sync(&tx_work) to
rawsock_release() to prevent rawsock_tx_work() from running against a
freed socket or NCI device.

However, two races remain on an in-flight nfc_data_exchange() transmit:

1. cancel_work_sync() only cancels queued work and waits for any
   running tx_work instance; it does not stop an asynchronous completion
   callback from re-queueing tx_work afterwards. If
   rawsock_data_exchange_complete() finishes on another context after
   cancel_work_sync() returns, it does not check SEND_SHUTDOWN and
   unconditionally calls schedule_work(&tx_work) when sk_write_queue
   is non-empty. That can re-arm tx_work past rawsock_release() and
   sock_put(sk), leading to a use-after-free in rawsock_tx_work().
   Likewise, rawsock_report_error() sets SHUTDOWN_MASK without holding
   sk_write_queue.lock before purging sk_write_queue.

2. If rawsock_tx_work() starts concurrently with an error completion
   that calls rawsock_report_error() and purges sk_write_queue after
   tx_work checks SEND_SHUTDOWN, skb_dequeue() returns NULL and passes
   NULL to skb_get_kcov_handle(skb).

Serialize SEND_SHUTDOWN updates under sk_write_queue.lock, replace
cancel_work_sync() with disable_work_sync() in rawsock_release(), check
SEND_SHUTDOWN under sk_write_queue.lock before scheduling tx_work in
rawsock_data_exchange_complete(), and bail out in rawsock_tx_work() if
skb_dequeue() returns NULL.

Found during a GLM-5.4-assisted code audit and verified manually against
mainline; compile-tested only (KCFLAGS="-Werror" on net/nfc/rawsock.o).

Fixes: d793458c45df ("nfc: rawsock: cancel tx_work before socket teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/nfc/rawsock.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..5bec4b6 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -48,11 +48,14 @@ static void rawsock_report_error(struct sock *sk, int err)
 {
 	pr_debug("sk=%p err=%d\n", sk, err);
 
+	spin_lock_bh(&sk->sk_write_queue.lock);
 	sk->sk_shutdown = SHUTDOWN_MASK;
+	__skb_queue_purge(&sk->sk_write_queue);
+	nfc_rawsock(sk)->tx_work_scheduled = false;
+	spin_unlock_bh(&sk->sk_write_queue.lock);
+
 	sk->sk_err = -err;
 	sk_error_report(sk);
-
-	rawsock_write_queue_purge(sk);
 }
 
 static int rawsock_release(struct socket *sock)
@@ -68,13 +71,16 @@ static int rawsock_release(struct socket *sock)
 		nfc_sock_unlink(&raw_sk_list, sk);
 
 	if (sk->sk_state == TCP_ESTABLISHED) {
-		/* Prevent rawsock_tx_work from starting new transmits and
-		 * wait for any in-progress work to finish.  This must happen
-		 * before the socket is orphaned to avoid a race where
-		 * rawsock_tx_work runs after the NCI device has been freed.
+		/* Prevent rawsock_tx_work from starting new transmits or
+		 * being re-queued by rawsock_data_exchange_complete(), and
+		 * wait for any in-progress work to finish before orphaning
+		 * the socket to avoid a race where rawsock_tx_work runs after
+		 * the NCI device has been freed.
 		 */
+		spin_lock_bh(&sk->sk_write_queue.lock);
 		sk->sk_shutdown |= SEND_SHUTDOWN;
-		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
+		disable_work_sync(&nfc_rawsock(sk)->tx_work);
 		rawsock_write_queue_purge(sk);
 	}
 
@@ -168,7 +174,8 @@ static void rawsock_data_exchange_complete(void *context, struct sk_buff *skb,
 		goto error_skb;
 
 	spin_lock_bh(&sk->sk_write_queue.lock);
-	if (!skb_queue_empty(&sk->sk_write_queue))
+	if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
+	    !skb_queue_empty(&sk->sk_write_queue))
 		schedule_work(&nfc_rawsock(sk)->tx_work);
 	else
 		nfc_rawsock(sk)->tx_work_scheduled = false;
@@ -201,6 +208,8 @@ static void rawsock_tx_work(struct work_struct *work)
 	}
 
 	skb = skb_dequeue(&sk->sk_write_queue);
+	if (!skb)
+		return;
 	kcov_remote_start_common(skb_get_kcov_handle(skb));
 
 	sock_hold(sk);
-- 
2.43.0

