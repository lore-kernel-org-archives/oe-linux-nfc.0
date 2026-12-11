Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978977;
	b=sgrTcjQvRQ5+RR8VCs6sm0LNfW+SzIz6OWDcmF8ji3kRtv5adOvuGWfULePDtytJJDpb
	 D/8J9qMRKyZ52P2u6bS/+cGLfTGyOcWq7ZsmjJ4FMTVsTULbj+l6PLbVL+t6Mx99fsex9
	 GhVBsZx6shNGdMDy4r7PyxHI9YHCezaGungo/hwunK395E2TZHUSy4EwA/6r+FASftj4z
	 hyQq50csTpmIUnIwE6hvtzYMmDkO8SXY0bnIMJ1LEjljUQLmbw2DS3Ve4Ig9Vs62U2WA6
	 1gGmmKg24RmXwVsbtcNBW80IS8uCP3CtrsJJ83qcCnTSvAz81spwT/SycpC2FCO5kkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978977;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=GGcXBe+Kjh+jGKSrTKmfzlAxF1Uc1ffPA1i8GPIVYwAiPeraO84U2X2ovgrAx3EDX636
	 6kWLN/OFNM+HYUMZ7rkmmtXS6SY/CvLJnmckYPecXQjXBuf79uOARNoJN1wooY2ERfK5n
	 4E/NH/sNGy/3f+JaDe4RHitv/5lLgRUGqhvx4A2g9JYXmmOPYCt05gbznx7ccK7qA7u4y
	 93X6bx955jbjenFDp3Zcbl2bg+DG0DrFYz8m6HbXYhoiADjS0sEjxE2EWG4fDY02a9Odp
	 wbqu1u20m+ydfBlQJCB7S7gvuGqFsFs3T5TCanM0eWrE3BiL2UxyRCYMiQoVzF0RCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=bjvcomgW;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=D9s4Fr+x;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EB3606A68E
	for <oe-linux-nfc@lists.linux.dev>; Fri, 11 Dec 2026 08:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EB3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=bjvcomgW;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=D9s4Fr+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796978975;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=bjvcomgWlxbNI1svWT1rMUM5ao8WCej92N2sB8a8LvR2VGVQMPezjV6y+cUKscct
	1Gan04+lAXLCsiCZF2nynZOWpcFWZ8LBFIfz9NfO9qGG8xVTKqWC8YDoCkKRQMzqtS+
	5W6rt3dpF9YvhLNtlIKw0ntJ4Ix+uWrJ2fZzlwSf3V+nxiRm2l9yevtI+6rx2Qwk3gr
	AgE4to3OwldwzSiA9iSuaYni3vqOMdqs+fWpthlqW6QHhu4JR+wRrvUkWF8rlyAQ4i9
	YIwRCzlLYglBi36878ysvE3jPpkbwCT3FfoL7VFdjtFXiihxPkGrxPiMrpS6HD65fWU
	9/ZK8+0TZQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796978975;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=1p3aYrJczZP2PsRGHVQ5UP2ltlv3dwspMzbn/Ii2y8c=;
	b=D9s4Fr+xms99nHPR0PtTiOzTQGKJFNz16uP4RlOJxKY6iwGz5Y2j9MSAiKHCPhGS
	eBj6ddbjkCcH2QRw6ppcvdV1SJF3GaWiJ345ypvB56T/aU9KwSeqx7wpL4K8WJ067I9
	gqjCdUrQFYiRdXf/uQ4+MFUiac6B1sbgAH5FQJ8M=
From: Customer Care <care@chinamailservice.com>
To: oe-linux-nfc@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8B?=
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
Message-ID: <010601a2644b22d2-0235e312-c8f5-4d17-9186-79537993479b-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:49:35 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8D=E2=80=8C
