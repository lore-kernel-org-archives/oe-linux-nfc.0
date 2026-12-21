Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859259;
	b=uAmGc+qt8DyXqL6tAhiueXFrySUjTmdWwfQ6ice9uAFK55tkbCYmBBRmP9xl9rNVfewy
	 TWFHYjCzVJFzu+RNsv+np4N9vcUazCkmPCLxa8AGGl83N042Lr7U+33kht6ueAm4sLzHc
	 b3tt6XbSXNo4jxGZUMgZCijvxZsoXTEjC8zNtItyfWBU4P+dzztKggGvNpuSv+GGCZZb9
	 uZSPcrf5W9OCHUKNOJHnnwX0XIitOZj/HQY0Uv1XxoyEaJRuElTPNJRFxGIqK1TPGnF4i
	 Vof4lw608rkXNvBokvfDNPjPxMAybHeY5gMQlj5/qD5Uu6SmUYX10myyfAfAzMNZdUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zhsyB/AYl+Fmpn90axQQkjVGhpntbnnZ0Wa50AMzVV8=;
	b=o2lguKUylGC07bTySxv+KVi7t5KOMYHNq7aIcHPuAgbI8y0gqmMu64dLiT6oXzEK4Zgs
	 0GKWVQgOiPfjORAxd+0HoSNiQwWrvuDZninljT3QVn69MnwQKzmwYmBLrJIuiGu8BkqQz
	 m6SNsjMe3odzJNChcIW2yC3rIp6C5bobhsRxgyZHqAp3ut7HgqzR3gBzz7QA5YqEswl1U
	 RgU+7d6gzNc8DsX0wHhZoeJ85QqfhFOwglnz+PIw7SA+C/CXsgmVCiGkrtObqWbE1jPUC
	 rFT/8dJm6/geHz9Uml/g8McWRqmU7YpV9OGp7+lNHTPADXWvFI+3worvT8zFszERjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKxGWoG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD9F606A333;
	Mon, 21 Dec 2026 13:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKxGWoG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74FCA1F000DA;
	Mon, 21 Dec 2026 13:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859258;
	bh=zhsyB/AYl+Fmpn90axQQkjVGhpntbnnZ0Wa50AMzVV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NKxGWoG3DKBmFINXh3jfQbuQcXFbbufBz8e1hFwoZXDuVO6qXIqGizGV7ysYUHXD6
	 klBOJolxpChAWVAY1Yz/M11wOCY0OPfHGFrfl1wutIU0XZZwb1OY5geeQV0mORmGGu
	 Dzh+biz4KNS7MX4BoHXqD0ei5RamtnDixiR3L7jCM/KMoUDz2aH/TLsdQUlS8/0ePw
	 3O02zlyQHDu0WxxAb4DAk+hUWo/yhHxhRikhBibndpgeFpdjqObT2EoYesRtJ8+2sp
	 zPMthQGF0tVeXoJ6IiQ9iVC/6hNfFFUAvYmUyXNvqp2wmrYFECVksksrUo9pMzVXE7
	 eu9o2O978LjAQ==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH] nfc: hci: report driver failures to the NFC core from a work item
Date: Mon, 21 Dec 2026 08:20:56 -0500
Message-ID: <20261221132056.1885391-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179778531384.3147.14816343748499465403@kernel.org>
References: <20261216155355.896552-1-sashal@kernel.org> <179778531384.3147.14816343748499465403@kernel.org>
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

On Sun, Dec 20, 2026 at 04:48:33PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the queued failure be tied to the poll or power session it was
> raised for, so a stale one is ignored once that poll has ended?

Yes. v2 records the poll number when the failure is queued and ignores
the failure if a poll has been started since then.

pw-bot: cr
