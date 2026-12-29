Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574650;
	b=l3SURQmZXmROBIQjYAJoxpB4C01wo3PmtrneOJ80S2hRUxQS9ekv8zNebPa74SrPpK4U
	 vq2//iGbV/mpnFW46jAaWfY1d0u+lrEmxPcDvTd4Ba92hMG4y7DsBoMMbvpw0AkktbG5l
	 wCY6sW1p0iNMjvhDAPDskSmJBa3yQPdpy16wSib8MLcs0x/Sv0TuMoTpHOEZQnmopFCIS
	 I47p397/Fdrj4k5T4eSMWJlDzFqvVY6Rps7F3nMlFAdl2wA2Yu7y/kwPlN9dqaq680BiN
	 HaBR1wd0EzlPoaPON3aOu+xWtkwj5EikK/DIB315zB20tIU5OKCZ2YlnRg36q03fhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574650;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s+XCYFFoVOQwXv7PysVcnjb2XVhZnuUvzMJ0O6Hj4/U=;
	b=Y9IZyLVelkouID2IprCm3hMEuXgKPxg0lDwh5nVcsHDZ8gq4Qg7mctng0Ue2WUWb6n8V
	 5qDPmiCuhvD+MV+y7gaVicJPsnrhwoLOeH5MfwD2LQuiPaDryh5X2BdKU742gkzOdjoiX
	 9E1Aa/AqKbzd/lR64l+UcFX07osYrQiQVKjoLWNl4HzB30SV/XQSwbmL9DSoWW6tPWdQK
	 AmOC+OEYZ8ZNrRLODUvtlCGONtFGTRSuDRYlYxx8IFiNTkxy5knlcCsO4XrOr2cRd+Onv
	 8J09IK6BKSqYNwrkBLGFym5a6VCKVu8z3mVonQGM2owm23lE7XqOeI4eAlohUlGmGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b="AfbHW/2s";
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C840E606A31F
	for <oe-linux-nfc@lists.linux.dev>; Tue, 29 Dec 2026 20:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C840E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=AfbHW/2s
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 4113553403B0;
	Tue, 29 Dec 2026 21:04:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1798574645;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=s+XCYFFoVOQwXv7PysVcnjb2XVhZnuUvzMJ0O6Hj4/U=;
	b=AfbHW/2sOYDjBrN5uxc3FWbsvqECVKlnHpZ+/1SdUqPDlcAu4tuWgTvcZrccGuwyKhG3i4
	5sDE/wfFPc+LvHnZzW66/GbXvkNLP1U0ZJZxhF+la6CoPsFZNyrTc7mdf0iAsU+X8ob3ks
	7HkvmvFvqUGrTXwx6eOUeETqlxi/nMY=
Message-ID: <60121d7a-8ccf-4d19-944f-2757b7ebc039@ixit.cz>
Date: Tue, 29 Dec 2026 21:04:04 +0100
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] nfc: pn533: fix slab-out-of-bounds read in
 pn533_recv_frame()
To: Chandradhar Kumar <chandradhar.2003@gmail.com>
Cc: Samuel Ortiz <sameo@linux.intel.com>,
 Michael Thalmeier <michael.thalmeier@hale.at>,
 syzbot+93f169a8e7d66864f800@syzkaller.appspotmail.com,
 oe-linux-nfc@lists.linux.dev, linux-kernel@vger.kernel.org,
 Simon Horman <horms@kernel.org>, Jakub Kicinski <kuba@kernel.org>
References: <20261014083239.144506-1-chandradhar.2003@gmail.com>
 <avKx-tpX2nBgp57i@TheRealOne>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <avKx-tpX2nBgp57i@TheRealOne>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/11/2026 07:09, Chandradhar Kumar wrote:
> On Wed, Oct 14, 2026 at 02:02:36PM +0530, Chandradhar Kumar wrote:
>> pn533_recv_frame() accesses skb->data to check for ACK frames, dump
>> the received frame via print_hex_dump_debug(), and validate the frame
>> without first verifying that skb->len contains enough bytes for the
>> frame header and payload. When a short or truncated USB packet is
>> received, this results in a slab-out-of-bounds read in
>> hex_dump_to_buffer() or during frame validation.
>>
>> Fix this by verifying that skb->len is at least PN533_STD_FRAME_ACK_SIZE
>> before checking for an ACK frame, passing skb->len instead of the
>> unvalidated rx_frame_size() to print_hex_dump_debug(), and validating
>> that skb->len is large enough to hold the frame header and complete
>> frame before calling rx_is_frame_valid().
>>
>> Fixes: 9815c7cf22da ("NFC: pn533: Separate physical layer from the core implementation")
>> Reported-by: syzbot+93f169a8e7d66864f800@syzkaller.appspotmail.com
>> Closes: https://syzkaller.appspot.com/bug?extid=93f169a8e7d66864f800
> Hey the correspondig syzbot bug is opened for about a month would you
> like to look into the patch if it is applicable or tell me if anything
> is wrong in the patch or there are others way to fix the bug.

Hello Chandradhar,

sorry for slow response, in general the patch looks good, thou there is few nits 
found by Sashiko (below the line), could you check it and try to address it?

Thanks so much!
David

---

commit 21d753ff6071bb1a45cfb87264591e653a6d345b
Author: Chandradhar Kumar <chandradhar.2003@gmail.com>

nfc: pn533: fix slab-out-of-bounds read in pn533_recv_frame()

This commit adds length checks in pn533_recv_frame() before accessing
skb->data to ensure the packet is large enough for the frame header and
payload. This prevents out-of-bounds memory reads when processing truncated
or short USB packets.

Link: https://syzkaller.appspot.com/bug?extid=93f169a8e7d66864f800

 > diff --git a/drivers/nfc/pn533/pn533.c b/drivers/nfc/pn533/pn533.c
 > --- a/drivers/nfc/pn533/pn533.c
 > +++ b/drivers/nfc/pn533/pn533.c

[ ... ]

 > @@ -2200,9 +2207,12 @@ void pn533_recv_frame(struct pn533 *dev, struct 
sk_buff *skb, int status)
 >  	}
 >
 >  	print_hex_dump_debug("PN533 RX: ", DUMP_PREFIX_NONE, 16, 1, skb->data,
 > -			     dev->ops->rx_frame_size(skb->data), false);
 > +			     skb->len, false);
 >
 > -	if (!dev->ops->rx_is_frame_valid(skb->data, dev)) {
 > +	if (skb->len < PN533_STD_FRAME_HEADER_LEN + PN533_STD_FRAME_TAIL_LEN ||
 > +	    skb->len < dev->ops->rx_header_len ||

Does this new check rely on stale state that will drop valid frames?

The dev->ops->rx_header_len value is dynamically updated inside
pn533_std_rx_frame_is_valid() based on whether the received frame is standard
or extended.

If the device previously received an extended frame, rx_header_len would be
updated to 10. If the next frame received is a standard frame with zero
payload (total length of 9 bytes), this new check evaluates 9 < 10 and
incorrectly drops the valid standard frame before rx_is_frame_valid() has a
chance to reset the header length back to 7.

Additionally, can reading dev->ops->rx_header_len here cause race conditions
between multiple NFC devices?

The dev->ops pointer references a globally shared static structure for all
standard PN533 devices, as assigned during initialization:

drivers/nfc/pn533/pn533.c:pn53x_common_init() {
     ...
     priv->ops = &pn533_std_frame_ops;
     ...
}

Because pn533_std_rx_frame_is_valid() mutates this global structure,
evaluating dev->ops->rx_header_len before frame validation reads a global
variable that could be concurrently modified by another device instance
processing an extended frame, potentially corrupting frame processing across
all connected devices.

 > +	    skb->len < dev->ops->rx_frame_size(skb->data) ||
 > +	    !dev->ops->rx_is_frame_valid(skb->data, dev)) {
 >  		nfc_err(dev->dev, "Received an invalid frame\n");
 >  		dev->cmd->status = -EIO;
 >  	} else if (!pn533_rx_frame_is_cmd_response(dev, skb->data)) {



> 
> Thanks.
>> Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
>> ---
>>   drivers/nfc/pn533/pn533.c | 14 ++++++++++++--
>>   1 file changed, 12 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/nfc/pn533/pn533.c b/drivers/nfc/pn533/pn533.c
>> index b0133e51dce9..c730a84f1c62 100644
>> --- a/drivers/nfc/pn533/pn533.c
>> +++ b/drivers/nfc/pn533/pn533.c
>> @@ -2193,6 +2193,13 @@ void pn533_recv_frame(struct pn533 *dev, struct sk_buff *skb, int status)
>>   		goto sched_wq;
>>   	}
>>   
>> +	if (skb->len < PN533_STD_FRAME_ACK_SIZE) {
>> +		nfc_err(dev->dev, "Received a too short frame\n");
>> +		dev->cmd->status = -EIO;
>> +		dev_kfree_skb(skb);
>> +		goto sched_wq;
>> +	}
>> +
>>   	if (pn533_rx_frame_is_ack(skb->data)) {
>>   		dev_dbg(dev->dev, "%s: Received ACK frame\n", __func__);
>>   		dev_kfree_skb(skb);
>> @@ -2200,9 +2207,12 @@ void pn533_recv_frame(struct pn533 *dev, struct sk_buff *skb, int status)
>>   	}
>>   
>>   	print_hex_dump_debug("PN533 RX: ", DUMP_PREFIX_NONE, 16, 1, skb->data,
>> -			     dev->ops->rx_frame_size(skb->data), false);
>> +			     skb->len, false);
>>   
>> -	if (!dev->ops->rx_is_frame_valid(skb->data, dev)) {
>> +	if (skb->len < PN533_STD_FRAME_HEADER_LEN + PN533_STD_FRAME_TAIL_LEN ||
>> +	    skb->len < dev->ops->rx_header_len ||
>> +	    skb->len < dev->ops->rx_frame_size(skb->data) ||
>> +	    !dev->ops->rx_is_frame_valid(skb->data, dev)) {
>>   		nfc_err(dev->dev, "Received an invalid frame\n");
>>   		dev->cmd->status = -EIO;
>>   	} else if (!pn533_rx_frame_is_cmd_response(dev, skb->data)) {
>> -- 
>> 2.56.0
>>

