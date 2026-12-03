Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282120;
	b=KdmD7IdgIW9Y5NWeOWtGcjEVhVrjonTIyDT5hUVI63VbRVwwIF6yf+pIxvdzkPs01Giv
	 Oosy3084MWjZfbfQRXf0CNFrCSdSAa1Vld7A1vi0ud1KiIv2ktNhW62csdgfyGJhoFQ7u
	 01JE2QhUbfQNGcjVUBjar5Oz2TZaE3Yx0RjpJkC6QSiEYZKInLWKHq2FgEJ70M/FUGCo+
	 7rI26NgQXVLk1avbnI9Dn5TLQGgNc3VobFEPd7mFSpj62HAeLBG1gMBrTVws7L2uE9jJh
	 t35J6pQ8zt6JF8LTixCkBfO6GWjDFpgEoht2CF3jbzTKu731mRPXP8NJwHtFbjiLV5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
	b=Kr2FdXSnMRQGhVA/oe88XJ70UgzX03ejKpTOb5CAGfa0UJ/J9/0+xQgQL6d1sA+aucR/
	 LR04z6p3Lw56JMDCMueQuk8NM6fIdLqr5+4p+5svm886QghEFXdIWoeA8ecmYtxNwKyT1
	 Rg39Eg1ORRgJT4nOmbhvEPIHWtQAdBCTExVLskKiskkO1vfjiKi03B4Cet+NB7VI+AOBb
	 Sq6p+6OmW7uVSBHHVAK19+iA0Z4ha6yBthbxX3N5lJM+nU9I0ou3d/qXkyXhkKm7z6W/0
	 mBkB2o+qdvqhp3wB9ws3ym+Pm30MvBFXQE0SIo3WLcJDh/rzuYJGQi+NOB3GWf6BI+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfMBRBDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C943606A337
	for <oe-linux-nfc@lists.linux.dev>; Thu,  3 Dec 2026 07:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C943606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfMBRBDR
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso138564051fa.3
        for <oe-linux-nfc@lists.linux.dev>; Wed, 02 Dec 2026 23:15:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282119; cv=none;
        d=google.com; s=arc-20260327;
        b=NYXRq6wg8uDw33+hp7zAaQM0l2q6i/8aziWQ/EccHc/CJWTRKF2nzZXEY2ChG9gUiC
         lsGLCYrqt7ZxCHGcJP9Wm2H20jZN2vNXqf3b8U6Gs4ZpkWK3wZdr3dSRqljRoNVEuRQL
         P5M2DvpQURKieaagWpWTGNYpB/pjZt2WhEXW1SC9kopelAD3hyV0oL+cEPEX+6ZHT35r
         l+gOkeIGRC5gESh7RLUlNT3swc6EqTzU49JOtB6rmmO7mhjJr7DHXAgkIotkCPRLoTyI
         hQeQyTWM7yzzsn2mync+eZ5UUXR2WxMjd5zl0RGnQP3uVyEEBG1N5cAttQRmCK6fdBgy
         /zyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        fh=HNmTwaJpxL6osnXwNVdxyKZXDzs1PKD5wrQryEjJXg4=;
        b=YTcVXIcKNZSlcSZ1W29fzmddmFLWEMNgjYuvZwMxxQPzV1g8PVwI5W2+QUJTEP1scu
         5Q2FwVNDKfA9KVmOxukI9AYUN17QY7lpFHCG2/MmoqQAA8EqBLHkrYtQjRJZ22A/GWzf
         I2hrtHhwv+pI0+b99fbi1RVNrAm5bvBFM2J383hEcFNLFBFI4wgcv2YCKUpYSYAgf3qa
         p753h4mYPoPMCHnAhk7ZgULi6Hzg+GRmovhil+ymRsH/JjKE9NUQGqtMdlGsFZ8qcWDh
         0ZStfcnvXGwSio4qA2fnRVXR8pYgzLbQzrGBa9EKdId+oI2kodptRDEtzmEIIZd3yasK
         MKgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282119; x=1796886919; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=TfMBRBDRnlb0wr6qBeyrp1i0TZe19GJlkdqwUpasTE4hVok92CKPn04Efpq8AT+++9
         m2haNnn76VhJN87IRBozZPvd5sIwEoihQpKKnBMm1CN1JNF9cc0fQbynt9bFpF8565t3
         0SdCWGRdXTgJfY1OPejVZzxt2kDUHylfux/r0Wi7fL9ghyzcZkbtsxOnVrtqaIQbIUO7
         Fc85t+jX+AgduIsgYZUbuYSsYSPC4vQjvynSC20PGcuVlyL9UC/hxCWEY5MX5euW+MlG
         q1bdW6OCxTl0lyCwkvXRX6b0/BXtDPgxI0WWf93w27gaBYIBe1XpGEqaYOEgL0jrVkgI
         eVhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282119; x=1796886919;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4c7Mr/cx8vB8LFC0nU8jPl4Rta6IB3wnTp825IBHo+E=;
        b=kiCeIzpN7+LEs2ECA8OoVos4cM9nXvnwnki4+8ALGSBHIALoxamEdo9/hRkKo0rqH8
         3/GMrCvcnWgppMpQ44xi6Dum3DH2HNe/S8NVlDLYNCWoDXFneXfbrve8/lJW++D0J5Tx
         dr6znC8iWCzS+BqMIW+IoN6m0HuVnoOVtHqccElIHdbNwLCRTypiL64UFCs9rEOI/B3o
         eSmTeHbEqoDayKUFECFaNC/oqDAZf29gdtbNcy4nEuJUjVF+QQ5oRVhTdT7Y43bQKwYC
         Rb8zQpuRCnYJksqQ9OOmfFwi+Q5JH8CnkxQ7rqq0EMIwLegWx9/wmVuktPsgGNDWM9kG
         th8Q==
X-Gm-Message-State: APuU4Z+Qq2WZPxMDvxM75pev4NNTpxi9srj1m2ajyMAkaK2OEgub43Gc
	fKsuiPvy96ymq/HLdkcGVSKRFR5lp5FpIIEnW/bAt1sRwRMRtkwr74u9NOByzmxvGBYJ+rN/j+e
	ZDYpiw/hDReCzRH9P+eTWoH9g1+/wKqI=
X-Gm-Gg: AZFdTZcjH4blO2f/44yMcZpSwdfX7MqqfjJv/tVPTfBH2MOQMWshvYMvTMGMVc82VWF
	2BAWpvfVgqgRobFwPEco9eW9pQcZlqE1y/Adr0xbinWSYSfS5Pin80D09o+gEpRRwStJMJWB4qG
	2yOOcYkZJ9IMbQ+y/wRLlF63AraxvXgZVWaYO2/aG7Jq/mcpvZy2ucJF/Fu6//drcRGy5igtud8
	uMDMR5Z3f0+ybkLo7nwFtkBo8tbwbEKRdabFyQp+a01uTNmNV7n0HaRaoPUbt5nJ+poM5xLnXSY
	TCnhjY1jMd+AX2e//+JnuGtHTfC097uItW+7GAbVzc3ubzgN4IQnIKDkqRYJ6o/ysdZR075vov7
	ENeGgLGCFeFCBHwgkLENfDfNdKFolDLlObR9vxeDonOsxLTl/4gvXxmmQuEmL6zKmseTVqaiMeX
	GnQ2lyHcWj3zvAHsVIq65+pSOr8AbkvpxQM6OAXd39oXRqU8PCY8GFG1K5RIoK7LHXD+cVcZUnX
	yg/dhJTyCtQ+VR538NVBn0=
X-Received: by 2002:a05:651c:2214:b0:3ab:2d6a:1a1c with SMTP id
 38308e7fff4ca-3ae7f9d9643mr127004051fa.12.1796282118377; Wed, 02 Dec 2026
 23:15:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:18 -0800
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
Date: Wed, 2 Dec 2026 23:15:18 -0800
X-Gm-Features: Aa3M54oCFQiuja05f5t4iSWA9aG1aVoL8hGp_W2qmazhp2TQS5i8lw5sX5D9EZc
Message-ID: <CALa7h7GjO7+8TZsf+RjPy=7joRUWZZw-ybnLxKRcWq09LnMpeA@mail.gmail.com>
Subject: [PATCH net] nfc: llcp: fix work and timer teardown order in local_cleanup()
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

In net/nfc/llcp_core.c, the LLCP worker and timer dependency chains are:

  1. rx_work -> schedules tx_work -> arms link_timer ->
     schedules timeout_work
  2. sdreq_timer <-> sdreq_timeout_work (mutually re-arming when
     pending_sdreqs is non-empty)

However, local_cleanup() currently deletes link_timer before cancelling
tx_work, purges tx_queue before cancelling tx_work (which can put an
skb back via skb_queue_head() when !llcp_sock->remote_ready), and
cancels tx_work before cancelling rx_work.  Likewise, it calls
timer_delete_sync(&local->sdreq_timer) before cancelling
sdreq_timeout_work, which can re-arm sdreq_timer via mod_timer().

As a result, an in-flight rx_work can re-queue tx_work after
cancel_work_sync(&local->tx_work), tx_work can re-arm link_timer after
timer_delete_sync(&local->link_timer) or leave a re-queued skb in
tx_queue, and sdreq_timeout_work can re-arm sdreq_timer after
timer_delete_sync(&local->sdreq_timer), leaving active works, timers,
or leaked skbs on struct nfc_llcp_local when local_release_work() frees
it.

Tear down the work items and timers in producer-to-consumer order using
disable_work_sync() and timer_shutdown_sync(), which permanently
prevent re-queuing and re-arming once local_cleanup() begins, and purge
tx_queue after tx_work is disabled.

Discovered by static analysis and AI-assisted code review; not triggered
standalone without delay injection, and regression-tested in QEMU KVM
(KASAN, LOCKDEP, DEBUG_OBJECTS_TIMERS, DEBUG_OBJECTS_WORK) across 200
nfcsim module load/unload cycles with active LLCP links and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: c7aa12252f51 ("NFC: Take a reference on the LLCP local pointer
when creating a socket")
Fixes: 40213fa8513c ("NFC: llcp: Add cleanup support for unreplied SNL
requests")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/llcp_core.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/nfc/llcp_core.c b/net/nfc/llcp_core.c
index 74bf817..32530a2 100644
--- a/net/nfc/llcp_core.c
+++ b/net/nfc/llcp_core.c
@@ -173,15 +173,15 @@ static struct nfc_llcp_local
*nfc_llcp_local_get(struct nfc_llcp_local *local)
 static void local_cleanup(struct nfc_llcp_local *local)
 {
 	nfc_llcp_socket_release(local, false, ENXIO);
-	timer_delete_sync(&local->link_timer);
+	disable_work_sync(&local->rx_work);
+	disable_work_sync(&local->tx_work);
 	skb_queue_purge(&local->tx_queue);
-	cancel_work_sync(&local->tx_work);
-	cancel_work_sync(&local->rx_work);
-	cancel_work_sync(&local->timeout_work);
+	timer_shutdown_sync(&local->link_timer);
+	disable_work_sync(&local->timeout_work);
 	kfree_skb(local->rx_pending);
 	local->rx_pending = NULL;
-	timer_delete_sync(&local->sdreq_timer);
-	cancel_work_sync(&local->sdreq_timeout_work);
+	timer_shutdown_sync(&local->sdreq_timer);
+	disable_work_sync(&local->sdreq_timeout_work);
 	nfc_llcp_free_sdp_tlv_list(&local->pending_sdreqs);
 }

-- 
2.43.0
