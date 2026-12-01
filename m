Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144991;
	b=YGPoAhZEkc/sZtR9NZaB6A4IRdEaveLUvlejukbOv/kMzKbem4i5zR9mHn2+VD5mRMNT
	 qrl0Tz89H8hXv6yO71F2aULTAvOewD5RzPWsTL/M94UfEbB3fht4OoKekSOhKPMOAPVh7
	 RwC++qDBGCPTndOx/+b8vL+Xvf9u/ap0RKKyiBH4WQeWQO+ZQMPjJ4GVUke5oQTKhLrFb
	 6TS8tDvI7SU7p2Kd5N8jzy+nUH+pOAjvdShbKoYHYcQshbCce9NUBPHLecshaS+ZgI71q
	 atXrQxujj2e/pcyH9zunbd6UyPY5adRyKsoBtRymhe12jXmhp3sOUSo+CfwWTO/56QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
	b=ILSuBR/yL7I2YYVQ6i1JQOaNBBKL3wDlcTSNGAPWtg5AaKOBlTr+eOhNu6/ee225AUP6
	 51Ya5dNggvIutPyTUWOth+69e4D2U9qMM69qC/GyI6NJdexg6FyHiJUTCvsC5NuwUnOUI
	 GDr3SogVXBrtLl9d4wVDFdrFobUV7HUZemL77zKCvWTBtLa3bJ7MyAYEAi3rE9tlg8Hje
	 b5qXThVvcJiUXjuXADbh7zOkF6fBtA/BX77ILWRafiAkeqWU6qPzKiwYPUmNBP/t4L3V0
	 IwFvvEt8zjoF7Mz1CjZoH5OXXA7eEWpTNMhgsfQcERxAH0RngfzyxcBG4+TR5xWEfFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="evOSxTM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F12606A327
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F12606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evOSxTM/
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so9888957e87.1
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 09:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144989; cv=none;
        d=google.com; s=arc-20260327;
        b=Px/LyibehvioHC3OcLKYYkO0597vndvfBXWNNHWCNuHBtt1inLvX/x0KQx3sBR3dKn
         L6DaEcXFGK4hK6BISm/7h3kL0aCCxQHX6dTWrQPLrrHua0c9+7fgo9Lio+Z215ahxyQ9
         7zGM/7xJShWdHTMxOxlSMKPNjp9Sds54fOAkmGjIv3OmEvSrpN4QaE60NDqkcpIR6DET
         6GuaFH5p8idwRWwGoa6zrRADurExT3xElPRaDrfO0yPwCi8yPq8FyP4TS9zQVU906+rV
         4ckqUjMLgr/8h8QO3R5ljMuBdNPW5tU2QbQ7QO5+Dz42MOFjYMNS7j7+xPdeqj/79bN7
         Uftw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        fh=6mCJFBSHtYVvLuHPh/bmkm0a24yumvD2zL47dZENB60=;
        b=O6RMIc/gmUvXmhCDfYd6rexmSNiW4gEwLN4b0ZrMU5zxLyHMIC6Ztyg58KInuIJTkh
         ebPKecAAqvrfK0j1emudSk/OOO8PI38GZi3ZXofL+PnxXuhsP7zItxO6+qz1CTSzLtZJ
         L35kWsxzuALiF19mT9crtEuDSZfBtFeRefZIm/LmbaFXZN/QDbjxeOvIpNpjszQbbmb8
         a3HlFd+uzfoFM8QQDPdNgQA0WPmxqrVRLFfZKEVWVp4vtR07d80W7lQFnW1qfj0K1zIx
         PCc9+NSSUMWtotOTqZW8Y6oQ3/QG7VfIEy6jEqIxldKwHs6hwq1+pSSnjXMr4uF+995R
         qvDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144989; x=1796749789; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=evOSxTM/eH87EI8vbAA+gINYE4cW4YbFEpqWH1XLg7xI1UK1MEYppJlbRy57xxkYDo
         3HCh6mLF9EV5TtB+a/RBxrojBkI28SCGsSascqiT4DPAlJQGZx1aYDqhZZvnNIDxOw97
         Mrd6lAMuJs2A84GXS7fa++YeGYIRCFzCPfpiR+bCzDk5HhW7Z5axsql5I9LRU13/bFi/
         z6GV3WO72N6lmep8AeZpsivQzHd40Camn1to2V/9k2uXUQ2Q0jrDxqzwzPbcoRwHF2oK
         ELpkl+0YphE3Wmz5YGR6hG1FLrga5H5z9Koi87UlCx1WW8nC0Zfq3rijvTq1Ur8s6Dvf
         JzXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144989; x=1796749789;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=gULZoMXW9fVFxLYfwTnEZeYABmSAEJek4p4UUyDw7xuwqWg4djZhAh0j/jVetZlyTT
         gXDZPAwgVm9BX+p8lJhdkpaQSgda1w3t6HyMKGFr7CuJ0NF9ewIApIDo7gg4s/4hv1RW
         GrmZK+61DCdACS2PBdxAn7z6wl0A/N9Sl20K2tH/UI+YABmgQeEUjtFkb/t0ks5/bOks
         gdHoCHsLtnxNpsNUC6mDR7N9/xFpIovA1JhQCNWGshfJXw8gbBoo9FwWdFOnIEoIBTRS
         mgKX2fO5TRG/ecoLDvZnbfsXKrMMFAzk//El38jBwKenuoUBurnt48BvnCLakBwm9hOt
         i6OA==
X-Forwarded-Encrypted: i=1; AL+hErFaWMkCmwLyoednMhUlgi0mwfRVm3iC7n8fRQ0RQ3bZeYvHmRjGmPfgCRka73O+xSST7SAaQZw7Ayvavg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9/0gYJ6m4WjCStqzJX7x7CZr03TC+OXw+yutMU5xznFtstq/51
	EO9TsidQWZiBug/fJFQYLX72zpGSE3PHHxrVegrlWdmBTTiOPfP9W7JmHJCovr9xZJuFsX0ofWM
	InvNs5lOgRK4MV2kvRDCCo/+AsIpsc2Q=
X-Gm-Gg: AZFdTZe/T+5ymvatGKQTgxDIsXwHLCf9d5408eoRLBciwH+MpozbTVLYmU3jBouksWs
	HlTB0uZc/aEhd8I41PhK0ivDx6OTz79p7TtRtCDzxlEzopD293ojt0bHquQAESzeUHEFGKbFi38
	3ZFdPCS1kbELSJrb2OodJsQffJFPzN9bEVom0NZ5/GYhIbuTtQ7q5wQ+LjfRWwR43SfRGlyysrR
	QJYv3fQ6oYgjlPBIWzYAEmA+mR1bK0DsMOIIvFSaqfvQxKdNqV89AGVKY3o1JtCmQh75P3N6SJ8
	yHg3U0YlM7GMf/kZ7V9pN0uCCkw7akStwOklWH+DplKe9vsveNwUx6A884VRXEfgB8HRf5zkaVV
	nMq0kcabtWsc+wuJQplNW6lQCH3mjAuxgKz4m
X-Received: by 2002:a05:6512:3054:b0:5c3:4bd9:3910 with SMTP id
 2adb3069b0e04-5c34bd939c7mr3191831e87.44.1796144988778; Tue, 01 Dec 2026
 09:09:48 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
In-Reply-To: <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Wed, 2 Dec 2026 00:09:36 +0700
X-Gm-Features: Aa3M54ou8Jekbr048mk-L1KbZkRTYM1R8WaIZBEMfwKN1Wzl1ieFrKImazr32ek
Message-ID: <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:
>
> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
> >  create mode 100644 drivers/iio/position/as5600.rs
> >  create mode 100644 rust/kernel/iio.rs
>
> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> Would be good for you to get Cc'd on Rust related stuff for IIO.

Hi Joshua,

That sounds interesting, and I am available to maintain the Rust IIO
abstractions and the AS5600 driver, though I am not sure where to add
them in MAINTAINERS.

What do the other IIO maintainers think? Maybe they could give some
guidance on whether these entries should go under the existing IIO entry
or a separate [RUST] section, and whether I should list myself as M: or
R:.

I've also Cc'd you on v8.

Thanks,
Coirul

> Kind regards,
> Joshua Crofts
>
