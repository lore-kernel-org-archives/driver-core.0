Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798915003;
	b=EfMiM8Kf8nU7udB77n9xIrrp/3aViV+cqa657wbs5/RwhOctZ9lpq4XuTG6ZEPseHysr
	 ukQpndh258H8GuTWNGc9R1c5oBUwg1AZj7paQHbWfvLF5pQCu3ujMeQEdQWIuPd5/bjHq
	 FyiGEHuJmpGkA0r+ecTtmuP8eUjLNTfAnuNTzZAyq6oiim+5woBTV6xXZGtMoeiy9jIFx
	 q8PlJAIK0ErMjckTh2TudEI8g2vYgTOJ48kN6x1q7KlU504zD12hHyy0MVj1LFhP5y9/u
	 7fdlOni7QC28XIMVcIvTKcBgoB6IoepZmWvgmBxYF7iGqhyZVLX+R3RtW86ZePwfYDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798915003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
	b=5mJPSw2XIEl58RJt7g2JjArkxrmE8/ItcPFHNacEXwx66HeqFHO+ljM+bjBHfiYK7ibp
	 KHlQejHk1XlJkox97fn40dXiQ0QFMvFG68gfufjPMQJWCe4IC5RJqP8FUf8eAh8uyys1j
	 taQ6O3JJ8+DG0pV+L9IW6PvSeuHbWYvY1geBNVt6q6Ts/zbLou9JhMVAuW2vcxFgR3zww
	 +2j2Qn6MnDDrptdive+ry1ayOMppsfc95M/zCw5ZYBjacMpPZZOWl8/5W7F4bSwTnL76r
	 l1ovwyuyjHkCD9B2WyYI638s5uGi7m9C070JAA6EAS+WolbMNtrtuoHIIffr/pna+zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZyBGAnT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A42606A684
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 18:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A42606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZyBGAnT
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8ef564b45so76502637b3.3
        for <driver-core@lists.linux.dev>; Sat, 02 Jan 2027 10:36:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798915002; cv=none;
        d=google.com; s=arc-20260327;
        b=jSTxcHxZBulKDQ9UnX8BwjucxHhQ2kUkAM5k+Nn8J/HGiw8OOOq3fHoZlitBwFnBUh
         CZyKIS3/jCRZSHN6bmZcYqTBOo+oOBFOpzy76IjhpyzH00SWpMRfrnIc2F6VPB08xi6t
         b7dxNZpwvj+cX7dHYagsHtN9PGdKHZMEelr4aagEyj87ogMHtgqxnYyIkChUwDM1QtbZ
         eLQbV98PVQmDA7XHLp7Cuy7C2f7GvNcZSpiKJ21kinEhT6lqofhriEWixcJJ5v8h4WIC
         dLsEYLLSg+aV28l4Unk9fNiynMGve+L+Ib7Bh+qqhp6y2HmiHAjRTUw8zTaw27jYQNK5
         afHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        fh=kW/TM5oEx1+zZc6BPdRSGwqO8VWughLn/arNOoPpR1E=;
        b=EPxxWUQ6PsldhQQvDvcr9PbKoaL0p0NK4gQvP03waZr1bxWnyZL9eVuVuI0DHtftsP
         HHjbZGzGDDsTFDMu1UVn106sqG6sde7rOkCG4Ao89GDGdfnwnC2L298bpTPXRxNefq6y
         N1SudP2x+lGDN7UA2KjlIVXjGOSXhR7w5LH2ow4FaybGBuhHitqOy4YemxqRpN0DCLvD
         75sSht/Aaecfn2kZDb5O6Cg9imu9WQziLMpcjJxsFwxASAWtI0tDapwr5G53zIOX+/9g
         6SmrY4KX5yfOybhLQ32nB9MqnHnNHrvJBeFGRyCAxbj7UDUq0RXF/0FyN5BI9VQvRTWm
         g+5Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798915002; x=1799519802; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        b=cZyBGAnTCZqXs791SjpgTDM+WDNgvO7pJd56aK9BmFQdfjenplxHeIFe2EfOFUzVVB
         35OkIGyiXpr7b+eFRIe3EJFKowMCu3L/nmTRM1kiBtEY9txadvkO6CciNtyHLKG8tywf
         tCxjJqdyIOEJECEHPOwQuq13hs0+la3sYDhLvzvJ7Nx787yCxEM92ikaaNkgw8VJtaDC
         ePn6x1ONt+J/qiflsyB69meh+plaMjAW+PrW7/H4/h2AWqnnZ8d9orpN/fiSE0DKz5fs
         E7mqtO0KA1YOV6GQBrfB+8kHQ8Xq83GsImcplV0MLPS0TDDRTmtTw+KB4pCWDOuHHHQ7
         fTsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798915002; x=1799519802;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Z+oBZdFS7aO/IVkAotiFuk7afJdOGwx+EbXvFTZORU=;
        b=V4tkaQ+hyLSEjHZEOhAEXdv4MMKHeZgLyNG/lGOZk6IinJMjeyo6c12ls7X8UTkY70
         EMCwFQ718VDjtVD7s3bsFOgnhJsQZd1ktBt6TlWoxdtcArPvjxlKvXURiIdbj74Aw+u8
         ckS0BqDeEqRuIUyTr2eYNyR4nxWhN01FEVwG0CDfW7LQJ+LKYmzOIyAOyfIKDAl2tq24
         VQWvOwmtE3qpTEfRPCocjUPBF1T0mK00aRUZSctjZJT5wmqdjReS7usIU95v+/uIZfxa
         gvtIwkqtmBeSWKStPfS/DIRnu4w6scVd1QewOrk2qYExFvgO4N7YjJzlk4+JiG4JE4A8
         9Z+g==
X-Forwarded-Encrypted: i=1; AL+hErGouBUmkhHwaL0W/6M7+AplBT1d2uMtprMRCFF4c8HMV8vJr7ndxJeVqGSnsgOQ46Lp6OMtxSWSBNHP4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ0xgBqjvAjwotSMhsnRl2ER7p4ow/Emqpwp43lv1S3ZB59qrT
	rx6xaKL0mtlyLrHdyE0iv4Wm2xabRePlKiUky5rONdkBXspbApGDLkLC2PbbfhOcn9zOTwxVpy5
	sdqa9K80BCCvzXcenwn/UcwT1xlJXvEI=
X-Gm-Gg: AZFdTZcFWGkD8Dxugm9oM0jhJZ+UJ7fAJ0zphPw0aGAIe4Npbn15iVzDm0VLPM9McAE
	ky1FH+H6LMNXLmCFXehH++s1Z5f/xkTzn28OIIteFT4OrKiVEY8YugsJCDiqSaLXvkz9FUrjV6F
	trOCq9NMEZmLPdNDzKfueYFyWSopewPWH4QjZRvo7PuetOjaGgYQZniPRE//cLYc9bFfUC73QgZ
	jka/wddU3pvcvU0MgHD+yk2N7odWeDSbIZSVWvsrHUAz/mMXf9xjNQHOd4hnsFkFjPM+vJnG0XT
	0Hq7VZHub3/4PFfjUkzc73yvqwDPG0ohF/C9zbLuj+0V2BS84r+p31M/FiVKrqCx9mM3Hn3sc58
	h+B2waXchu74bk9Ivw/3l9E1J8lSX5vMtzcwK2Vln/LJGbztQTOMMk5o=
X-Received: by 2002:a05:690e:11cb:b0:67c:cd5:f5aa with SMTP id
 956f58d0204a3-6820eb8fe56mr9590981d50.122.1798915001898; Sat, 02 Jan 2027
 10:36:41 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
 <20261221172358.4635-4-muchamadcoirulanwar@gmail.com> <20261231183309.7008d6ab@jic23-hlaptop>
In-Reply-To: <20261231183309.7008d6ab@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 3 Jan 2027 01:36:30 +0700
X-Gm-Features: Aa3M54oJeVgp_DoEg0H2IHqEep0MnqoaHrs92k8N54H2KnYJdff1r5GD0FGsVw8
Message-ID: <CAO26r3TNz3XL1MUvn=FNUSKRaFXrk8n-mL=hLig0uUzHCYs84A@mail.gmail.com>
Subject: Re: [RFC PATCH v9 3/4] rust: add minimal IIO subsystem abstractions
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Markus Probst <markus.probst@posteo.de>, 
	Bruce Robertson <brucer42@gmail.com>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 1 Jan 2027 at 01:33, Jonathan Cameron <jic23@kernel.org> wrote:
> Anyhow can't see that changing soon so I'll be relying on some tags from
> the Rust community before I merge this.

Understood

> My main comment is I'd like to merge the c header change independently
> as it seems like a good bit of docs improvement.
>
> The other one is an esoteric bit of IIO that I'm not sure matter to
> rust drivers and definitely doesn't matter to I2C ones that aren't
> opting in to DMA safe buffers.
>
> >  IIO CORE KUNIT TESTS
> > diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
> > index 9b63785d5aec..e2ffb2b35126 100644
> > --- a/include/linux/iio/iio.h
> > +++ b/include/linux/iio/iio.h
> > @@ -450,8 +450,10 @@ struct iio_trigger; /* forward declaration */
> >   * @read_raw:                function to request a value from the device.
> >   *                   mask specifies which value. Note 0 means a reading of
> >   *                   the channel in question.  Return value will specify the
> > - *                   type of value returned by the device. val and val2 will
> > - *                   contain the elements making up the returned value.
> > + *                   type of value returned by the device. val and val2
> > + *                   point to writable integer storage valid for the
> > + *                   duration of the callback. The return value determines
> > + *                   which outputs contain meaningful data.
>
> If you end up doing a v10, please pull this out as a separate patch. It is a good
> clarification of what is going on.

Ack, I'll send the iio.h change as a separate patch so you can
merge it independently, as I'll likely need some time to update the
remaining patches for v10.


> > +        // SAFETY: `indio_dev` is non-null and was allocated by
> > +        // `iio_device_alloc` with `priv_size > 0`, so `iio_priv()` returns a
> > +        // non-null pointer to zeroed memory (`kzalloc`) sized for `T`.
> > +        let priv_ptr = unsafe { iio_priv(indio_dev).cast::<T>() };
> > +        if !priv_ptr.is_aligned() {
> > +            // SAFETY: `indio_dev` was allocated by `iio_device_alloc` and `priv_`
> > +            // has not been initialized, so no destructor needs to run.
> > +            unsafe { iio_device_free(indio_dev) };
> > +            return Err(EINVAL);
> > +        }
> > +
> > +        // SAFETY: `priv_ptr` is aligned and points to exclusively owned storage
>
> Perhaps say how it is aligned. Key is it's aligned to ARCH_DMA_MINALIGN.
> Maybe that doesn't matter for how the rust use of buses will occur but it is how
> we deal with embedding DMA safe buffers in there.  I'm going to guess that might
> never be relevant for rust divers but maybe it is?

I'm not sure yet how future Rust IIO drivers will handle
DMA buffers, so noting `IIO_DMA_MINALIGN` here makes sense. I'll update
the SAFETY comment in v10 to:

        // SAFETY: `iio_device_alloc()` aligns `iio_priv()` to
        // `IIO_DMA_MINALIGN` (`MAX(ARCH_DMA_MINALIGN, sizeof(s64))`), and
        // `priv_ptr.is_aligned()` above verifies that it satisfies
        // `align_of::<T>()`. `priv_ptr` points to valid, writable,
        // exclusively owned storage for `T` that remains at a fixed
        // address in the separate IIO allocation until `T` is dropped in
        // place. On initialization failure, the error path only frees the
        // allocation.

Thanks,
Coirul
