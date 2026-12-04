Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364415;
	b=WNBJtsfz8nfqEQZcXhtwN0SsXjX275V5Ru2PmlK7twd4F7eesKU7x4uEdbKABizoeIr9
	 oHn5QX7XuSZudTxZeWcYK/oKBBuOmfkx0I8wYtB4LOEc+fFWOK8eVz1/U+lFl4YDTGaMb
	 gn3G/ZwDG1R1z4qp2RiNTCO7SEihgnWdIifn/asVbg/f+lrSHqwsHBz8KsZypgFcFUltQ
	 R5y/UrdWX4VSQFM1PJIzctxySpFvfVqkyO036SZhllvcclCN0YyySDG98plyGYUTqq9Vy
	 Hr4hZrvjsWUMt4iWECez0QAiDlrPJ/KgynnX3b2ycyKOwV5heQKWQIPWhIDH52pje5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364415;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zq7lSCX4A+BPbZ34FPK5os4BgRJ4XJVdNM+0Eu4TpjM=;
	b=piknU7HXvkkz+rZYbce28rBS2gUi4KKi/TKTjz0lC8fizysbZBvcypxscVFnHmfti498
	 9RvrGt6k4G8POLotvAU/8I9LsTm2GWuadh4LnWOSCi6xIUx/lhIxpgczOjkzQML9Bai7U
	 vdUN1ksLZTYCxxsgdUn6ykmjIUnY8ErtkoIWKOCP8N8qsH+tSvY/WvsVFQyDiLKUftqLb
	 a0ISmqiAY1uikD2r9vNDxsa/wh5ToEZikbGa41fxMwOS9Hpz9Su7m5rnlKwe+q2h6khmB
	 R7K9eftaAB9JlLWnxmMToWoAMuObkEdzL3eXmQFvCuGf3vbYWs7xYalImyK3lgol0/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7PuyL9i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEDF60A261B;
	Fri,  4 Dec 2026 06:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7PuyL9i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364415;
	b=eHJqTwhFIcW32cuF84LPveEN+XGbzD922TvGwyaNrRsGyszUmHy4hqtxgjHLC7YcWJRi
	 nyHg954KoQhGObK6ravJQ5tSsuKKg6iOgX7szen7Wj6sGiYknq1bj0MDZ+zyg44IgsUhN
	 oos0RJp1dki6HqL8TFqBtTLBCfYvGWV4/Y8U/cOpVrNSL0WFPnz3pHXPnRQllqiGvchzp
	 byglLcmeHAKo5s8bw9CmQVko231GjrA74fVAJhMSV9w6CpjoawJR0EE8pG6vFygbO01Vu
	 iDkyh3Gt83NXy9ZhDp8T8XVM6M7xRUUB2tWxAi0epg90+HfS70rg2a1540GWcDW6c0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364415;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zq7lSCX4A+BPbZ34FPK5os4BgRJ4XJVdNM+0Eu4TpjM=;
	b=qlgBTyEPVCKkBLeP8E0q1O34hSGWD+4N8jk1P82T29wAJ1e8vN6CCi01l82eY/Ip5M4t
	 EiokhkSZ68xcTqBRNOHCJt8XrjirU5POmoQFLZzxsEd1Ga+DC53fdsPkfafbsnF2TzXRP
	 HnhX1ASVu4J2p+fRLGy5oyhReXTKHWS2mtj0PGbN11nCWA8DFpZeWpXzlJgeLyeWqLgUb
	 o9xb3kPkGyZMg9zzUDM30T89jpwi2szwqkRF8Xwy1ORxxSba0wDtvlLk+48CF8H9LEJN5
	 SJeLbqk4bCvGl3pazKRM9DMZemgW8V2FlCpc4IJfMy3nt6naLs+Qfv4JTAE+0mSBMVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 337B31F00A09;
	Fri,  4 Dec 2026 06:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364415;
	bh=Zq7lSCX4A+BPbZ34FPK5os4BgRJ4XJVdNM+0Eu4TpjM=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=B7PuyL9iYTdvi/VSTPMmfpZnuTHwXOY61YzVvroJylPUHqUeiY9PYVPrzgo2k7Vit
	 2qQOvu2bg80Pk4wBT9t4o9b3z7ECQoAGTQZBkJD+580o/2EofNn4yMr3c/sQKo30Bf
	 VpCXQ+eYR5myIZn+h/pft08RXurZGsrIFmxHnzFoMitlhbiYfy15Um3AXnLzRIwmAw
	 RZxRXGdBpBLVeBFaocinKbkBkR5oIeLBHE28L8+kF2qQXS33zKUPZygrVEgZZwWp8E
	 2yhnRho+Uxh+KqApGyfIOFrC0WOVZwOKOxIvpCVrEgDJBILtAl2xu9GZvvlrazyRzw
	 Z4UNj50rcpBHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBA494D932;
	Fri,  4 Dec 2026 06:06:54 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: rawsock: fix write-queue race and
 sk_destruct deadlock
Date: Fri, 04 Dec 2026 14:06:51 +0800
Message-ID: <20261204060651.488-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364411; l=1488;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=CIiJW9Dnzgn73LiPtl6056KiAlqQBKY4t0jNkwVb73s=;
 b=NF7q7Sw+4IqgFMoqZ5yVxisCckhV7/zv6DF1QZ8syVryqS/WMUGlbY25ZzDX0efNJ0Ux7EoHq
 j3E2vPaZaigAy3DYX4hmDz7HE0HcY4lloUDEvZLdGweN1pxywYCg3rV
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes two teardown issues in net/nfc/rawsock.c:

1. Patch 1/2 serializes SEND_SHUTDOWN updates/checks, sk_write_queue
   purging, and tx_work scheduling under sk->sk_write_queue.lock,
   closing the residual window left after commit d793458c45df ("nfc:
   rawsock: cancel tx_work before socket teardown") where an in-flight
   completion could re-queue tx_work during release, and guarding
   against NULL skb dereference in rawsock_tx_work().

2. Patch 2/2 moves nfc_deactivate_target() out of rawsock_destruct()
   into rawsock_release() (process context), preventing a 30-second
   self-deadlock on ndev->rx_wq when rawsock_data_exchange_complete()
   drops the final socket reference from nci_rx_work().

Changes in v2:
- Resend via b4 web relay (v1 had broken diff lines from Gmail wrapping)
  and send both dependent rawsock patches together as a threaded series.

Both patches were regression-tested in QEMU KVM with KASAN, LOCKDEP,
and DEBUG_OBJECTS enabled using virtual_ncidev across 3 x 200
iterations with zero timeouts or warnings, and passed
tools/testing/selftests/nci/nci_dev (8/8).

Bin Luo (University of Electronic Science and Technology of China) (2):
  nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
  nfc: rawsock: move nfc_deactivate_target() to rawsock_release()

 net/nfc/rawsock.c | 54 +++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 35 insertions(+), 19 deletions(-)
-- 
2.43.0


