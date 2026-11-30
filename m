Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043768;
	b=2zbvwRytcR5BepsW5IckA1oXuxLXYmwThWAKIe/5pfHciTfOr38Srke27+x7X8czu21V
	 BZxtrQj7Oz3RHQhjNgjs9raO4XCOdmCSOqPq2mFHfM1v5LAmrEGeO9cgoLd0z9oC26K6G
	 nnYXjJ9cxWc3DQzGx7f11DobdKlPYikdCn/jIUE+Q3GQoVzi8t+UvrHiSEKoyjG78h1ni
	 PeD/1DXM10xN9utSAitR4eIwx3LlbcSwDDz/9B6R/62VimfaNQwZmUQuI98Hdz6IeuU9I
	 To3yrhwDVoSRlq/2JPKxSVFW+NyY7DQsSuMQm1job6agkj+cSEp6cc95tQJe1daEfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/CdbN+BIGW+IddhqiOfqdgJQ7fgcuHWgUeGOANWHQwM=;
	b=3eh04+ZoUbNtRjgRqe5/Bo41uLSEtQx1PDHAUVr1uJFoB3nVSBEqwJA+GutWrJJ/5hua
	 6EX/352kc6D9SkpaJaN8pKOvNIM13mDrSKRuJdao35OLkLv5Ptqal8QYhDYYoNabdjecd
	 7J+Xpst/t8vbtaQxkBmK8k/ffarcsyTcA4X9kAGPP+2h0k2tvkyLXWQuBepRCdpGKEwQH
	 E3BWYAcvHCi7HNLTjQDGcOGJ2KVVz6+zLolj4fg5IXeXsFipuhu1VqqJc4Rxt9NI103PM
	 7w25D6ucfVmANPfrmBMgswqM/2u8y79H/06IGT4hHluBTP1WaFIRC3x6835R8FMp1gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=octane.security;
	spf=pass smtp.mailfrom=octane.security;
	dkim=pass header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=JAEdEsiQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D38606A31C
	for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 13:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D38606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=octane.security
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=octane.security
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=octane.security header.i=@octane.security header.a=rsa-sha256 header.s=google header.b=JAEdEsiQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so15713531c88.0
        for <oe-linux-nfc@lists.linux.dev>; Mon, 30 Nov 2026 05:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=octane.security; s=google; t=1796043767; x=1796648567; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/CdbN+BIGW+IddhqiOfqdgJQ7fgcuHWgUeGOANWHQwM=;
        b=JAEdEsiQbBaOxOy+o6iXIWBngAEM5BdQmOD0+HZmTGMZUOHRREb9UuUGu9+9+xW03d
         T7X8qYvWfTRzBUGZaKZz3jrQges4DKK9EyuPiI1df9S/uaVoMl7dw24IJaWxFaAN/3aG
         YYEEA4LJk0aTTA7hcp7PWgXpRySBHqIVlRONKqOSjyb5kzm+Fgb2fEUGn4m1gIP52B8m
         96bIFC56V9qO3ypWR31quE7alm60XNrF3OrXnr+0IMPsv+JzJUVdGrvXBR5xepfxd63Y
         mvfiq0VGdbOVAS02YQgGeJ9YOzt5hTPjKEnmB6R4aPNK77cy7Bj03M7deKemVIO9QGNg
         XH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043767; x=1796648567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/CdbN+BIGW+IddhqiOfqdgJQ7fgcuHWgUeGOANWHQwM=;
        b=vbGb9wqNdw+hwm8lWrCxpt24DUWd/f4hcfViKbPhKSRgqjlyiEfp11gQPm0GO9THeB
         t1wjggZPxUJylUj1tvCpnWS8J5gSdLNin4TxKNl0nDTtDNJ+AeMogD9BF3zT2J3JG/Lu
         Mw0gELASoOlpietLbhT2axjwepF0doXZPosMPJBUVQfvJxKQ2egf/CZn/QNK4ZnHu+vj
         Tboiy0JdufLew42GBAFd+4m2VCoX00f3NriiKcESvbuhJbsr0yuXHLiX0jop0Leq+0tl
         Xepn27qeS4C3lb71dRPWVA0NFSCftS0adaoIekcYJ6uBRsR7do0bsizWi4nTOBG78fWl
         XMkg==
X-Forwarded-Encrypted: i=1; AL+hErH9FHJinLPPB2bKpHgj0B83GV/BcnjwiaKBIUIboJ0QtQd/+Gpe96qBZFAcDzcEK09SiSVPBsbmx5imbYw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/UomLeGs2MiIrsvLlqFKubX19xJueCHanKGlMqForHqYeox3I4
	ebCRWoH7QR0dXtEAnit6nP1c5TtQnWcgBUEVF2PJjLh5ZkxnaNBSEDPELHb+bwxTNc4=
X-Gm-Gg: AZFdTZe4q/+TUKo/aBL7c5uFeLgjlEIKtS1ip4UuBcPxgPrNJl/7/RuVitGM4TD1PWP
	hEUsUTtV283t3WzwDHiB97YSmFtGoiQLV+OxlbuonZf5+G4mr6SjGko71HWi7R3qKLwbYSrNMLJ
	Qf5TqxXqaiIC7lM5y1CLJlaADW9TsjiwhM4FSEvKtJF72G4XfcnRhBBxuh5nx9wEAyQYCtbx763
	Dlg+Uly8TglkdbFuVseIBcqPkX/jA1Ai0MTEddK+/cf7Gkfl9DGRPU3EPsltDkVRJjoAAltYk66
	A8XfHZy7mlDt/TwGt52srl0Om+maHeJP0I2o1nrt4ubbm5vy4wor3QJvZ+8VASsOhls0N4N13JR
	Z41pEx6nuS0ht9ntNAzttvBdVFYyKBC8Vjv2TTCu9PbW4lZ+2orREaec/keH+00DgAGdLLqZrrz
	zgv61vWGwLjtUGLyecjGUpavXZdKYlLiSFX+BhgCIWLbi3FAxgOgRfPyD6Z0TDq+3/lFEYqWTnZ
	4Uy4UkX2ffq8Glzo85AraYB5tgbUUTJi66P4JFPSar85kJt5FzJZyLWzylSUrvyjwRSGwQVxDZi
	DoeqywmZP9P1QzjuR+2mO4NDYtl4+Qhy+YVjtLzDCAEdBn0dlbILkLi7MZV+UO0nX4o5ALkGGi4
	xOFuCrR0BfVRELTNjsiL2gTBf+ljYv2PABDgsxFnDYgJr3C1uTQ==
X-Received: by 2002:a05:7300:8816:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38570451daemr34783851eec.19.1796043765709;
        Mon, 30 Nov 2026 05:02:45 -0800 (PST)
Received: from localhost.localdomain ([157.119.125.90])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm111829929eec.21.2026.11.30.05.02.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 05:02:45 -0800 (PST)
From: Shubham Antil <shubham@octane.security>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	gio@octane.security,
	David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev
Subject: [PATCH net v9 0/3] nfc: nfcmrvl: split firmware teardown fixes
Date: Mon, 30 Nov 2026 18:32:37 +0530
Message-ID: <20261130130240.65411-1-shubham@octane.security>
X-Mailer: git-send-email 2.54.0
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

The v8 series combined the firmware teardown fix with unrelated UART work.
This standalone submission applies directly to the base below and divides
the change into core infrastructure, firmware worker synchronization, and
the nfcmrvl unregister hook.

The first patch adds the NCI pre-unregister shutdown stage and a terminal
command-drain helper.  It prevents a close-time response from scheduling
command work after that drain.  The second patch serializes Marvell
firmware completion, timeout, and receive work.  The final patch invokes
the abort while the NCI workqueues are still alive.

The issue was found during an AI-assisted source audit using OpenAI Codex,
gpt-5.6-sol.  The active-download detach condition was reproduced at runtime
by starting a firmware download and removing the N_NCI line discipline.
One hundred immediate detach iterations and timed completion-boundary modes
were exercised.  No production incident or pre-fix sanitizer report was
captured.  Patch development and test planning used the same assistant.

Each mail patch was applied independently to the base below on the Linux
test host.  The affected NFC objects built after every patch with W=1 and
sparse.  A KASAN, UBSAN, and lockdep kernel completed 100 immediate
firmware-download detach iterations and the timed completion modes without
a diagnostic, failure, or remaining device.  No physical Marvell
controller was available.

Changes since v8:

  - make firmware teardown a standalone submission on the original base
  - split NCI infrastructure, firmware synchronization, and driver hookup
  - drain late responses before the command work and timer are cancelled
  - leave overlapping-download admission to its independent patch set
  - correct the command-drain helper name in the changelog
  - remove an obsolete write-only completion marker
  - add the requested AI-assistance trailer

Shubham Antil (3):
  nfc: nci: add a pre-unregister shutdown stage
  nfc: nfcmrvl: serialize firmware completion and teardown
  nfc: nfcmrvl: abort firmware work before unregistering

 drivers/nfc/nfcmrvl/fw_dnld.c | 231 ++++++++++++++++++++++++++++++------------
 drivers/nfc/nfcmrvl/fw_dnld.h |  10 ++
 drivers/nfc/nfcmrvl/main.c    |  10 +-
 include/net/nfc/nci_core.h    |   9 ++
 net/nfc/nci/core.c            |  31 ++++--
 net/nfc/nci/rsp.c             |   3 +
 6 files changed, 222 insertions(+), 72 deletions(-)


base-commit: 30c71476d842b094651bd7712f6c8ee8716147d0
-- 
2.54.0

