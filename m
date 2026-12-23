Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027736;
	b=yQ72756n+ngF4AsnV+uN6VUK72yJu+P+GGqtAB0xStKLcBadT9ef08PlVCVXi7Vyj9Re
	 S1Y4vCajgFJLT7DSaCsY6h9rqJT8kVcsgpjO6ovNkiSOZGwdaTwMFnH9aA0xK8eHAf8Pn
	 JuPkvGvMCuPWHZ83yHAdZWYfe9VXJMBW88Cee90UFFNJ5p1ZG30v7RhspzKC78YzYCnXk
	 jTeEbPAbQfJwoVhxPdG9nhMCAeytaaHuLPdaUJtGelpK0zT+b91h7lfm9DJaLCYFaIG5r
	 OKEF+j7thDJ8b7Q42CJon+nCFgCMUMAPsbTGUdioWlhmlKoPW4nuBQ/a4X3htBShRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027736;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=3Dr5ljZob/VcZMwriHUoDWqlariKOjUqwlwTCQ6J7HE=;
	b=tIb6jG3+M2wuYFaxNdXJZfEHSObiy4HVIAtRSyMaHqfvRO2wMYdKo/SqzzceAV4tjdvC
	 os3v2lo28+Kpf/gCjCSUN8mAPq1ixxflHyy5WdIOA5s6PGv1d9IJxsrwycKPm0kEnJGX0
	 nucfyJDDUhHx5drPXGzX1sg0O1otLYD2BeGnaAjtstx+ar3qTfk4qFBYNrD5mfBZuARCy
	 zBvzFKyXJd1WFyEEkhB8AlE+WrbeX0fn9omsl4d50yT8b9JO/UM6274g3YUhyYJxh2elb
	 iJaApOFf7UEPtHm/znLb4Lq7rKLlFGHDG5hdn9x7I97IkhrPFi0XMgpeqsPXk7OLy8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Z505PDDK;
	arc=none smtp.remote-ip=104.207.68.11
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9180D606A33E
	for <oe-linux-nfc@lists.linux.dev>; Wed, 23 Dec 2026 12:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9180D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Z505PDDK
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jvW4G2bHyz2x9B;
	Wed, 23 Dec 2026 12:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1798027727;
	bh=3Dr5ljZob/VcZMwriHUoDWqlariKOjUqwlwTCQ6J7HE=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=Z505PDDKObsKsF/qFrb1TBrf9ipxOCrN0msbDH3apbhYysk+E8W+OdqTbyPrl6eRF
	 PYlb3jF/TcsvyXcBFtjbPRIzUfbjpxvRU+nVx7xK/ZbMbh2xO1oqrFQEpzvgD9ObEg
	 ki9Muiczhbx45DQw9P41EM1JXlOCJu6Sy3SwNdVF2t218UFO9Yz6u3s0HXiTBsIXRC
	 QAv8pvBCglaRQHicwQ1wnQU/Es3V1GvfMS1P1Wb0ls5EjN+ZouaxrWX98miu2hQL44
	 3D/EtccvXUR2bLLPIvgU+RLGZWZKthrqlPi51255Zl2b2Jn6s6m+iUXS8NmVNQR1F1
	 Qo/+jRl/Hx0rw==
From: Ilyas Mallah <github@ilyasm.dev>
To: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH 5/5] nfc: fdp: bound the parsing of the CORE_GET_CONFIG response
Date: Wed, 23 Dec 2026 13:08:18 +0100
Message-ID: <20261223120820.41792-6-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261223120820.41792-1-github@ilyasm.dev>
References: <20261223120820.41792-1-github@ilyasm.dev>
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
X-Envelope-From: github@ilyasm.dev

fdp_nci_core_get_config_rsp_packet() reads up to four parameters after
an OK status, but the NCI core only checks that the packet holds its
declared payload, which can be the status byte alone. A short response
is read past its end, and the result is stored as the RAM version, OTP
version or key index.

Stop at the end of the packet. The request still completes with the
reported status, and values that were not received are left unchanged.

Fixes: a06347c04c13 ("NFC: Add Intel Fields Peak NFC solution driver")
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/nfc/fdp/fdp.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/nfc/fdp/fdp.c b/drivers/nfc/fdp/fdp.c
index 22a91628a94..51ae2a2c7a1 100644
--- a/drivers/nfc/fdp/fdp.c
+++ b/drivers/nfc/fdp/fdp.c
@@ -619,6 +619,7 @@ static int fdp_nci_core_get_config_rsp_packet(struct nci_dev *ndev,
 	struct fdp_nci_info *info = nci_get_drvdata(ndev);
 	struct device *dev = &info->phy->i2c_dev->dev;
 	const struct nci_core_get_config_rsp *rsp = (void *) skb->data;
+	const u8 *end = skb_tail_pointer(skb);
 	unsigned int i;
 	const u8 *p;
 
@@ -626,20 +627,29 @@ static int fdp_nci_core_get_config_rsp_packet(struct nci_dev *ndev,
 
 		p = rsp->data;
 		for (i = 0; i < 4; i++) {
+			/* id, length and at least one value byte */
+			if (end - p < 3)
+				break;
 
 			switch (*p++) {
 			case NCI_PARAM_ID_FW_RAM_VERSION:
 				p++;
+				if (end - p < 4)
+					goto out;
 				info->ram_version = le32_to_cpup((__le32 *) p);
 				p += 4;
 				break;
 			case NCI_PARAM_ID_FW_OTP_VERSION:
 				p++;
+				if (end - p < 4)
+					goto out;
 				info->otp_version = le32_to_cpup((__le32 *) p);
 				p += 4;
 				break;
 			case NCI_PARAM_ID_OTP_LIMITED_VERSION:
 				p++;
+				if (end - p < 4)
+					goto out;
 				info->otp_version = le32_to_cpup((__le32 *) p);
 				p += 4;
 				break;
@@ -650,6 +660,7 @@ static int fdp_nci_core_get_config_rsp_packet(struct nci_dev *ndev,
 		}
 	}
 
+out:
 	dev_dbg(dev, "OTP version %d\n", info->otp_version);
 	dev_dbg(dev, "RAM version %d\n", info->ram_version);
 	dev_dbg(dev, "key index %d\n", info->key_index);
-- 
2.53.0

