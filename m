Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684969;
	b=gvEuh/BWdJHpwiHzlpat4A0TmxGNzFWHGoDBoP25r5/YkQ826kLLwj7oGSlugRU5QwQU
	 babZCI/4mCClCxdqe4SajHTEigbU+H88bnDk285d8O1zfATVkyvTJgBzdtDjQDjM7mny7
	 a9sdrwIkZpOZG0iSh/zIMSs5lAFJxCuzZevQ6ZHMgldW6e3a5NF7ZEUykxKjBFlwZEErS
	 IkRzV3wBgwL2KCRUYEDSlzwErOT1vh0P7kWiFuw3MBTsRZ1qMKMSXIHS8j/h0aKTRNiGP
	 +hJBVkhrgaicua6c+X/n4FeZXml3cTVywm+n4OoIVK51voNMAVMnq/d4vZLTc0hdnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684969;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4Olt/Xd9rVdyX4Ox/5igD6hryr2LzdygpLy+b+ipZ9s=;
	b=5g/tVz1yMxtKglqNMz86IF9nql8XmGlutW9OYtRMTuWv/gVMmt+JA0SrfmZzgAggus8B
	 ZVHPR9lENYuiJ+5YruOwSsOYh4EzZ8xFEhxNFmuurf4EfpEU7346CYD2rNfgsXB3vxSxs
	 TChtHswNbmOieMWers/CLJcRy42Zef2or/l16ySUh13Oj/wTViwhdDQMO86+0zAoLVm52
	 KCNkcw47Nhz4FCexqIgDf+aLrAIXuMCr4RzQCIAdzdUVCGW4ECrvTMpoJEvMSQ+/8kqZ6
	 3XpcBalput7z7FVpfWRvVXp9NROhb4RONfraGFjwey8b8lzbS7b8PT14KUnV6PjPWaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b="MMFQ/d12";
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21A9606A32F
	for <oe-linux-nfc@lists.linux.dev>; Sat, 19 Dec 2026 12:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=MMFQ/d12
Received: from [IPV6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9] (unknown [IPv6:2a02:830a:f787:8f00:f33c:cbcd:417b:d2b9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id A88D15340309;
	Sat, 19 Dec 2026 13:56:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797684960;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4Olt/Xd9rVdyX4Ox/5igD6hryr2LzdygpLy+b+ipZ9s=;
	b=MMFQ/d12vzafLFTvxDhHqqQeiylBC4tXCsrSTn6DWE41iTtSEhcXlNurflq4jkxxOV12W3
	hzvq4C37bs2pxrkLQLC+9ahjCgsivGiY25b8az/7SgIO8p+JE9mFux0PZIj9cjoUuJx+bZ
	c+gsKvmPMfgERol736/DjcE/biF9P+8=
Message-ID: <814654ec-9c29-4023-9dd4-0415c2f8802c@ixit.cz>
Date: Sat, 19 Dec 2026 13:56:00 +0100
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
Subject: Re: [PATCH v5 5/6] nfc: s3fwrn5: support the S3NRN4V variant
To: Adil Tepe <tadilhusrev@gmail.com>,
 Jorijn van der Graaf <jorijnvdgraaf@catcrafts.net>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20260811220135.472380-1-jorijnvdgraaf@catcrafts.net>
 <20260811220135.472380-6-jorijnvdgraaf@catcrafts.net>
 <20261116062542.275485-1-adil.tepe@basarsoft.com.tr>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 xsFNBF5v1x4BEADS3EddwsNsvVAI1XF8uQKbdYPY/GhjaSLziwVnbwv5BGwqB1tfXoHnccoA
 9kTgKAbiXG/CiZFhD6l4WCIskQDKzyQN3JhCUIxh16Xyw0lECI7iqoW9LmMoN1dNKcUmCO9g
 lZxQaOl+1bY/7ttd7DapLh9rmBXJ2lKiMEaIpUwb/Nw0d7Enp4Jy2TpkhPywIpUn8CoJCv3/
 61qbvI9y5utB/UhfMAUXsaAgwEJyGPAqHlC0YZjaTwOu+YQUE3AFzhCbksq95CwDz4U4gdls
 dmv9tkATfu2OmzERZQ6vJTehK0Pu4l5KmCAzYg42I9Dy4E6b17x6NncKbcByQFOXMtG0qVUk
 F1yeeOQUHwu+8t3ZDMBUhCkRL/juuoqLmyDWKMc0hKNNeZ9BNXgB8fXkRLWEUfgDXsFyEkKp
 NxUy5bDRlivf6XfExnikk5kj9l2gGlNQwqROti/46bfbmlmc/a2GM4k8ZyalHNEAdwtXYSpP
 8JJmlbQ7hNTLkc3HQLRsIocN5th/ur7pPMz1Beyp0gbE9GcOceqmdZQB80vJ01XDyCAihf6l
 AMnzwpXZsjqIqH9r7T7tM6tVEVbPSwPt4eZYXSoJijEBC/43TBbmxDX+5+3txRaSCRQrG9dY
 k3mMGM3xJLCps2KnaqMcgUnvb1KdTgEFUZQaItw7HyRd6RppewARAQABzSBEYXZpZCBIZWlk
 ZWxiZXJnIDxkYXZpZEBpeGl0LmN6PsLBlAQTAQgAPgIbAwULCQgHAgYVCgkICwIEFgIDAQIe
 AQIXgBYhBNd6Cc/u3Cu9U6cEdGACP8TTSSByBQJl+KksBQkPDaAOAAoJEGACP8TTSSBy6IAQ
 AMqFqVi9LLxCEcUWBn82ssQGiVSDniKpFE/tp7lMXflwhjD5xoftoWOmMYkiWE86t5x5Fsp7
 afALx7SEDz599F1K1bLnaga+budu55JEAYGudD2WwpLJ0kPzRhqBwGFIx8k6F+goZJzxPDsf
 loAtXQE62UvEKa4KRRcZmF0GGoRsgA7vE7OnV8LMeocdD3eb2CuXLzauHAfdvqF50IfPH/sE
 jbzROiAZU+WgrwU946aOzrN8jVU+Cy8XAccGAZxsmPBfhTY5f2VN1IqvfaRdkKKlmWVJWGw+
 ycFpAEJKFRdfcc5PSjUJcALn5C+hxzL2hBpIZJdfdfStn+DWHXNgBeRDiZj1x6vvyaC43RAb
 VXvRzOQfG4EaMVMIOvBjBA/FtIpb1gtXA42ewhvPnd5RVCqD9YYUxsVpJ9d+XsAy7uib3BsV
 W2idAEsPtoqhVhq8bCUs/G4sC2DdyGZK8MRFDJqciJSUbqA+5z1ZCuE8UOPDpZKiW6H/OuOM
 zDcjh0lOzr4p+/1TSg1PbUh7fQ+nbMuiT044sC1lLtJK0+Zyn0GwhR82oNM4fldNsaHRW42w
 QGD35+eNo5Pvb3We5XRMlBdhFnj7Siggp4J8/PJ6MJvRyC+RIJPGtbdMB2/RxWunFLn87e5w
 UgwR9jPMHAstuTR1yR23c4SIYoQ2fzkrRzuazsFNBF5v1x4BEADnlrbta2WL87BlEOotZUh0
 zXANMrNV15WxexsirLetfqbs0AGCaTRNj+uWlTUDJRXOVIwzmF76Us3I2796+Od2ocNpLheZ
 7EIkq8budtLVd1c06qJ+GMraz51zfgSIazVInNMPk9T6fz0lembji5yEcNPNNBA4sHiFmXfo
 IhepHFOBApjS0CiOPqowYxSTPe/DLcJ/LDwWpTi37doKPhBwlHev1BwVCbrLEIFjY0MLM0aT
 jiBBlyLJaTqvE48gblonu2SGaNmGtkC3VoQUQFcVYDXtlL9CVbNo7BAt5gwPcNqEqkUL60Jh
 FtvVSKyQh6gn7HHsyMtgltjZ3NKjv8S3yQd7zxvCn79tCKwoeNevsvoMq/bzlKxc9QiKaRPO
 aDj3FtW7R/3XoKJBY8Hckyug6uc2qYWRpnuXc0as6S0wfek6gauExUttBKrtSbPPHiuTeNHt
 NsT4+dyvaJtQKPBTbPHkXpTO8e1+YAg7kPj3aKFToE/dakIh8iqUHLNxywDAamRVn8Ha67WO
 AEAA3iklJ49QQk2ZyS1RJ2Ul28ePFDZ3QSr9LoJiOBZv9XkbhXS164iRB7rBZk6ZRVgCz3V6
 hhhjkipYvpJ/fpjXNsVL8jvel1mYNf0a46T4QQDQx4KQj0zXJbC2fFikAtu1AULktF4iEXEI
 rSjFoqhd4euZ+QARAQABwsF8BBgBCAAmAhsMFiEE13oJz+7cK71TpwR0YAI/xNNJIHIFAmX4
 qVAFCQ8NoDIACgkQYAI/xNNJIHKN4A/+Ine2Ii7JiuGITjJkcV6pgKlfwYdEs4eFD1pTRb/K
 5dprUz3QSLP41u9OJQ23HnESMvn31UENk9ffebNoW7WxZ/8cTQY0JY/cgTTrlNXtyAlGbR3/
 3Q/VBJptf04Er7I6TaKAmqWzdVeKTw33LljpkHp02vrbOdylb4JQG/SginLV9purGAFptYRO
 8JNa2J4FAQtQTrfOUjulOWMxy7XRkqK3QqLcPW79/CFn7q1yxamPkpoXUJq9/fVjlhk7P+da
 NYQpe4WQQnktBY29SkFnvfIAwqIVU8ix5Oz8rghuCcAdR7lEJ7hCX9bR0EE05FOXdZy5FWL9
 GHvFa/Opkq3DPmFl/0nt4HJqq1Nwrr+WR6d0414oo1n2hPEllge/6iD3ZYwptTvOFKEw/v0A
 yqOoYSiKX9F7Ko7QO+VnYeVDsDDevKic2T/4GDpcSVd9ipiKxCQvUAzKUH7RUpqDTa+rYurm
 zRKcgRumz2Tc1ouHj6qINlzEe3a5ldctIn/dvR1l2Ko7GBTG+VGp9U5NOAEkGpxHG9yg6eeY
 fFYnMme51H/HKiyUlFiE3yd5LSmv8Dhbf+vsI4x6BOOOq4Iyop/Exavj1owGxW0hpdUGcCl1
 ovlwVPO/6l/XLAmSGwdnGqok5eGZQzSst0tj9RC9O0dXO1TZocOsf0tJ8dR2egX4kxM=
In-Reply-To: <20261116062542.275485-1-adil.tepe@basarsoft.com.tr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 16/11/2026 07:25, Adil Tepe wrote:
> From: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
> 
> Hi Jorijn,
> 
> I tested this series on a Samsung Galaxy XCover5 (Exynos850), which has
> an S3NRN4V wired to the same lines, so I could exercise the new variant
> path with real hardware and a tag. Patches 1-4 are fine here (separate
> mail). On this patch I hit a hardware-dependent problem with the fixed
> clock-speed byte.
> 
>> +/* S3NRN4V single-byte FW_CFG payload; 0x11 selects the 19.2 MHz reference. */
>> +#define NCI_PROP_FW_CFG_CLK_SPEED	0x11
> [...]
>> +int s3fwrn5_nci_clk_cfg(struct s3fwrn5_info *info)
>> +{
>> +	u8 clk_speed = NCI_PROP_FW_CFG_CLK_SPEED;
>> +
>> +	return nci_prop_cmd(info->ndev, NCI_PROP_FW_CFG, 1, &clk_speed);
>> +}
> 
> The XCover5 feeds the S3NRN4V a 26 MHz reference (PMU CLKOUT0 -> TCXO),
> not 19.2 MHz. With the byte hardcoded to 0x11 the chip ACKs FW_CFG with
> status 0 -- there is no "failed to configure the reference clock" error --
> but the RF front end is then off-frequency and the reader never sees a
> tag. The failure is completely invisible to host-side polling; only a
> physical tag exposes it.
> 
> A/B on the XCover5, same tag held on the antenna, 12 s initiator poll per
> run (NFC_EVENT_TARGETS_FOUND over the netlink 'events' group):
> 
>    FW_CFG 0x11 (19.2 MHz, this patch as posted) : no target in 12 s
>    FW_CFG 0x12 (26 MHz, only that byte changed)  : TARGETS_FOUND in ~0.1 s,
>                                                    ISO14443-A, proto 0x10
> 
> So the single byte is purely board-dependent: 0x11 is correct for a
> 19.2 MHz part like the FP6, 0x12 for a 26 MHz board like this one, and a
> hardcoded value breaks whichever board it does not match.
> 
> The driver already holds the reference clock (phy->clk, "failed to get
> clock" in this same patch), so the byte can be derived instead of fixed.
> Something like:
> 
> 	unsigned long rate = info->phy ? clk_get_rate(phy->clk) : 0;
> 	u8 clk_speed;
> 
> 	switch (rate) {
> 	case 19200000: clk_speed = 0x11; break;
> 	case 26000000: clk_speed = 0x12; break;
> 	default:
> 		/* keep the posted default when the rate is unknown */
> 		clk_speed = 0x11;
> 		break;
> 	}
> 
> (exact plumbing of the clk handle into s3fwrn5_nci_clk_cfg() is yours to
> decide; the point is the value must follow clk_get_rate(), not a #define).
> 
Hello Jorijn,

Could you please incorporate these changes?

Won't make it into 7.5, but it would be nice to have time to test for 7.6.

Thank you
David
