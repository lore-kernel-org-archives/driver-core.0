Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=4UdcJ1O1iQQQiUgcL/acPsVUy7vxRYwEI2CVR6yC6lcsgfwC9rsdgfJ0ggur3rcdsGmK
	 yMTdu+b5OIwMUrdwj2/j74EqMQp1qg1sG2/lSs+2MArWaJeIhlcUCbA19ZilaLhs3P0wf
	 I2TRxpK6dA8NdkCXOi9ilyWUj1MOdZCVq0xlB16qltOfPmkS71+xp6nxpzUEEmSO1uJwA
	 JZ1BrQsG981TRyf3o9TA63hJjKTaUS98hfk86YDJxjZZV8kxqRsdXKifAIHEhkkLDaNmV
	 ZTmEoVKcN7SX9l7CGFzKmFUCWDPply7gKAi0ZRtAi7oZknn5/n8Xx1HaT/6tbTvdR+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=Bwe3QxVt1cLPb3M5uPkwwF1Z0H5e+V0gizvh17ePZJz3gZnZ61eU9OZ+CFxH/8cYKaGt
	 SWwzayZNYsE808zvRK4+P8av6J7Mcd0/QoPWPrWgesZsFpj6BbeDf2RbV04XhI3sfpAnH
	 Uvmn+XSkiI3AMoqOu33K0I67KDiD1JFb/hVpuggvyp8+I/g6mJM2XBMYY84Z++n+rNyoY
	 CW0n0J+mnYMWOhEyCCrYslL0LXNW6Qtg4OHpXnCaX98mF0CJPF5bkfCvX/H5NgIg5rCwm
	 7Ew52WHpP2QfdHoveJLgYDOyWjn5uRqOKJ1ZWUDM7ZZ1o2tv0ZPoj0SsE/FgQxdLS5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJb4hM+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D99606A68A
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D99606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJb4hM+Q
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so43595317b3.2
        for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=BdQJbAMLwlUtRY9A50rlB21/VRYbkmNPMcbC+CDoesA8MUTmCQcJwFNOlqxf5Cr0L3
         ma/AgahX5m9WrJu/3CYCZwXfl0iYYT2F+JyKyNZDjMGljz1ddjhP0+JQhMAiO1dngtaq
         /KNUj6wZxh6wgJttNziDkZ2Bq9L3HZ46iNP4hQuhY0RRqbZFMYKmCY8tPpEiesaUDR5F
         boUr96cBguzmv1JeYyrCNScrUV5ZSEtyMvMqHMlUgHx7JvnVYbjNkhpIwble9ePhnPy9
         8N0gzeoDYAMaW2ftiu7ZVIT4EW/K16qljxSMVBwtoQOC5xT3j+oxtG95SiqWT+Kqseb6
         KNmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=37RDURhhSFrZq7JRPDABQAzaUpZzMFRZOnzSdzo7NDs=;
        b=DxJuPFJlRLuVEZcQl6NYxrOFr/YsbxgwI5tpoqt+5G11Ork7b09ZBwROPnN8DjWZBh
         FOxQwEe17/A0uL4UXT3saL9AiIsE8t4iLa7DPumIb2YTxCvTbFqtpZlxoAErUk5mjAe1
         TYyjpU2IkDTBuUEGp7UAPccQln9EPnP3m3HlXO1yHTNZ3eaVqm4Tc/Hwn11B8GgXaoiJ
         vKhrH9/A+rRPbXzgP59C8c2E9bkzhSO2efjdim9d5lxfKQvq+NThPbGlV3WFUyokPLPb
         696o6m/E1FVAp5q/hd9phBY2zizkxu2+fVic7klwv4vUwJ9PQeWil/rgmI0+AmSYjww4
         0jsg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=aJb4hM+Q7roZ8Wc2zGY9fnbjpLWlwu4o/pxGZz7Ga6X147NqIaD0R6+DbhI8YZmpUx
         trtxK0HC6xuB+bM8Ex4A5cS3TRrLYQScL1kg1qVJf36At5NJR9ATTjh9r+hL41oT72cs
         iCW1GimLvaeuXIY22Y7NrYJLUePY9umOjDrLfor6wRmRiydkz2ZheOhbWjiXWzjbpF2E
         HJ/+D+pnQkR5qE69nNVhdRh2/Pzs4o9pFQWaFAwJxaaTTR9ZKGQm3ZXx0THLb7kc0htd
         sZXl5f1PEyM4S6TIxgy3w3U2wxqStZ6YDyozCoeesNfAQxcr7rQY1vaxPHF8MMq1DSls
         /O0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=NSnuL1NsPfQfBaAChZ61KcDuPMymSA1f4TPT/Wu2IMUV72EI3VFz3lbQdAK1C7G017
         QXpCR2UDoOV9abbi4WR2A3y2ckeY6T5MuTDxhLcbY7yNpuSJFAbYTZdcK77anuPgBATZ
         29ybmdIPHlKkr1riuXMKcFE8GfXzbDqSOzT1Y2rXolVACWzYp3arjiKE66lsRi+nR1Rw
         XP2UHJw2Ma7KIhuGwXxWE3TanSGl/f1nQLxPGqFOGRPiUI0MVsNWa2Z2WEB0Q9drZwIe
         JnV8dKUGxCpOGfZrDVFXpYdG71apuV7k0r9JXoLif6AkeERAnFeg0tVDuolDud3i5JEY
         uIjQ==
X-Forwarded-Encrypted: i=1; AL+hErFl9jugS7INWqb9YgUg8GesBk+wRXM3wXyhjaCyzgEK0YBao0i2w3r8GA55sShe7D+YqLeXhCcqpnxTmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcAxqND22c1TkHU4ClCzk1wLsyzXsL3/kzs4vPF+d/Lch1LbdI
	mbOy85hBV7uYN0SMsMHXb83sGQHSksmhZYSk28nT3aibvReDfxRVCjPhC0uvrob4xc1ntHYqox3
	dR9JdnP/4TNDUMwBBsHRttGdnJTv61Uw=
X-Gm-Gg: AZFdTZcawGMLgXeIyca+GweS4tlXipecr7cMhCCLk8M0jHd2jHPXq3OC+3BB2EyDQzy
	mEFxCE6Smau4VVFmi+3D45wKHHRc+WIWKFHy0l2jbSHwfPhXiCQHOEVLZkRI4ckds/NaY7+ha0m
	puMu812pacdJgsi1D0fuUOtUMPrfxSEeD9EyHvdp2PwPA/DwBIVC56bIm/oBVJaM44zxbNnemzb
	G7T2ilUESMnD39fPvbl8BZbgLAxZxxGcY+3824yY8ru24YGKDIGbhp4sw6dcLTwknxiot6rINgO
	pHKm2IdWX6Jufue8K2eoIXAqa8iiphZienbZR0jlIF7Vl+x4kH0rJafPs/hPK7Bz/yLCQfwEHbt
	e4ex2HsDROPcxYM7mtv4Mue0dcb7eC2+76gOlEaDj6xh9rz7uOyS0iCfNz3G7cdTAtgplDtnENZ
	XcknyWDUH+Tq8qrcDe4ZvX6mFRBRg0KXOxsujx60oS8neO49Tb1B0xbwC7Fr9R91f+xKAuqlG96
	V+jUQZnNKFk3r6XE7sYmQeju/Dis62JZPzJlnoOVBorigGMy3MjCinniCKUMeeIqwYG0Oc4j706
	7izrkmY8XyY4LPVfxtmUoQubLqidjkRpNFLnz4s=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
