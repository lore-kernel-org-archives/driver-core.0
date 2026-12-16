Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425141;
	b=4Wm0xVB5if9AVQV4+i+s5StPzvJMWJkmxF9oMUucZ9m2oDVF46FsGAGb7s1cUyPArtTH
	 mzemZlsFwXeCuiU/Q457bJb4TtLF3llPDbAlELXcj18TC6AvmqS49gNLWktFpH4JRNQo5
	 7zBCSmiWbW52+K7h3bWPKL87CxUJDxVI3XbWmgBMgC+tgMa4+x0mv/d5wFoX7Eo6KLUGX
	 jFpMLmz72R6BKQ7+c/0XfQbfpZ14StfIyRodnoMC4ugf19PfHfWtR8tEPKscJlNULAhY0
	 tXE7l4OlznOqnvkjy6XEbVNUmPeH84poKE9i3l+EH8AmqErLRX7YDpHOly2n0Jo7Rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425141;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZI4JsXR9kFFJJScbzXwvKGF2g7OqkA94slbD3CKzj0o=;
	b=zZRJQqWtBSRkStyepTDpq0ZUCU4r125qLwF7nwHL7/f/5M7ckb8cx1Zkz9euxKqBBQnK
	 fr6VjJtiUxnHiRRLXUOs6DdeuiJxM4mEFBpimnDzbiJI+jOs22RkuKlmEZAurN69CdZ2D
	 T2p+7BbDHT4Lrcb3y8RM9LU4R8y8g48/yQh2K27e/Rz4KSzI9cCaCv0TX4xhkgnr0YZVx
	 2I/WGUU1IFwYE866cIwU0jZZQsCSdrk190xHmtYRddPVUrAPraXCX/avCcMgO4rpQCGtS
	 sWTLmaShdUV9Bdii3wmqKG6GR2yl1CBoUZnbCVScZHguX+HPC1Hkx2wozL8l0Rxw8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgD03Ndp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AC4606A31D;
	Wed, 16 Dec 2026 12:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgD03Ndp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7CE11F00936;
	Wed, 16 Dec 2026 12:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425141;
	bh=ZI4JsXR9kFFJJScbzXwvKGF2g7OqkA94slbD3CKzj0o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZgD03Ndp4zuD8tgWJy2x5utyo+VeoR8H0d1s1oelE/XkFYm47A3epHG6epdiBurPA
	 1yC78yUf+2zm+QN5BDPJ4H27pgFVqwbkVKQWYXua9GYzrnNZzS5w9wYzouKbr5Tune
	 9TXla2+6w1fbbAVh2mFeVY9O1Zudp8CCzCYxlIX/UD/UzAFyKevOLk/U4kASzEn7Hc
	 nUftxJUvSjus9JBW85ICxNKzcjz41iGs8S3RX9m3yoJWvROIOPLk+nTKqG5CDJiKnC
	 umOVo/vCMMmVF/jxftQN841EbHqfGPq7eXbrMfDkQswQB9OHb/C7phJBHPBJr/fZfm
	 FzpgM+5h/zcIA==
Date: Wed, 16 Dec 2026 12:45:35 +0000
From: Lee Jones <lee@kernel.org>
To: aiyengar1990@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 1/2] regmap: Add an optional lockdep class to struct
 regmap_config
Message-ID: <20261216124535.GM87716@kernel.org>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
 <20261128-syscon-lockdep-v3-1-2c786aa075bf@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-syscon-lockdep-v3-1-2c786aa075bf@gmail.com>

Needs a Regmap review.

> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The lockdep class of regmap's own lock is per regmap_init_*() call site.
> Maps made at one call site, such as all syscons, share it, so lockdep
> mixes up their unrelated lock chains.
> 
> Let the caller give each map its own class with config->lock_key.
> 
> Suggested-by: Lee Jones <lee@kernel.org>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/base/regmap/regmap.c | 3 +++
>  include/linux/regmap.h       | 3 +++
>  2 files changed, 6 insertions(+)
> 
> diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
> index 0ba82fcc55bf..3534d27909a0 100644
> --- a/drivers/base/regmap/regmap.c
> +++ b/drivers/base/regmap/regmap.c
> @@ -720,6 +720,9 @@ static int regmap_set_lock(struct regmap *map, const struct regmap_config *confi
>  		return 0;
>  	}
>  
> +	if (config->lock_key)
> +		lock_key = config->lock_key;
> +
>  	if (fast_io) {
>  		if (config->use_raw_spinlock) {
>  			raw_spin_lock_init(&map->raw_spinlock);
> diff --git a/include/linux/regmap.h b/include/linux/regmap.h
> index 6194948ff9ed..872de9b3dcd5 100644
> --- a/include/linux/regmap.h
> +++ b/include/linux/regmap.h
> @@ -347,6 +347,8 @@ typedef void (*regmap_unlock)(void *);
>   * @lock_arg:	  This field is passed as the only argument of lock/unlock
>   *		  functions (ignored in case regular lock/unlock functions
>   *		  are not overridden).
> + * @lock_key:	  Optional lockdep class for regmap's own lock, instead of
> + *		  one per call site. Must stay registered while the map exists.
>   * @max_register: Optional, specifies the maximum valid register address.
>   * @max_register_is_0: Optional, specifies that zero value in @max_register
>   *                     should be taken into account. This is a workaround to
> @@ -445,6 +447,7 @@ struct regmap_config {
>  	regmap_lock lock;
>  	regmap_unlock unlock;
>  	void *lock_arg;
> +	struct lock_class_key *lock_key;
>  
>  	unsigned int max_register;
>  	bool max_register_is_0;
> 
> -- 
> 2.55.0
> 
> 

-- 
Lee Jones
