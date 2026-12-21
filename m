Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833994;
	b=XXdyYXVFZIRRfzeOgupka33F0a+oE2cp8tMUoz1tyTqLA4x/V3WcaySOXmlXzE/jRAwp
	 LjUG7Q5RAaTEM4Vx812oMIXKzMJSIO+7KZ/x+oyDeCscKrY7vKEwduyNFs60nkGf5gi5c
	 utBRcODMfpdFY7BkwW4gnECydl7VeCSFOr9PeoF/4AIxHYB0OplMcEPc+jhUU48gbtqE2
	 hwEhIa2YbGrskRBFmp2w/Yd4mopXdVJFHPfVdlzAdn/KPv4Tn17KroKTvr94zgJVjq+I7
	 BXx/S5Kk3eXAf+K/H2AKPe/CuZiqBYPN+pjmLV8gwEg7uECDuxrfCC8j9qnACvtY5KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
	b=sTZHxkQRB17kIBpx6N5wUTzjW31zsS94D3UaZ+l1Q9K/gEoDvpkR7aCnpoiUKnm3dNsH
	 6J16cRdC7oyZwIAjhmI4wrr+2hqQDCjBfP2Qur2S8uFMHT5nTsSn0xaWWLBDnGI+MM/cQ
	 k39v0udeEIwM+TTH4LRLBmWloVlnfkzsXESphiyluu2yNA8QTEt4m248DAOL7dbrAMZYn
	 a3d6F3o4hW/xtXMe7wwDKh457ejMSDsxQXI+IQD86VZTqinY9VjIhkT/M6I7B9t4NX/SW
	 A542Kz5wrcjn0Skj9H8NacysSO6pB7g/oA2nk3x8qLF+20KT956VPvHtnXs5a6+CQfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nq2SbGjf;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4E1606A335
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nq2SbGjf
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso6938994eec.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 22:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833993; x=1798438793; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
        b=Nq2SbGjfLCOcCOhQsDj/NzenWyB+I+blWByFu+RBr7D5oEyLcOMNBKA5KEo2JguEnV
         pGIXTeh6XEl2F4hyQAywC2l/Jzk5oQw4RHEoqit2KwmI5a4E9GF/sUCPUb3W2ytzkRBg
         1oo7j9v9NgT9+lIr4bBCRpx2wk78fnC1IKzC1On8R89wcMUE0mtZjKXHouppBKRxQtBI
         Ev8NXcM7eA8gddwGBG/0R9NbGTfZsiCa/Ytj7sUmvPWpBkorb9yz3LJ+Tym6n+am5CtW
         DUM6tbHmHSH4CbiaGPg6rcUIzM6QIqq0e+vjRpIOw60FKqjGQ8ztVA9Bm/hRucF3H4/b
         j3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833993; x=1798438793;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tMJkw5o9e0mu6fT0x1kkHZJCK4BycYWByBFnqzcg6AU=;
        b=rRyGjnrOy+vOw7zT3j3gYYjyaF9ASXptpPSCrm3Dn+nclDGIl1fXIs67ooXIs3R1jS
         ERgU2vB7qbjGNTwBhgSLzD+Q2UH8P5tg8OjetaNcS1byyZWdgnWzxSqtNNG+1zKFQKwO
         5F9UayNCm8o7+m5SDNa0gV+C2fBMTn48i8gcnwqEJgQAlpFmDKPdObpzqjgcwzsoEwPA
         giBCzHDS7N3RQj+wkdzo1v9RmSztmip35jN6GTZg7w9h+oZSrE0sGyqo7b35gHoJWwG1
         /nwP/VbThpPR2bT6i6+RFEkhqvx20vfRlAp9hwjQM/nSH2rfF7m70C5VkY8GjrFk2wtY
         VNgA==
X-Forwarded-Encrypted: i=1; AL+hErEee7San1NaBezsTssmRb8obScnXCr5QdgvXxXxXlI6ORyR1Hshh5tKAKuHiwlMT+N6pD1fGBTQ2ZfTfQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG8gaGE2cLuU2UgbOS+6nv84GEAUeMVK/iEtjqZPgbJp7dXfz+x
	0UijmSY/UDi2aD2YGqzFdlE0VIXzaPJnlRg+zvlq8/s0OuvU0lvZ1CFG
X-Gm-Gg: AZFdTZda7U5ERKoN9TLPy9kjlFnNEI7mB6ZWHBL/dplBQzcdbtdtd7/Z7ztphT5sCA1
	Wl2M+QahSBNqRl4TqunSCt7L1hUMH2I3t4K/5EzebwDESj7s8FsCS9CDXZFkhH0OaUvb0vexpVd
	G1dJ0tF6p8/i8nbUYAngy2orOTSY2lcD0/CXgtDqYCH7MnHTpZsATcVFfGmWQxPtEtV9FzE+C/1
	mdEC6ywgSDvf1vtSkxEZeECPzKTsMSbiNqwiDBAUJpNJiMDHX5JvFdnpO+jIk+Wu9r93IU8j8qJ
	1Kp+i+RT1lyfDocgUAsav5kgd5bhxloZR/Q0lItK8Ms4wW40nD8pHLtAG+RRd674Ffm5esoLc7f
	omEmnyZOyAVliTNatNjTOVTeOiC0Yyv/zRsxgcvXSxbium6YVWQhP4gEN6mcGZw8IHrdEiRzqBs
	6DB0rPDD2x+SLkZn329t4NZDDNdFaIeGdvqrHXyi9PpNNRNfrGeP3v5JkSTE2uAneYMlDOuFeYl
	O0nmDk8ZTQpIrhMTQt8DCq7qdGYLoEzivpf1CCkDOY0niyu0U1eK/cI+dDHKbGGXpkICI+pUCSP
	6mnThH+E3k8s7KgaeqEhSNlaMGpoO0bU+DpgA/4qPzqG9QO3ApweqPPTuzJREGXRt+rutFaDBN+
	Abg7ZHdtcpkMjKs4=
X-Received: by 2002:a05:7301:2f9b:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a9a4dbeaamr8647805eec.20.1797833992781;
        Sun, 20 Dec 2026 22:19:52 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm21865687eec.29.2026.12.20.22.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:19:52 -0800 (PST)
Date: Sun, 20 Dec 2026 22:19:51 -0800
Message-ID: <b17a6e1733d76f26e8e47b4ca2dc4704@gmail.com>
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
Subject: Re: [PATCH v4 8/9] reset: core: use gpio_device_find_by_reference() for reset-gpios
In-Reply-To: <20261220101410.70485-9-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-9-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:09PM +0800, Pufan Jin wrote:
> -	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
>  	parent = gpio_device_to_device(gdev);
> +	bank_id = gpio_device_get_bank_id(gdev);
> +	if (bank_id >= 0)
> +		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, bank_id,
> +						   offset, lflags);
> +	else
> +		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, offset,
> +						   lflags);
> +
>  	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
> -	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
> +	properties[prop++] = PROPERTY_ENTRY_REF("reset-gpios", &gpio_ref);

With a gpio_device_init_swnode_ref() helper as suggested on patch 2,
this collapses to a single call and reset/core.c does not need to know
about bank IDs or parent->fwnode.

Thanks.

-- 
Dmitry
