Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528515;
	b=U8ERzkPcIDrXqThkB27krPzRHuXae9pQ09PGHA79aOGb/O2y3QpoxwSeMu0SeabCuj9p
	 fcPVdEF2J9D2fFQxvtFticF4nCgiy06ZqekMR99dv9KLnyUhPeLng28c7ZKVhRWkem1v5
	 utH4xAzXlgvjBO+TLG5aJNCnMvFNxUpp0YKt7DXUbUIiyQLJchX7IVpWi7VZA6ax31IoZ
	 mHBtcbz6x/zkSpXvADfa+cmpUGlC16PAp6/Tw1TOCWq9lzRIKlUm7lYCT/XqyiZSf90vO
	 B1h6yipm0cEeXYmpHNmAUrJsIf0CsN88UdraBQqtp5XBjgAtaxAP7WViMM77mYouH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528515;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=f8PSCMtTCXDcv9pBtd6/WnpSrPoMK3wCQNW79ft7pVw=;
	b=aNZGRNP90wcGVFYmj3mcJnbybQlwYMRUW9q0ISIztDeSdmZ2npkdYKJLuLEi8Yc5k+8r
	 rZPgnAWocjAT45l43tHZjJqJ7flgw/GU1K4+n6WmHcBmfX8jjC+3MUlalZMw/WIbJsthX
	 dSfHGrBIONXqRJjfkCr3mJFV2RomTxAAYXGkQdQC/69De4Ih8voLeljPaSJXZiqb/BDpD
	 HXq6OIEaqvP3H6GJc2ReVmLQ9lfuown6QEcbGHxFoRqnUecimAkoY21K7QdS0BCR1+qaQ
	 GPwO2htdsj7VUPVqzENzg8B/11vgRPVzF3zha73h+LjK9Y8D3Jnr9vaEZN+Vz5hCfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/pcM2yK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BABE606A31D;
	Thu, 17 Dec 2026 17:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/pcM2yK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51D51F000D9;
	Thu, 17 Dec 2026 17:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528515;
	bh=f8PSCMtTCXDcv9pBtd6/WnpSrPoMK3wCQNW79ft7pVw=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=H/pcM2yKCyOmtg5O7jzM/bb0qEHwUwk4f4c/andpy0k5DdW93MT4q/ePkQBXBPQ2a
	 66o8v+ixdN3JokBHZghl43tEHlzaCBI3MW5/IjCmHoy9ORaHAEibAKAbDdrua0plFs
	 Ahc5UZLVCfdjNSQ1qoe5lP39vK0FuYXREzCZBFG3zeFf3b7yfc7HZVi6cZGdoQ/4AA
	 Zk6FS93Z+TskU8YClAiAzKFOvyY0IYcwbBWcFssrOTYm4cBlktRRReSsdPZpeSGFYQ
	 61e/Y1BRUi4ecR1zxoqA4+QOSKL1BkA8Xg2rUJI2+Cn4z48QpOzL+y+ptbgYwo896z
	 3L53kK0PhCPZg==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 18:28:32 +0100
Message-Id: <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@suse.de>, <driver-core@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
To: "Leon Romanovsky" <leon@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
In-Reply-To: <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>

On Thu Dec 17, 2026 at 4:35 PM CET, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
>
> Manual attachment can race normal probing and removal, releasing another
> probe's resources. Callers cannot always acquire the device mutex under
> subsystem locks.
>
> Add device_driver_attach_unrestricted() with a binding mutex shared by
> attachment, removal and deletion.

I think this rationale is not sufficient and doesn't tell the full story.

Currently, this race causes a NULL pointer dereference; with this patch it
becomes a deadlock, which will go unnoticed because we have to use
lockdep_set_novalidate_class() unfortunately.

So, ideally we should land this patch together with the converted users, as=
 it
is a bit odd to convert a crash into a silent deadlock for one major releas=
e
before actually fixing it.

Besides that, this should also mention that this is not only introduced to =
fix
this race, but also as a prerequisite of the device trust feature, especial=
ly
since the device_driver_attach_unrestricted() name ties back to it.

> This compatibility API must not be used in any new code: it prevents use
> of the device trust authorization infrastructure. New code must use
> device_driver_attach().

Besides the above, I'm not entirely convinced that we really need a
compatibility API, the conversion of the corresponding subsystems didn't lo=
ok
too bad and I didn't read the initial pushback as a hard NAK?

> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> ---
>  drivers/base/Makefile  |   1 +
>  drivers/base/base.h    |   3 ++
>  drivers/base/core.c    |  32 ++++++++++---
>  drivers/base/dd.c      | 119 +++++++++++++++++++++++++++++++++++++++++++=
------
>  include/linux/device.h |   4 ++
>  5 files changed, 139 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/base/Makefile b/drivers/base/Makefile
> index 435710f643a5..46859eaa81e8 100644
> --- a/drivers/base/Makefile
> +++ b/drivers/base/Makefile
> @@ -30,6 +30,7 @@ obj-$(CONFIG_ACPI) +=3D physical_location.o
>  obj-y			+=3D test/
> =20
>  ccflags-$(CONFIG_DEBUG_DRIVER) :=3D -DDEBUG
> +CFLAGS_dd.o +=3D -DALLOW_DEVICE_DRIVER_ATTACH_UNRESTRICTED
> =20
>  # define_trace.h needs to know how to find our header
>  CFLAGS_trace.o		:=3D -I$(src)
> diff --git a/drivers/base/base.h b/drivers/base/base.h
> index 866b2beb6baa..61f49fc142f4 100644
> --- a/drivers/base/base.h
> +++ b/drivers/base/base.h
> @@ -105,6 +105,7 @@ struct driver_private {
>   *			   dev_err_probe() for later retrieval via debugfs
>   * @device: pointer back to the struct device that this structure is
>   *	    associated with.
> + * @driver_lock: serializes binding and removal, including compatibility=
 attach

This is a bit sketchy; locks protect data, and we should properly document =
which
data fields are protected by the lock.

When it comes to the device lock and unfortunately some other locks, that s=
hip
has sailed, and there's new races found every cycle.

So, if we introduce new locks, we should document this carefully.

> @@ -1374,6 +1464,9 @@ void device_release_driver_internal(struct device *=
dev,
>  				    const struct device_driver *drv,
>  				    struct device *parent)
>  {
> +	if (!dev->p)
> +		return;

I think there's a narrow TOCTOU race where dev->p can be freed and set to N=
ULL
by a failing device_add() after this check but before __device_driver_lock(=
)
dereferences it.

As mentioned, it is pretty narrow though, as it requires a subsystem to do =
an
early dev->driver assignment (which we should really get rid of in favor of
proper match() logic, see also [1]), and a concurrent sysfs unbind.

[1] https://lore.kernel.org/all/DKZ6PZV65PYX.3M9UEZC4ZMLLC@kernel.org/
