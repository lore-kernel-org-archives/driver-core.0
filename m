Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=P6o7N4FAQiODrqzRoldmQ4st6eU7nN20srLpBTG0wVPfDwyA5FrDt0Me4bG0SKhaWBKz
	 fOQ0/FetiX5tsLr3Q3r0ikYQiWUcDoe8T7GCwW24RqaZSb4yyLfAChqHntB6vsq4pMefb
	 adtCX3zxTvC6ZEHHeIhzSywe2gaWF3/D1ms1/m/1pBjQvMHWU3z7/cJYuetxKgH5hIYkK
	 x2ZIPpUXtMm73/ezqZJiRdEVdHqKPb+RI2qhl6GMzbMxsiBfz9Ip/F7Tvz59flqveaUzs
	 F0lpjG03olgYulp7lGrNOJ2bADdLyFwpFv4VPmnznu3lo2q5scyrzsV1gXttjD5fcwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=obCd8svQzrq4hFl4/bzith9ztcIJ/4X+GbbdvpgphUIzHsTRGN4AUkdzd7BQ3/2rakni
	 Dpwikh2AGzDx5PI4ePL6F8/lBBtILayzJoG+E+4fg0+JeZ6gCHo5lw1BX9JnX7oswX7wI
	 HgrYmbV5zTncttB7i8K6Oe0Ae9S3BxmmxDziyVat7NSZRcADpdu1icOlDp3EV0IgPk7dI
	 OKFb0BuPq9eXtyNdpLkeHfAWm2WfDJDE6nW08bDUMFdvql7uLsw50Uw8JNTfY/V2LoT+f
	 XK/Xk9z2LhBk9p2kO7jIn1b7t9UdINaf1oejqZWEN1E7uoU04dv6+MFSKslNH7ccxdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDS437ud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9285606A68F
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9285606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDS437ud
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68215b119ddso3897098d50.1
        for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=p6M/s4q9nhyBM58KaoQ0C1ef6cwbezhzXgRivwTi9C4WU1g4tVhZS1H6aOZcaN6olu
         6I8vMw0oE1MVCvmgZ3qIZUgNUj8Q8RrYbwtTzBwfeRSht7ZLXrLaizT13izpn5fwZVQI
         OPQxowiJ+xPO+Kpln/T2gNHlREr20GgAycKXkMpH0VHWzIuM096PTpdWLI24D2VwzECP
         D1l3sYu4yNvhmcuZU4wvZZASbTuCw9FrC6rH+hEug85hGlXdSZDWO6KW/jSKf5O0EGtd
         ++SU8FzfqtsANcJGi1Cy+zamTywJy23ACUrs40aMzfZVXEu7iew5ZAPq26A4CGmQUkBj
         jjYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=xsDRWQ3TuuhwxIxFutk/yHcIxzdMRAhzJ0gz03R3LXI=;
        b=PneBajw5G93Jq8hJEfrVqxnuraqxFm4T0Z0WeB57/V4AdOuzVAgHbVQwLZbmczmBiz
         TQcTjywr3sAgtko3YdW+hkeZg44HSNf4NYIY61+o+Y12WEKNKAybhDc8QjogM3KWVNeh
         CZWOp8EpwXrkUFVt/9Dt1Xyv/c46UbpLHHNPcrg1oSdtfcNBY5muR7KyE3NcJBNxJrN/
         dGwNnMbYFNV13AvGL30LQrcLn4FdniGrIlHJQhdiVO+sj7o2BBHsUeaPRoIYBApvXdoI
         2jiOgOI1O3vg3W/yHga0ORWCm8Rj0v0YKFnHKIJQFf4ZdBt2HDQn73TsBLGO407ZLvVb
         bLMg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=XDS437udvYsc5+1l/lSGhk0ww918AlRLecTAhA049etwiaOKI99SxmevyjrVhs0EMf
         05TpgeH2mkLA4DZkib07YfAFQWUz/RCJvaCOu7FDHHJFAlY/O18AsvOfBV2xPgodOtj3
         dwa+1+Q9JlnHGYBGVyOFagurB3aRI469FWyIplw1XcEnXo+9fT7H1WI+FcxBPzP6ZVJg
         rbc427gqhmClL4aFjF9aG35vfshw7UoTD+7I9VQnS/WlbWsj3C8he5hO9D3ENyhBblul
         aqXr0lhVZZv1clVIGOb/81UWCzITE84TvNd8rhqt60O6H/aYGUBHLtlIlMtqz8HqMhgr
         kTAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=N2Pv+wTeSiRot3lxUDVuNXftedy10rfWbzZ3QpfQCeYe4f4CnP+qb6da0/js7m4abG
         /5iQvC9xBW8Xa28fb1Bg5qb5ltaFKIVg/6s0BJjBM16tKX8PhYiXfXf9XzPLC3gnO4ML
         CI62GprB73pSKHn9PZ9g0g0pcf2y6+10KSG3cGAyOBF0Jk5TTLws3gBOBQYCs2WxuGJF
         2u3P/AkKe4XVEr5brdVP741FS3p5lEMrqeW5ffwqeGVjno4JusNPcgcjGwI2RYxvA4VK
         b73S6s/MIwSWHgS4s8EZmjjWF/+wC0n8h2k//0RscJz6C1w+FE6z8J7vk1e1l1KuS23b
         bILQ==
X-Forwarded-Encrypted: i=1; AL+hErE2rPxiyLFR3WB5GIWEn5/FVHvlTkadoV2Fl6laGGMMhTcJ4RWP0unFbku92UbMtmJxNZ2hnAZdZ5oClA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHL1iEVJa2UL0at1S2Jm7PYKXg5nwhp1oPZl0ELU1N2BEoi5e4P
	04x56ooPX+k+wE2Jilzww5rgBlP9AZaGyhd/bMg8rQHFBzpG2Kba2YnWXuoCopln4X6V0dj88NU
	4w8eIrezj2jzVm3QKKhwxNxXACaA2+i8=
X-Gm-Gg: AZFdTZfKR2XMaq6YYbv0V3K9BrOLHlgrjJvfWLsKJ4vuF5vxJO6vsZRdd40Nix+OUUx
	DGTMwqlVroft4REecG3/PJogOJsObMnhN3vLiu6mr9m2SUnOokH06MeCXVRkXCFfZnm1f8rRlyM
	SVvgfICX/dvHn0Sh7GpzYpxoovY//FX5H9NQIUuZlCIjksBnk6lumbiR+/mFgKY+SVO+H64Vt98
	I4urnbGp/ntrN1osfR/ocypT+r+od5GmfYJqYZvwtmvRzB2tFWXrQGZdI9QzQfDkX3X+sdOC+R7
	YARKywnXCA5jfT5hkCrcFE0emdyuOHFFTk0zEbczyFO1NCLNKQcOeHv7+VBiDwj/L9KzXKHCMj4
	i2J9m7WucKekzHnpZx48rOUuETtsLSwF7v4DtYnpO/cIAjF87cmXW5fljASTQAAMjZ36352GWFw
	6WBZVR4n3iwqa2dGT+dhwR42XQZ2YinWgrw8Vh2FYPueb9s5gPli4hvQjgQYJNso6oy3nJnieXG
	UDK+wUHR5WXz3pdQFHG0qRNcnY/Wad/DemOBy6OMA6aduCD644bbjunOZSKMKU1LS/uapCzCmlN
	x5Q0qTvTdJBJudQKFw==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
