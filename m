Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686270;
	b=qJEcV9dOKC5rhcO+ZJthuNro2UDkQ1Z/h0b6wXqMIUxZvC6LV2ctQX92QHNdfRQIgYx9
	 EzJsOBCjAk8BbjAEEjDfN7P6xI4kcSXGWIxJYunETjF881ioXSz0VMxEmBBjtdKRoEiCr
	 tFBU45S6qsCtxZeuv2benCMBoCPoatSMgyk/yln+4CM2B2grp9LREWwkwI1pk3IucuiiF
	 x6wtXc0X21rW1SpdcP9r6fZl41ae68Eu15KgIi2iibwl4nf2ORQ9StYcuRzgAZUiIgWrp
	 OaseRIuE1lMqQRDwd4tkmaLXmlM/TR+jFDYOkBiLWxWzakoFvmNuWcxC8nKpZu/oo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686270;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Autocrypt:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ed24b8UOPqW3z8Vuk3bFrSXOY5t6exSvR8+PprYU8hw=;
	b=z4SvlTemp+UBjXglEw3SoYw0FFX5AQLc74arsjp8Dhlo/mBCIZGPzDYzj56Wccm/XypY
	 UUZI5ByvHp+G1AUXsgNPJPGn04G91A+z3ejwnnnkuHgcF4/qlP99Dqnu3tRsh8h4YDM8V
	 jATUMZVErqkgVGtjL0u49SZvroGyTktv4F5ERt5ocOVAIzrNElDbwCNjNiYhLRfUHxTGn
	 T77Fd5jZXDD3o83q/8F5PaHFaCeiYTWDVL05/nzAgKAi6r0GmpN42B4i/oPsY+A1+TOsr
	 y9q7410bzbIk3r3qXDyN6Z+YqQn3g+VFVupwpVnmn6V0oGW69+47Or9KbHfzMGgPR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=V9KVKy5w;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965F3606A332
	for <oe-linux-nfc@lists.linux.dev>; Sat, 19 Dec 2026 13:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=V9KVKy5w
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 6DB415340A54;
	Sat, 19 Dec 2026 14:17:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797686265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=Ed24b8UOPqW3z8Vuk3bFrSXOY5t6exSvR8+PprYU8hw=;
	b=V9KVKy5wr1nHecerHviAI8OccVlJ/4lb+GFX4NIJrTuJrjNxJO0CrdJqLqnspWIuMCFfDT
	eFxoXu+Ce8GAS6k08DZBj7xmMlOI+gkzYFLPirntn0pv+OfiBib2KIsTSaAROww7VyHp2H
	acEEAgK4XoDaYmr5YyFFndrkc+onGRg=
Message-ID: <30ce6b4d-65fa-4fdd-91a2-334d5500441c@ixit.cz>
Date: Sat, 19 Dec 2026 14:17:45 +0100
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, cs-CZ
To: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
 oe-linux-nfc@lists.linux.dev
From: David Heidelberg <david@ixit.cz>
Subject: [pull-request] NFC updates for next-next 2026-12-19
Autocrypt: addr=david@ixit.cz; keydata=
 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
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

   https://codeberg.org/linux-nfc/linux.git tags/nfc-net-next-20261219

for you to fetch changes up to f705c88a95c3e0240c42228d13a0aa0da3ed6225:

   NFC: digital: fix target leak after Type 1 Tag discovery (2026-12-19 14:11:00 
+0100)

----------------------------------------------------------------
Small NFC fixes 20261219

  - Convert LLCP getsockopt to getsockopt_iter and widen option value
    locals to u32
  - Add optional pvdd-supply support to the s3fwrn5 I2C driver and DT
    binding
  - Fix skb leak and tx_in_flight accounting on nfcmrvl USB TX submission
    errors
  - Fix target memory leak after Type 1 Tag discovery in the digital core
  - Use print_hex_dump_debug() in st-nci NDLC_DUMP_SKB()
  - Clean up a redundant dev_err() in trf7970a and a comment typo in nfc i2c
    drivers

nfc: llcp: convert to getsockopt_iter
nfc: llcp: widen getsockopt value locals to u32
nfc: nfcmrvl: drop tx_in_flight when URB submission fails
nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
nfc: s3fwrn5: i2c: Enable the pvdd supply
nfc: st-nci: Use print_hex_dump_debug() in NDLC_DUMP_SKB()
NFC: digital: fix target leak after Type 1 Tag discovery
NFC: fix comment typo in i2c drivers
NFC: trf7970a: Remove redundant dev_err()
dt-bindings: net: nfc: samsung,s3fwrn5: Add pvdd-supply

Signed-off-by: David Heidelberg <david@ixit.cz>

----------------------------------------------------------------
Asdlerto Korry (2):
       dt-bindings: net: nfc: samsung,s3fwrn5: Add pvdd-supply
       nfc: s3fwrn5: i2c: Enable the pvdd supply

Bilal Yazıcıoğlu (2):
       nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
       nfc: nfcmrvl: drop tx_in_flight when URB submission fails

Breno Leitao (2):
       nfc: llcp: widen getsockopt value locals to u32
       nfc: llcp: convert to getsockopt_iter

Luca Weiss (1):
       nfc: st-nci: Use print_hex_dump_debug() in NDLC_DUMP_SKB()

Pan Chuang (1):
       NFC: trf7970a: Remove redundant dev_err()

Ruslan Vagner (1):
       NFC: fix comment typo in i2c drivers

Xia Yan (1):
       NFC: digital: fix target leak after Type 1 Tag discovery

  .../bindings/net/nfc/samsung,s3fwrn5.yaml           |  5 ++++
  drivers/nfc/microread/i2c.c                         |  2 +-
  drivers/nfc/nfcmrvl/usb.c                           | 28 ++++++++++++++++------
  drivers/nfc/pn544/i2c.c                             |  2 +-
  drivers/nfc/s3fwrn5/i2c.c                           |  7 ++++++
  drivers/nfc/st-nci/ndlc.c                           |  2 +-
  drivers/nfc/st21nfca/i2c.c                          |  2 +-
  drivers/nfc/trf7970a.c                              |  4 +---
  net/nfc/digital_technology.c                        | 13 +++++++---
  net/nfc/llcp_sock.c                                 | 25 ++++++++++---------
  10 files changed, 60 insertions(+), 30 deletions(-)
