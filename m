Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833273;
	b=kPOjIbSiw+qeUNrN2OqVZe9JqxXoTKNBTmpkRFGQUwbnMzaHBuZgUelGiuCnRH0xSWDy
	 HwnbE913XB23fhJC2/jHnfs3A9G+8pqtAhNBre6G2OGx1NelypgOFHNVz2NDL4oUmlrEY
	 i1E0jG0hGMDz+jKD3Tja9aQ6N89FnTDrARQFV//gZD+6WHL1vwLVr4Mdp6HyFYqutyxBN
	 ZV0q+TjhWaM0YjM9io/9C3wLrBm0GGEMdEODD+XEG8Fm2byN+bNOwiaVJC2f1NQLLCjbK
	 CxeUTrk9tycQbwUvvcMxIYNR+ohttjFyZTSwVE2fWqS7fYsz9UPKL6X8XX7oqm4UauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
	b=40NHEADm+WnSsP5RBYq2tdd2wfrpOdXXJunIyuGsRfptEu5XlAMZzolX1tOuioANRmAP
	 vxVTd/OFQC/hFcMk0Za+L/sy5bfbFreUNgVnLwRJwC/iMAo4+Ywky7bM5CbjsKUKrKl2s
	 jByv0aYdmgRTs9GYdzgY+X8iZqQpS2SKaxryn/1Rk3LvZlUi4No8lc69giGeKEStVlsE9
	 IOTezOynUoub041bkV/KqiWAStxOgnTEtuvbehCokp8hu/Qtdi6JieNInEZqELJw98e8a
	 3dimHKu+Y0c1x3M44F5lLjrX0WY6lUI+LJirKfEEAhf8gnnEpXEHfk2Y4kzq3MPeW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diQGxFmD;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55770606A31A
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55770606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diQGxFmD
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1c00498b978so811547c88.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 22:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833271; x=1798438071; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
        b=diQGxFmDbJ1Msm8P86w3KG9aSjaOV7CypWwpFl89Mj8LSP9Vffd+5k5pqOMzMwxL8v
         yF/3ND0r6GQJx5GJuvFO7PDM6lOYdkEt4ZPOmsF84N+nrSuOFmADi56MekMPPkY3StlP
         B7ASu75KC4M/59nOIV7QkZh2dyfs62dK9qSG/GmJphxnSSCSMV94Q+lXQi+gCVlBdrke
         oTvokIbw4pnXN4jE62m4QuZLoTbTLDbNLLNbSMdC+dzPwCTKMsaFyT+Wtru5CJBMUG6c
         F3FALi/rD9LCCo+vpo7X04gqqOxS5VG/vW0rsTIANVfxVrDT6l6SNgF+tmRrUsOzTiVJ
         dBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833271; x=1798438071;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=boFrPcHzhKZJV0Lm2+DpOHV/W5NzfLS4h04toXqyejA=;
        b=tgLQwrIoQTw/R5PPJtHZvQ27buKM/YSEUrIueSnsgu8PlGwgE44H5T+2WKuMoayZcr
         +5obq0coUK1SpYHh2RuzlN9SaMtw1a/qDw0X8uATQR+T4EB9iIqUIETPUAFtYP0oWHEd
         QoVoNJ8oeK6Kwdc3y++DDmZJ3lPIZQvq1RJH82v7ab2P24KJgKhtmk8FASrdtwGcpnrs
         HwftJ3ma+pCXUcIyecEhM7Tu6XjXPeKrLLHeSXPlYq+3hy+oOc0QxTTrTipCW0cfSQNp
         GDYUHWO7/bmjp5DWRyvhYjUdcIoNZ1A7eU1iF6u2ynKNXSRIy9q7/1Z8bN5MS4CuoDVC
         zivg==
X-Forwarded-Encrypted: i=1; AL+hErGWBZREQh85blfdftJ7TSt/l0U629jMwE/DJ4RoArTGK52E4SX0Jn3oi/P9KvWSPAotvcLmKXmj3quNYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFMh6/fB/KrcABKS9vBoOlf7RUGzpkvmxZ3JGmkgF61RA+sMdSi
	PEf4sGd9vYJL9ulVVMqZpaz/Gol2Z9fiSGQhxnFAc04wUagGeUvUbhpO
X-Gm-Gg: AZFdTZeAxexhTMMAc01lmfnJPdEH3PDyiaL863/x5C+2g1DYnfYhEAuU7+toGzt0jwo
	s6lH+R2j9h9Gt+u08jfViHKgvnMbeL6KtNASg0+Nnvo+LELTl/eNMZj8MvmHiNxw0TiodylM7j7
	mxboPAO+zpLZHcrx4PFdvPDp/zMA21kEdMjUk37KL0WhMXTAG2Vb8diP4uhMj7RpDFoRF5BPql+
	ayj1uFkvhHge45vc9AovJTeZGj9lZltstz9+32/77so2pavLNQ4wSVz+J5qgHKzAh8W8d8dhyQU
	gYKOKNZ+Jp4Ayz02z5QQjHSCCpVqBeVhCDHYLuenQMglcsEp0SYv/lMsyWA2GxylQr/cOuSXjXC
	IwTU+KkTRMA9UyDn0K1kNAHLVnbJ4SWUkngk2zxM4fzYBL45BTTVg40SumHAV42YOUS3iwQLkbq
	mgiFIjvM4v1oNS75kG1vPV0WBAFrjKMuv8aVuCeGelc03O2KGmz6rKkiDXpo0ihpZgFnMQjYCup
	n74Q5VaxpCWljYwcW0JqxoV9/lTn31VjkaxUH7MSjRyVhOlhQZCo3l0K3pC3JwfC0iKDFOxRZCE
	NwUBlm64WDqOo7I1VbKIrtq4Wrnh0tQLxxXW9GxuPMMuFm/TkRzViTc5uemXVmbujsSpU/nkQew
	bYtRjSJGcdYfOB7XosBSPygognvKkGrECTK0l
X-Received: by 2002:a05:701b:450e:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c150a8f690mr6181027c88.13.1797833271348;
        Sun, 20 Dec 2026 22:07:51 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm20655506c88.9.2026.12.20.22.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:07:51 -0800 (PST)
Date: Sun, 20 Dec 2026 22:07:50 -0800
Message-ID: <1c62c7bcce59aaeba28fad1fb80a37ad@gmail.com>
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
Subject: Re: [PATCH v4 3/9] gpio: use explicit bank ID in multi-bank controllers
In-Reply-To: <20261220101410.70485-4-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-4-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:04PM +0800, Pufan Jin wrote:
> Set the explicit bank ID via gpiochip_set_bank_id() in multi-bank GPIO
> controllers that register multiple gpio_chips under a single firmware
> node: gpio-spacemit-k1, gpio-lpc32xx, gpio-mt7621, and gpio-brcmstb.
>
> Use has_bank_id and bank_id directly in of_gpio_threecell_xlate(),
> of_gpiochip_add_pin_range(), of_gpiochip_add(), and
> gpiochip_irq_select() (also ensuring gpiochip_irq_select() verifies
> d->fwnode and d->bus_token before matching the bank index). Remove the
> now-unused of_node_instance_match callback and
> of_gpiochip_instance_match().
>
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>

Please split the driver conversions into per-driver patches separate
from removing of_node_instance_match. Once 2-cell lookups reject banked
controllers, the driver conversions also need to be ordered after the
swnode, gpiolib-shared, and reset/core updates so that intermediate
commits stay bisectable.

...
> diff --git a/drivers/gpio/gpio-lpc32xx.c b/drivers/gpio/gpio-lpc32xx.c
> index dfa18058ab..8c92c727b7 100644
> --- a/drivers/gpio/gpio-lpc32xx.c
> +++ b/drivers/gpio/gpio-lpc32xx.c
> @@ -519,6 +519,7 @@ static int lpc32xx_gpio_probe(struct platform_device *pdev)
>  
>  	for (i = 0; i < ARRAY_SIZE(lpc32xx_gpiochip); i++) {
>  		lpc32xx_gpiochip[i].chip.parent = &pdev->dev;
> +		gpiochip_set_bank_id(&lpc32xx_gpiochip[i].chip, i);
>  		if (pdev->dev.of_node) {
>  			lpc32xx_gpiochip[i].chip.of_xlate = lpc32xx_of_xlate;
>  			lpc32xx_gpiochip[i].chip.of_gpio_n_cells = 3;

With bank IDs set on each bank, can we drop lpc32xx_of_xlate() and let
of_gpiochip_add() wire up of_gpio_threecell_xlate() instead?

Thanks.

-- 
Dmitry
