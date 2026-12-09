Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811235;
	b=n+Mh3+tTyUPI7OcLFkEh/wQcomS8b4HCl3TAYuzAlZLFNtCmM2cc2qwvn1UMus9+2ysE
	 3XdUeNdmGhUwdPFCSk4j4KDS5fUuc5ucIcaU+KxbFIPFLjFc2uPxBRC7P/JS8pZ5UPmnR
	 Vy5E0DLM7akhY0yqC+ZELE91Jfg3vTRAv+ifB89E9qJQmrbk5VKXtMQ9r+A5RhR7KJTUn
	 pPqwbYpXxx1HQcVOQvxkqyh4jqiz5+cx+Fb0mWl7tAwDz75LKA75CNo9ybpgQxQVudSaO
	 mT2vA6trAkrpPG3UenUWnd9S/mx4rDpPo2zo5dWF+ZTLYSl096+OFPLfpuviFOSPsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811235;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=d2rYX2sgCFyrNQ//09l6uQ0MWZzlvnoKDw40XL8IqNfFJ2k44hjin2qNJYwVpX7/eEs7
	 kwh1q9wd0NZbVO64NRBGw0RoPJSBLoqWRYY+gMIOazLrEg7B/DjR5I/9NWW9lPhy7hSrJ
	 +pk34mE+u3KrXZQ/VRd0opMk2BmINIBoEjiDziKLiuHFGynpftpHABYys4wlmfbZQDYdj
	 W5hVh8KjVto9HxvN+vjqT1wB9Vk8w0+Lo9nowP+DLfnrhz33uthcIX+oNRNkspjFkDGiH
	 jq2Ix2pYNolDhrz/1wMkCSq7yzLVWG2EA2e3qOOSCEPRFBNipm1NSANlPWleoog2GRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jmTBfJNT;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0331606A31D
	for <oe-linux-nfc@lists.linux.dev>; Wed,  9 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0331606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jmTBfJNT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811234;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=jmTBfJNTi+niduTMBjIMALAk7vN99rhi9q8xop01iWykm5aJQHqXdZsAcZA7ZB1q
	cxqSqrOowdpTsGzcrOmmDZhhJlp0UvqFfpgswzi/fqBCz8onZGiCBYYmVn3t6NmanAu
	fwsrwsvLU8DgLd8Im9sEnMyvttkxT78X2D3/c40U=
From: Customer Billing <support@mslogicmx.net>
To: oe-linux-nfc@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4b9a88-86e30b93-82ef-4797-a92a-6ccaee16c09b-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:13:53 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
