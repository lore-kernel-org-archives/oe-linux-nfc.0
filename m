Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323975;
	b=FLcNCZHDlPzTPqlEPRSbXmRq5p/ndRwqV4ygRPGsU70s+/dkpy0aydcpuERDG14SoFS8
	 SQnmOK48MUh8GQY3bhQcV7ULyN9wtwO+zVdfNJNLWgubmGJy6Jw8a+1zo/rkAwOs+idYK
	 QNu5mkQyLaHtBm4OUrywVTIOh6VQCJoInOIO+G6EtkTkiZF5KBh9Y00HbeEIZxbduj5GL
	 M/InV6Mz9PFXPcL+1LQdOaRIg40SoSStdgpdc9PyzFHOtJZmv9jfXZxwe+WGXR7T2IZIb
	 hfxiE7V0EPPMlOFCGLBovoe0Sf1dRSHWdR8PbZvfncvvbJzg7c1eCOjtD2QQ8QAAwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
	b=t95VeKTZlYGd7RASu0zhoaP/3jnwWQL8B9BbxjDj0GqEs13GSNFBCTnDi/aH6S0674Dt
	 be+9SxjHaakI2JANQvVN1eMhSkUQDon14L1jGG0vGpBrVbPjKXdMG461iXDzVGRAV46ps
	 jRW9ydQEwncleSRcBCcn8RMPJoC9IW7sNDGGZPAJk5Fa8e17EIO3FO2rGzJA+P2h/imz+
	 acjrfIGv0yLdnJ5VtdvvLlJ8ZbwHLNiLZwDxvImqMUawmQxcsmv9VzZtJz1SWIIrwcw4h
	 NKxeQpWu/XAoqMzoRRPoT91BL73FStUbOQVsP0e9YuAHhRoHAvDmg1o+5xLWxYQ5tQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=br5LHpPf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7340606A329
	for <oe-linux-nfc@lists.linux.dev>; Tue, 15 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7340606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=br5LHpPf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckQi3917482
	for <oe-linux-nfc@lists.linux.dev>; Tue, 15 Dec 2026 08:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=; b=XCG9Mi1kqwpMkN/j
	Ts34B19jI9O0kyjOOM/tbnLLaj6VBumt3YSHRstuWvJg1bTaQhq6sN99qPDmsFXC
	ejk6+bwJCIrF0jYLSzuwy/eS1CQHlOPFp9ExVmZiiCSluVN36w/eaJ63GzoEplny
	W7m2qME8xxU6Da6kp3Kr4AKts434asRYn4dCaZz34ARG5BsWLKVbwomH9lBenNOA
	FN2Ivs1Hz7YfiVSiRJiNxnLtj6ERE5DbYAPTWnYeXE6do560HPwhBXOsCn7QOkwc
	JOpywiTf/2rdb+KJhnR5/whrvzwpVyDfZlQrhAQamqTFQv4dUu3E8pQ8Zjw1+JCL
	tmq0CQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr86s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <oe-linux-nfc@lists.linux.dev>; Tue, 15 Dec 2026 08:39:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b17eb5792so16307085a.2
        for <oe-linux-nfc@lists.linux.dev>; Tue, 15 Dec 2026 00:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323973; x=1797928773; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=br5LHpPf6pK5wWmRoBWsVmmYo3FgdF+F1tvPZfwKP6Gp1cr+6YcfWEs6yLhau7cV8u
         PxRYBnARj2VOr9TkCvJgqASq/F3G7MvSA7mYsifkCPbhrnIYpmH6BFlZgc4BUZdTV8cK
         +ntAn7FllGjgpdBlWHr7SqSjZ3TkGp40SIrWZ+XHwV1xo5i1ui5MWZiw+q51CEdIXOqH
         649zcx+AX70062PEDCXwpy/Q9oesU6pQtthWCg7mivhGoydWhqr0KzTwz8hgOf7d2cz0
         pA3vLjhMn89tIQjCTAapR1NJKzt1JknGQTSJyafScJMj1JmBlJsdKucRfUWptWr8yFKT
         5TLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323973; x=1797928773;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=rn2MPvzDEU8IfCKamM0GjqRa6k2N+ZalhjIKMfFeBvl634ZTooDxoCblDcZJIsZtKh
         5GGytct9sN6TqfxY564geZn5oXIMkqaluPO8gTO0ftXbnCUNsE1vxhLRHIxzT4Rrwo++
         KpxRwk0aGUbBUTxcawn/6z6sCdq7ACUNGRC0NN8+iWtPf5kmPobUEIJEzmCHmjZ6vuHt
         x6+lXpfrhO/tXlpdhShuCB+xhN05cKUsjlIGq5pEwJfZGP/VMLnmg6Lp9RASZjXzZ1hH
         jsHuf7VsQVVSpwnS1kWqb1lJO7SlUsf1ADS2ACDjVG7WoGJgJAn29ZuBAC1T65CyRNHn
         awfQ==
X-Forwarded-Encrypted: i=1; AL+hErGGqUsQaby4RMOHZWstQ0hTta+iHivplqnPWXOKQh4FDYh7RyAhhcQnkU0E3ZccTPzkYrciUDfaynOHbLQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/snHkCLQj0aF7z8gFHyeAaMaNA3LM5gj30J09BpqEdAapdBBIP
	9qwYsCJ7b8oJkUzyVJCLV4NsB3FOiwNpaFkxhdbnvz2No9zJVvcxBNmr8pd2wA2NlD3igsXZviG
	7hsmnbfgo8cC/1QzENQHAzrR38VRzAeQUTtO3wIuIWY0EJvSAJixBXHBM+Lz7/Lvj1bU=
X-Gm-Gg: AZFdTZf2t7qrlXH+Iv56E2hIhle6uyx9mLguI0Pi47EB6VZESIXg8FZjnvdJmoCsb4M
	KgfCM7JwOGkkYbRHhqvS8JUbzr5Lvt5LyrYIUJvZVqrimzK03ykj+xttgXNAyireX4X8qmpnkuC
	+w86FZdhmdPaPcWh5bQwFrwYuNa+zf6jHIwRdQdBI8Z7A/N85SA5A0+mYUnxTdTauH0CyAZYMq9
	d8KFWurP3g/biXJcQOTSUqSmHIKiK9RYZ/Xh1J7106I8y9g+fNLjCbc8Y4n7laFY98hxOaIsDh8
	VsmbR0l5nRW0hQHpqKrQWAd+GxpS01RCr3SWps7VzlCn8GteTnnMpI0ztN2co5ujMhOXiq4pCVd
	PqGygmK+6dN6VWPHGEbW3juFUJm6Ynm8HCRLRjneJRodU3fdGg5/PhjnTw6IpDECgBkIeSDM=
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439513985a.6.1797323972771;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439510985a.6.1797323972322;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm432117a12.30.2026.12.15.00.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:39:29 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52
 5G
To: korryasdlerto@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
        netdev@vger.kernel.org
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OnOvCnT6GZ2D4KeOy_0zCLziuW3cVzVc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX2Ag+6Hc0UyZO
 jR0vckD8S0rz+CEtRNVtNbKBGdnLG+lXNGMba/X4NEfeTG79gJ4+ls5N4C07uYuUI97soGvUfFv
 wpY1VKX/qB4nXbaEMqz1Zs1dlDHD6iI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20fcc5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=ZpIz5-jtHXeZxJRh10YA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXwKJSIQDX6egW
 1yPuwCPjdtT/uwwe5hO3rO+4H0Exv+FkOhlto/7JwTPCYoWPScEQoQ62owMsw7OcgsrU4oyHtPM
 kKKK2V72LBoBJ1iAGAE9IR8z6Ux6Qz9m6nCSkznj8GlhfUzlwOkUPllnzS0Wd7s41vhay49Za5c
 DiNrMPRYDzB6UPRnBxLsb3d7+V5vWOBgFDfP5ek+Eq4SwSznxoPEky6gdOwen2h2qLDmusapFQn
 pegoXs+LNWu2GG6X43Xo0o8XWG8czl+WCEddzdrm/7kwp2bE4RDeJ7xhvk31RHP5qs8zjJIUKzQ
 CknUzD889YL4Ex/p1K8wAqgdMBOfc8Kga4ap7qx+8r1v4ZNNTqcxHVsDq3f9WOLc68lfbYp/wG9
 DX3K2BfiffUSO0ofTFLVPDkdLbSFb1XvEPcW3nBx7EYcdDDmTZV0KSspmQoTDluyYuTyo/ulzBb
 V92OqSTee0iXVFU5reQ==
X-Proofpoint-ORIG-GUID: OnOvCnT6GZ2D4KeOy_0zCLziuW3cVzVc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1011 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
> From: Asdlerto Korry <korryasdlerto@gmail.com>
> 
> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
> smartphone, which is based on the SM7325 SoC.

[...]


> +	/* NFC chip power, switched by TLMM 42 */

Some of these comments are too verbose, e.g. this one we can clearly
deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
other part of it

[...]

> +		/*
> +		 * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
> +		 * have no headroom left and the touchscreen loses touches.
> +		 */

I'm not sure I can parse this

[...]

> +&ipa {
> +	/* the IPA firmware goes to the Samsung IPA GSI PIL region */
> +	memory-region = <&ipa_gsi_mem>;

Please rename the label to ipa_fw_mem and drop this override

[...]

> +&usb_1 {
> +	dr_mode = "peripheral";
> +	maximum-speed = "high-speed";

Is that a hw limitation? (i.e. no ss/dp altmode even in
flash mode?)

Konrad
