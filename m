Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796554204;
	b=wM/KaRsJleKC3brCm8LJphUzIVOEL2FbK3Jic95o/fAuyjdnR5DpYZ2z/H+jR/SUpzUO
	 sJI9wVaD4zZTsBeqgFVynowrZQTmMXFn3u8nYqbb3GK+yTLWLoqvDhhh2Hmb4pwlfO9V8
	 XC2Vermv+dahofY5wMMDvTJQqzXxfSZOlo3ei//4A0XKyM3eGLRyY5VarLhIfne+3QiLZ
	 yrrTtJ0PlMDwpZTYmgH9mNKoBst+k1w925ikhem9xMBVWBDPvkThOvXO+I6UNYUBsALbh
	 2NYNO073c5FCnVpYrYxEBMpUQO75eRPfZndv2sqSXDNvNtQ1UTvHYjhC9JtNtg7D1vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
	b=OqY+6TManTQc0PtZKEZvOQtOjCopL9iIvyCxkaqAK9bbSESUe444z9mq5FSeYqveA1ak
	 b0mW8WDAeUyvVvCtJ0ayIimCy0Tzv+nBQq5ZN4Patk/ySWFAQxPf3r0MJSV+9ibT1boeI
	 Xp7DWRgYCSpO1n1XztPsyZicWJ0HMLiSaaTKDDBWMdzKiOnxcx848hTuCIZSGhXmuLjR8
	 U0Dsebxus4pXaDxHjN77TPY1M0p7MJb6leNkIsmRATJvIfHuIyZYUrvGuPJelROD/NHWQ
	 iIs91csUqOS4K3h2khGFdWm9/US2BmzX/I2LZhHG+0O7roo6z23oeBypGI/gFD75HWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aA9YEmCP;
	arc=fail smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C000C606A31F
	for <oe-linux-nfc@lists.linux.dev>; Sun,  6 Dec 2026 10:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C000C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aA9YEmCP
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2419556e87.3
        for <oe-linux-nfc@lists.linux.dev>; Sun, 06 Dec 2026 02:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554202; cv=none;
        d=google.com; s=arc-20260327;
        b=A9tMODKdPu876e8nPB2B6FDTvIsS8m9ptQx/6+6g5FDTNj/L90IvBUikWfX0qnFiAk
         Bo1zsPBvxD21C7oQcP8IDCCl5D5ZKKmRvH0ONp0sPXuy5VvudINDPDMTnPFCWuAJVkQO
         8GA3td2MsNBMK3fTUaI3faqmLKPkzAUgJYuSQir+ifgQK7vOr+NPvMaiQJlRZVT2boPZ
         9MAA7jn/7b3O0M+7lTpeJkHo8JVQ65+JV+s5l6znTq1OwwQLaMFSGT74Ssm5J8uy/K6G
         4rIj8BrfhZX60R0SDEUJ3whxnhlUHBn8ZN8eTmSxhfbS+CNgtqupCe2+97KjQ4B5hxLF
         dPZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        fh=ouseYk9lBAKr0H8CwrmZnjHjGQ1yHT4HFFAsvdwUbeE=;
        b=d5T2BSwK943So8X0AIfK5C9wLenRiQCVyUc+J3crayg+/O/HJ+RcoNOVxdDyxONLdP
         H116nKGt1nCJCw+hcwkWol4q9T4hV+3UPdLx/nAWOiIzCBbwJJ2LtC5qS1Y4VFcSVMjQ
         n2Iav0wD83N64xt+JoJUj4IbMltn7VM3IaeMycWwb6fBv4/uU1mYTvt76W3hP+8pvDpK
         Xrjp5DsaxX+sGweAJnRVpUrvqpyS0iLQiwyORbAdLw71fkZVgI/03hZsPmNPWlOYGkJ2
         x/rfCjBLEWQb+qByyS3wnSBqRHosGomQh1glo1NJPJvFBCJk2rj8FeWbpQC2o13wNfI5
         cHQg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554202; x=1797159002; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=aA9YEmCP4APebyTHIgcWanbv62pOskCyxUJE7ymkA+mjs+og6VPcjKHpZjLQBsht6b
         lElfjj4Co2xqwv/8MnvzMhfmvMwhGyneojZ3grSP7gZOjQaeZ8LjUZ/zX07HbZMG+jCE
         mPDuanNDynQWDGL+1dR3mXpGrXEyGydrI0Rdx50EQelkdjbU4vJkZCjM5AJ7T4N1015w
         VG3Y93GV1rkDCQsZIeK0T7dn4Rs9yFTxjKT4bZmScMevrYrzQd/z6ft2MhwQCAlTMQwm
         ZLiOiLVXQuJ7pF+/PmPT9acVYAwn71uR9ucsoQL3HzHRL7iGywFlQE6RNqHC+K5VHJ2t
         4xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554202; x=1797159002;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRnFAIULOpbJGk0BAdTEwKouyMnGdQxPxf7znW/45oI=;
        b=HVG1+JKbJwCjaHm77cCRjGgHUmD9H6rLASJnuHO5d1lHeVlFu5GXQ4BCGcygcEnq+m
         ILoX8PyoBGOPplEU+65UXz7vocTOGqbUcbN1ag3227q02g9W8JLBqELtZmMPjtpNnkIL
         uZYtvTtsI25gMs+Pj6arbgXyoRWp6gI/lNrd57+vXKXm6haKFz3tBN+jF4uJ/I2AYVUr
         /tbqEvT0tM1SDmIbIP5SVTckbuhJjy1hdViU40LzrjzS386bLa6JN1aZfgECgAsGke0p
         5dSjOQ/GHHF/cWI3XrE5t3QSVvKpNEcOjY5I/FRqkCzDHdUJCpHsCt2ZNXcsnnd4VN8h
         +ApQ==
X-Forwarded-Encrypted: i=1; AL+hErHoeztbJalJj6SzvVGaopnwno4DOB/EVvq8716mg05mH7b9uQ+3mWa8q5vRtqLbEr43XlJYZg340f5zmK0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHvd26Ro7Kjozk653fnbwpcBEC0OeYhOLfqPYD+d+yMMlsfMvPo
	j9z/JiscMTNeat5R67VLYnJVzzr2pnpUSxqlZrByrb2Myj8SCETtgxkkzfE+ucyJz60wUClOzoZ
	fWbbnbrWX6O9NZU8KF7EIBk3nJ/YTGDk=
X-Gm-Gg: AZFdTZc81OIRaeKzAMWANPh5xiqQiC1Q0k/E0wL9SESQhih3Woos4VvyAPKLjfi4J55
	GlyMgrcosbm6DkqHJDuBcXXnlMh7E5RgpYHSvppQAgqoBNd3D8x5gFeE+wcASaogzhdy9qS7KAx
	KXH4K27o2yFYGp+eHQYHGPMYv4yXIl1iJsBXZEQD7QNRxeivWvqHBRmwFlG2oc7r37BCeRPtWGj
	aVBUMfRE+KeBGEopFLkgPjijmSQGxclY9GCQd/2i+R2w4d6dPCzmlK3qXjy9uu+JKqV8JTW9cWf
	/I6Ly8yzFMdQvoQMqhUWLig/sKCSkt/Sd9YUfixPMofzbaiHwrJU8okpXGbWTlYchdf6YjMaZgQ
	fm3lOGoXVw47FUdbQHNLGlMZU5X/KesKknyqZUCYTsZECe3O7suw7NSX2B2hoTN2LwsYnzxBI83
	8tIrDb2LRSoCzfXVOvsmytV59gAF9M7Jy3L1zdWgmgBR4yct3cyHH2UQcmFrfINVAf7Csyth74s
	IOfnFnvvSb24wfLlqT/GA==
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id
 2adb3069b0e04-5c398ac33bbmr270860e87.0.1796554201752; Sun, 06 Dec 2026
 02:50:01 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:35 -0500
In-Reply-To: <179645308074.3146.1852550158044237615@kernel.org>
References: <20261204060651.488-3-luob87709@gmail.com> <179645308074.3146.1852550158044237615@kernel.org>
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
Date: Sun, 6 Dec 2026 05:50:00 -0500
X-Gm-Features: Aa3M54qz8TYwtYCNRmdNmhI6hTDCFnb2GjGGNiqf8XAhgqEN_gLSHH3Jc3ueSK8
Message-ID: <CALa7h7G2=CmS=KnQGfN6cp3N7GcstpLx4s9L5LvdUvppikiAcg@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] nfc: rawsock: move nfc_deactivate_target() to rawsock_release()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the thorough review.

All of the reported issues are legitimate and I will address them in v3:

1. In Patch 2/2 (Critical): moving nfc_deactivate_target() into
   rawsock_release() without waiting for an already-submitted in-flight
   nfc_data_exchange() opens a race with driver completion paths such as
   pn533_data_exchange_complete() on dev->resp_q. In v3, I will ensure
   deactivation only runs after any in-flight data exchange completes
   (and never synchronously from ndev->rx_wq).

2. In Patch 1/2 (Medium): setting sk->sk_err after
   __rawsock_write_queue_purge() can wake writers via sock_wfree() before
   sk_err is visible. I will set WRITE_ONCE(sk->sk_err, -err) before
   acquiring sk_write_queue.lock and keep sk_error_report() after
   unlocking.

3. I will also remove the inaccurate rawsock_release() mention from the
   race 2 description, update the second Fixes tag to 23b7869c0fd0, and
   fix the From:/Signed-off-by: author metadata in v3.

4. Regarding the pre-existing lockless dev/state race in rawsock_sendmsg(),
   I will address it in a separate follow-up patch so this series stays
   focused on the teardown fixes.

pw-bot: cr
