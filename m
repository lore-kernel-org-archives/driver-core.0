Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=WpTh8wEA4tiQdp1icSK0iGCX62Kre3qO6chaiEoH0yw4CwRoxDbYFLtrt78RyE9TQ3FI
	 eE8UJyRjpoEKpYAPx5Vg4SlCBJa+teSPW5W5li6hVkpbiRN820wir3dyqQoocV3aqmoWM
	 nuxianvlH2EsYjuAwIIsC5TZWCZt3oR+MmMIDmlYHXTtxBYC6SvqD+c5IZVyb5bLBhI6h
	 x2GoRrVtUDH281/1YCIA+Ho2fkGtWLdLhQMRbFi3RuAjaMSmFvNcgGNdWehuppYLeji3V
	 vQwJxA+auIAzalYaAICWmjfpR4BEJR6p9WGaq7cc4/gi3GPW9J4z88cuJcEjxwRqsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=m0VaBpdKm4s+0EarVLGYe5h5ZNwLG8PtHmGx5GHam2YsxdCeASxf/8UaPUyi8Ez7bdPn
	 18ZZ0ovx43NFAVtHEje/BZabpsS+HSiIvGcNjJc5oxGXnMMpJu7zo8zzVuNR1QUOmECoY
	 HWfYSongnFeCB0IkTGCQnPyjg90K1GhY8g7oLg+4+b6ihNQcv9XNAB4pmz4Sa7gCedhAC
	 8OaWp0xt5myG589wazt1QmyeETDjsbsarpxKKSmm45qcrF1jAV4YfrlyDI2m9Nr/JHx+a
	 AuK6IAhX7rLIw3NZYggi6zd/ieNn+4dAuPzdD+kDYFZrkVdntIZAg4s6HY0P2ZfvANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VlOl4Art;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B32606A339
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B32606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VlOl4Art
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665435e9.1
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=VlOl4Artu+NHobms5biblWQ87SOFKiouehj7f/eP+1toVWdHaNHSW5eeAzw5GuKZOT
         WbpJgwRYu9sTNn07pmJYxGHra04PtfALuuFedU6LUrsbwejNWvOuNNMKZRaOTxvHMV3N
         TWtRxVaNZADrYtdvmnfshTTWZHkk/RCKR8/xlA6obiFnbhlEK2vBxWCkPvTFH3vHp4Pf
         e9TijUYsy5WNAAvNXgjtNJGcGBaxU6evBMzUYO6RGmgpaDake7eLKxBVs9avomjBBg4h
         9ABEluCnH8SD+i4qKXke44d/pQKdOMyMmdQb2PfqgM8Sp0PxW9c5j0MGG9re/HGkBHCA
         J3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=odu3LKZq0KTWZA0BiW49xz/PuchKkN/wRiwf8JPoqDHLSVLWptlvh2BQW5IZobH0IJ
         RKgT0fO3+djUzjgauxhkroxboRfOy7GJD8G8JbVSHixDLuJoa8M8iOSbj1Zvu4PoRAr+
         mhBRixTifTEONKhX7ZJ+XB1CcfabAgSgelfG1CQkv1gF8Gf7qS9C4/cGOTpWELyyIOu2
         TauaU+VpILisc+PwH+E/z/rkXPcrVBXzgZFDgJy2XLe0cxtVBOO5wSa+nwppZP45oLo0
         sjWDfFShQdCBigY0FW6bGU2+02x45e9jH8b7RkJDvu/mkHaPMOz1yo9KtyTYNUQ6cXMx
         oFvQ==
X-Forwarded-Encrypted: i=1; AL+hErGurCRu0is8rb6F5YB2XgiMXryZj4R63m4Y0pTi4IW1OcbPmDSu03zEJx4KwHMgYyvCEyzAd45kcksHtg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeNy0SDbxF2X0/s/+uyhghYkr0k5OzIngVeGiPRPsM44xlkV6w
	Bs3hyetX5VURB397ORYIHyXhfI9MSW9kZebKFOjUT94VHE26AT7byUunMU/qr5JLZqI=
X-Gm-Gg: AZFdTZeMzSKNwQ0O5+/9nA/uOPmTnD+lo6VvjmtVpYmebAQqElA+TYbvVZ2gW11xr14
	BKiSXkXhTbqeWHOv2XaTMm0lBvcN4enZ+pgQF7kSfYyJ1uyGL4vvPf3dSIKtxAYY/fTikPPKjd7
	ckugVNwcSza9m2Nerc+7cH4iIaP4j+ABY13xkvlHsHSsL05cu8dAkDEb6CNQUpJZwyjHqQvodig
	9K82eQWZQbY5T0Eg+ny2B1xlDV5MeV9TKR3YjBLjAy2NTjmqo+9G+xKET9eGm1dG9/kPKwXO/VM
	PanV/TSeHM3nq/B53xHds3N8n+PcPfJlESuFValSUAsgMOYVEn8lyaPNfTE60OQAbWjrr+6ru3n
	4yjGaoB8K1Was9VahnL5sYUJDlXqTGVcSfahMqdYhg5qFPIEyexuptrkLWL75CQxXqBDh5En7/L
	y3WMAOHwh4NPZdygB8wcc0gH7sU8zu23pv/ZT80zVwWPodfGflnWgVhTyt13ahFuQgbWiAvKHXU
	kBnCHAlFiS9/0kW7lAysLLYdvOS5r4GFc4zcPeHPdg0qsfk2MTj4dXXQuInBy8uEEb51E/2C86b
	0C1LbNtJh2H3mAf4zaa9AEWxC+PfYRsinNOWvGG99CzrlD4V7ARpEA6n+1zjfw==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
