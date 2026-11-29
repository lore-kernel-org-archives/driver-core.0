Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795966814;
	b=oOBwmRJNxTyo0esW6Oek/MaXLqWXjaB9X1T1e7Go30XgdRIsbFORukfFopEH6e4E8liN
	 7H0BeUyOrWXvJyj+fb6XcwkBoClW4geV+t7c8qJKKrUtDKp/VvzYNrE0Hv5JzY2ThBBVm
	 UWSEkCjJPPoVNGgmAYMH43CI/E9yWwPHq39IYrRCAk4T28HMMMl6naZgdG9tF49FcJC/e
	 ITxmIwIiiwBqs8laDqz7g12rzBKFu57WmPbXQe2Ayc5o1hMaoMftW0fMtOAV2MXd6gG0j
	 mz9PINQ2ABHFR2sLiW9g5IJbjPsvflWry+MQ8nWRe0yLbVP6Wthw2ehGCyHtqZrruUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
	b=Q3wjl+fBdai6x4YmlIa1vM4z+zdFB8rYhgBg82EaK4lYAPcv4IOtqX1o6MUbL9T+EGLt
	 ZEOtmFRMnTmDTVwgrRzXKrCXzLY7kuAPk6KtxFOMEM7KPhLLlx2zOSaUSgtMVwqCz4Ohk
	 5vTc1XYKaMbMTYmsGmd3o93jJupIrznMcGL9VG0gFtD1Skmc9Y7/XQM5IKS5U3WGIXECM
	 HXvbCnHFKrlgObhEKSEAhUw0lAU7ndK6giMyDyye+ewlCyaj7mr5yAu3tz0IyFc+HitQJ
	 a5CM6otrSjJvY1E+LuSvsuZTcZogGenjOf+i/xdl7wsoY0TgkPRnMyOqaDoNYr+U/jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YnLpOIi/";
	arc=fail smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A243606A323
	for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A243606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnLpOIi/
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c10dc41270so9977980e87.2
        for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966812; cv=none;
        d=google.com; s=arc-20260327;
        b=G77n2O3yx0VjmqrypKykZzEt7dTHCPAd8qaxlhwOrXQ7Y4FaUQa+P4bqBCf21ZzuLP
         NO86Aa2VwWQsm5raRcxud71KiJkJprYJHkZ+WB3FRnG9pS1pdCnPGYRDXRPkE0nV1to2
         Pe9jL8kuP01mosHWC3GhfvMaBgzFNDVTZE8cGdkHS/v3sulV7iYXMbJkR51tDsLtwFCC
         bg1vFrdFPHORvunDRtF+HkaoAODRSGs3eEpliS1y9z0yQwbQPSY3dkLVhCrTznxjWFBs
         MaZZrZDg1143cIUGPH4qtdaKqo0hAsZZfQrRqlEddM5uv+SfPWtPN/P6yFSoXY9EFHwN
         HoeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        fh=kTQtrawx4JWC1G8K4jv+Ej1GZnEe01Tj7Nh8NtVuykA=;
        b=OZLEkfhJpmGn+RyFfm6M4QlU1gU6GuIPKYbTJN1DZCzCwCQQZ7hJD0ZOlrdTV2pvZ6
         5siYVNt8vCMiP3pZPBjVf5V8qjGOl3E0pAL257MB19IQv2u5J/NZNaw4sLtVeradHyVF
         yw9Ce3EDlF9ciOH7n/liU9TOyV2YFiX3o3YZTaOHDlbyKMVAU+HjMuay+YPi5LuBJdb0
         yGb4ftE2E5wYCnGr0s4k1TYRc3oosobwsblsp5TNSpoma2DGKgxdeiZ12rD7YCuoIUkX
         SS+OduKMrZ0nsnHNdhMSpe52TVIs21C1mAQbj7WkWKJbAWHsqEiAXspmSyrVk7Ko3zLC
         92Jw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966812; x=1796571612; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=YnLpOIi/PNJvVR8rIlrSDCUsMS/25kZBVqV7o6YvorrR92btia5blWGMpMqnzqpcWE
         U8aWz8ua8xubzm9/tBJ1s+O+Yl03TfGAT4QjVtupIZY7O8jDrHVcRC1FUaTo6xSYCOtp
         ViCPrZ8BetwDe7DOMn09khUpyloDog8KdYxFJpQT8bEUGkPqlud248cGE/RTUYyvnzg2
         ekcO3FmXmOtUGi41a9eQYK70HCfx5XrNQlR2IBev4Q6g3ar3+zrPKbMLY2UPulSL3YbA
         Tk8S0ueQ2TtUN/gipfhqACFP/24/jXvM9EMtj+WcnNYxxZAO+8AaWVZHBBGrjUnYOIA1
         Xy+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966812; x=1796571612;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=1oGbvua0ftMaa7sfeV09do/ierA6La0eluWEVIa9qTqD4rl2RsvzLTkraX9n3v7OY8
         pgTtRfFyZ2+cq9mqZ3BUvkIC4LgsPvQJc++KAGQGrSEQAkLnQBHg/LIL5UGGdNf77XN1
         vF7V94eRkd2hhZoTg4B75B2FUjqgo26ePDVu2eHR++9ptBwTaZ5vg7+jvAk8Y2fHgoqG
         +RalVr5kKEVxM8iugdk5xAx/xskornyoN2NKtj+RhQlbmDHh/kjAcUSEtJj6a1Ki/bQa
         GWm2Kc8y4G/k92s2Xj5woJ+TrajiRs6UJ6RTRw0AzowZIqdo+rGmTkiVsTT2ihwICEwI
         f+8A==
X-Forwarded-Encrypted: i=1; AL+hErHHXoHiL6dapvjw1eliS8t4GKcRzOixgr8R5z9k85mRIGUaIvxttyylW22gVQWv/7mzSIFzCN+4Es5Clg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+od9geasQiyyjLomVQ7N2ERkbxtVE2GtoES1WH2AcvJvKvzyXR
	lQB1tnsTEyzebRP/mWzeSFDF532LZKOFhMvD5j1j2VynjW1tjYhm8nDmwPdt2RCpvvUHJsmHZsr
	Su6Ni0UjdAzTGRs4z72AOLYOU0C479xs=
X-Gm-Gg: AZFdTZc88MVT4Ox+B2TFeL9JfYfhAaF05wt7h5RNcu/ANk2A8V6f0LteacYAkKe9xAg
	i3jiW0/vX0ed7eVKKmNokh7OlqmuHAsFW8tEgSWHhKqL7hOIWIU+7Gyxc+F7JSOqAvLpytWnIHs
	Z+DQsZBzTums6GaGXKK5YY7gQPy9OND5crRemy6aUG1Krs08tGNhlzsAysPKk6jx/MxHxNab30D
	o8x5JZHQSPsEJnR99tFAygv+7nl1ocGUPp3EXG5RH/Njcb1S2V1Ed7ZC3jg/m/zeqbaN2n8THhp
	WrpeLhuRaNiH6SZChdjXfB1FAlX+XELsDxVDTrtjcpJhWgGRGYjDSFicGP7SGPp/XhjOZKdzwsb
	dKidGJ/V/sg6XrAt2/VAC/1Miw74IgDYa7yPGzxg=
X-Received: by 2002:a05:6512:3da5:b0:5ba:3fbc:272d with SMTP id
 2adb3069b0e04-5c1bc7d651fmr8765916e87.33.1795966811993; Sun, 29 Nov 2026
 07:40:11 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <20261128235858.39e8e5f6@jic23-hlaptop>
In-Reply-To: <20261128235858.39e8e5f6@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 29 Nov 2026 22:40:00 +0700
X-Gm-Features: Aa3M54pzSeN5nM5KeBLPKa-AMsmJPMHC_gN7W7JI7OUfQLL7k80ZVyN7LKllOYw
Message-ID: <CAO26r3T-2uY8QoxucKTPaFz75-Un1968+QR66zGZCXsOcfYDxg@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Alice Ryhl <aliceryhl@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, 
	linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 06:59, Jonathan Cameron <jic23@kernel.org> wrote:
>
> > This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
> > position sensor. It also adds fallible I/O, SMBus access, and the IIO
> > abstractions needed by the driver. The driver exposes raw angle and scale
> > through IIO sysfs.
> >
> > Feedback on the I2C and IIO lifetimes, locking, and device teardown would
> > be appreciated.
> >
> > The Region-based view models byte-addressed registers and is not a
> > general model for command-indexed 16-bit registers. The standalone
> > word-read helpers accept any SMBus command byte.
> >
> > The current interface is intentionally limited while a Rust regmap
> > abstraction is unavailable. Feedback on whether this is an appropriate
> > interim approach, or whether the work should wait for regmap, would be
> > appreciated.
>
> Do we have any like timescale on regmap support?
>
> Long term I think things should go that way simply to avoid duplication.
> Given the rust bindings we have here are very strongly assuming a register
> interface regmap should in most cases probably replaces these.
>
> The irony is that I'd be much happier seeing an i2c only binding if it
> was for the many i2c devices that don't present a simple register interface.
>
> Note though that this stuff is effectively internal to the kernel so
> I wouldn't mind going forward with I2C register interface now and
> then flipping over to regmap and deprecating the I2C register interface
> later.
>

Hi Jonathan,

Thanks for allowing the interim I2C register interface for now. I agree
that regmap is the right direction long term, and I'm happy to migrate
AS5600 once Rust regmap support is available. I'll link this discussion
in the v8 cover letter as well.

Thanks,
Coirul

> Jonathan
