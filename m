Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625184;
	b=ZAxBVW633+jSHDUM9L5Dqm3ZVCLpIVe6e57LITJojBNcU/L81ZRTRGY7tqNNzm31Xfel
	 y7PNapL8AjP+w43xlULZKzNihiRM0LfwtDnR+MMk+5NN6rAMAnUndwZjzOqFYAT7N8rSR
	 UM8/grBCpygQKP98HfKzyDWXcbykl02wIQxkaFoIY2XegZ6kcPEUYmhyNFaXU04EQsCus
	 cTHwjPhpzgKtrk4JQ5oFOa6HApdsSzLnMg6DlLLj4Pp7SG+vVK2Rm2X42RWkuUsZRYF6s
	 SuN7UsH7geGU8LUGXFcqKDom4DKhB93R24miXmPRtcIPQV8ABbS8SXdUikqFyl+etEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
	b=QlSgnk5+gAZvK0FdGfUnk4YzRIh7eVoRyVGLswGtdpN2ZOShyP84u19rokpaR/RpkoZo
	 /nySMiRPj5VoIPihZ8jHPQMx0xRLrdzQoUk6QoK6w8zABlO5hRuK0+Tksz36xTrqf11PB
	 i+79z/aQ06TgXHG9jtWj+9RApwDy3Y1BFGKKjvbHOqwO4aERX0hnyeaKIjp2sL1Y4tMSx
	 fLf/mhb2Xh0z9eX/3MX4PKVFbgaNtxBwT1yltDEtOm/I91zTCwyPpt5bVsgbCmZgKuI1w
	 9xD5u9ONOlJF/DMr8FXiQ3QouRNgA4UAgp2AuNkU/u6uXmabhbDZglw6UvfqqzxPOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCCyD2eP;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8556D606A32E
	for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 20:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8556D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCCyD2eP
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso804574f8f.1
        for <oe-linux-nfc@lists.linux.dev>; Fri, 18 Dec 2026 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797625182; x=1798229982; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
        b=SCCyD2ePgMdWhbVvfjdKkJ+ZkO7pFZ9WJIWaOIhaWEvL3Lc34XwZYAJI9M9F5Zov4Q
         ACvKD77DqIyJ+6Ar9qSgVzgP+wLbgYD/DbJlRyJzyteMKnImiZCAkkS5xrKYwl/loDhX
         MVvACG7X9WmqnGb5CHOodKK7enpS5InGzh5FGVIcOkIDQMQMgLhI9UOyQFLU9s8zo65N
         TryMPzGJyq47W4xP53dTjsq8XUrPaCEWK1RhEjtlaG4HYlm8nagTfjEiPZoWpLBW5chR
         SJ2BSLesDaHgXTRoDEeJph/rqhyD5xpzFp24bJzztfPWf/6XScdBwUKcLPrMAI3CmXNK
         S/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625182; x=1798229982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkNym9lgjmATcelQgpKIwz8fhsr6ghKdadWBLS3n9Nc=;
        b=i6qYjaCnxMpy3kmuJCabWQD4x9LIUExdZx1EAsjSKL9FJNpBS3B/dOlQ7iKU5P7nUo
         vKk60IOR7Q9njN65DRec4YJDYVur/3RMp/mpxVXDX1t6FjtzAaNdRFj8V+PR40VpS3JG
         N1Fi/3qa/8bV2r+qnGwjt4pZieuMhR/KnAJDsokIVv/XiOnPK3xkr+Gq8ROJ4dkT3Ov8
         IcjHYZLEH97YdG2Mn6VUH6unG86bWZrJ7KD8S9jDv8c1NGTZ5WnzWGZeiUaOzjKcPzNL
         XvpDuX5ieAcrzgKZXOokTedCHWmDFnb0WUmYCCRAGSOtUR1WIKaP6vpYbDt9OtoIpKJU
         WC2w==
X-Forwarded-Encrypted: i=1; AL+hErFycgrEMQSwlfgcdkg4vG7R0MUYgpI+Z99lPaDTEFHNNZf9KI9swFhdO76cc9jMxOPRDhlpHcCzT+0uYic=@lists.linux.dev
X-Gm-Message-State: AB4q+uG538qKMZyg8m0F9WMD7UBGJFqQrVB4CgW7KjXP5oJtCYVPDyg6
	rMYT23LKcf8AxFruXdDQcPOJrVnH3GKWI4PuACpTdoQXDJ2WfWgWeGvI
X-Gm-Gg: AZFdTZfl30SSJYGTJHauDyu50xC76x6is4UMGWnIxSYUZ5m+Gr6usVD9M2UTcWnXxrg
	9A9clsVoHnVUxKI8LxumbWz8xTiWRSg7Hf7lIlX0XnfcqEIvrjcsvTsFw65/ORn5PfzhQsRhBDZ
	PeEz4VeUtRfWZ2t2UxkU93/5S3FyURFXFcQPf+HIvlaguGHx58JHmXE2rPBdug8QAbqKYmFnQd7
	YHdShg0fg7RaynGCcTrMsViPDTk231NH5rpJJc/FBxkKeJzHBiipZKB1SN8cEiaK9ncImzZ7PDu
	8qapCWc3Ps6cYhSzFn/9RiOu5IKNMPdMLjKawC+MPQqSLrAlXZ6gfpXuTHOH4yGbsMyx2+jeQ2G
	cjwo91a3NN3egfs4kqBpnbsz9ZMGxv3NJV9ih2fanl7jDbmoOl57wLQBiO3j4XVQgXcH74Gf3jA
	yEhoIlDueGeixaYfrkGyPIehDL2GyU62rDFAPrlbB6UdvOCuox/jW1GtZHKUFb/uIsYthB0mFBF
	Bv/Hs2582spfZSFNe29Jj79803ln5YmtLyFvqYYbSvCRPeB7Ya0J6Wi8JRvqlNqPUxkeDZWMWe1
	z7eRd9rrFAKVcnEugPhOTdikzT0yxnOo24mg5bYLI6nd5jiert8K/esHVfC0XalbG4Qr/IUPYIx
	7k/3z9qJHcojXmVZH
X-Received: by 2002:a05:600c:46ca:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdade629femr26057535e9.14.1797625181955;
        Fri, 18 Dec 2026 12:19:41 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm16844001f8f.25.2026.12.18.12.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:19:41 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Fri, 18 Dec 2026 20:19:22 +0000
Message-ID: <20261218201927.1956829-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Kees suggested adding a typed pull alongside the peek, with Bluetooth
as the first user [1]. Both helpers derive the size and pointer type
from one expression, as proposed in KSPP #140 [2].

The NCI receive path can inspect a notification header with

	ntf = skb_peek_linear_obj(skb, *ntf);

and the Bluetooth HCI receive path can consume a data header with

	hdr = skb_pull_linear_obj(skb, *hdr);

Both return NULL and leave the skb unchanged if the complete object
is unavailable in the linear head. A successful pull returns the
original address and advances skb->data by sizeof(*hdr).

The existing skb_pull_data() takes a byte count and checks skb->len.
Patch 1 checks skb_headlen() there so that both the byte-count and
typed interfaces enforce the same bound. Is that the right place for
the check, and should that change go through net separately?

Changes since v1 [4]

- Add skb_pull_linear_obj() and use it for Bluetooth ACL, SCO and ISO
  headers, as suggested by Kees.
- Rename skb_peek_data() to skb_peek_linear_obj() to make the linear
  restriction explicit after feedback from Sashiko [3]. Document how
  callers can handle split headers.
- Check the linear length in skb_pull_data() and extend the KUnit case
  to cover the return value and skb state after a pull.
- Rebase on net-next db491aea7cb9.

All 32 net_core KUnit tests and all eight virtual NCI selftests passed
on x86-64 User-Mode Linux. A virtual HCI controller exercised each
receive handler with a one-byte-short and an exact-size header. Each
handler rejected the short packet and decoded the expected handle
from the complete header.

With GCC 16.2 on UML, the .text of hci_core.o matched the explicit
skb_pull_data(skb, sizeof(*hdr)) calls byte for byte. The same held
for ntf.o compared with explicit skb_pointer_if_linear() calls. The
comparison covers only the wrappers.

The four affected objects built with W=1 on x86-64 under both
allmodconfig and allyesconfig.

I asked OpenAI Codex to extend the KSPP #140 RFC following Kees's
review. It drafted the code, tests, documentation, changelogs and
cover letter and ran the checks above.

[1] https://lore.kernel.org/netdev/1797527797.ba561d51f620b906@kernel.org/
[2] https://github.com/KSPP/linux/issues/140
[3] https://sashiko.dev/#/patchset/20261217171114.1457818-1-christian.sagstetter%40gmail.com
[4] https://lore.kernel.org/netdev/20261217171114.1457818-1-christian.sagstetter@gmail.com/

Christian Sagstetter (5):
  net: skbuff: Check the linear length in skb_pull_data()
  net: skbuff: Add typed helpers to peek and pull linear objects
  net: test: Check typed skb access at the linear data boundary
  NFC: nci: Use skb_peek_linear_obj() for notification headers
  Bluetooth: hci_core: Use skb_pull_linear_obj() for data headers

 include/linux/skbuff.h   | 30 +++++++++++++++++++++++++
 net/bluetooth/hci_core.c |  6 ++---
 net/core/net_test.c      | 47 ++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c        | 12 +++++-----
 net/nfc/nci/ntf.c        | 20 +++++++----------
 5 files changed, 94 insertions(+), 21 deletions(-)

base-commit: db491aea7cb921dce7a66e8442d50840eca041c9
-- 
2.53.0

