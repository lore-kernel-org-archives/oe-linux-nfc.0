Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364420;
	b=A0pYLvA8xcc9nZH/vfawFfrl7BIBZFVnVt91yvPjWHMC69maFmstDJ5Ugk1bfOJVb3YI
	 ofB3iMidI7ICIYrhuFoYVKUciDfLsMR5Q79vG/wSFIVUmaALI8+apssA0LaJsp1AR937L
	 cYUpHlSuKDT6bAQWAJmw8LPJC9bIecS5VtuFLiCRXh1C4qbTBxVAz/GehkfO/gVAdkZnS
	 u/bA1+CY2I/eZUbhFJRjGywuwcNAPxZ93kdzYUlMRHM1gPwhbOuM5xOz9HxIbQNVt5g/o
	 3f2WrQcwLoDxSGQ2zWvqu199fKIj2U0F/s7zt40n5YiEhL2w5J+ri1hQVqa9V1iX4Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364420;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AvkcFBUuxhXaaGy8KoWpR/P2gorMeEVciChacbPg5cc=;
	b=kpnbLKE2Mgv4g23CqXmqwae9BQae+xFGIYl1+Okj90bHQ2Y0IcH1EpYJwcy/1jqqAm5I
	 DVI0JHu1yooTgEKcFkJkMiKjhUM0U8g63kE9E3mdlZKknx7DQ/h0X2G1rtTLBOCWIXPkb
	 N+ANtV0Y6e+nErZfWYO3+jP/7x9odrpe6Mwfri7ZTzuJMIVFWSymN8TQW1ql78N/g9hjI
	 BBr+3cZrWT+U+tK9n6MZwk/gnBRf6b8lLlZZTh7+edvllp0Q44m1qrXzMjCjV5fiTqNDk
	 iGSTQ0jWTFyq25LcvWNbhxQOJ/PyevqwtXAMt9Jc2+/4NNg6+pt0Skd2h4YT4xIpdNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWapoNiW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3767D60A3833;
	Fri,  4 Dec 2026 06:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWapoNiW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364420;
	b=yCu66Lj3+s6BMtbfPYDNpkbDyP/gQubu4qn3k7M3lYkG4b4tEWMwKd0PSHZWLcFF9z1Z
	 V/9+CbJReaaozRfySGPvLfC9xM8yxB/RCv8VO9jwHJlbx8HnQjtpePOyLJNyLWRa9Nmyj
	 nDtQi2393JXQ3GhTw6i/kAud+KozQM3Ifq7PGvV4DE0t9gYfHASAI7udnRHgrB6CUcNmj
	 6LgK52lnxvGCqZg2ajOOxU7VcYjWS1AGpJLmQoraL4drjUuyCC7Q0b5PE9rUvZZz1Rk8I
	 lA/yqnT07JxOmQs0Rvqe9gyn56RDntD2KI9wv6OGa2Ri4cqJr9LuyFARb7ndE84NVWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364420;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AvkcFBUuxhXaaGy8KoWpR/P2gorMeEVciChacbPg5cc=;
	b=itvl/pvQ24Uc1cyPtuDPtBEHg6rW9OZzPdsheNSzDfqyu+Ly0nj5tZkxcMJg/F6Vgs42
	 PCX9tcalsFdo2Mfyj3Kx1L0RHk2WjX9+dIjy9OM9+H037mK3jIid4n3DuoR0Q8IbO4SSd
	 Q3jhVbkWi49pdEvR6XjieSEIJl0W6DpR2kTKUuve/+tB1w0bQbhSdzR0hoMu1OMmgXT3w
	 benGnEwRnrQuj1+XzTh5qiNsp3IXcyIVeQIshK0GdjmK8ODjA+BNfIu/fHL6YFmDt+YB2
	 QMawpKUSkkURVojGV0ugVZBfzOcOitj8VL0VJdrvg7yNa+WCwsSwsIdtSrRtByMHzfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 748821F00A11;
	Fri,  4 Dec 2026 06:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364420;
	bh=AvkcFBUuxhXaaGy8KoWpR/P2gorMeEVciChacbPg5cc=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=WWapoNiWpb+AXE/wZ4ZIVu8UDsnCStUgFNUv4nWD68r2nOE1ITQWifpTHCcIUxsWh
	 NO9Rm9u+uzdhWDoH40LQrF6U+cZIfCa2oNL+tlWgaaY4hBVY4t7VkzYHI6U7vZMI//
	 Phv/9vpfMgMryXWCVeFGzSJPW7/tTmMh2LMRb7Y6SDimtV6+E5V87ehfgNZ/jUAykL
	 TArPjpcU/RTp37A9RS3qVv5+GUfrsAs9MtRHXSm2w1bwbhqKUDSanrMEc9kqMQCMXh
	 x7tb1suta3DyHQj+GWEeSr+vurI8ptCWvjde5lfRlHe8N55H7ZIVbUIo1VZYxWhez4
	 viuCip/J43+Cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09DDE4D932;
	Fri,  4 Dec 2026 06:06:59 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/3] nfc: fix LLCP, nfcsim, and digital device
 teardown ordering
Date: Fri, 04 Dec 2026 14:06:56 +0800
Message-ID: <20261204060656.503-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364416; l=1926;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=twPyy6AXrP9ZyzJcvw3Cc9XaEOo3O650le4VR5hAArg=;
 b=dVwY1CHX9Fjz70PiRKIWbTXuxfkU05xdrhpQqmX5q14jEoydHi34dCEhPEtTNFAjmFVCSVlJr
 dWVU/L0q/kGArY7FLKos2EeFYexi6iMJzsh527jpV8b9poaEseZf8FL
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This series fixes three teardown ordering issues across LLCP, nfcsim,
and the NFC Digital stack:

1. Patch 1/3 fixes local_cleanup() in net/nfc/llcp_core.c so work items
   and timers are shut down in producer-to-consumer order using
   disable_work_sync() and timer_shutdown_sync(), and purges tx_queue
   after tx_work is disabled so an skb put back via skb_queue_head() is
   not leaked.

2. Patch 2/3 completes commit 5e7b30d24a5b ("nfc: nfcsim: fix use after
   free during module unload") by marking dev->up = false, shutting
   down link_in, and disabling send_work/recv_work before calling
   nfc_digital_unregister_device(), fixing a KASAN slab-use-after-free
   write in digital_send_cmd_complete() triggered during nfcsim unload.

3. Patch 3/3 aligns nfc_digital_unregister_device() with
   nci_unregister_device() by calling nfc_unregister_rfkill() first,
   disabling poll_work/cmd_work/cmd_complete_work, draining cmd_queue
   while struct nfc_llcp_local is still registered, and calling
   nfc_remove_device() last.

Changes in v2:
- Resend via b4 web relay (v1 had broken diff lines from Gmail wrapping)
  and send all three teardown fixes together as a threaded series.

Tested in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS_TIMERS,
DEBUG_OBJECTS_WORK) across 200 nfcsim load/unload cycles with 32
concurrent raw LLCP sockets and active LLCP traffic, and passed
tools/testing/selftests/nci/nci_dev (8/8).

Bin Luo (University of Electronic Science and Technology of China) (3):
  nfc: llcp: fix work and timer teardown order in local_cleanup()
  nfc: nfcsim: stop link and works before unregistering digital device
  nfc: digital: stop works and drain commands before nfc_remove_device()

 drivers/nfc/nfcsim.c   |  8 ++++----
 net/nfc/digital_core.c | 10 ++++++----
 net/nfc/llcp_core.c    | 12 ++++++------
 3 files changed, 16 insertions(+), 14 deletions(-)
-- 
2.43.0


