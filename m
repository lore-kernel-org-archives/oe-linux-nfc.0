Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506135;
	b=eyd3IHW+3s/1uQqrrusU1XjNhB1p4/GgyX/lVO2f90KZ/5B7Z2pz/drHtYn0O2XaZ3nI
	 RU4S/3W5FOu6bQO/96zcmYImKD28sfLxjW2MSik3ESKZzxhI4lvdDbRbYt7zUGdvw6gk3
	 ThmwRHECg4Ke86CAYEf0vY8TzKvdjk197X0jb8c1Nh4v716tEiNaYYN9VhyuT7SO/CV+D
	 GtDBFDAM5AcIvahrGsOvtoQF4wm+lHdnddZJg3KZDNZToilAwdqIg++gzgXiR7+G3w6zn
	 XwXVswEY/v57eBZaTFg+Zm3rpMML878/3b7tnP3hyw2LnNCQg4SmEmnWdixD/jEcmdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vc1BTCZX/2Qet/BQn3zyBUgeTs8XUWUkq5JN9FigKR4=;
	b=yjaSxyXjMLhYqNgMOw/V3Rqs18ceG8N8n/kV2XeF5H2/O3EJQRt6eGKJgTv5svKnJmtx
	 GYJiNiEkGLt2s3DJJ8No9MaYD4K5aQ3rq7d63863EG4GdOFaZbtIwO+dmmt+dLV/zDpef
	 uZ0CLytZW0gFLBXCUkBL0Ngbu9l/P9aFmKtfwAmPWPbciWQqfrCu08iVfO3YTJ7/8Kf93
	 G4tySBcImKJ81xDPTQFhswOsMGRabfURuSfJZbUmHbYF34CcoH2JE7hR7nCkzF3LzA7O7
	 uPJAdf/jPQ7tof/ZnHi/1Sx8Hm5b2Zht12TLJ2zcCImBSHXuEdtOaobQ+rVfn0h/zyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNOyi45u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264F0606A31D;
	Thu, 17 Dec 2026 11:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNOyi45u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F131F00936;
	Thu, 17 Dec 2026 11:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506134;
	bh=vc1BTCZX/2Qet/BQn3zyBUgeTs8XUWUkq5JN9FigKR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JNOyi45uoVjeD4QT4vCjL01RF0KuQgKjfX6hvsCUgLsCNlPcsGtZTrfE/lnVXeFNf
	 b6vxIOBVfulUzZIikUTVUjD7bmdUlqtP03k4l/+K07pMutleMgVlbdbf+JyoyOILIa
	 QpqyhhkMc7xnNUYtnrTEvGcYE1hewZYM8dn/0V4P1Rii0RvNMjinHY9fg3n6yoGcXp
	 W7CX2vFw5Ops90F8Vs3PWe6A62aXc+vgIz7dsG0jK6K7ruNJzBf+umxGm1cXYmLHkR
	 sSDoqykrZ+ekOqoXyzpy/5wn5vi4TOqVyB+NPOEyS66nSvqrl3wJc/3UtqxLAl64zz
	 GzVUxYArAFXFw==
Date: Thu, 17 Dec 2026 11:15:30 +0000
From: Simon Horman <horms@kernel.org>
To: Bilal =?utf-8?B?WWF6xLFjxLFvxJ9sdQ==?= <ahmetbilalyazicioglu@gmail.com>
Cc: netdev@vger.kernel.org, david@ixit.cz, oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org, krzk@kernel.org, johan@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send()
 errors
Message-ID: <20261217111530.GL192805@horms.kernel.org>
References: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
 <20261210215701.55858-2-ahmetbilalyazicioglu@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210215701.55858-2-ahmetbilalyazicioglu@gmail.com>

On Fri, Dec 11, 2026 at 12:57:00AM +0300, Bilal Yazıcıoğlu wrote:
> The NCI core hands the skb to the driver's send callback and does not
> touch it again, also when the callback fails. nfcmrvl_i2c_nci_send()
> frees the skb on its error paths for this reason.
> 
> nfcmrvl_usb_nci_send() returns an error without freeing the skb in
> three places: when there is no bulk TX endpoint, when usb_alloc_urb()
> fails, and when usb_submit_urb() fails. In the last case the URB never
> completes, so nfcmrvl_tx_complete(), which normally frees the skb,
> does not run either. The skb is leaked in all three cases.
> 
> Free the skb with kfree_skb() on these paths. The function is only
> called from the NCI TX and command work and from the firmware download
> work, so it runs in process context.
> 
> Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
> tested only, with W=1 and sparse.
> 
> Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
> Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>

The cited commit is old enough to be in secondary school.  While I'm all
for fixing bugs I suggest that this does not pass the "bothering someone"
bar at this time.  So I lean towards this patch being more appropriate for
net-next rather than net.

> ---
>  drivers/nfc/nfcmrvl/usb.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
> index c9a6b59606cf..6d4a3cb21d54 100644
> --- a/drivers/nfc/nfcmrvl/usb.c
> +++ b/drivers/nfc/nfcmrvl/usb.c
> @@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
>  	unsigned int pipe;
>  	int err;
>  
> -	if (!drv_data->bulk_tx_ep)
> +	if (!drv_data->bulk_tx_ep) {
> +		kfree_skb(skb);
>  		return -ENODEV;
> +	}
>  
>  	urb = usb_alloc_urb(0, GFP_ATOMIC);
> -	if (!urb)
> +	if (!urb) {
> +		kfree_skb(skb);
>  		return -ENOMEM;
> +	}
>  
>  	pipe = usb_sndbulkpipe(drv_data->udev,
>  				drv_data->bulk_tx_ep->bEndpointAddress);
> @@ -254,6 +258,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
>  				"urb %p submission failed (%d)\n", urb, -err);
>  		kfree(urb->setup_packet);
>  		usb_unanchor_urb(urb);
> +		kfree_skb(skb);
>  	} else {
>  		usb_mark_last_busy(drv_data->udev);
>  	}
> -- 
> 2.56.0
> 

Also, I would prefer if we moved this function to follow the following two
idioms:

1. The happy-path remains in the main thread of execution while
   errors are handled by conditions.
2. Unwind is performed by dedicated goto labels whose names
   indicate what they do

Something like this (compile tested only!):

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..3a1aba39c592 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
-		return -ENODEV;
+	if (!drv_data->bulk_tx_ep) {
+		err = -ENODEV;
+		goto err_kfree_skb;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
-		return -ENOMEM;
+	if (!urb) {
+		err = -ENOMEM;
+		goto err_kfree_skb;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -241,7 +245,6 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	if (err) {
 		usb_anchor_urb(urb, &drv_data->deferred);
 		schedule_work(&drv_data->waker);
-		err = 0;
 		goto done;
 	}
 
@@ -254,12 +257,19 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
-	} else {
-		usb_mark_last_busy(drv_data->udev);
+		goto err_usb_free_urb;
 	}
 
+	usb_mark_last_busy(drv_data->udev);
+
 done:
 	usb_free_urb(urb);
+	return 0;
+
+err_usb_free_urb:
+	usb_free_urb(urb);
+err_kfree_skb:
+	kfree_skb(skb);
 	return err;
 }
 
pw-bot: changes-requested
