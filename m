Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833490;
	b=Aydhm+8rUyt26mjgcQRXaxKxBQ56UNKwPrCflMWK+PQvN2Zl5AEMoTIsf0c6eJ7IPlWN
	 uT6ydTZXXNnFWOaRFUWg7m4rJzTm/C9Zti0pI2hfxcc9TSpFv/fSHkHKHDJ/bOtbFk7P0
	 +VrQgLYVCFhbbXAlS/m3sdCgdoGDOkzufi2JEefpm1OSRh8DLea6pGX1uvIFZyV5QM/70
	 rgaWnaTE5PJUYrrf6sKMFmKRmphhNzJkeBKMW41SnKVmamBbVFkxFtlCwygih6nLrX9c8
	 /xrfa5aAGcSuq+4hHVF6cdRWUEaL++kTKUvQdY3CH2hqZZkCOsLS5Ce4naa/t99NvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
	b=xFLOcq6duqMRUciOdikGQ20vtg9dNGfwtPelEeAk5VEivzaou8jMRg338s0SK+9rz9Cz
	 DOaRJ3wu6n9us9lh+IA9BYClntAetA5rxYyd3AFE6f5Sb01XRBmXwgZx3VLYM+PN1Z54d
	 rUt1gW0oLq0HhxwIzer9WvKLa4Sgo63zkRd0QEirgbBIe+4zaZz/e+kv7GD1vTqLIZZ6k
	 jwV4XoWWBWh+uhmiGw7QVW6bLP3TZUevyOQbah4W2K4RYfp0JqFLZ+kGTzd3MfNXMjVDJ
	 O4u7s4jFh3gmSS+tTpWBmEDi1scAM5MtxzZgivqAdB+s7nK4xmj+bJzT9TWlhTfPUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+iK7Kfk;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFED1606A333
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFED1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+iK7Kfk
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so9861095c88.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 22:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833489; x=1798438289; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
        b=u+iK7Kfk9MEpgPdO38r4EmQtGZDFD0WzpD8M52O5Uz9j0cV7RqfCpVeMpFU7baTq3G
         ofo12kZ/QyCknUCtausnTbbGh8JWH6Pyx3e2G6R8UxWMsF8tIhEKYDviqc3k4NasxHRp
         M34WYyWOpBXqDs9abEeViBNoTFQhyNo051uTIfY9CBQ2UfC4pHmxfKFulVktdzB0pAAE
         YS0J36hgP2q12HeTOMQOZctYWVuVwVgXUrLAwS4eFulzmfr/aSP30hYKZfuApRKezotK
         l/OmKQ5kz3EeSHuR/EAlKtKq2CkwZ6wKYxGrI5kWcIWBq5yPGuasHkSM55cQPV4UYqsg
         XRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833489; x=1798438289;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GfBR2sodMPbKT+ELyigqvTxKKKmiCHeECHi0RlxZHQE=;
        b=rZ4A25d1TrlR2aZrvBbnZ69g8sI01ibHC6cURbS5yGxf6ttXqAhhw5DlCNudtgucsG
         LkYb65rDPXYXAdIJ2jXZhm79Ndg64PzlWZZOyij9k4plKbyE4Q7fQH/4PgPFJ4MvDmGz
         hQM+8XLXI5CMQ937Q0w9b1fS/dfHNsSZztuvb4dKnwJpIzOqQ+cQLsBUeAEPlVHkdlmI
         T+RX7Z1dPbxH11xuFDUGfe1SQHPTsOLTf2Or490V4hbe+aQVy67EvpfZJUuZiRo4X6vY
         CcajV+i9UPOKyAIEx8/E/wRoffGjI4TMPEjj6N+MlBL/1FJ1tiYobRqTil7PjJxa3/hC
         5xsQ==
X-Forwarded-Encrypted: i=1; AL+hErHKNhP2K8/oQjcfS5xK+45nEpJIpLb+U9USHwW7ECsZD985NoBki32fm5daT0Nz4TyDBLwa1UEAluDjzA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGP55agGEe870Z/GOTApx/HCuxVpixpZsEAtqlCEk4BLP2+jr1q
	eLxaZ2iIibeeS1i22GtWiTYEM2G3c5l9a35X+f7WBZnQZTZU9aXnUXDf
X-Gm-Gg: AZFdTZdZHBGHKgjo4qhTpqB4jBawU5M7m2sTJ8lBFWGXkStgisbC0v+ge+hM6+JHSIv
	1Ee+2tkM5rnaPPgZZ3Ecmjmh2zU0iNd15p0xdntxDqwSk9PkeKXqX9+7reqm4I7ACMZW4Xyqlq7
	DPxREjPldN7PGpuBXQ2Zi+ZdsAOwLGRA2GC+ll9Yd9GFq7n8wuoePZ3tr/OsAxTzLoEaev9O1jp
	vdqvcq7HNj7IeKxaCq2fxivAXObKS4VIFmEKq4oFNMdRrPBi6n5N9fmXrhi89+AoNuk91jyeEll
	HPNayVtrc+0DkxxqOETNoSgxcE9W2q7vaGQqKntuF9CgDNF5XucxGEu3zS+ZYrk6pgfEfEUpPhN
	4M11dNeSrU4Di20TEpvox5A2tT9CyjL0XSN3ze3SZJO+LaNHxLd82UpAoFg5CWOpIPm0OBQ8gZV
	yXL2jDzzBfDMPuRAIe697Z6kYyIkoKwb2ojS6ZaSveA9KkXKgvf6HVtsrR88hcWTsWs/3WKKkfX
	coenjqZ6qXQUOP/UN1gsjG5wr5Xoe0iCiP/DYlTpb8EtaV+1iLD3hSCBxhNy3/JQqGPC8uUAFte
	w45467vxqk9wqK4totrc+VY/HRkjPdkUOdfFIa+SI9KifOGcjtcq4XUC8OH1jxz6GRDfa8HtzBy
	aFXKI0FqtMFHw1mI=
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr9707763eec.3.1797833488867;
        Sun, 20 Dec 2026 22:11:28 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm20811589eec.22.2026.12.20.22.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:11:28 -0800 (PST)
Date: Sun, 20 Dec 2026 22:11:27 -0800
Message-ID: <609b05ff4f2db717aa07e6e5af4caa80@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/9] gpiolib: swnode: support 3-cell bank references
In-Reply-To: <20261220101410.70485-5-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-5-cyan2254650260@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 20, 2026 at 06:14:05PM +0800, Pufan Jin wrote:
> @@ -39,8 +41,25 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
>  	    gdev_node == &swnode_gpio_undefined)
>  		return ERR_PTR(-ENOENT);
>  
> -fwnode_lookup:
> -	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
> +	switch (args->nargs) {
> +	case 2:
> +		gdev = gpio_device_find_by_fwnode(args->fwnode);
> +		*offset = args->args[0];
> +		*flags = args->args[1];
> +		break;

If args->fwnode belongs to a banked multi-bank controller,
gpio_device_find_by_fwnode() silently resolves to bank 0 instead of
rejecting the 2-cell reference with -EINVAL.

> +	case 3:
> +		if (args->args[0] > U16_MAX)
> +			return ERR_PTR(-EINVAL);
> +		gdev = gpio_device_find_by_fwnode_and_bank(args->fwnode,
> +							   args->args[0]);
> +		*offset = args->args[1];
> +		*flags = args->args[2];
> +		break;

And in the opposite direction, if an unbanked chip is already registered
for args->fwnode, gpio_device_find_by_fwnode_and_bank() returns NULL and
this turns a permanent mismatch into -EPROBE_DEFER forever instead of
returning -EINVAL.

> +	default:
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	return gdev ?: ERR_PTR(-EPROBE_DEFER);
>  }
>  
>  static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
> @@ -48,19 +67,22 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
>  				     struct fwnode_reference_args *args)
>  {
>  	/*
> -	 * We expect all swnode-described GPIOs have GPIO number and
> -	 * polarity arguments, hence nargs is set to 2.
> +	 * Pass 0 so software_node_get_reference_args() returns the stored
> +	 * argument count (2 cells for offset/flags or 3 cells for
> +	 * bank/offset/flags) without falling back to fwnode->secondary.
>  	 */
> -	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
> +	return fwnode_call_int_op(fwnode, get_reference_args, propname,
> +				  NULL, 0, idx, args);
>  }

Stopping secondary fallback here also drops it from swnode_gpio_count(),
and gpiod_count() in gpiolib.c does not check fwnode->secondary. That
will regress gpiod_count() and gpiod_get_array() when a device has a
primary software node and GPIOs on fwnode->secondary, so gpiod_count()
needs to fall back to fwnode->secondary on -ENOENT.

Thanks.

-- 
Dmitry
