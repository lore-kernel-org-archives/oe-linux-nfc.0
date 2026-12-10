Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889440;
	b=q1c0YjMe6tujku4Z+qiwVlS3Mt61NwkF5Uml0/mr77bUDWj7wVYPYDWa2gTMi2SRIvtE
	 oHZDF7EoIaI+NrlfK8zskoeDy5gJ7NiAoo9zCcVFIpSsSjkT2Pz8O5iuuu//oZdR9P2F2
	 rJ2CG8xcxXBBda75rAq3jq02SWOXLep14FlN1kbKoMUJZhMYGjXGLG42lYWvqOpaQld4a
	 xlWsu+AyVMU+TqqUFSt6vXI0sP8c+fLp8OVJUaWoBTHprIKo9zIgfB3oACFx3n+BL3DOv
	 ihdc+t9fAMiXYIpjmkYYdoIvQn7JExgLL/4M6wxT1X2azVnZHW9eV31USl2IpEowljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889440;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MsA7OMGouK1cNG6dEvEBU0CnVOq1ldBrPdcSpdsbWdI=;
	b=5nVidUJzHdPXJXU6n3BjF+uk6SngkbYSZgKLoId++V/O37EtxPN37390fE7J4u1gmzBl
	 WSvJw6xwiKkzZz0hmeiffAuATj+CbrheAsXzss5ZGdcGLPXEfQLDuuqUBQ42G2TDHIIb3
	 LfhczS3/FbZWnPU4Khz7zelP6n+kUsXegmPbKrkq22uVWXiuMi6r86FBEWKk5aA996CNd
	 e2xJQ6rARkF+rD7mIPgeX6GpEqs+ilE+/3chT61Xt6hln9FfrY1vVQZuZFzqqQpousJOl
	 VdC6BBlaUgSc0y7MroKvA7s83E2ytd2ctgz80AMh99Ots1VofQ/rzkmSxiGCL0g92kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn4783Qp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C978606A31D;
	Thu, 10 Dec 2026 07:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn4783Qp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31411F0092B;
	Thu, 10 Dec 2026 07:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889439;
	bh=MsA7OMGouK1cNG6dEvEBU0CnVOq1ldBrPdcSpdsbWdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cn4783QpLq662ca5h9dEgT1ZiYdLpjdU6GnCU84/SxwcYVS/SNzneZklpB4Z88Fzt
	 3VCmSqyM0eWJimTkWxfjsPyH7nukFS0MCVqns4RFo/WuiSwVxlxe5ZLv9k6W/NX2qM
	 vCypNUbJCnb0B57ezHzdxWn0I1MUuwdfiXtpD68MSK7PPio+FuRk8pK11yIXwuWSF5
	 AfTec0rG/vgXzb1Z72WHQzFzhTk54qo+5JkzL09xYFTMcqjNf02TPLkcWpxPf6PsCd
	 T1gm32e9K6+piZwM+V61h7eWO4OvhgCRp9/RXtiepliT2ARSsCDajC4PtFLBJ6uNRj
	 nXHPz8j6r6uXw==
Date: Thu, 10 Dec 2026 08:57:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Asdlerto Korry <korryasdlerto@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: nfc: samsung,s3fwrn5:
 Add supply properties
Message-ID: <20261210-active-lush-mussel-ddc2be@quoll>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
 <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com>
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-1-b757b24adcca@gmail.com>

On Thu, Dec 10, 2026 at 12:32:17AM +0200, Asdlerto Korry wrote:
> The S3FWRN5 has several power supply pins: AVDD, DVDD, PLLVDD, PVDD,
> TVDD and VBAT. On some boards, like the Samsung Galaxy M52 5G, the
> PVDD supply is switched by a SoC GPIO, so it has to be powered before
> the chip is enabled. Document all of the supplies, so that boards can
> describe them and the regulators can be handed to the driver instead
> of being kept always on.
> 
> Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
> ---
>  .../bindings/net/nfc/samsung,s3fwrn5.yaml          | 25 ++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> index 12baee457..280509dbd 100644
> --- a/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> +++ b/Documentation/devicetree/bindings/net/nfc/samsung,s3fwrn5.yaml
> @@ -34,6 +34,30 @@ properties:
>      description:
>        Output GPIO pin used to enter firmware mode and sleep/wakeup control
>  
> +  avdd-supply:
> +    description:
> +      Power supply of the AVDD pin

That's marked as output, so how does it work as input power supply?

> +
> +  dvdd-supply:
> +    description:
> +      Power supply of the DVDD pin

Confusing, how did you actually verify that this is power supply?

> +
> +  pllvdd-supply:
> +    description:
> +      Power supply of the PLLVDD pin
> +
> +  pvdd-supply:
> +    description:
> +      Power supply of the PVDD pin

It's already there, why are you duplicating it?

> +
> +  tvdd-supply:
> +    description:
> +      Power supply of the TVDD pin
> +
> +  vbat-supply:
> +    description:
> +      Power supply of the VBAT pin
> +
>    s3fwrn5,en-gpios:
>      maxItems: 1
>      deprecated: true
> @@ -84,6 +108,7 @@ examples:
>              wake-gpios = <&gpj0 2 GPIO_ACTIVE_HIGH>;
>  
>              clocks = <&rpmcc 20>;
> +            pvdd-supply = <&nfc_pvdd>;

Make the example complete.

>          };
>      };
>    # UART example on Raspberry Pi
> 
> -- 
> 2.53.0
> 
