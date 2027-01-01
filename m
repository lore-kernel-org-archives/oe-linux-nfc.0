Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813122;
	b=sgA1Q/VybvzZS50YPpC0zffcWaB5cghSH+7Cp/gTEicTBKewmWdMUO1A+3pSPzYkeEUR
	 GTDNKywLe8GMXW12EVckkNvpS04ZFZvCpjbVfUYfB3/luMo2RvwhnIc3vaASL5bZpM+81
	 DkiWN8T8qZ/GtNJGzaDJYnvALzhu+gye0P5c//isCvEQFLzt7tjEWQBQT5y7WN5emAzA4
	 q+UAlj8hxonDTkRD5qmOkmDx/WQzRe5UESICloDbNGT1hl29+ZcuYy3iK2pPjNOn1tWvG
	 rds+s22jVkYF4zAh1CX2aR1wveG7euNBm03/WGUcbV8WppyuRgJNSh1mMXIM4KbW+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
	b=IlSf4PXCLbprS75kMDHZ7+ehe/RBlXQNze+8RPoNiT4WavgaQDMaJy/f9q23AKxGehKi
	 d+puz/TO2Q6u19+P+cR6Q0GmNW6iEENpSRUCOpa9p/SI2TFPjiFtKGkiqFobXu2bGuemE
	 KciZEV2+cgmZ+WPfk3o0FUFEXISRPmQN0HEqdu39I+siXkDSo9ot8fVP0/ypp0jOdSn5b
	 xLEMcKBZ2h/LcNDdza2A0BSlrXyYziv61PQ0qpWJU/4ucn6/ng0tP94xxcVLR1rRN0tY5
	 EA8zizDyNN0RIX5J1G4dBz4BigPQlUeU6vSeWc4tYAqXL+nSa0Z7r85UcnoTum8Pl+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d3GreyE/";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C613D606A689
	for <oe-linux-nfc@lists.linux.dev>; Fri,  1 Jan 2027 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C613D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3GreyE/
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so3982509a12.3
        for <oe-linux-nfc@lists.linux.dev>; Fri, 01 Jan 2027 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813121; x=1799417921; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
        b=d3GreyE/tvZiWhBjuKSgmRY2l3O+OWU0K++PNVUzYpVjyiVRw12eUz6sOiSXkkzhel
         y4CR+KIFcUlpkpxAGlDpoQYmoTbU4Gr3fWskwYwq68E7TqeWVBNpw0GlA0m4VpCuO9l2
         jBdSc92OkLJRzFcai+tTI3bZcGttkNNnuEFYKMg4rlPG5nPDOFFi5E7jlVorFdtO0YpN
         ao90KF67FtXu5HwiSY44YktWsrIHYVYknkiqVU129xQlYRZSYrdFpc0yFHWahosAq+6o
         lTE3rTq919RwZ+H/KIKq0lbBfpX71NHWdSNxIZvFufBC0Z8rEDCEk+EqFgJhAxm68Pp5
         Trmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813121; x=1799417921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
        b=Q+XkgtOs1n2v207CpsHCrN0uuYxGmJw6iF0l8XGk/ZJEY1b0rfjdS5+HHdPaIWJW51
         EV6u17BPNO+R4XJNilGt460rRs8FBwhi5eKa+wr0Wly2rddtXEgVrUylscf7x0nr8pn3
         ECecGxVlIr0J18+hS4/1AGiE3ryBeU0On/zXwj4b0Mga14DtU/FSLlxHX9eY3luS1n49
         v8k9f2/MLK16k+0fV0QCU579mFY3K/RAzCpON67Q+FMghleiNVLyIr8GYGTwXv33ldaQ
         pt4BGA2bBf5qaTy3J5/U2bxgNCx4MYylKAQMg8EvMiznNCN4gJzW/NaNRuzy3pkOu+Mb
         /ITQ==
X-Forwarded-Encrypted: i=1; AL+hErEoutfpXZwhpZUvYnndNbzMkRL1WKEv/pmffBieOPzscRtOJiypEREyednGUx5k6FxjjiTSckcU3f/rquU=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1DVYO7ftk08kgkzR8ZEsiBcWSNSCOUw1ZPdCrxQtsWW0zE4hy
	2An7gsdN/yMaTAYwPGJNFsUqOwxoCklmJHL6m8rygxcKntKIR392JhTM
X-Gm-Gg: AZFdTZcDaMbqgL5OnXVcro0AKue3Na5Ic6lJQCmHpftaJqThj0CsEFkGZmVYV0l4HaE
	lYrolu7GyV+FTh6VFYhj0fGm6P+QGyJpKasrRs3m6QPVeXy12bgopLeXqS7kK5qiGU3fGe0ENVP
	H+yHa0lg4o1P81qvWdcsvI3tH64DN5sWs4+R4W3EjzjMv3Q+tYWAbwXRuPbB8/S/TawWE08wLBP
	KTMNGx+wLwO1o/yOaZCJ7ra6igoo+ldJGQBototouPyKFwWy8sXgDEja7ezeQv2wAzoUCiBst1C
	XtuT/V4OkHUrl6RC2s43heJUc2Zd94Dh+0BioYTJ7h8b+d7ZFeyeTBU6vy80fQlOZZEjNZyTEP6
	CUqYGqkbQU0SZD5dOQtoujT773T0Av1yYJb3BClunGY8KNKWrcZc2+4X8vNJy94LafSxPxyNZ6k
	YZgvvC78rOGipx1ihI/LmXkYs63IIIuWeUWen7jsKbcQeDM4IDpjDidONlijlsvqskZ3NlXDR1I
	T0GPDsa3dt+CqGd0rdW4s6vgjhVMmZiC8RDXRHcfkSQrwqd3G3BXzgvCchMueGpy5QJZhCAYGiu
	Xx7Cw90SeMXqTLHiqpqVHFfz7n6PjhTACw2XrYp6sFFQGg==
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f7722705e8mr250597665ad.68.1798813121075;
        Fri, 01 Jan 2027 06:18:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails
Date: Fri,  1 Jan 2027 21:18:26 +0700
Message-Id: <20270101141826.1960754-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101141826.1960754-1-congnt264@gmail.com>
References: <20270101141826.1960754-1-congnt264@gmail.com>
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

nfc_llcp_send_snl_sdres() consumes the TLV list it is given: it copies
each entry into the SNL PDU, unlinks it and frees it. The exception is
the nfc_llcp_allocate_snl() failure path, which returns the error with
the list untouched.

Its only caller, nfc_llcp_recv_snl(), ignores the return value and
passes an on-stack list, so every entry built while parsing the received
SNL PDU is leaked, together with its ->tlv buffer.

Free the list on that path as well, matching nfc_genl_llc_send_sdres().
nfc_llcp_send_snl_sdreq() is left alone: on success it moves its entries
to local->pending_sdreqs, so the list stays owned by its caller. Found
by code inspection and compile-tested.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
v1 -> v2:
  - No code changes (resent as part of the v2 series).

 net/nfc/llcp_commands.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/llcp_commands.c b/net/nfc/llcp_commands.c
index 80a00938c869..972deef4515b 100644
--- a/net/nfc/llcp_commands.c
+++ b/net/nfc/llcp_commands.c
@@ -574,8 +574,10 @@ int nfc_llcp_send_snl_sdres(struct nfc_llcp_local *local,
 	struct sk_buff *skb;
 
 	skb = nfc_llcp_allocate_snl(local, tlvs_len);
-	if (IS_ERR(skb))
+	if (IS_ERR(skb)) {
+		nfc_llcp_free_sdp_tlv_list(tlv_list);
 		return PTR_ERR(skb);
+	}
 
 	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
 		skb_put_data(skb, sdp->tlv, sdp->tlv_len);
-- 
2.25.1

