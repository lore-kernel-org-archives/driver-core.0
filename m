Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833769;
	b=v7tfXSBxYACLT4IIlJbrpa6Z+/wtj8ALuIt0VebyxRmTkTXw94DgOtoZDF6efITClXFS
	 7UvGZrrRspxHSXyadJLgdou/t529Vx0Re2pHKL1r4dmjwaDpmuShXXGSm5RTGFCjGfqn/
	 dRhDEHx7+zHWT+B5iMLjysM2WvOXvtQTa6Fy2MyyzeOY+lDV2SKUndKVH7QnH1AbvM57h
	 MuyxKQ4D9jU5xV9nTIhepRwxtgFQAwXK5KPhzvCVIxU8fhVH7P0IbDTudaEOYy9hO7RFs
	 IBe+qFzTZyDQjZJDVRb+IVFcZh+6y+qvcDfXAr3y0M7qZ2MpXWYSlWlMkdlSh1NXlwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
	b=ImVSlXpZzGSMbGvgEpyPEtuAVHc36IuurSXNXOc1weOj8vcMhq8Z0G3v4IW7SKnlw/Fe
	 GYTIuq0cFen9tr8Ji8yiFfYnyVPfEkKum1344U8HjeJlbl8ttx2jTol8t+QtNiu/bcI7I
	 9Yunohh3d2JPAv6E8YcEYw/1BY69LK8avEp1hlOmv7mwd0Pe9l19VrueD7tdTQBdGDp29
	 NPK1m6KCXhdFrZosK5T61qjnllIac2TEzh7NRzVXlwMrqM5PT4jKVKnfcUcvZiUMM6ppt
	 h19cqE3TYSBev1kOrLrfc/8wnTA/zV7IPuHIFVYWZ9GffvIw6ZPpMZx2PDyXgtT9Ylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPyIa46w;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2704606A335
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2704606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPyIa46w
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2722762c88.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833768; x=1798438568; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
        b=WPyIa46w+biqOUP0gNgSPDIrEOXLN4vgxb7hwxsdZRDPOdD0vSr3oYDzquv/vuno7v
         RCZhjUy17+9S2PH9lgU0CSzm4LOmEAeo8TxX0CozGiEJNL8XLpXTBbfk8VQJyLkUiaC2
         5RgRR+RzO6gY9SxcK5SRAqwpyNspXUpm6AI1rYzYzDq31igOjUTZUMN3Fc+lJ6K5TvvK
         /MdMQq2AZ/2MC5fIk96l0RQZwiI9cT+w7arhv4uqGmM20C/BwpO/1iYJSQo3I7gRdh5K
         4kSJJg7evO9mz1a5T60MYxLUx/QtMg2Zyr3ux88hXrMu4UINHSbZ7qy+FEqD+th93cJY
         WS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uxy8p5HX3SH7343jNLB5B0ID1xzcOP6om10wWA1zDmg=;
        b=kATDl/jIKFn37Z+gvF10UpDBRn2ohO8Sm2a5tL1oCXCLdKfXyOCAoUfA+Zr15Ny/XL
         xCsVVuV7KaJ7S5w8f8EGXNKkN1Cs7+o/EVdDndVIpXzDsq63ACjGJRAdrOZXpSycWgPC
         GhtpmUQyU/PxjpH7r8voDMP4+jVKc7bLIZH2qshl3RBC4IeoN8HO/zls4I270ZHFl6R8
         6F6HO/af2pnGL8SZQ5dEZdFxwvgXpztKgvba6guHu69Ioldg92shdMyTGfqrWKJ2ZHNd
         3qRkrYET8NaBqLkQvNoVS0Ov9i/5hRdBsFTVOTWoaUjDyZnEJvpcRDF0bNVXY2PmJe9F
         3RfQ==
X-Forwarded-Encrypted: i=1; AL+hErEhIJ5uuWr6jjsLOX4eZCc40aMiVXRBCrAXL/LmbKadyMvn7wdUOqIvT3+IMGvRSW9sPp+k9HlV5fnY9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHxVqA5xuHbTx/xZKv+VMgL0CR4WKtaNf+fuRuGPJ/TuR40cfzD
	YaWRFUEa/GzqftbEB8vXQ7fB/1VNLy1HjrLG1TrAUsZltWsUASjHX3cj
X-Gm-Gg: AZFdTZdTPC2dL8nWkIkZesl7nA3boNIMDtvT0/WtYfDGOTHroAdCu+lLQjSTsjlR1CW
	9leELXNxgwbO73iRu5Vnq7SUVeFIoS6cEsGcLRwp3nM0UyvwM763wNQw7iq6t9BU3QlkH1Y2EMX
	0thO8HeD8dLtLLcXYYvn0wGW2QFqAJ5Ei8gDVXDMJUuQRQSGemF+cIHSC2kORKBOL/M8tY+T7nV
	BWk89po0gUbNAXKDk2BJ949N3zzdMaMIOcVTbU8Q8k03rxNVlfcuYKN2IVXd8FtI7j9O5RvHy8s
	nxnTKMn0CGYDoxWO43owhBgYQsEj76VDDArC0RKnDIpJ9bd3IKZ7KIyP0nzsObh/MIDKMYkNEbi
	50KFDPY56Jj5uRoYo+m1XSVnH2PrYGaCUWvO/K04e3BtDXE8xYMWViMjeKdfK+sbm1um/Y2AfKl
	x0nukwcapTXm9yeRnl0x2T2RCjsUT588H9LyOT53l873Jo+27Qeajq+AxgB6LdDg1p+CGBMxBmp
	oOvDBVIoqFh4hzjUO28xQFjTL8oChUlL6I4z4VkgjvDaLpIC44Ycw88p1w9N7VbOrNxrwtqUrA/
	vw28ND53vByyUJ/k6bc6nyP544TG05bJf/RhOVXRXHNj6Wmr8Mxwazw6luPU4Erls/1NFeEDF8a
	vi2scxfb4hQSgxfY=
X-Received: by 2002:a05:7022:b18d:20b0:1c6:fb26:83be with SMTP id a92af1059eb24-1c6fb268848mr861349c88.18.1797833767853;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm21477054c88.1.2026.12.20.22.16.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Date: Sun, 20 Dec 2026 22:16:06 -0800
Message-ID: <494382d239adcb7df8157aa72a6ad766@gmail.com>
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
Subject: Re: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against translated entry offset
In-Reply-To: <20261220101410.70485-7-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-7-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:07PM +0800, Pufan Jin wrote:
> +	struct gpio_device *gdev __free(gpio_device_put) =
> +		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
> +					      &aux_args, &offset, NULL);
> +	if (IS_ERR(gdev))
> +		return false;
>  
> -		fwnode_handle_put(ref_args.fwnode);
> -		fwnode_handle_put(aux_args.fwnode);
> +	scoped_guard(mutex, &entry->lock)
> +		match = (gpio_device_to_device(gdev) == parent) &&
> +			(aux_args.fwnode == entry->fwnode) &&
> +			(offset == entry->offset);

The bot's point about matching entry to gdev is only part of the
problem with multi-bank controllers in gpiolib-shared.
gpiochip_setup_shared() overwrites entry->offset in place and aborts
registration if gc->of_xlate() rejects a sibling bank's pin.
gpiod_shared_desc_create() also always matches bank 0, and
gpio_device_teardown_shared() tears down sibling banks' entries because
it matches by fwnode alone.

struct gpio_shared_entry needs to keep the raw DT offset alongside the
owning gpio_device and bank ID.

Thanks.

-- 
Dmitry
