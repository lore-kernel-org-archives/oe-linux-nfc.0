Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944577;
	b=nEqzh9gLN5mJCB2+fkBobHjcis9tdCAnPCHWYZVJl4O2emw7+e9IGaBpQ168Y8AjDkPi
	 i2hBBDoPFZg8uHTwlcYgbebgE29BZk2/y197JinlPebtHWHRBKXRlPN5z0WIbRTjqAlIJ
	 Sqmr3HhSOsBGbH82LReu6jLkwc9sAQfy9RgdwkGPydI68hPHOtrs28h9YEfiL+Zj6wnYo
	 HVp3tHAz1VrPBlXuS9NLuFxL+/GWWXWhvFijJ8EQDGAC1YHvFsmRP8Ko3Tu1kDf1gGANA
	 Y5LSH9ksYIGrUXEUcP0sz3l5luU7V6Y1e/PyRq7gBbFXKfiy93IuC+L6dMYATRhVLgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944577;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tX2kLjtKpC4EYL2U/XQpX6VwSUKfyBE+gpqjEXy0SWs=;
	b=Wa58u5wlO7SfR61nvFlY4d4gqensbU57chvsxSs7Og5wvGbavzvX5RmsHUchu4k1EOj7
	 OTEu+uQ/bsuIZsz7uI89vl5y7CJuS7HqyZRJs8W50GCb1UptHtAQheNQAGxAYXYS8lrU4
	 Je7t2csD0IuECe8Vgf+zPYyp3Jal+Z+uQf8qBQ0sUwx+CE9vt7URNMPC4WmM4B963s1SS
	 JkNCSZX8y+0SsQpFm7rhrUA18OeL22/TaYjQxcsx9kk4bdu/oadOSenEyN4gMUH0qXKhc
	 pYVGCJMmcj2TkTLTrn90ALC4mpr3KsGBBmw9uh8R8zFB2lhRuBJf3tjCpAdda6Vychg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIlY8x+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F44606A31A;
	Thu, 10 Dec 2026 23:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIlY8x+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FBA51F0092B;
	Thu, 10 Dec 2026 23:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944577;
	bh=tX2kLjtKpC4EYL2U/XQpX6VwSUKfyBE+gpqjEXy0SWs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WIlY8x+0teaoutSKW73mLg4HAQKTqrmJIdIeRn2oKfg/cegPejg07ACpON6qdOJe4
	 uG0Kz2U6gbBf45i9YE9yeqee1kR8PU9GsT+fTWWvId8cuYB3KKQamX3JD+zrHdvuLX
	 8ZooIPgGfOErmC/5Ia7ShAf6ikVmkrdo45LBKzlecWBk/gRH2wn9AQMbvJtD2gjg0v
	 py3FSMGwieX+5LgU9imVh1dpThTYpbT7v1A6vCXCG5iJk+I9Zt6/J8oWjIQvbhhxDF
	 rUQ3t/zxR6BZ9ZNkfouKle4pw/Ygu2lcodqaE3Rvj54kBqELweiOpwFCnJsQnJ1hVo
	 dB1VVvAyFGinQ==
Subject: Re: [PATCH net-next v4 2/2] nfc: s3fwrn5: i2c: Enable the supplies
From: netdev-bot+sashiko@kernel.org
To: korryasdlerto@gmail.com
Cc: krzk@kernel.org, david@ixit.cz, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 conor+dt@kernel.org, oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 23:16:15 +0000
Message-ID: <179694457566.3148.14398914005850576955@kernel.org>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: oe-linux-nfc@lists.linux.dev
List-Id: <oe-linux-nfc.lists.linux.dev>
List-Post: <mailto:oe-linux-nfc@lists.linux.dev>
List-Help: <mailto:oe-linux-nfc+help@lists.linux.dev>
List-Subscribe: <mailto:oe-linux-nfc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-linux-nfc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-linux-nfc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] s3fwrn5_i2c_probe() in drivers/nfc/s3fwrn5/i2c.c now gets and
  enables the optional supplies through…

--

nfc: s3fwrn5: i2c: Enable the supplies

This patch makes s3fwrn5_i2c_probe() get and enable the optional vbat,
pvdd, avdd, dvdd, pllvdd and tvdd supplies before the EN GPIO is driven.
Boards that switch one of these supplies from the SoC then no longer
need to mark the regulator always-on.

> diff --git a/drivers/nfc/s3fwrn5/i2c.c b/drivers/nfc/s3fwrn5/i2c.c
> index 783c874254e9b..c13cfab8b832c 100644
> --- a/drivers/nfc/s3fwrn5/i2c.c
> +++ b/drivers/nfc/s3fwrn5/i2c.c

[ ... ]

> @@ -160,6 +166,16 @@ static int s3fwrn5_i2c_probe(struct i2c_client *client)
>  	phy->i2c_dev = client;
>  	i2c_set_clientdata(client, phy);
>  
> +	/* The chip has to be powered before EN is driven */
> +	for (i = 0; i < ARRAY_SIZE(s3fwrn5_i2c_supplies); i++) {
> +		ret = devm_regulator_get_enable_optional(&client->dev,
> +							 s3fwrn5_i2c_supplies[i]);
> +		if (ret && ret != -ENODEV)
> +			return dev_err_probe(&client->dev, ret,
> +					     "failed to enable %s supply\n",
> +					     s3fwrn5_i2c_supplies[i]);
> +	}
> +
>  	phy->common.gpio_en = devm_gpiod_get(&client->dev, "en", GPIOD_OUT_HIGH);

[Severity: Medium]
What happens to the EN line when these supplies are disabled again?

Devres unwinds in LIFO order. Because the regulators are registered
before the GPIOs, teardown runs in this order:

  clock disabled
  wake GPIO released
  EN GPIO released
  regulators disabled

Releasing a GPIO descriptor doesn't change the pad state.
gpiod_free_commit() only calls gc->free() and clears the flags:

    if (guard.gc->free)
        guard.gc->free(guard.gc, gpiod_hwgpio(desc));

On TLMM (msm8916), .free is gpiochip_generic_free() and there is no
gpio_disable_free hook. The pad therefore keeps driving its last level
after the rails are switched off.

In every case that last level looks like logical 1. Probe requests EN
with GPIOD_OUT_HIGH, and s3fwrn5_phy_power_ctrl() never de-asserts EN
in COLD mode:

    gpiod_set_value(phy->gpio_en, 1);
    ...
    if (mode != S3FWRN5_MODE_COLD) {
        msleep(S3FWRN5_EN_WAIT_TIME);
        gpiod_set_value(phy->gpio_en, 0);
        ...
    }

COLD mode is what s3fwrn5_i2c_remove()->s3fwrn5_remove() leaves the
chip in.

This would happen on unbind and on every probe failure after the EN
lookup. That includes a wake GPIO lookup error, -EPROBE_DEFER from
devm_clk_get_optional_enabled() (the msm8916 boards use an rpmcc clock),
an s3fwrn5_probe() failure, or a devm_request_threaded_irq() failure.

Could the SoC then keep driving EN high into an unpowered chip and
back-power it through the pin? After a probe deferral, the next attempt
also turns the rails back on while EN is still driven from the previous
attempt. Doesn't that conflict with the "powered before EN is driven"
ordering this comment describes?

Before this patch the rails were always-on, so this state could not
occur. Would it make sense to put EN into a safe level before the
regulators are disabled, for example with a devm action registered after
the GPIO is acquired?

>  	if (IS_ERR(phy->common.gpio_en))
>  		return PTR_ERR(phy->common.gpio_en);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-m52xq-nfc-netdev-v4-0-b757b24adcca%40gmail.com
