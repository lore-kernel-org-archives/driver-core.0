Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145299;
	b=eCmClffIv5vaENiaeGbQX8OlEKAfRTolyDcV4RvEEEZVPFtwuNDnP2zWOVdxgkR0G3Uc
	 IjbDo4fU06m94mxh0dIkjvx+pP8EdR3e6jeLzr+WbZTH3Ir7MBu+GTKRSn0Nk5qbluhCR
	 fshXPhD6FvDsdeSobaEhViplE1uG3Ue4is4x948O+3INzxhhaplc/uLAUws2Ij2EXj75f
	 Yh15gQ2xvcrAfJp0vNWiAtrE1evTGPINMShCMaDeJ+keac0lTwy4i8AbwS8zn88B0JaFa
	 0O6XkZDWuIQjwOdTmlB1vvBFW1Z9fVe9tmOsSSqDmd0DSN2XfFdSfD4810RIkc4sDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145299;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hdOFjpAiT3loaPrrW/NPhuFzbxy8+KXnYWWt42Hxh7I=;
	b=FQTjxK3sYhqZK5KiwwsP/Hn+QMmMRBXRF6RXjLi/difL+WkE5/ZyRWoXqQql3167Lq4c
	 BsXtoIJC0OZUwD7rF706g9XENh5sUKibdA1MYDpXAolzdZVfpS9lr2IL92a8cI8aMC4JN
	 WLKmN9/UVo3xU+j6aid1c9EufW8ArHSPmJNIYNTwDfBOtG05PYcDmQJycicaJ5OZjxe4G
	 +UU7KIgEQEJTCGqtGVbijvs7P56kfYAgarIJxUgqQeYytJvtVCDyw9xScQOayO+Yjb8+O
	 dfY0Vkt8QGCTH7S6kYA/PsB5lVHbJiInZoc4PVmUpSOmFZ9vskmeAyoO81pnmL2k86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zrj3xD3O;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5F7606A320
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5F7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zrj3xD3O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Cc:Content-ID:Content-Description;
	bh=hdOFjpAiT3loaPrrW/NPhuFzbxy8+KXnYWWt42Hxh7I=; b=zrj3xD3OBiutBye8wfgf5+Mq0X
	pYo/4hNF1D9dmnMdtV70tU8V/JYaR9crMum3Bd3/miHwdm3s+BKqx0x5TU5jvIINp9cdKVXl0+pjb
	AU7VxcHlGWR1Utg2QiuueVu9x5qsmXJr7ux9cy6Xm7bTQmGjindDanlcFOiqw/00Nqouyu48hin7G
	izVjJA2RN7nxJbSQdf07X/wHtBuHjjMF/Wz58j94AOuFKOJd0aB0aFaq3fH7Fv19WpxrpyX5yADXr
	Pb1VGeceXnEMqUJ2Ew4IA8UiDmX7cVJl4tygviarybmwAuMSXWv0cK3Q4S9sTgrKeD3JGK9/pSZym
	ExhA7klw==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRRS-00000008tPd-0jTU
	for driver-core@lists.linux.dev;
	Tue, 01 Dec 2026 17:14:58 +0000
Message-ID: <9cc53298-96ce-4f7b-b2ac-73b349c5b479@infradead.org>
Date: Tue, 1 Dec 2026 09:14:57 -0800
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
Subject: Re: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
To: driver-core@lists.linux.dev
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-5-muchamadcoirulanwar@gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261201165508.39336-5-muchamadcoirulanwar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

I apologize if you have already answered this previously...

On 12/1/26 8:55 AM, Muchamad Coirul Anwar wrote:
> diff --git a/drivers/iio/position/Kconfig b/drivers/iio/position/Kconfig
> index 1576a6380b53..7c278f82f53d 100644
> --- a/drivers/iio/position/Kconfig
> +++ b/drivers/iio/position/Kconfig
> @@ -6,6 +6,17 @@
>  
>  menu "Linear and angular position sensors"
>  
> +config AS5600
> +	tristate "ams AS5600 magnetic rotary position sensor"
> +	depends on IIO=y && I2C=y && RUST

Why must IIO=y and I2C=y?  I.e., why can't they be loadable modules?

> +	help
> +	  Support for the ams OSRAM AS5600 12-bit magnetic rotary
> +	  position sensor. Provides in_angl_raw (0-4095) and
> +	  in_angl_scale (radians per LSB) via sysfs.
> +
> +	  To compile this driver as a module, choose M here: the
> +	  module will be called as5600.

Thanks.
-- 
~Randy

