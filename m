Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263405;
	b=paVk2BEFr5P5YfsFYw2aElbfm0/QvKncEkKCDUQdpqHNytviXRhjrwSnXZCDXyAVWLhD
	 /VYlACBrE7KGa6Sv8gaEXjOMTWe/kBrHMvDjjxO+TWhlq9xQ4w3zlOc0mzxNTIq/RUZZG
	 q2TUWKM4y2UFl4fIdq0K/2pw+69bFxdPZyic/cqzW18yy/fwqk7030uBVxxFwHbbW+mAX
	 GMsgu4FbapE9RybK/dQp0E2l3/8rYE68LmPT6GPKaT05aLiRK66sQEjeamGzyT75B9QnM
	 FSjNnxfTklZOet102TL7RDKrW7YsGnLjTFWT5OJ+3bZULy2pGNnHUwzcBQy//Zfzopw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263405;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1253qKiKGSaeu7U+ZOM2nGrDQfpF704JNwv7EaMnLBg=;
	b=SdNZBaWuq8uy/EhyytpSxpBm8yEjnB9X4Q/RPK9t3LH7cDxA+FEAfiCtRiiXQFxRRlT6
	 r8PHQWKeDFZiCd9vOkmoFH4Aoqg00TyTSlC9FlUZB4jKDVv7soLK+uV28IZybDxMDYEbk
	 JRpHhuMiuKmMCIPD8k9BcRCK/XAXj2hKQNC9VtQBuOfXuRYXqDDE8CuDqN9pX3m/a3e4X
	 FurDE8Iv0Xkk02Vhy69foa9wpZUnasrOsDympQ5hBhwfjnNkjKCEWmxHD8VinBp3xObOg
	 J528CAd1ZvYUFgS0FCh6J76XErljkqIsInruw7QYnefcFR1uKt10WZ7AlydtnWdgysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dj4LJL5T;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFF3606A322
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 02:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFF3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dj4LJL5T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=1253qKiKGSaeu7U+ZOM2nGrDQfpF704JNwv7EaMnLBg=; b=dj4LJL5T+MaN/ZIXiTERpvN2wP
	6NDnqal7kFHOqvSfkQ5i/4U4ITGofiCBKLkB1jU6UHLGZmBSzspMjkCZsa/7JU+xNwJ6FbnFdQ9qp
	Sour9b56CG6IZvQsxDcsNMcf4qltzCQ1w04Y31n/WRR3Sd0JwfMZ3NVHT/yPByue6Uzqvj0+r7UJb
	nyl1UQOFhoeDrxR1Q4mZPkG0Uir/vc3bMicjqw1WfHa2xevknzXDEZHqKOs9cxabTL53OgScnJ7Ss
	gJ4fbCKUI9oNp4hLutkMNsmFKStyIs991kZ4HW+F9RZ6DWPY2ziOGq2LpSoEsHbXgPhUhstG7xy3O
	fLdACYDQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwAN-0000000DBbL-2NkN;
	Thu, 03 Dec 2026 02:03:23 +0000
Message-ID: <df4b50a9-4ad3-467e-b63d-6c39fc124f8a@infradead.org>
Date: Wed, 2 Dec 2026 18:03:22 -0800
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] devres: fix kernel-doc of the variadic
 devm_kmalloc_obj*() macros
To: bobmcd@tuta.io, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>
Cc: driver-core@lists.linux.dev
References: <20261203-fix-h3-devres-kmalloc-obj-doc-v1-1-7a9e351811df@tuta.io>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261203-fix-h3-devres-kmalloc-obj-doc-v1-1-7a9e351811df@tuta.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/2/26 11:51 AM, bob via B4 Relay wrote:
> From: bob <bobmcd@tuta.io>
> 
> devm_kmalloc_obj(), devm_kmalloc_objs() and devm_kmalloc_flex() take
> their optional GFP flags through a variadic "..." parameter, but their
> kernel-doc comments document it as "@GFP". scripts/kernel-doc therefore
> warns:
> 
>   Excess function parameter 'GFP' description in 'devm_kmalloc_obj'
>   Excess function parameter 'GFP' description in 'devm_kmalloc_objs'
>   Excess function parameter 'GFP' description in 'devm_kmalloc_flex'
> 
> and the optional argument is missing from the generated documentation.
> Use "@...:" as include/linux/slab.h already does for kmalloc_obj() and
> friends.
> 
> Documentation only, no functional change.
> 
> This issue was found with scripts/kernel-doc by an AI coding assistant
> (Claude Opus 5.5), which also drafted this patch. It has been checked
> with scripts/kernel-doc -none -Wall (the three warnings are gone), and
> drivers/base/devres.o, which includes the header, was compile-tested
> with W=1 and smatch on x86_64 allmodconfig without new warnings. Not
> runtime-tested (documentation-only change).
> 
> Fixes: 29a86e8818a8 ("devres: Provide kmalloc_obj*-style API for devm_kmalloc")
> Signed-off-by: bob <bobmcd@tuta.io>

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>

However, you need to use your Real Name in the Signed-off-by: line.

Thanks.

> ---
> devres: fix kernel-doc of the variadic devm_kmalloc_obj*() macros
> ---
>  include/linux/device/devres.h | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/device/devres.h b/include/linux/device/devres.h
> index 7656c9ecd4da..a17077e07590 100644
> --- a/include/linux/device/devres.h
> +++ b/include/linux/device/devres.h
> @@ -87,7 +87,7 @@ static inline void *devm_kcalloc(struct device *dev, size_t n, size_t size, gfp_
>   * devm_kmalloc_obj - Device-managed allocation of a single typed object
>   * @DEV: Device to scope the allocation lifetime to.
>   * @VAR_OR_TYPE: Variable or type to allocate.
> - * @GFP: Optional GFP flags (defaults to %GFP_KERNEL).
> + * @...: Optional GFP flags (defaults to %GFP_KERNEL).
>   *
>   * Device-managed counterpart of kmalloc_obj(): the allocation is sized from
>   * @VAR_OR_TYPE and returned as a pointer to that type, not void *.
> @@ -104,7 +104,7 @@ static inline void *devm_kcalloc(struct device *dev, size_t n, size_t size, gfp_
>   * @DEV: Device to scope the allocation lifetime to.
>   * @VAR_OR_TYPE: Variable or type to allocate an array of.
>   * @COUNT: How many elements in the array.
> - * @GFP: Optional GFP flags (defaults to %GFP_KERNEL).
> + * @...: Optional GFP flags (defaults to %GFP_KERNEL).
>   *
>   * Returns: newly allocated pointer to an array of @VAR_OR_TYPE on success, or
>   * NULL on failure (including when the total size overflows).
> @@ -144,7 +144,7 @@ static inline void *devm_kcalloc(struct device *dev, size_t n, size_t size, gfp_
>   * @VAR_OR_TYPE: Variable or type to allocate (with its flexible array).
>   * @FAM: The name of the flexible array member of the structure.
>   * @COUNT: How many flexible array member elements to allocate.
> - * @GFP: Optional GFP flags (defaults to %GFP_KERNEL).
> + * @...: Optional GFP flags (defaults to %GFP_KERNEL).
>   *
>   * Returns: newly allocated pointer to @VAR_OR_TYPE on success, or NULL on
>   * failure. If @FAM has been annotated with __counted_by(), its counter is set
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261203-fix-h3-devres-kmalloc-obj-doc-b27ff58bb814
> 
> Best regards,
> --  
> bob <bobmcd@tuta.io>
> 
> 
> 

-- 
~Randy
