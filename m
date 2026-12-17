Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551013;
	b=3cNtQPfOu4vvWdYAHMkNsDyRfXAkGxPg/zJRhfTrxJI0pQFbhU0FwCafzf0mHILFlaTS
	 B7UtV8ubWxl3y26ZxpFoJW7R5bwAPUY1weX67Yu70FLZLJifedlV4T2IOqoBF5tbsz0dl
	 xQnvGe0TDIWnawSMqCOPTbRBf4X0o5ztJCMOaFA7aI2pC79lKx+/rN8PX5e57bsceb4oA
	 JdOhAInYYic9rTKvRMIpi+DZq0MX8nLXWOAs1PgyUB7Wij0UjvusSzkbeyYhC/S+PsQIA
	 dlgkJzo+Sk0lZzI3mJniV/NI2f7GJNH+6kckn48/rVRtC9ys1jUOxz1z9BXbhO+cMfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
	b=GdYxnyBCi4Zo81WK37cF7kh1ejLzkbXncZSdhLbyigU5u0Af4KhuzNwAYn3R6n//uxEl
	 UhYeNvtKDu2GldGKkZGevHYXMIRbei0oMqkrqw4X3LfQa1XpwfZ3qcTG/0S9wlLpajwwy
	 TVFch1qcf2Pj3P7Ecyyq4d33cN3AeRAjsfuLKdMRKJ88uTm6eYxQynye9Q/JjzP7BAdE4
	 dJ/nQN2Y2Q+s65Mz5r17wm8EN4nxQ0MHeJl/ilN3CvBnC0sZOEeeYpL1H+MenSpwJyF87
	 0O+th4YOrWEYsh1fl2+H9AQq1qdmECRarqi4E2wQAGeYmG5VdlspfcOtJaurtTJpUnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlkFifvq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77BA606A32C
	for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 23:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlkFifvq
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f1a4443407so7166405ad.3
        for <oe-linux-nfc@lists.linux.dev>; Thu, 17 Dec 2026 15:43:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551012; cv=none;
        d=google.com; s=arc-20260327;
        b=QUiaV7icz4bsRMXF0gMEi9dcO0fQJr5rrdiPGcggkHj6cvk9PPIPGtRn5UNvtPdCE+
         WR06XEFix/bZVBsJBHNII3fybWTLVoJmlsIG7yarOxpSbOR1ZZ37kAq0ulSWrjStYemf
         njHYjEGon41BBHvH8Yb2VFverfOeVDFiWmDJ0istRAkSkrfQg9J7k+129FnpT3zlGkf+
         bQuT0Sd4OB/vv9E5OT0/6Nvl1vqehBN+P8O8ObuZD40gu4EHtSdxjFPeS1qQmNJKv4yK
         6gUZ3qtjY+qjmS0MTlRgEmtuoAzi7WUUXW0PrNnqFOu1IF5OgfvX4WMiaW7NhItRaJrt
         JZCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        fh=7z4zSZq9g6TqBrTdORu3uBhLB7LnYwTj76uIxEUz0i4=;
        b=GWYXNx5lVXqfxw9CkGnSZRJ1AUSdajwZNEErW+bzc7OSJFUDdIggRQovd2i0kxOtMY
         UA5UgpyY0ub2bNQ6U3CyWWC7eiK39pENKGPpzXcJPZTC1682by5G0LpiQV/9f79rJmT4
         BNnITl70RRIgvuPLF7QD2BSNCxUjeXFk04INFfKgo4jxE+Xe5/XTZThNSV6Ys87yAlOX
         T1Sdo264N9UZMtIrZelr3k1kZijIIabGiTR2ZxywQ8LD27UyuCx9qi941OIQYRpJwZz3
         SVBRfoXF2PPsNssvJAEBW84GJhyHxvgTepV+54PrI4iDTuAyY4uIx3ieV5/d5N44BJcn
         QVpA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797551012; x=1798155812; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=NlkFifvqHkFBaFA6aV6AjyMcaBmZPE/mJW1za5JvWS2SyAZZvWawVfRIU9+7gMdD2Q
         +2kOQY7N9aeZWptKHOkDvebzLgDhONMbhOgx7XQof/HCwKuqxV59yshXzpR7VXZqL4RJ
         OjOcBP/uM/FZhQA5pJOIx1iblBU52je/EzDji8v3eAmOF7uADLrYDzTmu+gWYVF1nnC/
         UV3MaevPD92/iDoVFszel1Q3qgHFXCwjUHXybQ76BakGZvs4l46buCjQyAYR6E7KVHPg
         IJDiO7jWaOB6Pga/ee5oCf9BWNekUkErVdMnSlL7Ohb19jDkqWj6FyorGu1dGMXE/LmL
         vS9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551012; x=1798155812;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3m+xZv2UKIFuuHw4Juvr/bAKiOQhI/JksquFnnICni0=;
        b=R2dL4HJqp9mBUG3Dnu8kEBaRwDT6SY1KCCZMYa0ZvMwjb0CbsXWbS7WGWjNsin8Cej
         Ip7z8DYH619SqaCGuq1bevVu8bbEoiaXnAKImxZHK9b9w3Kn9kL6R9Zcg60IVtjWgsGq
         1LvF/ubDpbwX32e9bjKJIgCQ3d0csE6n+ZMIqiWL4f6R4xgE3mqREVfXXxEpVYfzQvcN
         w0to1J8JD88Ep/FXBBfKCuXfDJs3pCtaDUOFJ/P16jTP759w60iW0MlcCovYwhNkFpXG
         D0ztdYi7BlQTZknh81/OeezAtkKz2RuHsKWmeTjZ+SK8PIKS2t61sIbF5V8mCVSrvdgD
         TV3w==
X-Forwarded-Encrypted: i=1; AL+hErEnQSuAdF3C63SVVHMy7weHfA35DWbAIF9iTOzFco+OLVg8ljA3jkwrVsPssjJEZxhzYzf0ZdFrC+iYILY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFyi21zeEbHMC/8Bb+24nHvmXa2OmiOb6AyL2t7HhLUb9pgHWyE
	W9rtYHUVR3h85ujK16fQWnkWvXCEIGEUD9pmvUXc34YGTNQsuVzBNan/cYALwaD9SOOoVugUrdU
	SYc0fw/sjLFJjzPi8vPF0JaIdk/Hnog==
X-Gm-Gg: AZFdTZd7kW9FSxNxJkVRoz1Hwr6UNyF2iPYTo1SYIOSgxTDr0/ibpXC38qbvoJbB84a
	DgIUA4nCKlCFoWfJrRNfYbaPRbFdWJ7lJtEjPXZaOrBXK5lW+3lEBkS0P1fKCB/HZQIwr7J/+Hi
	MmFk2W+GOJP6LW+LEtxW+kRiojIVyHrM9gzpn8qXwnEbtCULcktoAJUdiXQ1XCCWPUXu/zG45Cg
	lNQTo9H/CBrVtuINdZyK/Fo4WElu7hUF7B0jG+76AWbWb2BEFOfAySBWLidfxCt4Ac2PIsXFpSU
	qrZx5V4WQNxD6sHm4agxllmXVAc4g9/2t1VvlKOWy/8DJC/N4VqOWGgX0JAgmUo7oX/Bx3XnZwd
	qPBYnf3Mth6CewLFmXDvHGAwJwwns3NbC6gh3+QC+3YUCZ0yJ4kIyE8CsJA==
X-Received: by 2002:a17:903:198b:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f5488823c7mr29679385ad.5.1797551012043; Thu, 17 Dec 2026
 15:43:32 -0800 (PST)
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com> <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
In-Reply-To: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 18 Dec 2026 01:43:20 +0200
X-Gm-Features: Aa3M54r2aWStGQl4lR3P8pDr07onG-Igy8eNMn3TrKGzNESc8FarOJYHdC6mRBQ
Message-ID: <CAARotkdAyAJVz8MCi7MvGm6Y01Fgew3E8MTqGBHAr3ppVehNRA@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52 5G
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
	Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 15/12/2026 10:39, Konrad Dybcio wrote:
> On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
>> From: Asdlerto Korry <korryasdlerto@gmail.com>
>>
>> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
>> smartphone, which is based on the SM7325 SoC.
>
> [...]
>
>> + /* NFC chip power, switched by TLMM 42 */
>
> Some of these comments are too verbose, e.g. this one we can clearly
> deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
> other part of it

Will drop it in v3, together with the other comments that only
restate the properties.

> [...]
>
>> + /*
>> + * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
>> + * have no headroom left and the touchscreen loses touches.
>> + */
>
> I'm not sure I can parse this

Sorry, badly worded. S1b, S7b and S8b supply several LDOs. If these
SMPS run below the stock voltages, the LDOs they supply have no
dropout headroom and the touchscreen stops reporting touches. That
is why the minimum is set to the stock voltage. v3 will say:

/*
* Keep S1b, S7b and S8b at the stock voltages: below them the
* LDOs they supply lose their dropout headroom and the
* touchscreen stops reporting touches.
*/

> [...]
>
>> +&ipa {
>> + /* the IPA firmware goes to the Samsung IPA GSI PIL region */
>> + memory-region = <&ipa_gsi_mem>;
>
> Please rename the label to ipa_fw_mem and drop this override

Will do: /delete-node/ &ipa_fw_mem and define ipa_fw_mem at
0x8b710000 (0xa000) in the board dts. On this phone the stock
firmware loads the IPA image there, not at 0x8b700000.

> [...]
>
>> +&usb_1 {
>> + dr_mode = "peripheral";
>> + maximum-speed = "high-speed";
>
> Is that a hw limitation? (i.e. no ss/dp altmode even in
> flash mode?)

Yes, it is a hardware limitation: the M52 port is USB 2.0 only,
with no SuperSpeed and no DP alt mode. Samsung's stock DT also sets
maximum-speed = "high-speed" on dwc3, and the stock kernel has no
DisplayPort (CONFIG_SEC_DISPLAYPORT is not set, FSA4480 disabled).
I also tested it: with the QMP combo PHY enabled and the controller
at super-speed, a USB 3.0 stick over OTG still enumerated at
480 Mbps.

Thanks for the review!

Korry
