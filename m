Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837559;
	b=bYoCS4Bwn0p3svqoL/tzniAFy22gaFXfip7ntF0V3X+KmHvqP6L6/EFsyCOj2c0af4cz
	 VF5/GRZW5nHv7wl70EkvLrSXWg60z1s1S/f8FJdI0UjB+esvodKEgzLs/wiNxAMv8SJNO
	 QJY2Q4K0LUjox4I5ZupKJDmrty1HICBi8zs1vdKl+mzyCdaxIrTPeK61WejBDSP8r2AQn
	 +U/2fyd/GeZ5y74QD7X/SCbW6fxKi7CQsepgeBrVihxAIFFCE7+Ut+eQLCRflImwps8Co
	 yKRDzCuo8mq6cs2qf+FvnWlpOhATXvQ0zIQwZtv7LA/ec/lsjU/wQsBXqQ+S0qfCTgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u77XbIiUQjyyNtEhTINnOcoB+N2AxbUHEnFCtnbEF7o=;
	b=KvBuCzJCz9K1v23AtlTYk75QvPSNJtU7kyk0zWVVzFMkufi/aKAqGK132GECUck+RGS+
	 R7fg/PqzMIUidPwfTtv3MMgeuYKRSiGk8mMdkY0f041Q+jCBP64QEQv4vwsdymXJ9gO9u
	 U1RLNKqSI8NUrO3c1W8KMpu6sGYR+jslCCQgCujW9CN1fNKYkcyqCLzyfd75KA7zjTzGv
	 Qow2f9sk/CNhwoCh/zWUUn98K0FbAsm46FrWDDbCZ1J2X9SlPxHG59ocPaRt1TadTfpXk
	 AnCvMeYeKy3koq87n8959rKgjoXCTQ11hTR1YGtDG8IqCAWW4HargiHAa7MxlbbqfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpYFDQsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EA9606A685;
	Wed,  9 Dec 2026 17:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpYFDQsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD551F00936;
	Wed,  9 Dec 2026 17:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837558;
	bh=u77XbIiUQjyyNtEhTINnOcoB+N2AxbUHEnFCtnbEF7o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DpYFDQsPe+aFtTljBfIjcFxHAGfzgO+7hjCzW45rxaoFkVwniYbLeEsBVyVbGqXOM
	 ZGS6whtp9z4/uVufmOP139H32CCvkERnyfHOyMA3cY+DWtx4b4HePG7eyY4sKrZZBv
	 +o/Rv2l3cRO/EAWVJbcbfVo7ylEo9OhhU7zAIw+eNb0umyMTqOTJNA7GZxUn+elrOn
	 9anHVaXx1lQpeiAvEtC+O5a+MzOfH0GlnAdGQPZs/GYNSfbKIAFjZ8pm7BHcTAHa8P
	 5WwgDAxiNYZkUknaH/0eIfhX+xbdIzdgs6gx+ho5llaaobqEgUalEvHETMJ3F1XehS
	 OF1dSu8YvaOSQ==
Date: Wed, 9 Dec 2026 17:32:33 +0000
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
Subject: Re: [PATCH v3 2/2] mfd: syscon: Give each syscon its own lockdep
 class
Message-ID: <20261209173233.GW12361@kernel.org>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
 <20261128-syscon-lockdep-v3-2-2c786aa075bf@gmail.com>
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
In-Reply-To: <20261128-syscon-lockdep-v3-2-2c786aa075bf@gmail.com>

Arnd,

Any thoughts?

> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> All syscon regmaps share the lockdep class of the regmap_init_mmio() call
> site. On RK3588 the VO1 GRF calls clk_enable() under its regmap lock, while
> the CRU's GRF gates take the SYS GRF regmap lock under enable_lock. Lockdep
> reports a circular dependency and turns itself off.
> 
> Give each syscon its own class.
> 
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/mfd/syscon.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/mfd/syscon.c b/drivers/mfd/syscon.c
> index 21a7fcdd2737..e0d5558b3382 100644
> --- a/drivers/mfd/syscon.c
> +++ b/drivers/mfd/syscon.c
> @@ -13,6 +13,7 @@
>  #include <linux/err.h>
>  #include <linux/hwspinlock.h>
>  #include <linux/list.h>
> +#include <linux/lockdep.h>
>  #include <linux/mutex.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
> @@ -29,6 +30,7 @@ struct syscon {
>  	struct regmap *regmap;
>  	struct reset_control *reset;
>  	struct list_head list;
> +	struct lock_class_key lock_key;
>  };
>  
>  static const struct regmap_config syscon_regmap_config = {
> @@ -62,6 +64,9 @@ static struct syscon *of_syscon_register(struct device_node *np, bool check_res)
>  	if (!base)
>  		return ERR_PTR(-ENOMEM);
>  
> +	lockdep_register_key(&syscon->lock_key);
> +	syscon_config.lock_key = &syscon->lock_key;
> +
>  	/* Parse the device's DT node for an endianness specification */
>  	if (of_property_read_bool(np, "big-endian"))
>  		syscon_config.val_format_endian = REGMAP_ENDIAN_BIG;
> @@ -162,6 +167,7 @@ static struct syscon *of_syscon_register(struct device_node *np, bool check_res)
>  	regmap_exit(regmap);
>  err_regmap:
>  	iounmap(base);
> +	lockdep_unregister_key(&syscon->lock_key);
>  	return ERR_PTR(ret);
>  }
>  
> 
> -- 
> 2.55.0
> 
> 

-- 
Lee Jones
