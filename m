Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282116;
	b=legDTZQKwyIFVCNrkeuGnm8vIdYUBA8aREf25VUvERdEHTyW8DBdCVxJmlsdtcRAryzb
	 LtlmMor68m07dt+SNqqrIuiy9C7pmFKGzgHOcrYDi/e6S6ALXN24j6qcENqARTuM37yRB
	 rzY6jzrHL0YeloCBYt9qJXQLGfn9RfXleY7KTcj4vll3kBqZvv8SJN7WWk42NY68r9lSE
	 sNN5MftzX41w2LoS63MMtZacc07pFXTfLxd0xufkA2O7RZrcEQTbxuF/3W63bnNr4sbAw
	 DtEqUbQEI1+BJF9+c41KNWkpWlt1s7DQL7XbTfn4+rnBHvMHhCqsKboe2mNeT/7uhqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
	b=b/FU8r4egp3+bXjd55NkKjXIoi0QH+RqSbvOlCANNjBpTcRJ7wDrvXJoTCtgHueSULV+
	 okaxpxPgVyXGFLH9yFLK0yanR/YNVSz4JKXj78m757XcfCwzRRCMzocGXhoh6K16lmE0H
	 eQjgtr0NExtzI9UR0CwZh2aorTE5zDM62332seZpSddiKIq0NoAvs6Yg9Dp/QN7vBcP5q
	 fUW/p2TvseKM0V7BgUR0TW2dxU2Q7jaxJ40NDEu7t4h7f7K0x5qaW76s0ZZdEYwySvftO
	 bRfsmZiq4uH3n2v3gM+RISfPkr3JKjHgmsV+5gtO7E0mHoZYPVicdEr7zFmkj4dLUGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOStmmYn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055FD606A32C
	for <oe-linux-nfc@lists.linux.dev>; Thu,  3 Dec 2026 07:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOStmmYn
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3aff7fb5faeso185021fa.0
        for <oe-linux-nfc@lists.linux.dev>; Wed, 02 Dec 2026 23:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282114; cv=none;
        d=google.com; s=arc-20260327;
        b=hLbhEheVuGikKFHWmMKhpWUhN1yLyZhTpe0UASeTz4iU4wZs0lpAKGfiQHdBBSmPq+
         XvlNSuSfhwJp1tJIBRFEF/e16PXg6LylbivaW5HUN71dnBNNnoEy8gHtcdWnWR3wrL3d
         LCudczEj1VLG3dKoKYjYzyWF04mc2IGEAsnJB07Sm02sFCFKFNgxhq4rt3dQK3ijPA3Z
         Hv3ttoYgOtVDoawlEITZIMaJiDcZZRCgUTmfWJAWpYD+XisFR3z5K52yxdL4HW0oP5Jh
         WlurJpAH+xjkxHiAII1H3AO7BTrY0kWr1dYh1U33IHpXB4COs0cJK3HctqDRvguAUC/C
         Dcag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        fh=HNmTwaJpxL6osnXwNVdxyKZXDzs1PKD5wrQryEjJXg4=;
        b=RMot6dJJ81rSJfyOVBErtEVaLiBg8rKqDRkc2r2HHpwzrewNkBMeSqrNslAhPV4zO0
         kB6fj9QPv77bqYnF8m7oPYCypF+QaBQUh1p5AennksG8WDRYfXQ6/N27eEP1y9BpZO8R
         HQWwCiyr9MHeASWo46TF1uQjBZBmQ3nqzs7bPxbg9sfSnI7AoUKwPZEsmJbedoJ/8gAk
         2RDICqrqjmpVQ44C1waXyJQVeQJfBpNaYaPyvoKJUD7Nd+XzFLFmQpbZUG+4JrzKEwoq
         Snkaz3M6h9XOnbszzwtzhDz3/u2Q7mkpHKIcKOhWeDZbNZBCZQuJXNE97mODpVndMycF
         HHLA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282114; x=1796886914; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=TOStmmYnM2aRxgvGl2sYMuUHoXMAYfpZE19NveEu14PAYreyko8pWa1raUvyHVqV9x
         BXiMXhYMv2niwzpOpgSdFezF1UzQhkhEjjoFPtPGGLXujsTn2OWmHrs8Ru8Pp9VsfRaP
         iFUSAB1XS1YQSu2EytngGjORtHfSXFX6pz058nkTv4x4oQka2D9TiNWxGIsPt0pbxSiK
         LTuhkQLyBrCvbu1Tp+o5T8Tz5IOeFnbWN00ZNDwUCc6RcgB4A/ed23xpF96W24jBetH+
         OvLUfDs5SNXx85QOlDp9jsxftu4UGZZ3vO04GnV60/Ta6RQkFOef140bq9oeCZXHO9VM
         hyYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282114; x=1796886914;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=qO69MTW3PrkGqaCNUKcRNXZMBztFWOJdbFwb4uLtFBF92S2ShRhhAE3vs9xtB3Qjgl
         SvCcFlrLmYmn6EUYVhCbyTfX9NYRup/WksFTFYu0EzmNby2850QLacWV/6B2+yNUY3PU
         wavu5YbccYF3DBgkEaSniH2qxHwLPWdsCczo3btz4HNC3Ytez+Xvq0LXh9Y845FhYaa0
         vjVkVsNgQkneY4FOn+halPqM+HEDb/BMOPkvW7PG3M00OwCaVhQmh4Zoz2i8IPhbGA2z
         qjw7rGslFH2xI0yaEbkER3TwcxWfTNgTBgme8LmslLrU8tu+HEeCCuGhBNpxFz3iQ1sV
         O9rg==
X-Gm-Message-State: APuU4Z9Sol4oEwu9zYTYiKOFt/g2dzi37mWoUZUfQIBcrQy4O+k1IVLz
	apZ/du7VWYK2ziNFukXhkZVnDm8jakDMp8C9RCnxvvV6R7vrFEECDKwM9JMsL5J+e3XM8nFsKti
	RrL8tKRvOu+Dbec8jx58iY2QDSeIlpv0=
X-Gm-Gg: AZFdTZfJEDB/NDzWfy+Eg3HHNHi+pk/21/bL+XtReMR/fnVCdLyB9Znyf7gCibhAvEW
	zoXgxc/JT89aRfNneuBNr9D5mnufkzFHwMQkPQtGr9jWNj7DOdGW69r/mudIHMsspUZVQAkkZtx
	/F9SRm9WR8+csh+xcNYQ7FoFv3aXogJp69VY5w+uRHu9Ikik9MjnzEaX9MPY6KB0pZL/u5cFM4c
	HcWuYpeqGsRKH+0j58yXhDzqGoOGdLJkGYXh1geUmJxJdCmv78E6+7O67agjEmKE7a9cpWdFNU0
	nxxTE9qodJj5+3i5SDXn3Cl2Zm5fkf5wov/7KKnIoixAnAefeVegIXEJ4rrRZWcADszeClCkXRJ
	oj1yF/Qhu9agJMVgVBZ3x7D47bL1a8+JHLTXDBu47zSicGTQ7lYoN591yazx452Fqu0fnkxUVHw
	HhKLk7hmI608blcahxEI3iUVTLwujmAs1bZ5/RjROxizaG/fKHjHumdKtRxJQ237ezZpiU2/VtS
	8eDRw8f/tavTzx1jRcZlQ56
X-Received: by 2002:a05:651c:54f:b0:3ae:25fc:66ee with SMTP id
 38308e7fff4ca-3ae7fa20a4bmr128479431fa.14.1796282113974; Wed, 02 Dec 2026
 23:15:13 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:13 -0800
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:13 -0800
X-Gm-Features: Aa3M54rIbtKtSWuqt6v5qIDW3QtQgMe0nCNo-EEk8aXoaI4Av0vvY_O4g_merRk
Message-ID: <CALa7h7EK5ASt=i65D69S=iaGhvNRbUdt7Pm371eU87dFi9vDaQ@mail.gmail.com>
Subject: [PATCH net] nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit d793458c45df ("nfc: rawsock: cancel tx_work before socket
teardown") set SEND_SHUTDOWN and called cancel_work_sync(&tx_work)
before rawsock_write_queue_purge() in rawsock_release().

However, two races remain on tx_work and sk_write_queue:

1. rawsock_release() sets SEND_SHUTDOWN without holding
   sk_write_queue.lock and purges sk_write_queue only after
   cancel_work_sync().  Meanwhile, rawsock_data_exchange_complete()
   checks !skb_queue_empty(&sk->sk_write_queue) without checking
   SEND_SHUTDOWN and schedules tx_work without holding a socket
   reference.  If an in-flight completion runs between
   cancel_work_sync() and rawsock_write_queue_purge(), it reschedules
   tx_work while rawsock_release() proceeds to drop the final socket
   reference, leaving tx_work queued on a freed sock.

2. rawsock_tx_work() checks SEND_SHUTDOWN without sk_write_queue.lock
   and then passes skb = skb_dequeue(&sk->sk_write_queue) directly to
   skb_get_kcov_handle(skb) without checking for NULL.  If
   rawsock_report_error() or rawsock_release() purges sk_write_queue in
   between, skb is NULL and skb_get_kcov_handle() dereferences NULL.

Serialize SEND_SHUTDOWN updates/checks, write-queue purging, and
tx_work scheduling under sk->sk_write_queue.lock:

- In rawsock_release(), set SEND_SHUTDOWN and purge sk_write_queue
  under sk_write_queue.lock before calling cancel_work_sync().
- In rawsock_data_exchange_complete() and rawsock_sendmsg(), refuse to
  enqueue or schedule tx_work once SEND_SHUTDOWN is set.
- In rawsock_tx_work(), check SEND_SHUTDOWN and dequeue skb under
  sk_write_queue.lock, returning cleanly if the queue is empty.
- In rawsock_report_error(), update sk_shutdown and purge
  sk_write_queue under sk_write_queue.lock.

Discovered by static analysis and AI-assisted code review.  Confirmed by
inspecting the window between cancel_work_sync() and
rawsock_write_queue_purge() via ftrace without modifying the kernel;
not triggered standalone without delay injection, and regression-tested
in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) against virtual_ncidev
teardown loops and tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: d793458c45df ("nfc: rawsock: cancel tx_work before socket teardown")
Fixes: 7e8cdc97148c ("nfc: Add KCOV annotations")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/rawsock.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..291f509 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -34,25 +34,25 @@ static void nfc_sock_unlink(struct nfc_sock_list
*l, struct sock *sk)
 	write_unlock(&l->lock);
 }

-static void rawsock_write_queue_purge(struct sock *sk)
+static void __rawsock_write_queue_purge(struct sock *sk)
 {
 	pr_debug("sk=%p\n", sk);

-	spin_lock_bh(&sk->sk_write_queue.lock);
 	__skb_queue_purge(&sk->sk_write_queue);
 	nfc_rawsock(sk)->tx_work_scheduled = false;
-	spin_unlock_bh(&sk->sk_write_queue.lock);
 }

 static void rawsock_report_error(struct sock *sk, int err)
 {
 	pr_debug("sk=%p err=%d\n", sk, err);

+	spin_lock_bh(&sk->sk_write_queue.lock);
 	sk->sk_shutdown = SHUTDOWN_MASK;
+	__rawsock_write_queue_purge(sk);
+	spin_unlock_bh(&sk->sk_write_queue.lock);
+
 	sk->sk_err = -err;
 	sk_error_report(sk);
-
-	rawsock_write_queue_purge(sk);
 }

 static int rawsock_release(struct socket *sock)
@@ -73,9 +73,11 @@ static int rawsock_release(struct socket *sock)
 		 * before the socket is orphaned to avoid a race where
 		 * rawsock_tx_work runs after the NCI device has been freed.
 		 */
+		spin_lock_bh(&sk->sk_write_queue.lock);
 		sk->sk_shutdown |= SEND_SHUTDOWN;
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
-		rawsock_write_queue_purge(sk);
 	}

 	sock_orphan(sk);
@@ -168,7 +170,8 @@ static void rawsock_data_exchange_complete(void
*context, struct sk_buff *skb,
 		goto error_skb;

 	spin_lock_bh(&sk->sk_write_queue.lock);
-	if (!skb_queue_empty(&sk->sk_write_queue))
+	if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
+	    !skb_queue_empty(&sk->sk_write_queue))
 		schedule_work(&nfc_rawsock(sk)->tx_work);
 	else
 		nfc_rawsock(sk)->tx_work_scheduled = false;
@@ -195,12 +198,20 @@ static void rawsock_tx_work(struct work_struct *work)

 	pr_debug("sk=%p target_idx=%u\n", sk, target_idx);

+	spin_lock_bh(&sk->sk_write_queue.lock);
 	if (sk->sk_shutdown & SEND_SHUTDOWN) {
-		rawsock_write_queue_purge(sk);
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		return;
 	}

-	skb = skb_dequeue(&sk->sk_write_queue);
+	skb = __skb_dequeue(&sk->sk_write_queue);
+	if (!skb) {
+		nfc_rawsock(sk)->tx_work_scheduled = false;
+		spin_unlock_bh(&sk->sk_write_queue.lock);
+		return;
+	}
+	spin_unlock_bh(&sk->sk_write_queue.lock);
 	kcov_remote_start_common(skb_get_kcov_handle(skb));

 	sock_hold(sk);
@@ -239,14 +250,19 @@ static int rawsock_sendmsg(struct socket *sock,
struct msghdr *msg, size_t len)
 	}

 	spin_lock_bh(&sk->sk_write_queue.lock);
-	__skb_queue_tail(&sk->sk_write_queue, skb);
-	if (!nfc_rawsock(sk)->tx_work_scheduled) {
-		schedule_work(&nfc_rawsock(sk)->tx_work);
-		nfc_rawsock(sk)->tx_work_scheduled = true;
+	if (sk->sk_shutdown & SEND_SHUTDOWN) {
+		rc = -EPIPE;
+		kfree_skb(skb);
+	} else {
+		__skb_queue_tail(&sk->sk_write_queue, skb);
+		if (!nfc_rawsock(sk)->tx_work_scheduled) {
+			schedule_work(&nfc_rawsock(sk)->tx_work);
+			nfc_rawsock(sk)->tx_work_scheduled = true;
+		}
 	}
 	spin_unlock_bh(&sk->sk_write_queue.lock);

-	return len;
+	return rc ? : len;
 }

 static int rawsock_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
-- 
2.43.0
