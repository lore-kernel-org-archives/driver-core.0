Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245047;
	b=mgti5uba9mfFqoy/C/VDQGsz5Q9NS2VaApkAClqt94T2nasb7R/pKhoCQ2KDT/0eda/5
	 xlSLQI0DR2NCY3zgzR5guzIylZjQSPmTaIX9FwnaDlIYkJqyHSuuAhvfjRvz6klzudrH1
	 DkREYhFffevBkQSPFwCW9aUVVS2q895m+m+QsTJeSeAqpI+qx6wzgoio6dO6TlwLe430I
	 g3MYCYQyTZsVY/8oYV8ON9f0MvZ3LjZ/EI1jWhlbc4otowpVXF1AiVcNqs9CpqUn3Y2WU
	 JjsAXdvs27wdM1GZE7ERb4Br9H37DhrwgZN38InzL7RSWxZIQZpJzDVIzc1vgcY5u4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245047;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1SILex8bPLLFyUnQW/6XzIQjvpd32W8dDwY8lY08D88=;
	b=fJYWDkGkaIsv/rdFIdi/4NOPd1TuIDOwkVyiW8/nRuRmfyO0SHr/34Xrufdb02AlMq2C
	 hm6CwkrThnboNA878z+Zr9dVWwYPzTbqHKZdNA09WnWD/G+067StkP9d0A5WAEZ+LOcPP
	 5lmXTZOWihZz1NjK9Lxv9dTfKgdNBdRIICIX6r0k0/lCsabP+578BCGdKazMhTW+FWYWy
	 CA3tr8t3qKgcBCGf+No+o6MKQR3RNUVLK4sCGHCjIOq15fmQESfjkUnTjuggRDkiRuPb1
	 u+QXz30yCWLSILcQCJzfGN5vQ5l5qIhonaxt0IByekW36vVGQs4+95rv9daGDdiqkPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hof/nqFm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA041606A330
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 20:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hof/nqFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E401F00925
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 20:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245047;
	bh=1SILex8bPLLFyUnQW/6XzIQjvpd32W8dDwY8lY08D88=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hof/nqFmFjY2la4LTUd+TbGovSXkrhVfUVHqq28IQyh8IQZS0+v8Fm01VNSv92Txd
	 esSrapTpBqxhIDa8rXIOdwuq1StnO81AW6bDxzAJ6H+lwiX2m01NPYkq2LwrH7lydZ
	 mF58vUNx0S3joSZHY4a8dhiku+bGwayxwNBgT8djMmrjTr6BPcvbhwnxwIsgKg19ML
	 l7ewMlLro6tP6+7ysM2QOwAroliqyfM7i5XwlcQXqxjfoERjihrvsXERwfnwyU4T2X
	 BfG84E5xK6CE45uWHWRhUUMVcFSNWKbRxp3edRlERCnU/9QAnB8DfzznM0GmXnhPDk
	 JwLH34HU6RIZg==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae85add512so116233571fa.0
        for <driver-core@lists.linux.dev>; Wed, 02 Dec 2026 12:57:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGP8yd7WqV6Duhc7rVp+z2gcSRXWkbGeBL6WZsDG7hXcBYddxKmjrei4gPIHefpjzl/eeqXcZAlEhbkKA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+t0aR45bVTrr+NkJ7uCgVNH0dKnULPhuVU3tvJJ31gOScPlS9R
	UtO8E1JWBC7RXgmMJvCJyVgTC5noRFwHdqySTB5HL3QiomRJkyAhxXcFGaO3Cb5fzmyTGZdB6LQ
	sx6KMcPJwVJtg79/L2v/yzRC/UNnT+wU=
X-Received: by 2002:a05:6512:1189:b0:5c0:465:3fb2 with SMTP id
 2adb3069b0e04-5c1bc691013mr11138019e87.3.1796245045562; Wed, 02 Dec 2026
 12:57:25 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com> <20261128232509.3175087-1-ragaprasanth@gmail.com>
In-Reply-To: <20261128232509.3175087-1-ragaprasanth@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 21:57:13 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hTyimDcuAjesKULt-fp4Z-fb4bC5fQoVNmA_wrfF8PKw@mail.gmail.com>
X-Gm-Features: Aa3M54rktqxJPK21gtFVcBkechLX8jl6JEGKVbAVAWURQqlgs4s2b55qR9Pk-_Y
Message-ID: <CAJZ5v0hTyimDcuAjesKULt-fp4Z-fb4bC5fQoVNmA_wrfF8PKw@mail.gmail.com>
Subject: Re: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
To: Prasanth R <ragaprasanth@gmail.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Support Opensource <support.opensource@diasemi.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Paul Cercueil <paul@crapouillou.net>, 
	Frank Li <Frank.Li@nxp.com>, Marco Felsch <m.felsch@pengutronix.de>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:25=E2=80=AFAM Prasanth R <ragaprasanth@gmail.com=
> wrote:
>
> A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
> dev_pm_set_dedicated_wake_irq() stays attached to the device after the
> driver is unbound, unless the driver or its bus clears it. Many drivers
> don't, and unlike the I2C core, the platform and SPI buses don't either.
> When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
> already initialized" and returns -EEXIST. The same happens when probe
> fails after setting the wake IRQ, for example with -EPROBE_DEFER.
>
> Mark a wake IRQ that is set while a driver is bound, and clear it in
> device_unbind_cleanup(), which runs on unbind and after a failed probe.
> Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
> device is registered, stay in place.
>
> Drivers and buses that already clear the wake IRQ, directly or with
> devm_pm_set_wake_irq(), are not affected: it is gone by then.
>
> Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
> unbound and bound again through sysfs without changes to the drivers.
>
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo=
.co.jp
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>

Applied a 7.5 material with one non-essential change below.

> ---
> Dmitry suggested doing this in the driver core instead of in each
> driver [1].
>
> - It fixes rebinding of the platform and SPI drivers in [1], for
>   example rtc-snvs and snvs_pwrkey, which I tested.
> - Only wake IRQs set while a driver is bound are cleared. The PCI
>   WAKE# IRQ, set in pci_device_add(), is kept.
> - I checked all 64 callers of the wake IRQ setters. None sets a wake
>   IRQ on another device that has its own driver.
> - Wakeup sources from device_init_wakeup() are not changed. Drivers
>   that check its return value, like rtc-atcrtc100, still need
>   devm_device_init_wakeup() to bind again.
>
> I'm holding v2 of [1] until this is decided.
>
> [1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.c=
o.jp
>
> I used an AI assistant (Claude) to find this and write the change.
>
>  drivers/base/dd.c            |  1 +
>  drivers/base/power/power.h   |  3 +++
>  drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
>  3 files changed, 25 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 521232519..06ebe7ee8 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
>         if (dev->driver->p_cb.post_unbind_rust)
>                 dev->driver->p_cb.post_unbind_rust(dev);
>         devres_release_all(dev);
> +       dev_pm_clear_driver_wake_irq(dev);
>         arch_teardown_dma_ops(dev);
>         kfree(dev->dma_range_map);
>         dev->dma_range_map =3D NULL;
> diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
> index 8823aceea..e8b7611ec 100644
> --- a/drivers/base/power/power.h
> +++ b/drivers/base/power/power.h
> @@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
>                                          WAKE_IRQ_DEDICATED_MANAGED | \
>                                          WAKE_IRQ_DEDICATED_REVERSE)
>  #define WAKE_IRQ_DEDICATED_ENABLED     BIT(3)
> +#define WAKE_IRQ_DRIVER_BOUND          BIT(4)

I've renamed this new flag to WAKE_IRQ_CLEAR_ON_UNBIND.

Thanks!

>
>  struct wake_irq {
>         struct device *dev;
> @@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device =
*dev,
>                                          bool can_change_status);
>  extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_=
disable);
>  extern void dev_pm_enable_wake_irq_complete(struct device *dev);
> +void dev_pm_clear_driver_wake_irq(struct device *dev);
>
>  #ifdef CONFIG_PM_SLEEP
>
> @@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device =
*dev)
>  static inline void pm_runtime_init(struct device *dev) {}
>  static inline void pm_runtime_reinit(struct device *dev) {}
>  static inline void pm_runtime_remove(struct device *dev) {}
> +static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
>
>  static inline int dpm_sysfs_add(struct device *dev) { return 0; }
>  static inline void dpm_sysfs_remove(struct device *dev) {}
> diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
> index ad23f0fa5..6280c007c 100644
> --- a/drivers/base/power/wakeirq.c
> +++ b/drivers/base/power/wakeirq.c
> @@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, =
struct wake_irq *wirq)
>                 return -EEXIST;
>         }
>
> +       /* The driver core clears this wake IRQ when the driver goes away=
 */
> +       if (dev->driver)
> +               wirq->status |=3D WAKE_IRQ_DRIVER_BOUND;
> +
>         dev->power.wakeirq =3D wirq;
>         device_wakeup_attach_irq(dev, wirq);
>
> @@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
>
> +/**
> + * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver wa=
s bound
> + * @dev: Device entry
> + *
> + * Called by the driver core after a driver is unbound or fails to probe=
.
> + * Wake IRQs set up without a driver, for example by the bus when the de=
vice
> + * is registered, stay in place.
> + */
> +void dev_pm_clear_driver_wake_irq(struct device *dev)
> +{
> +       struct wake_irq *wirq =3D dev->power.wakeirq;
> +
> +       if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
> +               dev_pm_clear_wake_irq(dev);
> +}
> +
>  static void devm_pm_clear_wake_irq(void *dev)
>  {
>         dev_pm_clear_wake_irq(dev);
> @@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct dev=
ice *dev, int irq, unsigned
>         if (err)
>                 goto err_free_irq;
>
> -       wirq->status =3D WAKE_IRQ_DEDICATED_ALLOCATED | flag;
> +       wirq->status |=3D WAKE_IRQ_DEDICATED_ALLOCATED | flag;
>
>         return err;
>
> --
> 2.43.0
>
>
