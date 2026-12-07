Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660205;
	b=m3q0ESUV8U0FKyq5Qj+7uaQNTnqR2+kSUC3OOXbUXpyOwj9gz0NBvAbcYqQ0o2tIc35K
	 kRcQuSTldiinaeTCQTR0FOEKrHa61sOG3TeMMiPcv3HTpCEuaFwWE9+r1ZaPJ67EABlsf
	 vCY7fFy8c6SXFn25WBK0wWs5UxCtCG3MMvLoE4iZzugv8NAMoYJU7LD8i/kfL4PMu0Frp
	 BBb0kCxmx/W8knUE179/czLikLKqbmEzda58ROT4Fr3yzmfoH07yZ04Gvnza+OkiYZRhq
	 XN0seXOtJPoZY6tI6M12z+BXJn8bztqedZtoQFxgb0if/b6cWMwigJRhfiiPXs8tKkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
	b=TXsIUdcmdTRqpx6bpy0l8+7MtybWbbqlk6KOvfZE+rH1eKgK8IEtxzjXTeQbyiaPLLot
	 DkDf3K6F0Veon4z/To1pJzSqtPO1hjMO7nOVk/u5aLHQ1PBcB1FCtzID9UEwnN+KSHwcp
	 skod7LDMLQZlMnIRWqJ9uur8b/MC8ZTmbOYqbDvy7C6x+acRYNWU5tdpo8hfbCjYnFDq9
	 PqzvoVxg/2hh292vmswwnxLHdd/2kfrctZwiPrnNw+xUTQ9vA7Hs3WwXAbCL25gn6hPzr
	 QVgerPeozMIQ56qMNrMD55V9P7VrqXY8wBzb8SFMuRqFiDtJu7Vfkm7qRxUcePrvBlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAOq8BX6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7268606A681
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 16:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7268606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAOq8BX6
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so30639101fa.2
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 08:16:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660203; cv=none;
        d=google.com; s=arc-20260327;
        b=PknexHcqaaVhUYlbuGXGp/mML3BjRmii7LUwB/BRE/PCj4kWybuZKqGzrNuQKqFYWB
         QFWlJCsbutsyB1VUo88E4nNB68WRV4+nDqHKi7vziEtnY+SkKk5MIqXg3EIAL31Jymks
         N9itJc3FFom9qfEfdJirur8TwKzBrIwiGcPzSm6FJOkyCMWoFNd4N/B73MDU5uyEM9gl
         ASfOvXu92qn3J4XptesD7dUvt/hQtM2LVaK6rG0DEsgPYt58OW9iJwvpY+6tldx7h8IX
         +NHMMH2yyvJCCTo92VQGf6OBLN/ZbEzUsNEltZZn3TWqAytkD2D4a9wBh5MovTeEUXy+
         wtpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        fh=CQAnlilO8zyYwGSr2eR+8pEwLmaP4L+2HrpJuMB/JiQ=;
        b=ZhPIUYWqgyXQ6pHLyJG9M96BHDMsXjqiFeHvrgMPDaTiY6CzWQMAR6XWeiyQFM5Pew
         x+xI47L+FOCYxk4E93tGiOVhv9sqaIT7WYqZniOkEtOKZ6ETUla4v133jepr6lrgyD9V
         Rp/Aao1gzbIKm4hJoRSc4gOjYpvwA85HIe8nWTuhtMfFGVhVaU0nABbb/lZgneNsSQ6Y
         Oq9+HFHPn82U4XFskssCCWIvfg/UbiBIyFQRY5qXCU6cGsQ0tqOS5rzvlYnMoxVHcc9m
         szuOI2fKnWzCY7UbG/1C2x94YLf+XHixa8gEhMshkxG3LgQpkui2KLX8qdwFO0oPR4Mf
         kqgw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660203; x=1797265003; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=YAOq8BX6aXeFiSXPNIUIm+kh3vJ9+DtI/NOYG7UQaPZHOQ5MRtzQ7zgTaIy9qbf1Bv
         nYuM3dUp0Glj4N4YBB0aOZGipsTv4Dt+zC8fJpfMIg23O8n+DfvvOeyz0WXzD4uS08XN
         oaappr3MPnhVF590x1Q295w5PUGQcMqSe87NzV5jG0u0Fg4fGdIJ3oFZD2tv5rsUq7mo
         G3JLjhrf/yosFHtk/weAN0AT2KF8TNO3rqh5uIfPLDd1LUWh4MwuJU2DAe0v5qn/2h/w
         e2wgxSnzctquWN0uh+mxlyH0eS3AJ3m4MFKhI1uQAB/iAutwUJ8C5huxHY9fi0Nn0kRh
         EosA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660203; x=1797265003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=02/lmliy1BdbUXzMG2tLBUUMXAscg0ntyPzyaMVM3QrH7tfH60URU0xaDgrzpt0fv2
         xCn3xgJR+X1juIUSKpBPtBHkYe7PbE+S7L/Xg+CEJ3XFbHeE7OusRDVzOLJVvEt2ACJl
         Q6tD9AEiLfA5lOOX7yWjhbXgViS2xJ3REdlw06tD3kLzQzpg4AdZnV2pV7G+jYTFrogK
         kyIvbDQHJcXD8ksiHV9mK1hCr82OEB96Y8BHV27E1sIHmQua402Y6k6JDfL87JnUupxr
         PhSgoOcMs1JxPIMsbQ2g+Kr7kmdDfFDV4GDGriNP3QHB0okyMk7P8fgjoHp031p/vLgd
         K6Sg==
X-Forwarded-Encrypted: i=1; AL+hErEouESmVKQqOx9rKUjuaFDQe6CrpZwvGRB4fitICahtjJxipNjZ8Ed8KwIjLvGAuKflAfLUcERZLydTlQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFovgSx6G6to1k0yAAol8CXtqq4Maqbvh6U/nSGYa44yY7MK4Q
	qsUbd250lk/pXLclNBnFrzEzb3PIFgcWlvsRz1yGFQ9dWbg339TL6UDo+/wOwGUKKRu1FQqxmvb
	cqK1797xBvmyPbktvYdOm9LYS4NdqO4A=
X-Gm-Gg: AZFdTZenfdQ6ycFCPij02cUT9RQQI7ws1eki6dukIT3yJJXoSNVJ6AIPxwaU8+y4xp7
	kGb0M1+ATp2R+rKP459V78GbuSkDeD/qWdsUvBW97WyAiRCqqh9Oc1HC2mypvVProWBeH4o3G2y
	iA8UWcbA0fThcZ1BZQvmKie/sSr3Ea2GIYvqt1icQOKWFj6rl5fCQQRGUI7qCr9SGxswlTVZlWz
	vny/k8L3V9W0wIt9uP2F4kROaCRIu6/Lx9r8LP4nUJZHPQ1GDPnn+4kDBv3pdDoQjc+qwToN1k6
	zXoJuQWCPAvUX2NOMtstZA7ulAKGFgOkbikXTTUhwkB4mlKURMSQJiKrBG9sXkfwsee/ahOx6H9
	5DZIWAAyZP4aSXmTONBJ2ppSs1WDXkc/A7Jo=
X-Received: by 2002:a05:6512:3a8d:b0:5c1:4bbc:45cf with SMTP id
 2adb3069b0e04-5c3861bb0bfmr3301803e87.48.1796660202657; Mon, 07 Dec 2026
 08:16:42 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-5-muchamadcoirulanwar@gmail.com> <axFMTvsIz1CbQJuF@ashevche-desk.local>
In-Reply-To: <axFMTvsIz1CbQJuF@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:16:30 +0700
X-Gm-Features: Aa3M54r-G3qvALLhVH8hVYVpV8fCcimwwR3Jyfv97iKtlSFRB9RFhw6ok8Ezv34
Message-ID: <CAO26r3S2PP1kHS53no18A3vOfBbQ4oVgMUwTqzgDzvi1fUA9uA@mail.gmail.com>
Subject: Re: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy, thanks for the review.

On Thu, 3 Dec 2026 at 18:02, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > Suggested-by: Shuai Liu <847807867@qq.com>
> > Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
> > Link: https://lore.kernel.org/all/179286358623.55649.5397316745104390556@linux.dev/
>
> Again, do not put unreferred Link tags.

Sure, I'll fix how I write Link tags in v9.


> > +     tristate "ams AS5600 magnetic rotary position sensor"
>
> Make this line to be the same or very similar to the top comment in the file.
> (or other way around)
>
> > +//! Driver for ams AS5600 12-bit magnetic rotary position sensor.
>
> > +    description: "I2C Driver for ams OSRAM AS5600 Magnetic Rotary Position Sensor",
>
> Same for these.

I'll clean up and align the Kconfig and driver descriptions in
v9.


> > +     depends on IIO=y && I2C=y && RUST
>
> Huh?!

I followed the `i2c.rs` pattern of gating on `=y`, even though `iio.rs`
currently has no non-generic methods that trigger `vmlinux` linkage and
could still work with `=m`.

In v9, I won't force `IIO=y` and will allow modular `IIO` again like in
v6 (while keeping `I2C=y`, since `i2c.rs` still requires it).


> > +     help
> > +       Support for the ams OSRAM AS5600 12-bit magnetic rotary
> > +       position sensor. Provides in_angl_raw (0-4095) and
> > +       in_angl_scale (radians per LSB) via sysfs.
>
> Unneeded details, what we need is something like top level parameters (12-bit,
> for example, that's already mentioned). Sysfs and related Linux kernel pieces
> are usually not being interested to the users here.

Ack, I'll drop the sysfs details and keep the help text focused on the
top-level sensor parameters in v9.


> > +       To compile this driver as a module, choose M here: the
> > +       module will be called as5600.
>
> ...
>
> > +            // Scale factor: radians per LSB = 2*pi / 4096 ~= 0.001533981
> > +            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, 1533981)),
>
> Please try to provide calculations based on the proper constants,
> use PI constant (for now open coded) with desired precision and
> shift it right by log2(2048). I believe you want 9-sign (yes,
> 9 in the fraction part) PI == 3141592654 (or ...53 if mentioned
> in the datasheet).

Ack, I'll try using that 9-fractional-digit PI constant (`u32` should be
sufficient for nano precision) in v9.

Thanks,
Coirul
