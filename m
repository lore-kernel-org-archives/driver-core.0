Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834301;
	b=U1/7bFPkd3r/y1v7TVFPSOm2fDXwPGQriCx8Y2nTsflTejmgJi7IvvlFD6M7OyJ4YSQo
	 /xRA4Kz3o5VFqBLw/gEvUXObJZMV/mS1Jq3iQbdAj5ulZUmziLk8lZxBl2qFw01CuYrP4
	 I3wYP0UZ41TBVKH/mSxV1t9gqKN6Q58v+E6YwNuuParPbg4RJUHAqRSK2ofhp8zo/JC6u
	 MeR10hmpdyunWHLZJUzIXw2W6CD8O/CWHxQCFv4XU5IK4n10AMIZX7fxalg22Z7te6M1X
	 o/SClx/PH4KUo0foZc3C60cpaRpdEknFANzSprUASd1ZaznPhiqwP0FU1v10eu4ajUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
	b=mSbasivLIjdshqbciv/kEaHviEzI5ym9b3wkRKpnJbelubw8aoTlbEMUbeopKVtZWvQ5
	 8aAdQPxJsTmmWjL0fsMx+ROWajNaTJglFr0miZDEMrY3ziyjGqanW/4uePwaza/eP9CKH
	 qQTyBn0MxaB+znxjQ95/hDHH2apF9/URdRVEhFL4J9MAQggIK7TmBGqr8KI+5qzd2vVRK
	 UrlELMqYKrZxkvqNlPGKRCcZJb5WYs9hi5fvaq+mSgJNyV8h6j4gYYsdNcqEUihcmD2hV
	 Jebynx95YiFC1jQPF0EgClHML+yhNGS64K87i6gal8cHvYViXNfNnWNkJp8GH6DSnGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWRAs11t;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B9D606A333
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B9D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWRAs11t
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6657574c88.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 22:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834300; x=1798439100; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
        b=xWRAs11teoiOFZdXDfaMBJgCgmXzkI42nm2Hj4XZ8425nPk9nlMM8TONpu0dodaGSH
         WbvIYaoHR4+RalaC4Vkl27l6YMvSj6tZnzUHW6BLTLOcO5NMmHtOY27FEXQUPbc0xecM
         KFolvijC2GRDHfSb0eG/n9f9clRYj8+JjuCibkltekVTI7AOhTSacdPY44UXsQLj8YJI
         f/qoXCms42Q8pwsyrZ65Q95EUYzKVDcoYpZuUw9fdOlo+PXYOsfbDWEgXawOB6Dil6Zr
         LtDNI0GYDtgDjMUJHqyvTN9c9i2KZOR3SUmzeqSA7n2WZAxDfwqr1do3rW/WGbgXwilf
         ZKBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834300; x=1798439100;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=taiuT4X8hY7dXVWN0oHHMGK/WoUJjl2S6cLGvz8yDa4=;
        b=hNPTKSLsZj6HDabKoS/RbFkG0+WGT2vdVApC4rZTFQOIN5dzDCLHrUuinlrJ75Trr2
         Rjof5tysO3a6afEglsB4S59JgznA635kj0mekPEmLz3yrzFHnVvqPVX7cjquAozlPHfF
         Exs3yF3Y78SATBGzsoo9yoWW0Zye42leDk464ROY+sIj9Zt5AewMTreMRId2KwUKM6Z0
         kKtEMpeBbM4hvrceDDzPIh+AQ2PQc/meutJNkFswPtogpdFcMxWfhSW+lmm9NLJXGotG
         Lb7n1tIaVlEzbMHv9KAtJ8bYUzPHi7sA8O1BteY/a+UljNZJ83KmXxDWmHKx8T8Sj/S8
         wmmQ==
X-Forwarded-Encrypted: i=1; AL+hErFUzkxVSr5645NIc8yPX/ZBVBAz1AV1484Ap7YZ7cXI8c9UaMcD6d6URqTNtCsepdzMgoOJzGxfz81B7Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9Xwc91pBwRB7/C5oF1NSOXoKCFKYywHkd1OZjgNShT7mWfI3f
	qFVWruCiWkoztBwm4o2PHJ2qRyfROIstgaYyhvodkivVfm3v6TtaM7fi
X-Gm-Gg: AZFdTZfNYPYHpW3lL+zMnc2BCmm1bFeI3Wfhm4jMzCFQHJ/XiLuA/X0oFYmevAFUXty
	u3VStueMbrkM5/NEnXVCGwUQ2Df/TUVL4O96oPPwvsrAVFMkNgUhi1Gz8kMNBxrHelCQfF/Miw5
	b42M2vQge6reobf+g+XbZNQzo6BKbP28pXG+PSk/pK2dERabpEB4NmFa+VDdJ+JeO5tDupufT6e
	mDx23AbJRdhU/5doyCLFsnPdwSD1SMsxnmGoCs+XoJDgRP2dCcVvTc7sVlRNgoPV1QvwmCLh0m4
	L06K523rosh311bFAuCYxo3d0QxtCi3uXgtUcwjVxxF0gkFXKQg9FYZG9E8aHq2K9ftXP8b95xa
	9biCx9BGxZ8SiEYYGGqWDpfhBnc5ILHZPcljMWNmUYLS9/5l0Z+2RAPbnXh7QqaWrVCHmkxbVyG
	6+mcczfAMsJKebMV9GciQjAV2wVO2FNTcrea15WlXba4aOXxYyPM9dsrsJjDuka7GA7mHpZsP8Y
	brAHnX7STrIG7t5HxK5ggfAdDCpPzegGXDP8QfZSN/NXYQdN+rEPb9YujwffmAeFnBj3cOGOGMz
	MZDgPzS7l+qiOlNT8mWal6vCs8Wxf2eohXeSBCbiZ3ax+kb18+WpMJTemnJHVAHUJ5cCpYbliUD
	0wBPpFAqcmZiX3IC2
X-Received: by 2002:a05:7022:1405:b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c14f186b3fmr6911903c88.20.1797834299985;
        Sun, 20 Dec 2026 22:24:59 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm22316860c88.0.2026.12.20.22.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:24:59 -0800 (PST)
Date: Sun, 20 Dec 2026 22:24:59 -0800
Message-ID: <92ad2e1432ed562377e51ea76abefda3@gmail.com>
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
Subject: Re: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via gpiolib
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

Hi Pufan,

On Sun, Dec 20, 2026 at 06:14:01PM +0800, Pufan Jin wrote:
> This series moves fwnode GPIO reference parsing and translation for
> reset-gpios into gpiolib and adds explicit bank ID support for
> multi-bank controllers sharing a single firmware node:
...
> Changes since v3:
> - Rebased onto gpio/for-next (7744d7b5ca3e).
> - Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
>   gpio_device plus 3-cell software-node references as suggested by
>   Dmitry Torokhov (Patches 1 to 4).

Thanks for picking up the bank ID approach. I left some comments on the
individual patches.

FWIW, I also worked through the bank ID, software-node, and multi-bank
gpiolib-shared pieces locally while checking the corner cases. If you
and Bartosz would like to split that part out into a prep series so this
series can stay focused on gpio_device_find_by_reference() and
reset-gpio, or if you just want to see it for reference, I am happy to
post it.

Thanks.

-- 
Dmitry
