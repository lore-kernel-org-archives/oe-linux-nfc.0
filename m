Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138731;
	b=yPlxmPwKE2X1LuC5uqsSJazrpz1wUm3paDMGaRMxEBeQ48O+f3qEkmwNsftufNamWDue
	 DQqElk9+gJllftKdeIUUtYsDui8lsOE5N7Jf/2AqGDHARMM3qouxYO2ZCI711Zer2jDbq
	 vuemC5pox8xvLZmJuPoCXiYF2bDU/adI0W8Rnjp+Lh6UJTTkgBZu2EY0g7ZgFoXKaxoPi
	 hmWLemNk2l2RPVC38xIml7EwITl3AvIHHH6mDCc9MZRoYY2Qdx9quL3NYXX0do45p4bFr
	 0K9Z0GBgP3E1wu2l4QlQN3XmnbfDYd9yAkbQMkydLPAw468FYKlaGmP378e66Qr+4tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rDWQo8fXhIo3j+IpVBgnJY5MxuypIDHNj2PnY6/wd4g=;
	b=LocWXwjJ+MtMaLCblvIJ44QVid0tSZDmIvzTjK5+e26OKoXgCp9XZe56xWhASLKiKa0G
	 ClKOYGadoh0EUvFhwo0hZzO42X76/T0Za71qNqKNE6ncctBfYD//XDc4OjSeFEJO/BFtN
	 XebekaQG1DIIRSomD7BMpo7a/gwcM0GVaFfZNN6Ax21/Fx57rfdtS0hF6VaBmJ0zM3SaL
	 0XlCxR9DP4u6b0hfbskFFOCr7c3nKeDGy6rp/O7OXf+QbILYx28G+G4IEHbIpJ7knzSc9
	 sjsZ5zfGIknWmV/se+/VWYtUOta2FROsbhNVyHHEyxmA1+VrCK6HE1QgQJa2K0Kq0Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruFGKkrq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7115C606A333
	for <oe-linux-nfc@lists.linux.dev>; Tue,  1 Dec 2026 15:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7115C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruFGKkrq
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b8f2f671so7116692eec.1
        for <oe-linux-nfc@lists.linux.dev>; Tue, 01 Dec 2026 07:25:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138730; cv=none;
        d=google.com; s=arc-20260327;
        b=r+78hc+zwCSBlgvqTv5BFvBX/ge5bVymbl6hWgn6Erwk7hDhZt8Hnv/dqdpcx7Jcb3
         XWYEf42Kzgu90NwfQRzq/qNyRhfnTkPEtZLwkIF3ht5zw6JVOv9hqznihOTSsxBVlTi9
         Ut0Gf+J5RhZKXhkRBVvRFDo894AkzSS7noBOH1+qaNN6ns1P0egImcjzhPWjaOmgPdT2
         hL33of+ie9//H2l6PhjhbfTW7PngMIXdpN0VWaqHygCnFtqBV2qTBbYRCHjkCEtyV0qd
         EFVjrMzCxDp7cJyi2wp9+O8w7jC2hrPFEtdEBkEyY6pHktletHwd2CP91jKkQtS1UCZm
         f1yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rDWQo8fXhIo3j+IpVBgnJY5MxuypIDHNj2PnY6/wd4g=;
        fh=gFuclumizMP17lnVF80A3DrSDl7udz8/LO/pNRDc4xk=;
        b=CL96rdHbhhkukr5CyxzN5NAieM3HeHpIOsbRMihoQtd9D4DoFaNgor/frHdfCfnBvc
         uJt5xbtJYBxqtEBpnE5U/c6fdeDRtZOGfsvgJdJNN0sTPgN36vbWGsj0fOE9kdEWsewq
         KyqGLXrcH9g5aIj58mIXXdXBHqzBUIkTFB57I46QAo/jAI63QdQReupvB1oGaceZZHRM
         IrMJkCx/IO/A+OtMuBXjtGuoWjCMQ+qgplkWhzcKiHCvzr3GIvK4vNEdtrTwEfqK6zxo
         on62J0JvJAVSPH12HCK1MPQI4CeE+b3EZ0IKiFbw6YQ2CaC80hSIHHkN3uxJNzQIjVaB
         VBBw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138730; x=1796743530; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rDWQo8fXhIo3j+IpVBgnJY5MxuypIDHNj2PnY6/wd4g=;
        b=ruFGKkrq7gLHA1k/UGUnLI9J+5VAD/JMwJJinSefvCZuVsqCQaG+AAd23kNMcLpT66
         xsB/vY0BS5QJx745Yghqi2F4UHvd8Azyx0DP5L0syJjHPlVEOtMqRJpIXlNqOH3lMkOD
         YRjHW/+cPnjPHcJhsSRDWQ2U7qjGsZIxvTdv+KEzS2649w1ooa6roeT2KMu2JqngV0ge
         EMvYfZHQfwFk6FCv4Vgpl7M5ODlj6p8fDa7y5y6fv8Am0dDzu9LsjD78fIPd0RC+l+F5
         /raQw76JoeAoVzuMS4KoWn6eC/R9imePGp36+dlYDWN3JTTSQIZRrqJ3obzQm7mhAMWc
         szIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138730; x=1796743530;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rDWQo8fXhIo3j+IpVBgnJY5MxuypIDHNj2PnY6/wd4g=;
        b=tF8Mfvw0A9cEBw1PBH3aHLYD9C5hgAA9EBR0PWGb7j1JYlbEsEnUBKfYLpJ3qY4gi3
         8TzMitYcnUwqXXwzgSI3CliGlWKAps2yyl6P+B4dydb5jMJn+zZsRZqzJCHfQ4gRfPRV
         s6qA6RNYkzFNHD/7GbVMchQeoPMPcUfx2pbFiXoIRb9wBkxPDD3PbnCc9b//BGBKcgSC
         YiDJNS1OQaAzKjcTgor81nvxLEbGQcZ1MV4C/fFKiDdKbYC+q/8u8cZoZNPUelA9j0Ft
         Zv6q61rOpo1mPV/ZeWXjR6Uih1gc20glJpfqHKXhhRLLSOuQ4/jGrn/e5/FifuKYKirA
         ICcg==
X-Forwarded-Encrypted: i=1; AL+hErHyIBxz1SMoZOOoMEgLLVsNNGbZpsHIhaYdmTeUvosVocyGmxhVmjWNtRpyEAEzIBt5OB4Mtq512hzpAOw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/aHfiwCFcpNjRvyHtg2O4FUBAyRyl6Uj2/ss1GAKHox+piC+zs
	1M+tNf5s2J3vNquaz46udPHFHP4kfCPwp3MWQvM2WnyAcipLvA4OVfB19bGd1HysnEK8gCEARfG
	xFNwklZwfnuh10g7aguSpvh+omJMEWBM=
X-Gm-Gg: AZFdTZc2xw2wB1w4oC9RsibX5kPdnuY3mDTPvU78JwAjDZsRUqwTNvd2P8WJjviAO3y
	tVVHRDAyJUUCnfB+PqTgF2WSbFn2OI6yrmL834Ey5jMWxkupDxP5+NimTB/nWSKuYtJs8kNi9wM
	BaMhLIoBM43KcaPllqQzb/4WkAbkrKAQLwY8WwJChKo6mIJxevEq0pgSshZtNf6OaTKUT+fjM5T
	Upc+mDlXyMtko9cH17A+GbKY1fE91uNVmplPU6r7nHfwAtTStae+Wlji9X3u6NGwoQ2smrS2B1/
	VQXhSOj6TbfY8U8nFDdophH4ai6ifSIVo3tcaWRf67EYYDKDzCabXJVHypjdOQXaTB3CuvJ1wDL
	vaY5ZjG/oXh+9vgPDw8jpNDIJRUy7wh+WuQbZaMzEyXK9bkzpl1Js6+viSuaOfb2ueEfvSpG4uh
	UmQ5OJNNU9baep2r479QBrumZwXQ==
X-Received: by 2002:a05:693c:69d4:b0:386:5adb:ac25 with SMTP id
 5a478bee46e88-3865adbb1d2mr29457901eec.22.1796138730073; Tue, 01 Dec 2026
 07:25:30 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129-st21nfca-v2-v4-2-7d18b104ad46@gmail.com> <179605707981.3146.15516824656082527187@kernel.org>
In-Reply-To: <179605707981.3146.15516824656082527187@kernel.org>
From: Joas Antonio <joasantonio108@gmail.com>
Date: Tue, 1 Dec 2026 12:25:18 -0300
X-Gm-Features: Aa3M54op3rNwGUI1NI4HWJF7dozVgkqcNzWVl1plhUkOEBblJvjLVPucnp-Nw8Q
Message-ID: <CAOCBhwF4+0ZBrWLX6Eri-986xfJUi+xZzeb+nJp7-z8_7tnTiA@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] nfc: st21nfca: prevent double completion of SE
 APDU request
To: netdev-bot+sashiko@kernel.org
Cc: david@ixit.cz, krzk@kernel.org, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org, 
	kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the review.  Answering the three Medium items:

1) Commit message, "a response that arrives after the timeout gets no
   callback".

   Right, that only holds if no new request was accepted in between.
   EVT_TRANSMIT_DATA carries no request id, so the driver cannot tell a
   late response from the answer to the next request.  This is the
   second item in the "not addressed here" list of the cover letter.  I
   can reword that sentence in the commit message if a new version is
   needed.

2) Race on bwi_active and bwi_timer (mod_timer() outside se_lock, timer
   left armed with bwi_active false, st21nfca_se_deinit() only deleting
   it when bwi_active is set).

   Agreed that this exists.  It is the teardown problem Simon looked at
   in v3 and considered suitable for a follow-up, and it is the first
   item of the list in the cover letter.  The fix needs the remove
   ordering changed (deinit runs before nfc_hci_unregister_device()), so
   I would rather do it as its own patch than grow this one.

3) No rollback when nfc_hci_send_event() fails in st21nfca_hci_se_io().

   Also real, and also discussed in v3: the request stays pending until
   the BWI timeout completes it with -ETIME.  With this patch new
   requests get -EBUSY during that time instead of overwriting the
   pending one.  Rolling it back safely means deciding who owns
   cb_context once the timer may have fired, which I would like to
   handle together with 2).

The pre-existing items (st-nci has the same double completion, the
cb_context leak when EVT_SE_END_OF_APDU_TRANSFER fails) are not touched
by this series.  I plan to send the st-nci patch once the approach here
is agreed on.

Simon, does that split still work for you, or would you prefer the
timer handling folded into this series?

Thanks,
Joas

Em seg., 30 de nov. de 2026 =C3=A0s 13:44, <netdev-bot+sashiko@kernel.org> =
escreveu:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (2) =C2=B7 Medium: 3 (2) =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The commit message says a response arriving after the timeout
>   gets "no callback".
> - [Medium] nfc: st21nfca: race on bwi_active and bwi_timer across SE APDU
>   paths
> - [Medium] nfc: st21nfca: missing rollback on send failure in
>   st21nfca_hci_se_io()
>
> Pre-existing issues:
> - [High] The double completion that this patch fixes in st21nfca is still
>   present, unchanged, in the sibling ST driver drivers/nfc/st-nci/se.c.
> - [High] bwi_timer can still be armed after the driver is removed, which
>   leads to a use-after-free on `info`.
> - [Medium] st21nfca_apdu_reader_event_received() leaks the callback
>   context when sending EVT_SE_END_OF_APDU_TRANSFER fails.
> - [Medium] A stale timeout work item can complete a newly submitted
>   request.
>
> --
>
> nfc: st21nfca: prevent double completion of SE APDU request
>
> This patch checks bwi_active under se_lock in both the timeout work and
> the EVT_TRANSMIT_DATA handler, so an SE APDU request is completed at most
> once. It also makes st21nfca_hci_se_io() reject a new request with -EBUSY
> while one is pending, and frees cb_context in that case.
>
> > diff --git a/drivers/nfc/st21nfca/se.c b/drivers/nfc/st21nfca/se.c
> > index 3726b00b7580c..33882f8739099 100644
> > --- a/drivers/nfc/st21nfca/se.c
> > +++ b/drivers/nfc/st21nfca/se.c
>
> [ ... ]
>
> > @@ -269,6 +275,10 @@ static void st21nfca_se_wt_work(struct work_struct=
 *work)
> >                                               se_info.timeout_work);
> >
> >       spin_lock(&info->se_info.se_lock);
> > +     if (!info->se_info.bwi_active) {
> > +             spin_unlock(&info->se_info.se_lock);
> > +             return;
> > +     }
> >       info->se_info.bwi_active =3D false;
> >       cb =3D info->se_info.cb;
> >       cb_context =3D info->se_info.cb_context;
>
> [Severity: Medium]
> This is a pre-existing issue, but can a stale timeout_work still complete
> a request that was just submitted?
>
> The new check only tests whether some request is pending. bwi_timer can
> be armed while nothing is pending in two ways:
>
> - the ST21NFCA_EVT_WTX_REQUEST case in
>   st21nfca_apdu_reader_event_received() calls mod_timer() without looking
>   at bwi_active.
> - st21nfca_hci_se_io() calls mod_timer() after dropping se_lock.
>
> Suppose that timer fires and st21nfca_se_wt_timeout() queues
> timeout_work. Then a new request is accepted before the work runs:
>
> st21nfca_hci_se_io()
>     info->se_info.bwi_active =3D true;
>     /* the queued timeout_work is not cancelled */
>
> st21nfca_se_wt_work()
>     if (!info->se_info.bwi_active)   /* passes for the new request */
>     ...
>     cb(cb_context, NULL, 0, -ETIME);
>
> The new request then completes with -ETIME before its own timeout has
> elapsed. The SE also gets a soft or hard reset and xch_error is toggled.
> The real response is dropped later, because active reads false.
>
> The pre-patch code had the same window with no guard at all. The new
> guard does close the case where a WTX arrives while idle and no new
> request follows.
>
> [ ... ]
>
> > @@ -395,6 +406,7 @@ int st21nfca_apdu_reader_event_received(struct nfc_=
hci_dev *hdev,
> >               cancel_work_sync(&info->se_info.timeout_work);
> >
> >               spin_lock(&info->se_info.se_lock);
> > +             active =3D info->se_info.bwi_active;
> >               info->se_info.bwi_active =3D false;
> >               cb =3D info->se_info.cb;
> >               cb_context =3D info->se_info.cb_context;
> > @@ -405,7 +417,9 @@ int st21nfca_apdu_reader_event_received(struct nfc_=
hci_dev *hdev,
> >               if (r < 0)
> >                       goto exit;
>
> [Severity: Medium]
> What happens to the request state when nfc_hci_send_event() below
> fails? bwi_active stays true, bwi_timer stays armed and cb/cb_context
> stay installed. The error goes back to nfc_se_io(), which does not
> free cb_context once the driver has been called.
>
> nfc_hci_send_event() can fail synchronously with -EADDRNOTAVAIL when
> gate2pipe[ST21NFCA_APDU_READER_GATE] is NFC_HCI_INVALID_PIPE, with
> -ENOMEM from nfc_hci_hcp_message_tx(), or with -ESHUTDOWN when
> hdev->shutting_down is set.
>
> Before this patch the next request simply overwrote the stale state.
> With the new bwi_active check, every NFC_CMD_SE_IO request now fails
> with -EBUSY until bwi_timer expires. st21nfca_se_wt_work() then sends
> a soft or hard reset to an SE that never received the APDU, toggles
> xch_error, and calls cb(cb_context, NULL, 0, -ETIME) for a request
> that userspace was already told had failed. If st21nfca_se_deinit()
> runs before the timer expires, the callback is never called and
> cb_context is leaked.
>
> Should the send failure path roll this back? The timer may already
> have fired and queued timeout_work by then, so it looks like
> cb_context can only be freed here if this path is the one that clears
> bwi_active under se_lock. Is that what you had in mind, or is there a
> reason to leave this to the timeout?
>
> [Severity: Medium]
> Can this check tell a late response for a timed-out request apart from
> a new request that was accepted in the meantime? bwi_active is a single
> bit with no request identity, and both st21nfca_se_wt_work() and
> st21nfca_hci_se_io() drop se_lock before the timer and the SE are
> touched.
>
> Suppose request A times out while its EVT_TRANSMIT_DATA is in flight,
> or while this handler is waiting in cancel_work_sync():
>
> st21nfca_se_wt_work()
>     bwi_active =3D false;
>     spin_unlock(&se_lock);
>     cb(ctxA, NULL, 0, -ETIME);
>
> st21nfca_hci_se_io()                    /* request B, not -EBUSY */
>     cb_context =3D ctxB;
>     bwi_active =3D true;
>     spin_unlock(&se_lock);
>     mod_timer(&bwi_timer, ...);
>
> st21nfca_apdu_reader_event_received()   /* late response for A */
>     timer_delete_sync(&bwi_timer);
>     active =3D bwi_active;                /* true, but that is B */
>     bwi_active =3D false;
>     cb(ctxB, skb->data, skb->len, 0);
>
> ctxB is completed and freed with A's data while B is still outstanding
> on the SE, and B's real response is dropped later.
>
> Because mod_timer() in st21nfca_hci_se_io() runs after spin_unlock(),
> the late response can also land between the two. Then
> timer_delete_sync() here has nothing to delete, bwi_active is cleared,
> and mod_timer() arms bwi_timer afterwards with bwi_active =3D=3D false.
> The new check in st21nfca_se_wt_work() makes that timer harmless while
> the device is up, but st21nfca_se_deinit() only deletes bwi_timer when
> bwi_active is true. If the device is removed before the timer expires,
> st21nfca_se_wt_timeout() runs after kfree(info) and calls
> schedule_work() on freed memory.
>
> Would it make sense to arm bwi_timer under se_lock, and to delete the
> timer in st21nfca_se_deinit() unconditionally? The misattribution
> itself seems to need some notion of which request a response belongs
> to, or refusing new requests until the previous exchange has really
> finished. How do you want to handle that?
>
> [Severity: Medium]
> This isn't a bug introduced by this patch, but does this error path leak
> cb_context?
>
> At this point the request has already been claimed under se_lock.
> bwi_active is false, and cb/cb_context exist only in locals.
>
> nfc_hci_send_event() can fail here in three ways:
>
> - -EADDRNOTAVAIL for an invalid DEVICE_MGNT pipe
> - -ENOMEM from nfc_hci_hcp_message_tx()
> - -ESHUTDOWN when hdev->shutting_down is set
>
> In each case the exit label only frees the skb. nfc_se_io() in
> net/nfc/netlink.c frees cb_context only on its own error paths, before
> the driver is called. So the struct se_io_ctx is never freed, and
> userspace never gets a completion for the request.
>
> The pre-patch code also cleared bwi_active and skipped cb on this path.
>
> >
> > -             cb(cb_context, skb->data, skb->len, 0);
> > +             /* The request may have been completed by the timeout alr=
eady */
> > +             if (active)
> > +                     cb(cb_context, skb->data, skb->len, 0);
>
> [Severity: Medium]
> The commit message says:
>
>     A response that arrives after the timeout still gets its
>     EVT_SE_END_OF_APDU_TRANSFER, as before, but no callback.
>
> Does that still hold if a new request was accepted in the meantime?
> active only says that some request is pending. It does not say that this
> response belongs to that request.
>
> Consider:
>
> st21nfca_se_wt_work()
>     bwi_active =3D false;
>     cb(ctxA, NULL, 0, -ETIME);
>
> st21nfca_hci_se_io()                  /* request B passes -EBUSY check */
>     cb_context =3D ctxB;
>     bwi_active =3D true;
>     mod_timer(&bwi_timer, ...);
>
> st21nfca_apdu_reader_event_received() /* late response for A */
>     timer_delete_sync(&bwi_timer);      /* stops B's watchdog */
>     active =3D bwi_active;                /* true, but that is B */
>     cb(ctxB, skb->data, skb->len, 0);   /* A's data given to B */
>
> When B's real response arrives, active is false and the response is
> silently dropped. If it never arrives, nothing times B out, because B's
> timer was deleted.
>
> Each context is still completed at most once, so the double free is
> fixed, and this misattribution predates the patch. But bwi_active is a
> single bit with no request identity. The statement in the commit message
> only holds when no new request is submitted before the late response.
>
> There is also a smaller variant. st21nfca_se_wt_work() clears bwi_active
> and drops se_lock before it queues the soft or hard reset. A new APDU
> accepted in that window can be queued ahead of the recovery reset meant
> for the previous exchange.
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. The
> same double completion still seems to be present in the sibling driver
> drivers/nfc/st-nci/se.c, which the commit message doesn't mention.
>
> st_nci_se_wt_timeout() completes the request without checking
> bwi_active:
>
> drivers/nfc/st-nci/se.c:st_nci_se_wt_timeout() {
>     info->se_info.bwi_active =3D false;
>     ...
>     info->se_info.cb(info->se_info.cb_context, NULL, 0, -ETIME);
> }
>
> A late ST_NCI_EVT_TRANSMIT_DATA then calls the callback again, with no
> check:
>
> drivers/nfc/st-nci/se.c:st_nci_hci_apdu_reader_event_received() {
>     ...
>     case ST_NCI_EVT_TRANSMIT_DATA:
>         timer_delete_sync(&info->se_info.bwi_timer);
>         info->se_info.bwi_active =3D false;
>         info->se_info.cb(info->se_info.cb_context,
>                          skb->data, skb->len, 0);
>     ...
> }
>
> se_io_cb() in net/nfc/netlink.c does kfree(ctx). Wouldn't the second
> call read ctx->dev_idx and ctx->se_idx from freed memory and then free
> ctx a second time?
>
> Two related problems exist in st-nci:
>
> - The ST_NCI_EVT_WTX_REQUEST case re-arms bwi_timer without checking
>   that a request is pending. The timer can then call the stale
>   cb/cb_context again.
> - st_nci_se_io() overwrites cb/cb_context of a pending request with no
>   busy check. This patch now rejects that case with -EBUSY in
>   st21nfca_hci_se_io().
>
> >               break;
> >       case ST21NFCA_EVT_WTX_REQUEST:
> >               mod_timer(&info->se_info.bwi_timer, jiffies +
>
> [Severity: High]
> This is a pre-existing issue, but can bwi_timer still be armed when info
> is freed during removal?
>
> This WTX case arms bwi_timer without checking or setting bwi_active. A
> WTX from the device while no APDU is pending leaves the timer armed with
> bwi_active =3D=3D false. st21nfca_se_deinit() then skips the timer deleti=
on:
>
> drivers/nfc/st21nfca/se.c:st21nfca_se_deinit() {
>     spin_lock(&info->se_info.se_lock);
>     bwi_active =3D info->se_info.bwi_active;
>     spin_unlock(&info->se_info.se_lock);
>
>     if (bwi_active)
>         timer_delete_sync(&info->se_info.bwi_timer);
>     ...
>     cancel_work_sync(&info->se_info.timeout_work);
>     ...
> }
>
> st21nfca_hci_remove() also calls st21nfca_se_deinit() before
> nfc_hci_unregister_device(). A concurrent st21nfca_hci_se_io() or
> another WTX event can therefore arm the timer after deinit has sampled
> the flag:
>
> st21nfca_hci_remove()
>     st21nfca_se_deinit(hdev);
>     nfc_hci_unregister_device(hdev);
>     nfc_hci_free_device(hdev);
>     kfree(info);
>
> When the timer expires, st21nfca_se_wt_timeout() runs on the freed info
> and calls schedule_work() on a freed work_struct. st21nfca_se_wt_work()
> can then read the freed bwi_active and call through a freed cb pointer.
> The new bwi_active check in st21nfca_se_wt_work() reads from the freed
> object, so it doesn't help here.
>
> The previous commit in this series, "nfc: st21nfca: add spinlock to
> serialize SE APDU request state", notes that the teardown ordering
> "need[s] a separate fix". No later patch in the series addresses it.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261129-st21nfca-v2-v4-0-7d18b104ad46%40gmail.com



--=20
Joas Antonio dos Santos
Cyber Security Specialist and Ethical Hacker
joasantonio108@gmail.com
LinkedIn
