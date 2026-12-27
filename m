Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385534;
	b=5o3g5+wswtIWyvX35S8ahXsTr9mfXPqj3ScLMQx/TxsZ224FK8rz4JQjOR75vQtYz/BI
	 6opk2vqH+kqgq0tn8hEPjjsZl0Rbl1h0HD1UGrXQv0vNle5s2zH+il0vZ8G15Zf/PeM23
	 sAQoK6Z7Y/B31f8s0dLuBoAc8tzZ/4nMhrsyMORjTHfou4JXUn1lyNwUcPqRv+z6ckrjw
	 b7y1bmX/grlVvyRszNvAYMaFHJ3/QvfaYOHFNBpEspHUkaxnkXaxCAS/oLJXFh5+dk6qI
	 y7MTyIubfI2ijezDQ98xhTf3AmNpygoda16nc4Khms2zBpuaTJyJwwYQrtW/monYZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
	b=oNG7zeH/pKJIbUxZTwicNcD07dAk4Wwcgv7HvAjdyf6qKx5PZahy8cV2qpcFPxlyLmkY
	 VqPHXAEDp5kWHWlsaszfXN3T45QMwEczczlVs+KbfWj82vXWcK4ALcbkF1Ejrfxlt1i+X
	 47T79iJarF22m/skmQwAhPTUduGj1/P4q+bn5OTny1KSS7VvmmuKfjnhLIXfvzcXesz2O
	 uDRuJzejiDe71QONZdpATfnwDGJLxOV5AX1PmN80YRBNQ6zMJHxKY0XqldLgTVKq+z7Wa
	 RmFZIkzh3VkCU3Jl7Ot1TZYKfYwmsFW1ztBIaqHwSy36cS84ilfiV3hz0uPwVF27nMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmNEeg99;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEDF606A320
	for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 15:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEDF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmNEeg99
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59c999af7so32587945ad.2
        for <oe-linux-nfc@lists.linux.dev>; Sun, 27 Dec 2026 07:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385533; x=1798990333; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
        b=QmNEeg99qgtWjssj0TqD5JOi1YlQiwM3u61YgvX3BnKLv6OmWcnYm3AVse7BTkN9fn
         KP2arGGNZ/UbOA+lnivrsqzyy6HZAxKz4wjUq39vKZruL+dymJF1tIpRJenmFZ/xyJT3
         QxwwprDIoRjVoVl/mhT3Mnc7a9faTAvDcS+GeUjBmNlTb+NqpL2MGYSZwFzOmCH/jNcG
         Dw3++0nlf5O8f3gI6h4A/y+hFYqpUZCWl3WzzLzYG/bW5TKpZehlWc+nuXyTcS3wKvza
         hdEantoBXjMzyaID0ZAiKaPm6WUjd+TDyXE8aPzt/Mf5ZBuIi9xec1WLCpuNJzpX79es
         U4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385533; x=1798990333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
        b=Ah3isjGfUJeHIHctV0vjdxGqFIa3yasNcuxwRoUVQxK1RNVmVuS4oxzd3OzwfDn/nx
         eEVC1Xgbe/zlEgOs//Uwq+OsizZMvYrWHeXpUBvGCs0UbbL4Ca2CVvYLKe/CP6Jygwon
         47LszJCjvs8DvHzttN6dGU8gpJ/0Th7zhjWfAqeHu7UgPGEYnQ1SuXpColFM+yrISRmX
         nz4QbxKpoFW9C3YSFHTeoMBFXIf4qhi3AHlqLPeRwn1MpJXvcz8kpcsrQpkGQCpZd4KC
         jLimtN3p9w037QKVkDiqb6NnvfUS2jMNnv7NWxhwHyvgH6cZ7X8PymYnqG8YzjRGzLF6
         +25g==
X-Forwarded-Encrypted: i=1; AL+hErFpM6nLbL0ok6TVtUA/W0Uwxsjf0tD0gq/K/w0QTVUxb/BoNE77zf/MlUlph2eRKsIHzmbFWA/TIS1m+0M=@lists.linux.dev
X-Gm-Message-State: AB4q+uEq90w/3d2WPyUo1atVA2YNqJeNEiJnKbr1PyiuveB12fG1LVmg
	hOWK4G5H6gGY2M201I0JjLbHgieA6GXkz/Z3d0bGjnmnBIGVvn3yRLaz
X-Gm-Gg: AZFdTZe1niAkdDpLgHbPNXP3rETKNlAW0FE1QDeXuJD5VtN/WH3+/dS2wVK0bqcLsJ3
	VX4kzbi52n5mrwcaV+az2rKILsmKcGWN1wMYe/Ts21y0Sj3wSuYxQAolPyIKcK1NaKc3Hfit2F3
	89XnTNduiiq4wlMPAITnL5oHcTglmX20VPAljgh9lNsne9UcUtrAMA3crNi5IZ3jC0WzPhPpLZW
	8WnP8gmrTY+dot28LzFnUXp8jHfMwM3IKM9FneilzcY6DHKUq2vl7V4PTQPuLoRdiuM4UZMDaRZ
	qWeguOSl/hDU/msbzg59/xqpnNBqtRVxkEIIfFyTupRE/yBCWKzgm1YWQIC6PX5HuMwnQ5QdsQM
	sfvUj4Tnw6XWqfckzYxX6bhAp1nrT75iqDaP1qRChJqQLRxS8k8K8sEkt9ARlvnidHMf3GmsXes
	S+T7mQuVcfFz7nVHg996JojxAmZKPWboNtUP12NWlcpHRTFUPqVnvOXn+tC4G0pecirAup4r7xu
	ZK6X+aJ7YnH7gDe9q0ksEiPCTyF2gZlZ12bQnD4s1faIhbe+HVsh2u4QOivjCOHM1AMkG9M6nSM
	Cbs19asbD/Gor6z4qnLfqQ2Uh2yReMTlTMn5KY0ampv4vg==
X-Received: by 2002:a17:903:1c3:b0:2f7:6b86:183f with SMTP id d9443c01a7336-2f77232bb48mr158640945ad.39.1798385533346;
        Sun, 27 Dec 2026 07:32:13 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm108348875ad.24.2026.12.27.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:32:13 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: hci: validate response length and pipe in nfc_hci_create_pipe()
Date: Sun, 27 Dec 2026 22:32:05 +0700
Message-Id: <20261227153205.854622-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nfc_hci_create_pipe() casts the ADM_CREATE_PIPE response skb->data to
struct hci_create_pipe_resp and reads resp->pipe without checking
skb->len or validating the returned pipe identifier:

- If the response payload is shorter than sizeof(*resp) (5 bytes),
  reading resp->pipe reads out of bounds.
- If resp->pipe >= NFC_HCI_MAX_PIPES (128), a value above
  NFC_HCI_INVALID_PIPE (0x80) bypasses the caller check in
  nfc_hci_connect_gate() and writes out of bounds to hdev->pipes[pipe];
  a value equal to NFC_HCI_INVALID_PIPE leaves *result as 0 so
  nfc_hci_connect_gate() returns success without creating a pipe.

Validate skb->len < sizeof(*resp) and pipe >= NFC_HCI_MAX_PIPES,
returning NFC_HCI_INVALID_PIPE with *result = -EPROTO on malformed
responses.

Found by code inspection; compile-tested with W=1 (not triggered at
runtime).

Fixes: 118278f20aa8 ("NFC: hci: Add pipes table to reference them with a tuple {gate, host}")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/hci/command.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/nfc/hci/command.c b/net/nfc/hci/command.c
index af6bacb3ba98..f784a00a16c1 100644
--- a/net/nfc/hci/command.c
+++ b/net/nfc/hci/command.c
@@ -225,10 +225,21 @@ static u8 nfc_hci_create_pipe(struct nfc_hci_dev *hdev, u8 dest_host,
 	if (*result < 0)
 		return NFC_HCI_INVALID_PIPE;
 
+	if (skb->len < sizeof(*resp)) {
+		kfree_skb(skb);
+		*result = -EPROTO;
+		return NFC_HCI_INVALID_PIPE;
+	}
+
 	resp = (struct hci_create_pipe_resp *)skb->data;
 	pipe = resp->pipe;
 	kfree_skb(skb);
 
+	if (pipe >= NFC_HCI_MAX_PIPES) {
+		*result = -EPROTO;
+		return NFC_HCI_INVALID_PIPE;
+	}
+
 	pr_debug("pipe created=%d\n", pipe);
 
 	return pipe;
-- 
2.25.1

