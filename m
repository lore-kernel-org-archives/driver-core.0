Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369965;
	b=EcYGALVxf9HJC+4PdBGj05k5HhYLA0JIpYosfxHyCmHdRTDPRaaX9m7akKuIoXR7OHvU
	 ToES/yVJNdLzM9r73+NL9db+YRnlt2LNqBemxJs3iie9eg3aOTzFi5istQZo4jKF4Um+F
	 15TEG2gVrmfpWgQtvHIIlxoNvN2BL7kL/PMpEVkI7d7xoK4b/SBzA5rNTgI/YMXS1xHct
	 RS3+Nd6N9UPmKCD2Buu7lVBdH4o8T9sH74sAWKlGY66Kzs7eVD3racHzXWi9yZZ6+c5mK
	 hQZ8kmeHRtvZQiE5LPVC+17a9Nd3fcc7uHEiY2XBalUiaaTHa2QFskJSpXhrSsdV4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369965;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5Y9rnHahapqeXytgd75tFY/ImRHr8YeFOFIUu8q1AKc=;
	b=dWfezIQcPFguKKJxcXV3m8FbenUk+Fgbipofl0150MVpzkHOHZ4wl3wLiV+CpB6fW5wI
	 /dayYz839AvqI6nd2gM7pIl+pdUHhYwzy6BkmCjOheUab6TivY/l9iN+IQY6klhjOEwEX
	 y7YKcGOqqtTucNljT9+UtnoMDfzxKO1p9ftgzbt133wpMQsByua17ozU7/ykT8MT9YGRP
	 f7S3eWQUlE50PS/u1cMq8wzyLlHNZ4WmM7+TZxon1AGaqzv1wAQSz8w4r2Czrl0697MUY
	 /cG3Z37NjAAPJfy7FrLIeWX1eP9JMaHSozd+fELwZmqATLSegIvhjS1tZecuuhpmOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmp8DYd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F52606A322
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 07:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmp8DYd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502B51F00937
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 07:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369965;
	bh=5Y9rnHahapqeXytgd75tFY/ImRHr8YeFOFIUu8q1AKc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cmp8DYd4IT1lfsBZWFC7vit7Gc4k0mrO7zlij4L2W6oh+kDWsN10BB3ntzPImZJXv
	 ERJcXgfeHE+cqYzfu+ljH3b60rnchYXBgpvcZKcOh94GL8xbZ33YonZYmF/RrTbWY1
	 Rv82uuUNrFO/gCHxKMY6wetG1NoftPVWk2nNVGZYCREksBnSWvL8l8NgMkzELCK0TX
	 E3Fgfq5CqAQmbZWuXrVJ/QsyihyY/iC780UeT3T1feJBtgjFYRa+tMMazapOTXUEeH
	 PTUyIyteV+980bv4vVUPctMMr5Z3xdb/w6icxUgGNFDUf/MExN+cBl0dyVi42gg0ps
	 7crq2iqqBvdHA==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso664433a12.1
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 23:39:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGo7Kkth2YunLWz5CamTQzZs8hCzAJRso64uzemPEjtr5kwfK72iwIHYo7JcsAoxUW5x89MiByvmGmag==@lists.linux.dev
X-Gm-Message-State: APuU4Z8CmMOHCdTRtYOizUOsSCaMi3h0Vd5ZcbJA4wL2ZSFGMXeS5Bcm
	SZmCRjnOlggIFTsUiIF1sPdyh6iUTdRH9uxhbEmix81JTDQal2eBybfZGXP2Oidy+fQ7F7S81wX
	3VRl6NSN1qVZ3vx/8ejfClsw1qmAxRWU=
X-Received: by 2002:a05:6402:1ec8:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cd66mr601674a12.27.1796369964135; Thu, 03 Dec 2026
 23:39:24 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Saravana Kannan <saravanak@kernel.org>
Date: Thu, 3 Dec 2026 23:39:12 -0800
X-Gmail-Original-Message-ID: <CACRMN=d7x2jO28Z+96jxtNkB_MGA2-76=C+XUPDi=X3zJhJvJA@mail.gmail.com>
X-Gm-Features: Aa3M54q9qqImRXPdO6jA6_E32YAFimJ5AZrSLN9k4_puGJqnYoHfZcv3IQ8yJF0
Message-ID: <CACRMN=d7x2jO28Z+96jxtNkB_MGA2-76=C+XUPDi=X3zJhJvJA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:04=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improv=
e
> the situation by printing the name and the unit address for the supplier'=
s
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> ---
>  drivers/base/core.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 44f79f427b6b..4737a6b2de86 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device=
 *dev, void *data)
>                 return 0;
>
>         if (fw_devlink_sync_state =3D=3D FW_DEVLINK_SYNC_STATE_STRICT) {
> -               dev_info(sup, "sync_state() pending due to %s\n",
> -                        dev_name(link->consumer));
> +               if (sup->of_node)
> +                       pr_info("%pOFP: sync_state() pending due to %s\n"=
,
> +                               sup->of_node, dev_name(link->consumer));

Can you please check for fwnode instead and use the corresponding %p
printk format?

Once that's fixed:
Reviewed-by: Saravana Kannan <saravanak@kernel.org>

Thanks,
Saravana


> +               else
> +                       dev_info(sup, "sync_state() pending due to %s\n",
> +                                dev_name(link->consumer));
>                 return 0;
>         }
>
> --
> 2.43.0
>
