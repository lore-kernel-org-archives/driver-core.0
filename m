Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864299;
	b=nMPO2naOeSj8B5cDxd2Ed+QWQ9icK5O55d+E5gjHuL8hqaxAzMB6G0xlfpfaUeCNnchZ
	 5o7/JR53ihrwEbzS366a+L0DtKkDOzcZL+pmP0gBaeDU6dAyC9eRvcGBDRwmSXg7x+pSh
	 KnJvfXSs6xMwH3B9RZOtSCRB++gloS0D01eqpnGOvxrAT9MFHFarixV9akSxcc8yStglQ
	 842HEdOG4spRWCNyAgbt8HvBdCAsNEjfsV6WvMb9rnJLve5CxMnTS/znD+Y2eBa7p4mg8
	 qA11iUxfRFWadzBmcaFeJTr29WSgS5hZ2LpOhbB430ejBbUgSiheD2ZbSfzxapNvAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864299;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=Dcot0DlRzS6Ix3q/td0+LTpWAmatM7ru9BpS0zbiSN8=;
	b=1jBzmDmuTRtTS7qA5mkoUuERklBsd8Q9UIm/X7/w99JhkHKNvahABQQrisUluXVUzuE/
	 7i2+ACp4oA9U2n0Hl1aVAkGZXWEmjH/BVyeSrGKK0IlcwFqeV3f40YgTBdB+wk3x3bvFS
	 cJ/CVMUAFu5v9dR51gQQpZgHProlmN2N9WCDtm1zNI582e+rdy6MbBOeyAuCTLosLM8Eq
	 7PNSJtdN+eo+wGhMc5Shfysuxt5zS3aRz154JN/rZ4M2o0WiqzSmqKt9tz3dHkTvm3ZRx
	 RAhSTv1UxUpYeMy6nMtIitWRbQNayXkyzYH5p4OU73tkUoOO7ZPqhBFZmYDl/eewpLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWc9zwIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3A3606A31A
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 00:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWc9zwIE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52071F0092B;
	Thu, 10 Dec 2026 00:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864299;
	bh=Dcot0DlRzS6Ix3q/td0+LTpWAmatM7ru9BpS0zbiSN8=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=gWc9zwIEgZsfpr6GnR8WVRKIi9aS1O2g4B2fIe1JSrvTMZBKC/tdcb7R9ESvhruP3
	 JzAcUvO5UZiNODzlV/x1K6VehQ3ox4pbniBZuQ9gxfjJOkjtGPMVQ2xS7KxQX+6oCh
	 iFREsN3gvgSzKBp+G05h5Oq7ai1hWBle+O9sWvLG34hKKN0A5Diln5xMhNcixbbOH3
	 8lDPknRQL3wO98WMpqeR+yfgKZ+rBSYcG3ja2uF7ojbpgqU6MzsZAyZwUfTR99IifH
	 cn0p1ETKUfXk4J/OpYx3U5gwx9bOGYPma+Q5VCQJlApTTqtso8WB6hTGJnnxbL/flP
	 HAIuehzoiYJ7A==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 01:58:16 +0100
Message-Id: <DNGN8E08CQGE.1CA6MRPRCFDCI@kernel.org>
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH] devres: honor __GFP_ZERO in devm_krealloc()
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Andy Shevchenko"
 <andriy.shevchenko@linux.intel.com>, <driver-core@lists.linux.dev>
References: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com>
In-Reply-To: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com>

On Wed Dec 9, 2026 at 4:51 PM CET, Bartosz Golaszewski wrote:
> When the new requested size is smaller than the old one, we return the
> old pointer as is and don't honor __GFP_ZERO if the user passes it.
>
> krealloc() zeroes the memory beyond the new size so make devm_krealloc()
> consistent and check __GFP_ZERO as well.
>
> Fixes: f82485722e5d ("devres: provide devm_krealloc()")
> Reported-by: Johan Hovold <johan@kernel.org>
> Closes: https://lore.kernel.org/all/axK3MOd2_xpJeyMt@hovoldconsulting.com=
/
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/base/devres.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/base/devres.c b/drivers/base/devres.c
> index 9d9842fc5a19f97a30571d229629129d25b6d0be..4b52164cd9b8d53efe9d72335=
146befa0dbcec6b 100644
> --- a/drivers/base/devres.c
> +++ b/drivers/base/devres.c
> @@ -1010,10 +1010,16 @@ void *devm_krealloc(struct device *dev, void *ptr=
, size_t new_size, gfp_t gfp)
> =20
>  	/*
>  	 * If new size is smaller or equal to the actual number of bytes
> -	 * allocated previously - just return the same pointer.
> +	 * allocated previously - just return the same pointer possibly zeroing
> +	 * the area beyond the new requested size.
>  	 */
> -	if (total_new_size <=3D total_old_size)
> +	if (total_new_size <=3D total_old_size) {
> +		if (gfp & __GFP_ZERO)
> +			memset(ptr + new_size, 0,
> +			       total_old_size - offsetof(struct devres, data) - new_size);
> +
>  		return ptr;
> +	}

I have fixed the exact same issue in krealloc() a while ago, see commit
1a83a716ec23 ("mm: krealloc: consider spare memory for __GFP_ZERO").

There have been quite some follow-up fixes since then messing with kasan ta=
gs,
etc. (see __do_krealloc()), none of that is really straightforward.

It's quite unfortunate that implementing devm_krealloc() on top of krealloc=
()
isn't straightforward either, due to the node update that is required.

There are a few options to make this work that came to my mind, but they al=
l
seem rather undesirable:

  1. Bring back __krealloc(), which was removed in commit 1c948715a159 ("mm=
:
     remove __krealloc"), which leaves freeing the old allocation (if any) =
to
     the user.

     It was removed because the last user went away, but I personally find =
it
     rather abusable.

  2. Separate the "payload" allocation from the allocation for the devres n=
ode,
     this way we wouldn't need to bother reimplementing krealloc().

     However, this is inacceptable, as it would require the same indirectio=
n for
     devm_kmalloc() to remain compatible.

  3. Always reallocate, even when shrinking, with the obvious downside.

Thanks,
Danilo
