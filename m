Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518810;
	b=u2Q6T/hG8qo7c86KczEop1ln1GkcvzaLkNtfDe66416rpuDpN3PPA4p3cFYbzaIBn+jl
	 PEvjH+SH/DnUFZk4k+qUxP+l3Rsq6okSMK5hrmICTtfqPtt3RR4D5Que2RRTgJGQntg/Q
	 k+kKefWc4dgyrtkL4OrRDDWmSEdAtk/cS7zUENTQjtk/laXMncd4srIRdsZeLJvR3DF4U
	 cHSVU9LhcLJEfIFVWXzzFOuU5xRkLPzmcCl7FfCpYO1/1HpihPEZcPUbIXyJ+0IlV/fPh
	 37a0KDKSMyiscaXyFky3b4zQ3YEy9QDay0QTpD7635DHq0hXvw9DL78NgBLv5krkfvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518810;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=t64J/uOIVn+0qDRdZNF8Dj3IYRW2sZ8g+9hREkPv1pY=;
	b=j/0vMz258dCTR+svXIHQmbhyRknjd5SlkeIrbnbnClynTYB3y7AzklIMmI1JtkrXlDr3
	 Zbp5VtJOtHabcMT+Ut6Ues72UtZ6TID2xGyJsg0Z/k3A7IisfKAI2zd7A9HaDGli2fLt4
	 NWDJThbnjAQavnKfMvQl+uubiYJd79u7KM7zPgEDJJqw31KNPlBR9YH9F7YMOTlXtbWjV
	 Hl8GeGTwYyV9lvrY2OWXH+ZxxmDSpJcQ7tkKziDRrbEAf3n7QZqalhtE+E78+XH/5saoF
	 FZCV5dxgPqePSSFTarH5Kpvot1qBMpMLuOt+9XEDcR4dIVX5UU8gXrHQi1ONlzGEsFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB6D606A330
	for <oe-linux-nfc@lists.linux.dev>; Tue, 29 Dec 2026 04:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB6D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804260511fso5795111b6e.1
        for <oe-linux-nfc@lists.linux.dev>; Mon, 28 Dec 2026 20:33:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518808; x=1799123608;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t64J/uOIVn+0qDRdZNF8Dj3IYRW2sZ8g+9hREkPv1pY=;
        b=DoV5GoZOJGQFnV7FJ3TIzkkl8O3uTIGv+OFF4zmFm2Zsc/HtySLFHX0T491lSkTz8C
         m0rLrOgZfZib1IgpBoKWEN9GjGzZHcqcCNJEQz4mlqWuTZuTlNUYWOJ/njl61Cq27ebt
         I3qWE93aa9ib93d1V7HnoW3stUzaFSkVmDbyWkLkQlCNFW31M2FOQ9FhD7atX9zwbbJ8
         INDR2lG+BYdn+RnezYYkgaLyIrb9ipYM/HjDSxCx2Z9Yn5PJnWLPnt94jFEQMUZWJKRU
         c1O5up24i5yoU9Tb2rZ6CxHVYAJ6J5keMbEfTgPkQumlwHPc204tiv210kY04hLI9JE6
         BV8Q==
X-Forwarded-Encrypted: i=1; AL+hErFAeTlHUf53GXklMzrSZjxVqVP4PnRAdbnKoDPEht6dGSHB98SHFgAdf6Ciw9cCekB/mB6GL602FRwW93o=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4pzpecgRYVO+jHZes6A/CRmvtII1H3/UaFCEWrnBrxJaNzWER
	rHV8HUsS4NzFEnwYVpI/U5cGMB9lmgJ6F1Wo3JE/dPp8Stf7/QzoaOM7nPVjr/GLORmdlvZboTH
	3TJvPYtVN2eAbfdDb5KVyy3FahSarTm2u5BQ4ovomYyfjU024n2KcwDBR1Yk=
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:159e:b0:4f5:4eb5:1cd3 with SMTP id
 5614622812f47-589a3a6d108mr18680419b6e.61.1798518808689; Mon, 28 Dec 2026
 20:33:28 -0800 (PST)
Date: Mon, 28 Dec 2026 20:33:28 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b333818.be6d0952.1f44bd.0019.GAE@google.com>
Subject: [syzbot] Monthly nfc report (Dec 2026)
From: syzbot <syzbot+listb970b95ee636c891367c@syzkaller.appspotmail.com>
To: david@ixit.cz, linux-kernel@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello nfc maintainers/developers,

This is a 31-day syzbot report for the nfc subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/nfc

During the period, 0 new issues were detected and 0 were fixed.
In total, 9 issues are still open and 38 have already been fixed.
There is also 1 low-priority issue.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 347     Yes   WARNING in port100_send_cmd_async/usb_submit_urb (3)
                  https://syzkaller.appspot.com/bug?extid=89f5f8143d8e62af2b61
<2> 47      Yes   KASAN: slab-out-of-bounds Read in pn533_recv_frame
                  https://syzkaller.appspot.com/bug?extid=93f169a8e7d66864f800
<3> 14      Yes   INFO: task hung in port100_get_command_type_mask (4)
                  https://syzkaller.appspot.com/bug?extid=3decf7252f8521fa80ff
<4> 11      Yes   INFO: task hung in pn533_usb_probe
                  https://syzkaller.appspot.com/bug?extid=8996fbe184c5b84f89d4

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
