Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121158;
	b=lZwskbJYB6Edv5btZJMdtulGa97Su2yaXp1gxkV2Z+HE/enb4EMLZIwTeFmgo4v+Ko0U
	 YbKasOwKGwmU2xeSafL/9DoWSZwaEhyGCWiMNuJCAG9KgW1FlIEZuu0IMJp7cSXBYWLZu
	 gbftpXxX6zsclNLMabGfFyTXZseoS8SKVvrpN3BMjgOwaJV6n9GmgLb3iXg38qBYCTk62
	 KUVfKk5Xyg2SG8C0I8tL7owqtLn4Fkmn5sT3wyRUJcbq1kcWRN+YSkjAVAI4Dqq7gFkaD
	 hulMPpzSmkgwTc3b958F8GqlOqh15/SBWQ5UYpKCjGhoCcM6zNHnJJFreBt5a6s+BGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
	b=AEUiT64t2fuvWX4Qa9VqRwl58/VG2eQXYHj+zkYB8VxlLXDmJztOoYxbP5lx9jS+BY2z
	 6ifXUVzXsi08JejJZGxsdw5TINMQM8PsEXtdhQQsqO0s3wZCPmQO3Ym84z+SRgggp02u8
	 PuSNHMAGNVAOkanqdMxcJklw5xe6sbSRrWNfwoeYHrNG2Dg6BuNLikBEMXT7RQ+uPJene
	 zFBXVV9NKkozuATyepZQJJUJKOllzS+eEa2LIoadH6xy1kRKafTICU7QhJSU92UlvYjjX
	 Bup5UKM9745I5sSeZXSMDwvRv/W5sVVUGtjgUH2m9shskyENrFVhojuBiyt/+1xC87A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/14Tzuo";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FBC606A31F
	for <oe-linux-nfc@lists.linux.dev>; Thu, 24 Dec 2026 14:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/14Tzuo
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1859010c88.0
        for <oe-linux-nfc@lists.linux.dev>; Thu, 24 Dec 2026 06:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121157; x=1798725957; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
        b=s/14Tzuom8soLdiEKC9PVIyPPfMzGVw4m9HYH/OZ3DTycJI3nf8zUGrWpS1nQboIDB
         eFU31R4ocBbIwZuEuQXVIQiDEOw23aFCY4N9vxMqMMkUVjhi77GxcQmR3R4zpn9U8eGv
         /lHQNyJW77jvL+I+p1j1EK73Boil44Rjq1vo7d8xOiBGgIyPuwZGLbTtpHAH/2Mz37vB
         vXSPzMBGOMttH9yLESN7XFF+UPCBwojOtuzgfADMchtBLHcxWg8sNvW/mqprg4UsZUWx
         vk8Hu7ucux4ZigSGntZqR56VQrrDGwvAvpDPKhi0KO0bBziHHNQTH++YgiY0YrzKKz1k
         TBqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121157; x=1798725957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
        b=kU08vRKoSzHw7LWKMqaCUl7ks8ytupI2eDPfE9/N2v7vvkrItZPeP0fSPQarjxGkHT
         f5/yt0nmt1YKjUKIFfRdyVI0wWQXAnzR02fXNtAv2EnsrVdaJ6MqNXDr52G5ID2lT//Z
         K6A1yVnwyloqKOBvxvARPQ8IpXJO9yvDIyRImvAPoBsVZOMI9iGj/3i0sD1PM/ggm9Am
         CgXvImb9Agh8IAzcrry4xQM5TdtS6LlAYAcoFTpCF0YIR5PkrPsmXDfyg3NaBXeFiP3z
         R/UWi3OQeqGX/loubJUCZ5veO1WN2oAPrcJTRDu3bdc66QWrnHEyyioOOM6Y9neFcoYV
         X3gw==
X-Forwarded-Encrypted: i=1; AL+hErFO9eWa22kqEk+Yfs0NCOQIonzaYQ69gdK6ms2I2orfkCZTm0qWr7Mgu0pR6qLsqRJWzYsMsU6ZAUsOpiQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHE0b2Be3hP2wou0dGp1+/r1nd2/f68YzW6kHI5mp0+fMRSYG5z
	cK1A5T+AxIcZMyzLSRcg4o4cNCuRgxtADx1TaAe/AtLAsV/PCQtjVNiRelnFaw==
X-Gm-Gg: AZFdTZfeMy2FqeWNNJ0yeuzvgprJLXrI1B0uHNkmRXAFNfPEJRWn+fJVqsX+qBXLS1z
	y4VmXkzkwM6/Uw/655TunOtJ2i7kbNMogrHNTfASkLM1X6ELqstbq6Ma5TPg0F9agIOOcxjTxyr
	Cm3Fq9P0x8RTJ5HdGJlpP5NTU8byWhFH1K9XWC1G+7fEVX2CbRIqtz+QDpVVji5dn+S5u+mJNqF
	Vu3NeFQgVfbSNPq3XdmnhWnnvqxJvc9jxzVwoS4v5BssdnmIR8HH+6upOV1vwnOn2ga232jxtXl
	2Y5+gWX6HprLm+tvSnhkVKP9FKn359fgiW2NiEOwtrGCletCOtJlyvvJU4UBy8eSBeyKqTI8WtJ
	7zjgVRvZb1cFIZEdCtOrDXfQHRttaGR05K0Tkh7iRSRvZtfuUJzVt+QnEIjKThIt7G5hr8TlTMi
	hLNCAiUFmqF15CiSgmyQj3jjnqefKStJUv4NHV9PXVSoBO66OTvzZkumkKgOQ21+ZKg3kqkaFou
	AHzKZdNlW6cctbLLQiIpQNnkB87WGZ8wukrtHlz0jf2HkWr+HDkDSvP+9KkpGEqv7lOVCAetM/q
	so5940AmXX3QkS5yrBlm+82OyLjwRVlyKTxYPEu4bj9MuQ==
X-Received: by 2002:a05:7022:b183:20b0:1c5:b555:1310 with SMTP id a92af1059eb24-1c9b837630dmr7538455c88.6.1798121156766;
        Thu, 24 Dec 2026 06:05:56 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm40435283c88.2.2026.12.24.06.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:05:56 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink message allocation fails
Date: Thu, 24 Dec 2026 21:05:49 +0700
Message-Id: <20261224140550.1456835-1-congnt264@gmail.com>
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

nfc_genl_llc_send_sdres() owns the SDRES TLV list it is given: on
success it unlinks and frees each entry, and on the nla_put_failure and
free_msg paths it calls nfc_llcp_free_sdp_tlv_list(). The nlmsg_new()
failure path returns -ENOMEM without freeing the list.

Both callers, nfc_llcp_sdreq_timeout_work() and nfc_llcp_recv_snl(),
ignore the return value and pass an on-stack list of entries they have
already unlinked, so the entries and their ->tlv buffers are leaked.

Free the list on that path as well, like the other error exits of the
function.

Fixes: d9b8d8e19b07 ("NFC: llcp: Service Name Lookup netlink interface")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/netlink.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/netlink.c b/net/nfc/netlink.c
index 224bdfa2dd0d..8ee7da80eb7f 100644
--- a/net/nfc/netlink.c
+++ b/net/nfc/netlink.c
@@ -371,8 +371,10 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 	int i;
 
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!msg)
+	if (!msg) {
+		nfc_llcp_free_sdp_tlv_list(sdres_list);
 		return -ENOMEM;
+	}
 
 	hdr = genlmsg_put(msg, 0, 0, &nfc_genl_family, 0,
 			  NFC_EVENT_LLC_SDRES);
-- 
2.25.1

