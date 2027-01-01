Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813118;
	b=D3Kp6GqSqpJD9uduoXGm2Gukxa4lOck7htQLTcXjoTf6h91T46/3DpD0MnbLbZWEucaY
	 ukVGKeCZkpJlHIfxmGPD6jUNZIvUQ2Ual+iBaiDLYNrzEEEHS7m6GgrqFQyBKWqW2Bjuu
	 RPEBly9c90sH58km/LZmKCzOr0CuRYRabHeg7xCi12YbZH5Xe+1UefzjYmbpKq0eKYtuh
	 WeGk518wuis6L9R+j0VWT5ouYHIkZHmgnncSr+qZW+jS+D16jWu69bWaGUl0uI9++lf0D
	 Q06uv00U+aEVeAA92TPjV/Emssi0GuJbSwDfb2M/Kqu2kjIoJUlKkZOIrnnt6WpsLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
	b=zxttfhnJAXiq9msctcUepS0/Sh2KvKwR0OLJ1OvJnMmVnlhmF30+TkuuTLmTk33htQ95
	 vmOjyScJO/VuCpJjth7W5N2e8Yz/5fjE4eNUhlpCdWc+J3hSg8xjTPEjIYQ3b1Uhrkoqg
	 AeETvYnV6DVSRBpbnVPR91OyzPvQw8RXRhKesMysKlAwH7/ra/jtqdrczYMS948ZPpuJj
	 qOaFqrcrUBq+vsE3+3Ts+IAEqGG9lM5x0W6G0DqefplRoThwVT6qgqk14NZbDrke7Di7m
	 CXpW7KE9SP3eTc6s6JlpfBj/zJll0f6QokfGTNqVy/4ccCmXlz9dm/nve0Ym7xPfvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aL3aLxSQ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7DC606A686
	for <oe-linux-nfc@lists.linux.dev>; Fri,  1 Jan 2027 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7DC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aL3aLxSQ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f743644693so49260625ad.3
        for <oe-linux-nfc@lists.linux.dev>; Fri, 01 Jan 2027 06:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813117; x=1799417917; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
        b=aL3aLxSQkzNhavHkQz47Y8ob9KoHlPl8wDD7Vxcv/yucPN7/uk0p30aB6fwSvcRGQf
         bZ3CqjtZmfe/fK4w3zFjz0ylKS9wHX9KCaKKLgIsOUP/f2HpeGIX1JPfVRj2gyH9YZue
         rKa2XKWFVnz1lL1RL20kEO7rc2VdUm5qeT2mMHqCZPh10APuqcZ16xZaACjvrmlPDdns
         i7YijrPLNO4kJ7BFegCBEDDFLtyX8KRPWWsMPXaTfDKzNSj66/OQItT6hD2aitkbIRn6
         OKs+3fd1D8L6NLfgVjIKHeNN4fOS6+ZmGW4AlbqGGnps2W8uCZytA7gUllrD3MW0rJW6
         a6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813117; x=1799417917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
        b=N/mhI31IOx5U3yIQgk5aWmdxfKcKAVFVfMZTZyMQNm5n4v0Qc5CJmZ4iocbGC66oN0
         cqW0eQhDFfsbykjVoJ5gMSNvCkNNPxuZP7bnuEF28n3TSNkdP6WDpu7hObVUeR+NFXPU
         kGUNMzHF3wKmzMScsiQIYtlO59tK2p0L4AWcW9SnDGLyo1GqlVnqYfM4CDcOJmAHJU+x
         V1s55gc+5TlN+WM+khnp6PFhfOSRCKbfkRx2DuHn6a4fkcVAWeNDaduRb24N5oScqJ6o
         eCVf4umvMkJXNwPS61HCDuaPxti6I1LQRICZoWWIyOebEpwNWm1EcSUEAgqt4TsHOe8r
         ZbmA==
X-Forwarded-Encrypted: i=1; AL+hErFYNIPIlZhe7nR2AJ1dDj+MNFLdRZip97uKluEPjqwLlvGjKe0kVoTjgLcVrsOirIn7GyS0w+mfkDuH6GI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEq6siXWXA5eZqWCQvaLT+23mJ7W7238JFJWyHduTDlp9IXOzFG
	FCkWF/yb3godV1al4hI0JAsXVRw4P1mwe7Evv44zVJA3WTU5lTluIHMW
X-Gm-Gg: AZFdTZd3IKc+ZRvH6KTaET9AS6u767KW2ARxHETPX8/BVy2iweNd8EVMwF0DhzoPerQ
	NELio8taOVO1Yx7DLZhzAWsxuoTlVpF1RrOTihVcQy/Dtl9Tc5Y+bXRYaU/VnzPm8QSG5iyMFsE
	CypWhyc/72fox8lCownkb8RpYDxK/Lbv8r3ucqvq/faDEiKN2wb1q8W3UOghJKSp/9SaCmsTnqR
	OBcCkAmchbI46IOKKX68eTRO5s0WQ7dUViiEJc2ozAbSJLssl9P0ojDqaPsb+axtrR1jBqy31S+
	giXmWHVRYcGcoUi2x8sCr6QsIwRZrCSueNMGm9Ixzpzc2FAOBISAn9i10ushH0XNVFC+eewtyaT
	ezXzqwmXi85gH7rJz95xKy2xyATN6wxzL7TiabWJYC/TQnW8AsdMHLJ/gLHU8wfQmCDigNIamHK
	3Ey2WY6WqAMYqxXjwjka1EgVgOVQ+e1fWA42PX8Alx7g5j2q2m2L++FbcGBE1EVvDGuR6Ev2yQf
	+SBfDZogPpVfd9y3Zard/RfH8advdaTgUE2jEx4Z70qU2wTKcXtb8v6DHXlE0tHojcORErd68Ah
	4JMfwPqJpvMD5JQ/ds/Ho9oSlUaHdCSUwEaeYcOf/Zb5iw==
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr271183015ad.42.1798813117481;
        Fri, 01 Jan 2027 06:18:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:37 -0800 (PST)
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
Subject: [PATCH net v2 1/2] nfc: llcp: free the SDRES TLV list if the netlink message allocation fails
Date: Fri,  1 Jan 2027 21:18:25 +0700
Message-Id: <20270101141826.1960754-2-congnt264@gmail.com>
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

nfc_genl_llc_send_sdres() owns the SDRES TLV list it is given: on
success it unlinks and frees each entry, and on the nla_put_failure and
free_msg paths it calls nfc_llcp_free_sdp_tlv_list(). The nlmsg_new()
failure path returns -ENOMEM without freeing the list.

Both callers, nfc_llcp_sdreq_timeout_work() and nfc_llcp_recv_snl(),
ignore the return value and pass an on-stack list of entries they have
already unlinked, so the entries and their ->tlv buffers are leaked.

Set rc = -ENOMEM and jump to the shared error exit to free the list on
that path as well, like the other error exits of the function. Found by
code inspection and compile-tested.

Fixes: d9b8d8e19b07 ("NFC: llcp: Service Name Lookup netlink interface")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
v1 -> v2:
  - Set rc = -ENOMEM and jump to a free_list label at the shared error
    exit instead of returning directly (David Heidelberg).

 net/nfc/netlink.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/nfc/netlink.c b/net/nfc/netlink.c
index 224bdfa2dd0d..900efd0f0ad5 100644
--- a/net/nfc/netlink.c
+++ b/net/nfc/netlink.c
@@ -371,8 +371,10 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 	int i;
 
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!msg)
-		return -ENOMEM;
+	if (!msg) {
+		rc = -ENOMEM;
+		goto free_list;
+	}
 
 	hdr = genlmsg_put(msg, 0, 0, &nfc_genl_family, 0,
 			  NFC_EVENT_LLC_SDRES);
@@ -420,7 +422,7 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 nla_put_failure:
 free_msg:
 	nlmsg_free(msg);
-
+free_list:
 	nfc_llcp_free_sdp_tlv_list(sdres_list);
 
 	return rc;
-- 
2.25.1

