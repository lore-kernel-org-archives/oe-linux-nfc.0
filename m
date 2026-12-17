Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528021;
	b=UBNGvrHFFPwuRccvGzqqLACVeMG6u/bvTn+Rgxc3w+rGQEUjQjm10KWrt3qOM1XOx/SC
	 TxwwFKB8gniQ+mXVokVonaaux0J9mMV6BBcdZYZhEroJOHTh1g2D1BVeJBYImu3Z7PFaQ
	 Nr+bb+uJVuRCQzj6L+2G0WlM70ZNH0Tw+dKgf8BQOpStAkizmWwYjQIa40QpsHfnt+KyK
	 iT6Ri85FSiCh9/wAz23B5san9/vTDHIyui5CdquA7ojJg1u1/rkmDgYsONWMWOCgBDE70
	 xN3s4YzXzinbA4u1inx6xAM2RnP1EkyQk+xPfbEbZH3rCRvUA/Ib49oaaKoBwifblYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YRucMIGJymNzQd7cF2QHHBwl0KkmoH//aa8wEpmaPuY=;
	b=LgYG/CVJTqydoQjMnQ0zPeEviz8cDkEnnLA/CFfpPxE0jrK5ePc8DfJnrSQK+BSD216j
	 QGtLS7HFgHMiuCNcQzoTuJyfxkdetsMcdvHbjTdsOvdmTsPCfZZGV+lvRWXni3WiDAo5v
	 ANgFzhmbUE8xRQmSGRe+hSyVFV2c6GkmKC9b9562q+gAI7hCCZViRuEd/EcnPFKD62S2Z
	 4WA3u5WkUP7yiaLlS5iqgoPCmZAd2CFU6pUKQAlNjrzSc1sQz3fbh2z0O0cEj7FUtQQiv
	 bmDmhuL79ZW7F/ENaMhOm5jW/Ij2A0fsdKTnkEwkDvTjgHDNrahciFXp6lHZQTvRpyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQN8LhaG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEDF606A332
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 17:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEEDF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQN8LhaG
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e7e4b493so12240916d6.1
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 09:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528020; cv=none;
        d=google.com; s=arc-20260327;
        b=gfKgQEzzfjOywDT7iz/I/Qv7OGpNMUwxrtMVmGsmxiZZch1maDcAHd4op+ap9poot6
         HZtt4WC0n72oDUCIVxvGDgVPUFcKjIyxZ0oCJRuycWcOHqDp0u9CeBN3l0Mr1WRqdbpx
         7AAwwapkwN9W4g5IDPwWQ1p3+yuT0w+4fEo0nutIdWGGaUawX0O5AsdAc1mozg2F5wpH
         JsmhVP9P43GGmm5zjkTFVkBxjwUT258Bz0c6VzbA8skh3HInZEfF/H3AJcLv6vl4iQdD
         37wOHuJj+5YTVCU7A9Qe2QCn59ajHcluuRrGqwQVKpqogM/5E3V+x4etJtXxh1L8x3HX
         Im3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YRucMIGJymNzQd7cF2QHHBwl0KkmoH//aa8wEpmaPuY=;
        fh=RJX8yO51J1b+G1ijei38R07Id7WHfGIowjgQB3iFeNk=;
        b=s3MEfgkeAQAKRh2QwW8NY4VuXtge/CCoAROK1PtXLCWioLnLt0fgUXxrjiePnwvD7C
         hIn66WScP8lSLpbrZ7lYYRdhoQ8aHbFK2T3d9cXLLhYL49XFLnzXdrkY0mfAn721gGsl
         QGYh7W3MMk+6p3EjZe55eAWD1AyOFGWHvYrCRCUeIhFAtiYkPTmRXxuTWC18PEdOTnkN
         PUVpxXpQMF3pOWcTQ9JtKdqHf7Bwq23K8Wr36qQASYcpdpjmosa4LbSRPLjw5lNgNa79
         9R0AWtq1fl5KyJCN4aZ6CdGo64RCeRzhFsb/qal1Ekor8XvQnTftrdF/BRJnEiE6Z+tl
         MpOw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528020; x=1798132820; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRucMIGJymNzQd7cF2QHHBwl0KkmoH//aa8wEpmaPuY=;
        b=vQN8LhaGEieMcSkHPUrdtE5NGvTaDLJqs+7S1BitqHLUuABCGnKaGwNX2tzEJIZoKn
         1a2sLVhLJKJVpDupZUquYss4ub8PfWTFADQL5j8TEEFqbphXLrDqpAKQm8Szd585bswk
         VuJC6UZoREhReTic8W+GHbdvIAtB6q80vNuX1P1LvAyE4Sw68jbtqIde2yd0BF7PstiS
         QBtcA8ppmw4iCK2lFH7q3T0P/3JdP1tnY47J43PbfObfT+bKN8ocVtoL1TAcCgdc7egy
         oQ6dSVs25qfGtM0unsFazWC9c7W4/K/D0mjpv5W3JzxCWXNMK4sdoE97iEw3wSWsRMUm
         FQEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528020; x=1798132820;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRucMIGJymNzQd7cF2QHHBwl0KkmoH//aa8wEpmaPuY=;
        b=QM1RCl+CdguyS1TaOjGPKIa1kQy3mivUsOiB5eejCuzv2ZXYOm52rcZY68TRayEUyD
         TFCuBiqOblwEbC8p4kUIVAmda0JPTXyYdPpwHP7znAD2sMup8zS7U+6FuWl0LOp4uqzX
         0TyJk3kfLP0zsUTxViC2xM3YBtjmuhswS/YJDkByEGv1S6X6tmXyvb5EDzMx+QiR77za
         OY9vC77AK2NFUpUaq1NSrdTwb6W2ae/TV/ME6x1fYQ9NEH1606araC2ZdFyOW2W9yIU7
         93+bHpdNJiE6OrzUksDhbO5TuqErurVxLKunjZmNlMPqMHcSx+DyXyNE4NvSb+6YABD0
         41ig==
X-Forwarded-Encrypted: i=1; AL+hErESlWIsF0XbXNknhwQP93xYt9WUvuBJE/rlThLMnKPTslAu07aY8bzKuzzdgiV/jPGTkxUoCGSVEjPqe2o=@lists.linux.dev
X-Gm-Message-State: AB4q+uEWd/4vBGvfrrZpbZFvMFCkS1RpfOUEjyIbneAa4XEo+zRmc/w6
	HvPHNUkSLu9cJGB0YvpwF/+oaLs1ToYeFMClU4RLLQ+oRpCWVqmFSEzfwGeXb0Rsj9HzuSJvHH8
	WPRhePsslS0Gv50aku2+vg1HiP05RG0c=
X-Gm-Gg: AZFdTZdxHTqLAqDyWa+M4yXOARQzGl6/REyYvjTDbBdrsU97U3YrQTKHPbz7nP+X8Q4
	I8B9XBdQt/NI3WhHCsw6QPK2H8KMH0AXXJZXiGBopmTCOBxdFRaV7+9U2MrAWJi4mWpC8iPA2jz
	qsyxEQfKiXUclDgVOZM+t5QAodxpsjP4faLTUs/pffqd3g7YvTvIqJobM/oCnSXxAGoxmhuF2/i
	PN/OZvWcNxVVmWnjWpakkcuqU5OzvC+9nX4GEj48Q4YROfrNLR2OEaKPsvg69ohaHYDbONr367e
	Mww6SCZnkvtyIp703Ie63H6o2WJc4ULA+DBhtfzhVwWg3Eh/KwFCl92P2dVGlhl3Q2H27mWQ0sI
	HiQQMfH48CzwIbngFew+wkGL+ojh/EDCWOwZQ0Rz0Pv2u0ehakY8sgOC77uOkhnpJDT5rWcP1NA
	xnjljG7XieijsPNYmQK6R732vHynqhxD1lC7xHOiR2fafNM8aTnLQvh0GNsLb4v0vj/OXsceNPh
	HvCLG/m+Nz7cmJLjl7Zh5PUKafk0LgLn9X2mBTGfm7dfZc2eUl1
X-Received: by 2002:a05:6214:4d03:b0:924:5b9a:9df3 with SMTP id
 6a1803df08f44-9245b9a9f41mr6955476d6.21.1797528019343; Thu, 17 Dec 2026
 09:20:19 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214210955.141285-1-naveh.me123@gmail.com>
 <179749863951.3147.11941296812638078019@kernel.org> <CAN_7n2A3yLKYBYCwPQQi63zqoaACC5ffuKa7N62DL=1YTu4Ahg@mail.gmail.com>
In-Reply-To: <CAN_7n2A3yLKYBYCwPQQi63zqoaACC5ffuKa7N62DL=1YTu4Ahg@mail.gmail.com>
From: =?UTF-8?B?16DXldeV15Qg157Xk9ec15nXldef?= <naveh.me123@gmail.com>
Date: Thu, 17 Dec 2026 19:20:07 +0200
X-Gm-Features: Aa3M54rR5uGg1y-eDEFqDIHBwLF58X21I145ccGoqcr9-jMOyxvpobdaWb9p6UM
Message-ID: <CAN_7n2CH0g6FhM1J4UHsftQ2nDpWnnisx-B0sWiPdGkVbx-VYA@mail.gmail.com>
Subject: Re: [PATCH net v2] nfc: nci: stop queuing cmd_work when unregistering device
To: netdev-bot+sashiko@kernel.org
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ian.ray@gehealthcare.com, david@ixit.cz, 
	willemb@google.com, oe-linux-nfc@lists.linux.dev, 
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review, I have addressed all points in v3.

pw-bot: cr


=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=94=D7=
=B3, 17 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-19:08 =D7=9E=D7=90=D7=AA=
 =D7=A0=D7=95=D7=95=D7=94 =D7=9E=D7=93=D7=9C=D7=99=D7=95=D7=9F
<=E2=80=AAnaveh.me123@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC


=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=94=D7=
=B3, 17 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-19:08 =D7=9E=D7=90=D7=AA=
 =D7=A0=D7=95=D7=95=D7=94 =D7=9E=D7=93=D7=9C=D7=99=D7=95=D7=9F
<=E2=80=AAnaveh.me123@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> Thanks for the review, I have addressed all points in v3.
>
> pw-bot: cr
>
> =E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=94=
=D7=B3, 17 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-11:10 =D7=9E=D7=90=D7=
=AA <=E2=80=AAnetdev-bot+sashiko@kernel.org=E2=80=AC=E2=80=8F>:=E2=80=AC
>>
>> Thank you for your contribution! Sashiko AI review found 4 potential
>> issue(s) to consider.
>>
>> Critical: 0 =C2=B7 High: 2 (1) =C2=B7 Medium: 2 =C2=B7 Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwo=
rk
>> know by including "pw-bot: cr" as a separate line at the end of your rep=
ly
>> (one such reply per series is enough).
>>
>> - [High] This patch breaks nfcmrvl firmware download.
>> - [High] The fix leaves open the race it claims to close: a thread insid=
e
>>   nci_send_cmd() can still queue cmd_work onto ndev->cmd_wq during or=E2=
=80=A6
>> - [Medium] Unregistering an active NCI device now always waits out the
>>   full reset timeout and never resets the controller.
>> - [Medium] nfc: nci: cancel_work_sync() in nci_unregister_device() leaks
>>   cmd_q skbs
>>
>> Pre-existing issues:
>> - [High] This problem wasn't introduced by this patch, but the teardown
>>   race the patch closes for cmd_timer/cmd_wq is still open for=E2=80=A6
>>
>> --
>>
>> nfc: nci: stop queuing cmd_work when unregistering device
>>
>> This patch adds NCI_UNREG and NCI_UP/NCI_INIT state checks to
>> nci_send_cmd(), nci_cmd_timer() and the cmd_timer re-arm in
>> nci_cmd_work(). It also syncs cmd_timer and cmd_work in
>> nci_unregister_device() before cmd_wq is destroyed. The goal is to fix a
>> syzbot "pwq busy" warning in destroy_workqueue().
>>
>> Closes: https://syzkaller.appspot.com/bug?extid=3Dc2d417f06523d8133c6a
>>
>> > diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
>> > index 73e3a96470ace..b4661aea19183 100644
>> > --- a/net/nfc/nci/core.c
>> > +++ b/net/nfc/nci/core.c
>>
>> [ ... ]
>>
>> > @@ -1329,6 +1334,9 @@ void nci_unregister_device(struct nci_dev *ndev)
>> >
>> >       nci_close_device(ndev);
>> >
>> > +     timer_delete_sync(&ndev->cmd_timer);
>> > +     cancel_work_sync(&ndev->cmd_work);
>> > +
>> >       destroy_workqueue(ndev->cmd_wq);
>> >       destroy_workqueue(ndev->rx_wq);
>> >       destroy_workqueue(ndev->tx_wq);
>>
>> [Severity: Medium]
>> Can this leak skbs that are still sitting on ndev->cmd_q?
>>
>> Before this patch, a cmd_work still pending on cmd_wq at this point
>> was run by drain_workqueue() inside destroy_workqueue(ndev->cmd_wq).
>> If cmd_cnt was non-zero, nci_cmd_work() dequeued the skb and handed
>> it to nci_send_frame(), which consumes it.
>>
>> cancel_work_sync() removes a pending cmd_work without running it, so
>> the skb it would have sent stays on cmd_q.
>>
>> nci_close_device() purges cmd_q only in the NCI_UP path, before the
>> reset request and ops->close(). The early return taken when NCI_UP is
>> already clear does not purge it. Nothing purges it after the final
>> flush_workqueue(ndev->cmd_wq) either.
>>
>> nci_cmd_work() also sends at most one skb per run, and sends nothing
>> when cmd_cnt is 0. Commands queued while a response is outstanding
>> can therefore also remain on the queue.
>>
>> Neither nci_unregister_device() nor nci_free_device() calls
>> skb_queue_purge() on cmd_q. Anything left there is never freed once
>> ndev is kfree()d.
>>
>> Part of this was already possible before the patch in the cmd_cnt =3D=3D
>> 0 case. The new cancel_work_sync() extends it to work that used to be
>> drained and sent.
>>
>> A non-empty cmd_q also keeps the "trigger the next cmd" logic in
>> nci_rsp_packet() active, because it queues cmd_work whenever cmd_q
>> is not empty. rx_wq is destroyed after cmd_wq, and the early-return
>> path of nci_close_device() never flushes rx_wq. Is it guaranteed that
>> no rx_work can handle a response after cmd_wq has been destroyed
>> here?
>>
>> Would it make sense to skb_queue_purge(&ndev->cmd_q) after the
>> cancel_work_sync()? Alternatively it could go in nci_close_device()
>> after the last cmd_wq flush. rx_q and tx_q are also not purged on
>> the teardown path when NCI_UP was already clear.
>>
>> [Severity: High]
>> This is a pre-existing issue, but is the same teardown race still open
>> for data_timer, tx_wq and rx_wq?
>>
>> Only cmd_timer and cmd_work are synced here. nci_tx_work() re-arms
>> data_timer every time it sends a frame from tx_q, with no flag check:
>>
>> net/nfc/nci/core.c:nci_tx_work() {
>>     ...
>>                 nci_send_frame(ndev, skb);
>>
>>                 mod_timer(&ndev->data_timer,
>>                           jiffies + msecs_to_jiffies(NCI_DATA_TIMEOUT));
>>     ...
>> }
>>
>> nci_data_timer() also queues onto rx_wq with no flag check:
>>
>> net/nfc/nci/core.c:nci_data_timer() {
>>     ...
>>         set_bit(NCI_DATA_EXCHANGE_TO, &ndev->flags);
>>         queue_work(ndev->rx_wq, &ndev->rx_work);
>> }
>>
>> In the NCI_UP path of nci_close_device(), tx_wq is flushed early, before
>> the reset. data_timer is deleted near the end. tx_wq is not flushed agai=
n
>> after that, because the "Flush cmd and tx wq" comment only covers a
>> flush of cmd_wq. rx_wq is flushed last, after req_lock is dropped.
>>
>> tx_q can be refilled after the purge. HCI commands from the controller
>> are handled in hci_dev->msg_rx_work on the system workqueue, and NCI
>> teardown never flushes it:
>>
>> msg_rx_work
>>   nci_hci_cmd_received()
>>     nci_hci_send_data()
>>       nci_send_data()
>>         skb_queue_tail(&ndev->tx_q, ...)
>>         queue_work(ndev->tx_wq, &ndev->tx_work)
>>
>> rx_work handling CORE_CONN_CREDITS_NTF can also queue tx_work.
>>
>> tx_work can run after data_timer was deleted, or during the drain in
>> destroy_workqueue(tx_wq). In that case it re-arms data_timer.
>>
>> When data_timer fires three seconds later, can nci_data_timer() call
>> queue_work() on the already destroyed rx_wq? It could also run on a free=
d
>> ndev if nci_free_device() has been called by then. msg_rx_work could als=
o
>> queue onto tx_wq after tx_wq has been destroyed.
>>
>> With virtual_nci, the controller side can be driven from userspace.
>>
>> [ ... ]
>>
>> > @@ -1392,6 +1400,11 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 op=
code, __u8 plen, const void *payl
>> >       struct nci_ctrl_hdr *hdr;
>> >       struct sk_buff *skb;
>> >
>> > +     if (test_bit(NCI_UNREG, &ndev->flags) ||
>> > +         (!test_bit(NCI_UP, &ndev->flags) &&
>> > +          !test_bit(NCI_INIT, &ndev->flags)))
>> > +             return -ENODEV;
>> > +
>>
>> [Severity: High]
>> Does this break nfcmrvl firmware download?
>>
>> nfc_fw_download() returns -EBUSY when dev->dev_up is set. So
>> ops->fw_download always runs on a closed NCI device, where NCI_UP and
>> NCI_INIT are both clear.
>>
>> nfcmrvl_fw_dnld_start() is written to use the NCI core command queue in
>> that state:
>>
>> drivers/nfc/nfcmrvl/fw_dnld.c:nfcmrvl_fw_dnld_start() {
>>     ...
>>         /* Allow first command */
>>         atomic_set(&priv->ndev->cmd_cnt, 1);
>>     ...
>> }
>>
>> The state machine then sends every command through nci_send_cmd() and
>> ignores the return value:
>>
>> drivers/nfc/nfcmrvl/fw_dnld.c:process_state_reset() {
>>     ...
>>         priv->fw_dnld.state =3D STATE_INIT;
>>         nci_send_cmd(priv->ndev, NCI_OP_CORE_INIT_CMD, 0, NULL);
>>     ...
>> }
>>
>> The CORE_SET_CONFIG, CORE_CONN_CREATE, CORE_CONN_CLOSE and proprietary
>> boot commands go through the same path.
>>
>> With this check, each of these calls returns -ENODEV before anything is
>> queued. Wouldn't every download then stall until fw_dnld_timeout() ends
>> it with -ETIMEDOUT and fw_dnld_over() halts the chip?
>>
>> [Severity: Medium]
>> Does the NCI_UNREG test make every unregister of an up device wait for
>> the full reset timeout?
>>
>> nci_unregister_device() sets NCI_UNREG before it calls
>> nci_close_device(). nci_close_device() then does:
>>
>> nci_close_device()
>>   set_bit(NCI_INIT, &ndev->flags)
>>   __nci_request(ndev, nci_reset_req, ..., NCI_RESET_TIMEOUT)
>>     ndev->req_status =3D NCI_REQ_PEND
>>     nci_reset_req()
>>       nci_send_cmd(ndev, NCI_OP_CORE_RESET_CMD, ...)  <- now -ENODEV
>>     wait_for_completion_interruptible_timeout(...)
>>
>> nci_reset_req() ignores the return value, so __nci_request() can't tell
>> that the command was never sent. nci_req_cancel() already ran at the top
>> of nci_close_device(), and no response will arrive. Nothing completes
>> the request.
>>
>> The result is a 5 second wait while holding req_lock, followed by a
>> pr_err of "wait_for_completion_interruptible_timeout failed 0". The
>> controller is also never reset before close.
>>
>> For st-nci, ops->close is ndlc_close(). It sends a proprietary command
>> through nci_prop_cmd() with NCI_CMD_TIMEOUT:
>>
>> drivers/nfc/st-nci/ndlc.c:ndlc_close() {
>>     ...
>>         nci_prop_cmd(ndlc->ndev, ST_NCI_CORE_PROP,
>>                      sizeof(struct nci_mode_set_cmd), (__u8 *)&cmd);
>>     ...
>> }
>>
>> Wouldn't that command be dropped the same way? That would add another 5
>> seconds, and the mode set command would never reach the chip.
>>
>> This command is also no longer sent on the nci_open_device() failure
>> path, because NCI_INIT is cleared there before ops->close() is called.
>>
>> The commit message doesn't mention this change in behavior.
>>
>> [Severity: High]
>> Can a thread inside nci_send_cmd() still queue cmd_work during or after
>> destroy_workqueue(ndev->cmd_wq)?
>>
>> The commit message says:
>>
>>   another thread calling nci_send_cmd() or an expiring nci_cmd_timer can
>>   still queue cmd_work before destroy_workqueue(ndev->cmd_wq) runs.
>>
>> This test_bit() check takes no lock. It runs before a GFP_KERNEL
>> allocation that can sleep, and the enqueue comes after that:
>>
>>         skb =3D nci_skb_alloc(ndev, (NCI_CTRL_HDR_SIZE + plen), GFP_KERN=
EL);
>>         ...
>>         skb_queue_tail(&ndev->cmd_q, skb);
>>         queue_work(ndev->cmd_wq, &ndev->cmd_work);
>>
>> nci_close_device() and nci_unregister_device() rely on req_lock as their
>> only barrier. Several callers reach nci_send_cmd() without holding it.
>> One example is the vendor netlink command:
>>
>> nfc_genl_vendor_cmd()
>>   st_nci_loopback()
>>     nci_nfcc_loopback()
>>       nci_core_conn_create()
>>         __nci_request()          <- no req_lock
>>           nci_core_conn_create_req()
>>             nci_send_cmd()
>>
>> nfc_genl_vendor_cmd() only holds an nfc_dev reference here. The exported
>> nci_prop_cmd(), nci_core_cmd(), nci_core_reset(), nci_core_init() and
>> nci_core_conn_create() helpers, used by fdp, st-nci and s3fwrn5, have th=
e
>> same problem.
>>
>> Suppose the caller passes the check while the device is up and then
>> sleeps in the allocation. Meanwhile nci_unregister_device() can:
>>
>>   set NCI_UNREG
>>   run nci_close_device(), whose nci_req_cancel() completes the caller's
>>     pending request
>>   run the new timer_delete_sync() and cancel_work_sync()
>>   destroy cmd_wq
>>
>> When the caller resumes, queue_work() runs on a workqueue that is
>> draining or already freed. ndev may also be freed if nci_free_device()
>> follows.
>>
>> Would closing this window need the check and the enqueue serialized
>> against teardown? One option is a lock that nci_unregister_device()
>> takes before the cancel and destroy calls, instead of a flag test with
>> no lock.
>>
>> [ ... ]
>>
>> --
>> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patc=
hset/20261214210955.141285-1-naveh.me123%40gmail.com
