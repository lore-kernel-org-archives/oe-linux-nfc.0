Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091343;
	b=fCKrTPBFttuv9Pxcf1qbar7osh/vwPxyZyKL5Rfr00nq6lwRXUfk//sBdrsiNAXANm3X
	 u4R++rZRqP+MreXkxpZi4oOZKO0oKlpi4hw+0lNcVymEjvSU8JoAH+Z3qgQIhnHxv9tk0
	 DqKMGHq0b6XDHUzzpm4F2d9/CNzxpH7Zmi8f/1S/h5p0kKO7IlR1qFlf5LdIQzZPYvznv
	 gjdOwx11oNybC7CvmXzxpGKhxpl6Eb8P8nbDbuIGLS5QlkVlN/OXktIkw6OlkbeujB7e4
	 JwNqOiSliFVCgQ2L5E+1mpKlMa+EE9Y7ooZV/BE/3aAo6fN3DQrWflcnBC11s+AO+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091343;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C2ZSrqIXP7NkRkijKZ1koe/abnpAbyGTQ7T++rXIhIM=;
	b=pzniJqtasNc1dKWBOJTQ25PB6bUSe6r7u2jmXurbPhDlYNJu5/YzCmo0RO/VfB0gcMLE
	 1OuWXAJcpQWSyPMVTd6ekbHNoBALjsWkPNkaQE3rbxntV5Hz9Qf6rDA9LOBHVM87vkjn/
	 dqZrloLKP2A5lStWPm/X9C7LQ/iGG6Zj74BG/uFlFtGDkW+oolJh905SeMlJZxWjFhyJi
	 ksgTChojf2bTm4UzB1TBqIVeutcQ5VaLd4uEYmDk8vY1t8HN+4uOmfXwnVYPq7Up2DCAF
	 84hmwmiWGaK28ep8j8hH1Ty3u0tfS+pmxgqoMZHbleWaHHp20vj6ZcLnS397p13aDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5pKEtjq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD871606A329;
	Tue,  1 Dec 2026 02:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5pKEtjq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4AA31F000C1;
	Tue,  1 Dec 2026 02:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091343;
	bh=C2ZSrqIXP7NkRkijKZ1koe/abnpAbyGTQ7T++rXIhIM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U5pKEtjqTGAm/szYecbk+Mao/hsAJBkk1oJBsx9lwgAIbprNMAGVX20Pm9t9+wIQG
	 1eb4FV0QRkG5gJw97GAV8sH7z0yWnyIpwT8UYHFJH5PbcUieMVFb/oLq1e84k8AsTx
	 FmCH6Ct5PS+UuwXhIw1SiXgd4BkGUXKmT0S+ig+8D4cDYf9rl9sT4b9ud/mZcwk42n
	 UhnPowYkC7EV3Bu6Zq4Y+59oj215E/zB1T40t3j6h1hxvd47Nn0+/bYlH+hD0bgoGi
	 2JBbrcOXcbkjaIGn2GpzbvsMfKNyXzgzLJz2H3EG0sSGyUm++vtx6aBgHRVUCO921Y
	 0O9kVpav5FXng==
Subject:
 Re: [PATCH net v2 3/3] net/nfc: nci: do not hand a NULL skb to the nfc core
From: netdev-bot+sashiko@kernel.org
To: piyus@iiitd.ac.in
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai
Date: Tue, 01 Dec 2026 02:15:42 +0000
Message-ID: <179609134231.3146.17480849178252080412@kernel.org>
In-Reply-To: <20261130012208.1962491-4-piyus@iiitd.ac.in>
References: <20261130012208.1962491-4-piyus@iiitd.ac.in>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The Signed-off-by chain in the commit "net/nfc: nci: do not hand
  a NULL skb to the nfc core" does not match the authorship.

--

net/nfc: nci: do not hand a NULL skb to the nfc core

This patch adds a NULL check on the skb in the target-mode exit path of
nci_add_rx_data_frag(). Without it, the skb that was freed and set to NULL
after a failed skb_cow_head() can be passed to nfc_tm_data_received(). That
call path then dereferences the NULL skb in __nfc_llcp_recv().

Link: https://lore.kernel.org/netdev/20261123023446.3350387-1-piyus@iiitd.ac.in/

> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

[Severity: Low]
This isn't a bug, but could the trailers be checked? The patch author is
Piyus Kedia, but the first Signed-off-by belongs to Kapil Vaswani, and the
patch has no Co-developed-by tag.

Documentation/process/submitting-patches.rst reads the Signed-off-by chain
in the order people handled the patch. With a non-author's SoB placed ahead
of the author's, the chain says Kapil handled the patch before its author
did, which doesn't match the From: line.

If Kapil co-developed the fix, should there be a
"Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>" line directly
before his Signed-off-by? If he only handled or forwarded the patch, should
his Signed-off-by go after the author's?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130012208.1962491-1-piyus%40iiitd.ac.in
