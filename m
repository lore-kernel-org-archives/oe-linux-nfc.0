Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282126;
	b=0gInFy6ofRToNpdeJUg7YV3g5Zks2nsVoCsqNxeAn22IbyEoGB2hFkVif/QaQe3WlDIz
	 oEklLE0N5wQqJJvFGIYqgfnGvK69m8eEaomDoj+JP+dQ9J3uwoli3vUMniEAysJaAjmWP
	 iYHadiiEjcW9qZuftPkN+/zxTnj/HNyHrsQMiSn2yuraO3cNComVVTZPlu43d+cGY67Ye
	 o9Yk/eutUf0M54JfxGwK1Uw2sapRKcZUvimHmscci4YPZsqINzMBX0BAGQvPLeFD+tgN6
	 erX91qfUDiq/pWZb56kxuUHcu8yS/sJfw/7z0ioD2KyvvotMu+oDPAIykT71DBRlWhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
	b=ml9hDnRQ5nFJyRDyi8THqrZrKwlnW6Cw+g27e9gz8EdKD4KvQzArzJv9Y3KvyHBlByPa
	 d8SdSQAU72JNVMFRr7lM1iWo3nyPKnn9M6KMf1eJ4sPsM0GSVsfYafzzs7gsLeowR+Gpm
	 mEa49jFZjRob7GxgHZEJ4QYL9IJJ9miiT7EyPB43JXR0NGCoyYvbL+ghe/NvmAuvOkxX4
	 LmAaOpyeCsSMVPO9MndxxMYWL8VKrS/FAyXq0no8Jt8cRwseQKA5PJOer5FP4CX9T1ezd
	 AJwP3PFK8E9uh/bXxqojl68dnpkCTRhbeo4ZPsDjYhourue/3YpknwYTPIByR5qUR4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUXNuYfF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3278606A33C
	for <oe-linux-nfc@lists.linux.dev>; Thu,  3 Dec 2026 07:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3278606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUXNuYfF
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso96003851fa.1
        for <oe-linux-nfc@lists.linux.dev>; Wed, 02 Dec 2026 23:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282124; cv=none;
        d=google.com; s=arc-20260327;
        b=QdDtbD+d4XBFjlTCwbQxG3nTPQpbzhx7R+ee6tqRErBAvtDPeKFGyhZ93LrVkR1ogN
         oFz2wpCj/mN6pUnP/PPmtW5LW1aOL/JAdsE8v3mvfCOlxzbkqxrilFdwWO7Oc3sdDPp9
         TikSc2Dv76O9Ti5O3VCYKQ/JN1FLi4cu6ZKxRVdNeNVV8Ecn1smAPjmxhag0qr84Q3+H
         XSlaF6hSizXK72w7zM77mF2CFYv243DU290f+X5kZ7dr/JdJ4gY6vkimnkXBzkoxJ4oV
         1W5FYMokoh/KhOSgO/bIhmTK3gUAYraCV3DeKbHODlzqNdg2ZK2j4IleSPBAQbMAkhck
         mf7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        fh=8p8VkRxxxyGe/mh3IpFqtbgonmjZ6ah5IUEj8i33ujU=;
        b=a/+/wDcDut5UHAqiE6Z5gDySoakqppyFrjDO4628acnwKzmIxVsBMXXZhQAksOkzYE
         Khfr7uMJFcNKDSRIakPex3Zg8Gn5hwdO/cDgyHXdNjng1760SVU2NWat0ZnMSBh7L5Ni
         xthm0KtGwGF9GpeQfzBnXUtIe8wTu8mpnEVCkFJaf10gplT51vJp3y7UcGrvpVll3fqE
         ddrtq5mfBQXdz7bnRCKgojaKXMHAY6BlP1mWPnv/Y3DvFLbrjJC+L1X3f3FNAiK4aHW0
         bkSC9L2/IWVTB0pje9VovQY0sDw8twG8Ve0eM54BThr/Mcf+rmyMTIvhEeSr1yADCs/7
         SbLA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282124; x=1796886924; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=aUXNuYfFlTPkN3JxtAAT9bsiIpsI2spMUjeh6b92I0pkAZFXmwcPcLbdhW1YMWpyoJ
         UdlvdAXyZtMok2xbkkcFIp6fclwe53GvNBBHRBVnEOqbV74G7EBAsSt7jspUknWFyj35
         6mjmv/7Y7W9nnbYHbvMq9ZCt1kR8fvWdrB8QvdJySRPuf3vJxSJ5SQyfrVT6A4wB5XCl
         CoGyvPG4GYGBEa70/D0qvAy/SPSUT+N/ilNRzfIDL7Gs2r04IaO/F3APL4phshGRwF8O
         oYzKkrx2HsuvMwbozD6xPUZ1ejivZoAHy2L85P70xMVfIz6mhUfERNfDyFWvxRFkDRvD
         yv4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282124; x=1796886924;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mnEv9LvRYRV/MH+GYwFzwc6B6TacGtwZuPLooICkcYE=;
        b=Gtotb+ZqIS6IdilIW/7gur7DwFJuX/2hHlArRXdwZI6toWZcRGcXV/W9r14P/lD91t
         hPLj6f+s7yUhkLJU7PipITvkaxiWD81414e2/B5bwvRDul/QglmTcyC3rW71CgiTPRKR
         8WO8acJ7UgC1NXJ8qjbDnkQII0W1phAwW9KnZ36vh9Gkgc+f5P+ohMB0nlGKG6nepeWl
         UZnBOf15K6UD7GBf4F4Pb56qFVG9RDy9AzaWJLJX8lTxnV7CcDxLWxkeEks+pG2lr3c8
         CIq5IHP05P24iM5Eu5YtG/2kpnY/IJDKovyOZk3DvlrIvE+lwjTgXRFXfx7lT4YhrShU
         NYog==
X-Forwarded-Encrypted: i=1; AL+hErGTWJ0sK/gPZs5MDh/v4U/VSzZLhguDkEbmmV2TkFJi2gGbRIXznLt/WZ8BCTuNW4x3emMTMV1KjOuZM9E=@lists.linux.dev
X-Gm-Message-State: APuU4Z8OxfJUU3TKfjJ16V47kIg/EG8hRc4g++HQcXnxSQCWomncZR5N
	fBYaWm3vQl9EHM/OLlLf3FUFbUFQB4h+U1FpYoFZNr8r4I0XPliCtVZJBxlae+GltM2fpUsgADH
	EKN3UAR1EOO7FGEQaJX0LB7EePJBGipk=
X-Gm-Gg: AZFdTZdt53tUgur7L63lFWYoRLJmBksqJWZHyfl65g8qT7UUm91fsnaNbnin65OQ/uX
	tg3ZnIZ1XcecSJUNE6udTtaQfLlgWafUSkY3jBaGvveu4GRlepV7yXe7walsuEPeQDABEVx84pg
	grfLBjvuzyKcSv9B6T5fCDvjGAMwdx+/Aw1IBwdfirOZxT5F+k9RvbYlxyD9xSDsJr7a89nLqae
	Bi0aHNUDmhDXGbauTI+OtRkQdh26Lj+tEjVOR45GhAkbh1N6riP1L5X6Od5Zona6p2GQz27ADxO
	2HVO9GGlZ+6X3D1y7Wv7gg4Yx+kLP907LDg67JPjQjCIrXX4/Hfhxzq0GN+Qoc/Mv6JVyodyGON
	Jptpn1/4WUQebZoEosCpS20o1kpFjUuxrLD/ZjHD1JSXqzbZsHy1T8BC+N39eOrW4o7MGMELhUk
	LAWvCvg5HgMTlQzfrVM03wWVOZLPth9IUknP/inTZYkTVs3AzvtapK9RHc9Fwx5rmFur30I9Ywh
	XpKqWaf3gdC/so9t1DPgTw=
X-Received: by 2002:a2e:be87:0:b0:3ae:bb4:ce36 with SMTP id
 38308e7fff4ca-3ae7fa43839mr126468151fa.24.1796282123777; Wed, 02 Dec 2026
 23:15:23 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:23 -0800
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
Date: Wed, 2 Dec 2026 23:15:23 -0800
X-Gm-Features: Aa3M54paqU6MmpoQOucMvwPDW665TYmDHjxcRZJB4EE09M1mCriANnshvlDI-p0
Message-ID: <CALa7h7EC9DV_3Y_gbQFZPKp4twti4=jPsvYFPfwwsMBPS0KXOQ@mail.gmail.com>
Subject: [PATCH net] nfc: nfcsim: stop link and works before unregistering
 digital device
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: krzk@kernel.org, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module
unload") partially addressed a use-after-free in
digital_send_cmd_complete() by returning early in nfcsim_recv_wq() when
!dev->up, but it did not close the race completely: nfcsim_device_free()
still calls nfc_digital_unregister_device() before setting
dev->up = false, shutting down link_in, and stopping recv_work.

While nfc_digital_unregister_device() drains and frees every pending
struct digital_cmd from ddev->cmd_queue, dev->up is still true and
nfcsim_recv_wq() can wake up on an incoming frame from the peer device
(or timeout) and invoke dev->cb() -> digital_send_cmd_complete() on the
freed struct digital_cmd:

  BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
  Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
  Workqueue: events nfcsim_recv_wq [nfcsim]
  Call Trace:
   digital_send_cmd_complete+0x76/0xa0
   nfcsim_recv_wq+0x30a/0x6c0 [nfcsim]
  Freed by task 64:
   kfree+0x308/0x530
   nfc_digital_unregister_device+0x1e9/0x2e0
   nfcsim_device_free+0x2d/0x1c0 [nfcsim]

Mark dev->up = false, shut down dev->link_in, and permanently stop
send_work and recv_work with disable_delayed_work_sync() and
disable_work_sync() before calling nfc_digital_unregister_device().

Triggered in QEMU KVM testing without kernel delay injection while
unloading nfcsim during active LLCP traffic, and verified fixed across
200 nfcsim load/unload cycles with KASAN, LOCKDEP, and DEBUG_OBJECTS
enabled.

Fixes: 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module unload")
Fixes: 204bddcb508f ("NFC: nfcsim: Make use of the Digital layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 drivers/nfc/nfcsim.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4d..f3ddae6 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -411,14 +411,14 @@ static struct nfcsim *nfcsim_device_new(struct
nfcsim_link *link_in,

 static void nfcsim_device_free(struct nfcsim *dev)
 {
-	nfc_digital_unregister_device(dev->nfc_digital_dev);
-
 	dev->up = false;

 	nfcsim_link_shutdown(dev->link_in);

-	cancel_delayed_work_sync(&dev->send_work);
-	cancel_work_sync(&dev->recv_work);
+	disable_delayed_work_sync(&dev->send_work);
+	disable_work_sync(&dev->recv_work);
+
+	nfc_digital_unregister_device(dev->nfc_digital_dev);

 	nfc_digital_free_device(dev->nfc_digital_dev);

-- 
2.43.0
