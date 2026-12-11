Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991280;
	b=5BomGo6I8YfD0MGGwV88sLjlrpDyw65YcoCMrjRGUn2sN9M+gDNfRsruA7R/XgDKssIP
	 69/KHAAoQCHCT0kN/0U4G/E3kfDYjHdMc0D6ANsYRzQQQAsCDZpbBeLveV7RT+/o19oH8
	 96eSV9XJLY+fQMdoM8Jic9/MeGYz2AVqcI4GGPpYU54IFf4GTEFwtO1s6NnqiG8XPrxrk
	 /ZtUdZoE9F0IjvF7q0/uc1QVfZKhAdUkNMSiu31sGA4qDDj/1bGrgOiQt6FYmfiLFSh/F
	 uRKzXQbt3M4u9zQeEnB5m62RC2XaRR8CvRxU4bQRTYbSllsY874uNKJLTgkZB8WuXpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O5/6xwufTBcu/rXrMTwXtYXm8sQhBX2gnT2C19+rON8=;
	b=c7mE9onAPwJEZAGLenCHEUPWiA2YndpoaOcFRkZPexVQikoP7CMsdElBvrLvMVz4HZ+0
	 vOBWMHIVpROXtDXGsLcnWfR5jmWTUTiRkp7C2bZYjW9C2cUJYh99X52ds/bjX7dofogB+
	 0j2C1jOQ8QNRUZfoHsq+IKZadodOeZM9WNEPpuXDUDh6z1lBkVd8MHAs2LW+yZnh6Uo2P
	 cW+bEVGK8VPCPYX0tMMbBKbUqPO+kvuB5GUXnEnRfwX/obUcv8YLhcYXZp1c63eQ0IsBI
	 M/gZeYnLr48VB/1u1DaofwowaFtVts2rxEiEybcg7YIbKbDKHfiHD7me7LINFw6gCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKHdkTeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9B3606A31A;
	Fri, 11 Dec 2026 12:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKHdkTeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF8A1F0092B;
	Fri, 11 Dec 2026 12:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991280;
	bh=O5/6xwufTBcu/rXrMTwXtYXm8sQhBX2gnT2C19+rON8=;
	h=From:To:Cc:Subject:Date;
	b=hKHdkTeAz5OqRbXTj+nzFtx3U8E6AtrVVHs9WVtIUsvmhWkdSGs4FzO0bX9Yim74P
	 3k38n2EFc1frXKPB7RTKZFrv6tlhgqQRL2rqP0eEuz83ZtiA0oOmDOFPaKo/nDdXBB
	 IXZmYH0jJoCXgcehETwonEm4cEuzLEj/xaDRtTZb8j9d2O+ufiE72O+u3xtDXIPNdU
	 dR9QMmTIEKVzWOuFudpz3067tzTKMA7t3/I15lPyzibSIIPcyDNVKQkiHeJLJe4S2l
	 OzLGYdFOqxK7QVDIqY1joC7/+/fjAZhYQynAuqWB5Vw9IBLXppgOm4ca+/ODkCJBzA
	 oXxemN5eV6NvQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	"John W. Linville" <linville@tuxdriver.com>,
	Christophe Ricard <christophe.ricard@gmail.com>,
	David Heidelberg <david@ixit.cz>,
	Eric Dumazet <edumazet@kernel.org>,
	Ilan Elias <ilane@ti.com>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	oe-linux-nfc@lists.linux.dev,
	Paolo Abeni <pabeni@redhat.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	Shikha Singh <shikha.singh@st.com>,
	Simon Horman <horms@kernel.org>,
	Thierry Escande <thierry.escande@linux.intel.com>,
	Willem de Bruijn <willemb@google.com>,
	Yun Zhou <yun.zhou@windriver.com>
Subject: [PATCH 00/10] nfc: Fix concurrency, bounds, and lifecycle issues
Date: Fri, 11 Dec 2026 12:13:23 +0000
Message-ID: <20261211121434.3632213-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series fixes ten concurrency, bounds-checking, DMA-buffer, and
teardown lifecycle bugs across the NFC core and drivers.

Cc: "David S. Miller" <davem@davemloft.net>
Cc: "John W. Linville" <linville@tuxdriver.com>
Cc: Christophe Ricard <christophe.ricard@gmail.com>
Cc: David Heidelberg <david@ixit.cz>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Ilan Elias <ilane@ti.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Samuel Ortiz <sameo@linux.intel.com>
Cc: Shikha Singh <shikha.singh@st.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Thierry Escande <thierry.escande@linux.intel.com>
Cc: Willem de Bruijn <willemb@google.com>
Cc: Yun Zhou <yun.zhou@windriver.com>

Lee Jones (10):
  nfc: llcp: Protect local tx_queue walk in nfc_llcp_socket_purge()
  nfc: llcp: Clone received skb before queueing to socket
  nfc: st95hf: Bounds-check response buffer in
    st95hf_spi_recv_response()
  nfc: st95hf: Acquire exchange_lock before populating complete_cb_arg
  nfc: st95hf: Validate response lengths before accessing payload
  nfc: port100: Poison URBs and flush cmd_complete_work before
    unregistering
  nfc: port100: Synchronise out_urb before freeing req skb
  nfc: port100: Allocate DMA-safe buffer for ACK frame
  nfc: nci: Validate skb length in nci_core_conn_create_rsp_packet()
  nfc: nci: Reject zero max_pkt_payload_len in nci_queue_tx_data_frags()

 drivers/nfc/port100.c     |  23 ++++++--
 drivers/nfc/st95hf/core.c | 112 ++++++++++++++++++++++++--------------
 drivers/nfc/st95hf/spi.c  |  18 +++++-
 drivers/nfc/st95hf/spi.h  |   2 +-
 net/nfc/llcp_core.c       |  43 +++++++++------
 net/nfc/nci/data.c        |  10 +++-
 net/nfc/nci/rsp.c         |  13 ++++-
 7 files changed, 151 insertions(+), 70 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

