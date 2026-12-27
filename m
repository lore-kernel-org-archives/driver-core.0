Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=c2kHLG6Ma2sfgOrHx3ghzM1diVkIXnf+rJONDbN43KW3V9n7zX821u1OTmomDtslSedv
	 9FcLM0UJZVVz8oGMmDAFSULhmKSR81ndqlzLv90TvYQ4yQvqXJ061Pm+t/04+MCWOk6ji
	 WYLc0iUnTt8lUh6tWBoV+ztmpujMhJaCRp1cW4SsgtnuvYE9p6fFArkoQOLTIgfyYdwwO
	 UAFswlMkKdRvRhZEa3RhvNiKNead6V0R8hopuFmHYm9srsCJ4Cem3atW1VV+DzDEiXI3o
	 pY4GbbGwWOwpR7J02BV0GhR3ptBh2jHMCB5IKpkTolnwTZoZ3DiHUq9EgwLSe8M4KeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=SZl+fuDG6Tmjjbm5o3c6OZG1QTbBaDSWL8QraD0iHa0cDMHF/Cd70pZDTe6LbZgviUd9
	 ytfbOvfEnWF34uLTAEW0vlsGch04OYdj5UiNOkHij6VSvOaGypIhhx6PKlKtdBVDXvcLY
	 DCR5rwNkHAEpF2wrjgrOQbZT/ims/A+chuGifwUPj+JePIRKsIfQIHepG4fsHpHDb2vqE
	 wCP5NrlJMSpwRmaSKLSrLadT5Nmk5BZatExiY67iXjpZBJ6lLnDKANfJHwrVbcDj1iBEY
	 otT2DOKQpqDsUlKA6mtWGtlbRXmIpYf3IIXAu+oNFsPOdV6GLYyDxpo8MI310GS4GGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rOJqyYFr;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13497606A337
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13497606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rOJqyYFr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4421896f8f.1
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=rOJqyYFrfgv/9dYF6K2UpYXbT01cvmpOhp7TXMNd3LNoBrtUkT8jBo+yotbeoMOpsy
         zkzDWJmkb08BqI1aRDnweTLvjVkNQQuiCaBLTxerTauhLnBbbp+RLHH1FRwQUzItn3iV
         vNvPIoUISe0wy5o+Sib72yXId30zdOs5c0wB0xKTXaDorchZ5aF9ZXwKtZi2uWswEBiG
         eV+sC+/9GkgEqqUViWNA6ugB9jSyCyyzz5hLCw3EylTDznwPC/xDovekpv98cR5MfoAY
         k79gOYRpFPfOhmxHOnp/nuLSC81I1hxEkyA0PYBO+3tflUi3N2mzqqigxP1oRCwDwOtQ
         nIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=pZbsQ8vGjNolarh+h9yRwICiQRAdvJXojdFPvi2EJjyltMd6BivHSt33kCoY4CRk27
         ksTdXd6UyfhH3sHmj1umUtmqzzk8VXqj1GEhjZ6KC0dN7vfQGpWseAuRn+icMsgxdLQ1
         qLaPJATHAb2zaOCuXD2OYWRXkxUnL+DLsIh4o6PrtDFiKWtNUtmyoTKGTxTScpNPRO+x
         bu7n742co1ygXm7YBx4Mqws/2Vj6awfms+VoINfCSNyu8J0203yqOrLYCgY3XSx9KrCv
         gjbhluzrDWBfkmNERhtkd9TT6WEP25lGP/35xcyP5bLc10POwkY/BZAIz+xzlXPSOg1Y
         VQpg==
X-Forwarded-Encrypted: i=1; AL+hErGyp8SXRpevCTlHe4j+WC9NI+VaMNj7jZQx647JN6sS2wOzZKDPvZ8a4mSchEKtKmg0w5g4yrB8xvVZ3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHDfYT7RaddbY2vcZnkrhv4yQ7wVDP9378mPL4myhrUMdrTQwfr
	Wqr0AzUfH5H5z3IGcz4RdZgbkhrCkEzErxdo+fSlAz+cN3pKyLxOGPXZvsxZhA6LLf0=
X-Gm-Gg: AZFdTZetiOM/1AEO4lvyc3ZlZAD78tIxqhAwG56vjdJLos6oFD1TAxe58ac7PoKIv8B
	bEAz3oJamQE7SN+uuiM5Mr9WOxG0z6KFbP7l5oeOcneUJxRwyOn+GiJOg1/jmufQ/52Jmdnueog
	Wjj5ZeuXLixJRsoByi/iNLILj+z1qanzaMt4bkVJWSvyMgSlDiUoqRLcUUC3VZWxAmGy4aTvTAB
	Xv58WG4u3AOZo03Yxdbqsm0BJuJDk3MKAagLs3tKdqEdEnVyLmXCZTtPivYBj+9fZmrPMNdRpl4
	5CGHHWdulkoXTJo3cCOJ/RRUHY08U7Z6NbiysKRPRFFo9iPdc7ec553ZoXXBLbIIsQyW/mWRghs
	2FawbJyE8UtaYHoGuiHivYHgjhI0fRSkRemM+9QOVbGsUlNleFKxqN1NyGiyR4YeUfIW7kc8XFs
	Wbw31Bdcr3swIOSa9z3fXDbjLiR5nPNhEdPdgZUajRz60zxcURQoM2iOWwookiXXAKQnSY66K5A
	CnetmIZfVHP3YmsnS8GwQe43r4xj46VFwLRbh+Snn7irvgXDqfY2C4fOM7ZDm0WgqrzAIevYgfz
	HCD4G9RiwLjlAACca2+g4DPjAqXu5R5VZ6mGuu7sS/7jmFO8cnHsXYh3Dv6ikg==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
