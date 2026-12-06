Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796555051;
	b=trkwu/I+kM5B1ncNulJgWSYH1MCiOVha9c0KzzrOL6BiX+5hMMY8uxISOmyN8Dd9z2ld
	 T0BfxQ2lxqSVvuPD0m+C0OYZbwzC9z60IeoarS09tQOmMlLxf9FgFdN+bdavHgfDyr9FI
	 6cgjd/HiIIE6qQbHcnPXdjReYqHhdozqfy1FtQJqbJ+KSAC1Ob+SjZBU50cpMeaKmSGa4
	 pOED+OVuI69KRzxtWLvnbOF/WuS9KpoyKl/U9u7tgapc2HloJLN5XiRwo/PSuBX7EsmnY
	 OVDLwyP7PT+jVZe2Z4FYqtC7zhhEKy2UEW1ktcHgZFDodOZc/2Q610u4i7XIEY7J57w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
	b=28EF7Oa1LBN9qAnsWDMJqmYSOpoa1tkdbMFdAo3ikqFXv7xsiug2du29x9H+ZX4ZDmQB
	 qbStOeRg8vzQfkQg7hkFo3xOA33vbK2L3miAvWIfAuRzK40eAcBsxcgfWEFVEfjNfNFqK
	 0rBBKoOi5c+cbtn4KDsKmjjEz+Ojpgj1/c7l0EzchDkPRrJ6CDQupxf3n2T+dFoNsjPNk
	 6FpwtY7Oa+0RVSXbi2uHPqraPJNtJjuocH6OD8KWGPM09qxzcp8/GGwtVcPx/bLiCFf3q
	 zxB2Asb3tbWkieOXb6ltTkRWdUqhlG7e80dwwmXJQhW+neKUAfO/HReFTCyIpHka6ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppOBsTiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3365606A324
	for <oe-linux-nfc@lists.linux.dev>; Sun,  6 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3365606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppOBsTiR
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b022db5538so1616681fa.1
        for <oe-linux-nfc@lists.linux.dev>; Sun, 06 Dec 2026 03:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555049; cv=none;
        d=google.com; s=arc-20260327;
        b=MAogInGt7N5LdXcWdvHQtjMZNZ5XdZBfZtyVZ23xXq5qullEm8U/wHLdoJbeEGk5hF
         8KpNvQODWJmZpD3zLc7/hEEQMyZ1O9X8JCPvt6z++hUBAX2438UStjFYbm9V/gUcbYCu
         21Eba4WCXlw7FQMjlBXsGw6qbOyLcpmxbSKCLsQOELqtHZtdEzykihLG8gnutddu5TxH
         7j7482/YMN/C8GhQGJsj7WB8eXwY8DiNBI0XPu53guEeCacm0Ikg399IrOX0JVI9ntrH
         IcnD2uiiHJHUeZ7yZ6mpGgB2WZQFIrP/K5ptvlAifUTYgGiMgzm2J49nx+PEVvfzeI1S
         f4Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        fh=anvWBe09I5rEEl2IdXJz7LXpBRQcecXOiMibci93Zqk=;
        b=idP0wG1fAkX8dBeGjw9G/j1zNvtx8zfn9TCdvDaAVFPEgzQXF4bhbqg1nONTpYPPJH
         m7J8wIkZjz2G2QPmAEIG6u6sGec1J+uGPfZOQQFtdu52FB2yzhGxy1IdofE72spmzMKe
         Oef9nRRhA/AGHvEfEOTt/zjl2yyaI7VG609ITIc9zvWyvy1WxLIl5O5eW2MhapDGLDSu
         v//fT4Y+FkkcHu8IFGtemUE5ijF9qlyCMeW8B3C4DvAKPC7MxnRYMV0qOaR2q3S1TfzP
         0ru7UuwT/BniOP5sEaUtwCLIG9TdEUG6hlENOXRGD4VW0gKbaLLDxr3f1OWzMorHPWqZ
         1eaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555049; x=1797159849; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=ppOBsTiRAl8F+yLYJG0nOrAMWNBJrth1fmMUc5fsvlQPQ+XqwuZwfMWWsaZCRlCvOP
         MHCtHRztzm1Xjz7jDiRC4a1Guy5Yzd1UDRRS9R4KHy2OcROpiK8snkwmUVPkdo6fuMZu
         MBOHsG+1yxkLTSJ1DQQsmsGeF1gPAhdI5Uj9WO7B++MUx6Ww3MaD9a4dJh0WhrAuyKP+
         yEkRorIfJ//sQvlIHc+Fr4/mL9Pv5GF95pMOxvr16mAQrTJQVJ3v9drW/5650xPS/ndd
         YcZONhwYJSFbOBnSHn/zD+ESP8aLsIiK9KEgukDz0+DMIW7PpWVVNel7lLfc2Ns8/NE8
         1fhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555049; x=1797159849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6v0HiJ4qPdRZ8CkMdZDWb1lqkYdQd1XiU5kzLSL7ssM=;
        b=Bgvnfg8qFJ95TdIEMGqXlD1N0leDuoRxM3PMkGUJN/Ojx2tvTkusW12QnX3oupRm7U
         8iz3XGpYcaX2tp06qTFpx8zwWc1PpZWQb4HpGFRXcu1Z0JnKlgzT4MPxF5DlRP7HezFC
         bZmytv9oejUQhQUIjueSL4a8I1e+iFQjbcJ9j4yMvSrbKlWMhax+hVjHHCGBWWun939r
         yg0tPcrVfD3BhXxy8Xge8zHel6VFgnI8Y/2yqVSLYrsoFhy6zuzzDQxxRNWl47o2v67a
         akkdSmN/67dOrk8pBnTdDJHEg1h9Icj25uuApCVW3xfdbzgsq7fhL9Br71pJmeqsflfT
         +7Bg==
X-Forwarded-Encrypted: i=1; AL+hErHoHgE+e7DAnGHbYnaB3pSyUANktZgEZ/wOL4GWV85DhfRFUebBubb6kVIJjujCVEQFh28EfjOqNKVXSn4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHuIUiplIyS6AsIfdWOkVAUQrkc0PGpthoFlN7U8mF+TdXwRGuY
	icgVmFyiySKXtq9Sy9HPnl2lSHOCeVossVQIuIoviGo2KwnRl694rXOrq0KnbCPdzXHv3+jcu3P
	3J1lPCixukWYFAqgztdPSOdKfk7ioC0k=
X-Gm-Gg: AZFdTZe57i8GefM+B/Khf8Kwosv5lWz4NmR4cVJ3x0aexPKqBY2zB7XTUL5uQxNea1/
	9ZMHQ0X3KNCh30Z7htKVKrQfQxYnZjH85olgXLhMi1TFthrAO3gnykZqWmwF/BB+KjNGYUyGyxo
	ZTSKgGQwdCnl9H9nSlQF6gUC6yM/3pmgiuAM1HNMs0vQsQpmHnFgYmDqfvM/UZeZeYhTIlq7L0a
	e9AKfxMKWoHobQCcwfkHzD/P7FQXF6rYL982zSJgLrvRI6SvVaionuayeOHYmlLS9EklynTCSXN
	5xPsaTBBUzpkoNntU/iIaR1ZzInsSbJy+RaKxRNStfcMDfG130UDuVPUiExGzalmBVxo+SjCaO+
	KzdFbzSLlVnyTsNinovtyuzvOsqCUfWEUhEYZQ6yOoT9dInVpf/W+SOYzh1Z5Ex6wZjAr9oLfM2
	PEPZSx8vKaQUCru4iUMUb0n0EwylUEfAENjnDpHtXzxhm6fpVgBNlZXBbI0CRIBSZpnCeOxLnH9
	NdDM53+R1a8nD7ipqv6Cg==
X-Received: by 2002:a05:651c:a142:b0:3af:ef91:e010 with SMTP id
 38308e7fff4ca-3b004444262mr19066601fa.14.1796555048770; Sun, 06 Dec 2026
 03:04:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 06:04:06 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:59:43 -0500
In-Reply-To: <179655463739.3307.8964647663655164670@kernel.org>
References: <20261206105211.379-1-luob87709@gmail.com> <179655463739.3307.8964647663655164670@kernel.org>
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
Date: Sun, 6 Dec 2026 06:04:06 -0500
X-Gm-Features: Aa3M54pjCMNW0pFz23kcxaGATOWxYC5rzi5q4ttmmfd2dfqsrD_Kun2097Swk5c
Message-ID: <CALa7h7EQzextfmm9=ja0V6D2g72s0XTfKnovHAu4kdOBaF6Odw@mail.gmail.com>
Subject: Re: [PATCH net v3 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Here is the discovery and reproduction summary for this series:

- Patch 1/2 ("nfc: rawsock: serialize SEND_SHUTDOWN and write queue
  teardown"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: the race window between cancel_work_sync() and
    rawsock_write_queue_purge() was confirmed via ftrace on an
    unmodified kernel; the crash itself was not triggered standalone
    without delay injection.  Regression-tested in QEMU KVM (KASAN,
    LOCKDEP, DEBUG_OBJECTS) with tools/testing/selftests/nci/nci_dev
    (8/8 passed) and 600 virtual_ncidev teardown race iterations.

- Patch 2/2 ("nfc: rawsock: avoid synchronous target deactivation in
  rawsock_destruct()"):
  * Discovery: static analysis and AI-assisted code review.
  * Reproduction: triggered live in QEMU KVM on an unmodified kernel
    using /dev/virtual_nci without delay injection (an AF_NFC
    SOCK_SEQPACKET socket sends one frame and closes concurrently with
    the NCI data response), producing the 30-second ndev->rx_wq stall:

      nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

    Verified fixed in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across
    600 virtual_ncidev teardown race iterations (600/600 deactivations,
    0 timeouts), 35 targeted deferred/synchronous deactivation invariant
    tests, and tools/testing/selftests/nci/nci_dev (8/8 passed).

Best regards,
Bin Luo
