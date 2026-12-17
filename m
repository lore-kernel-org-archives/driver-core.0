Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541383;
	b=JkU9H1GhZsKDz+JAie7xuBUWh+macQDvLIWV+jrz2qBg25nmyWcGLnfPo00sU+wMh4zb
	 w0gBnBIfIi51kAV+ufoTNrk9/5VNt2nWBj9Ts1h7/cxz8LugkiVqowUUF/WhUanxXNYvV
	 VkaxqzkvLme2n2NQwAJ5mtxcfYBqRqwk9LLdxvDvhHuZpqCh9fxTcrk3d1SIsAN7TfSX5
	 fexMmwBcpCQ9bmojBkb2qCly1oGfK+tuxd4e+0VXm40UtXZnJsARh5rpjj5/YzzWNKvKH
	 8KUcPsr7CeKcLwCMzxDGmVGRvGta9JfkRmCU0pJEDqe5UU9/WQuuy6tZbHMzMUpC87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541383;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=+Yz0kkWQghUjnLb4ilFzLTtu7ViQm/tLffCzt1jN+pc=;
	b=1DruF5qgqfMMGivw0t387xFo089vpwAST1UO56jGs5w8+FLFVGvMnZfxroBZGuMyTtGR
	 9ms8l43LVgzR/8xtHYm4FcF93OhMqLw31KYOhIs/PNcvEODeKVP5XrUXSu2a2C1A/qwrX
	 T1AA1HBTm2rV3FK2kdk6DzKqcmFMS6iSDROzMDZ1+zV14qqtzRBjlA57JNUy5GsF0iE8T
	 YvJVjD7a102zdIBENPDpk04uPqSi3rktrZGIE1cpThUyEI6sALY7/63Usyzxlbb5GESCz
	 FKB1PQggCsLLYCnRpW6MfLcBJkEBvkw5hSAxHJwE1FUmCswfTEgkpcVgPda+VE6OZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItumYtw4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D978F606A329;
	Thu, 17 Dec 2026 21:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItumYtw4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0366E1F000D9;
	Thu, 17 Dec 2026 21:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541383;
	bh=+Yz0kkWQghUjnLb4ilFzLTtu7ViQm/tLffCzt1jN+pc=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=ItumYtw4nkbCEH/4oejiiBf6GvHuM22sHrMn7AyUFX7cUpuSPC3PEmipXs35Hflwp
	 zvkzNvQiwlw0V+TdmdjGlHDpHh7KRzjI//krYcN0qSEEMH/iu6vATTL6dgMZxf0YWd
	 mKOcwtRN+FeJefY72ktSFi91QuzSCOExwrstbLitiF1EfsgSxKydy7OSjgsjUxn/EQ
	 eYiM0iIayy5lI2993JXWjNihvW5pQVxFQeA7g5Q8JlalqtpogFY2m4zUf2DFFS8Mzc
	 CqKmdKOD5jyfRIWqf6FxdNemK1D2LiKFn8iM66ff+++BTRM2cy9jPU1se9ArUYjMRN
	 lIOMC0sE8/ZIg==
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
Date: Thu, 17 Dec 2026 22:03:00 +0100
Message-Id: <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@suse.de>, <driver-core@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
To: "Leon Romanovsky" <leon@kernel.org>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org> <20261217185243.GD32164@unreal>
In-Reply-To: <20261217185243.GD32164@unreal>

On Thu Dec 17, 2026 at 7:52 PM CET, Leon Romanovsky wrote:
> The full story can be seen here
> https://lore.kernel.org/driver-core/20261203-device-trust-core-v5-0-485cc=
6eddd46@nvidia.com/
> and here
> https://lore.kernel.org/all/20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.c=
om/

[...]

> This API is not intended for general use. It is intended for the three
> specific callers listed on the EXPORT... line. They perform manual bindin=
g
> outside the driver core.

Yes, I'm aware.

What I meant is that the commit message does lack information about the rac=
e
described, which might actually be true in a different way than I thought. =
:)

> These 3 users are safe as they are having their own locks which prevents
> concurrent bind/unbind.

When I read this part of the commit message

	 Manual attachment can race normal probing and removal, releasing
	 another probe's resources. Callers cannot always acquire the device
	 mutex under subsystem locks.

Since this was sent independently of the device trust series and also did n=
ot
mention it, I understood the commit message to describe a race that already
exists today.

So, I looked at the code and I could come up with e.g.

Task 0
------
	rtnl_lock()
	  ...
	    ndo_open()
	      ...
	        phy_connect_direct()
	          phy_attach_direct()
	            device_bind_driver()
	              mutex_lock(&dev->p->driver_lock)

Task 1
------
	phy_driver_register()
	  driver_register()
	    bus_add_driver()
	      driver_attach()
	        __driver_attach()
	          __device_driver_lock()
	            device_lock(dev)
	            mutex_lock(&dev->p->driver_lock)
	              ...
	                phy_probe()
	                  ...
	                    rtnl_lock()

With this we would get

Task 0				Task 1
------				------
lock(rtnl_mutex);
				lock(dev->mutex);
				lock(dev->p->driver_lock);
lock(dev->p->driver_lock);
				lock(rtnl_mutex);

even without the device trust patches, which is why I said it should probab=
ly
land with the users (or at least not in different major releases). The race=
 is
of course pretty narrow and rather unlikely.

> There are several ways to say =E2=80=9Cno=E2=80=9D in English. These main=
tainers chose
> a polite way to express their reluctance to convert the interface.
> https://lore.kernel.org/all/20261217114236.GR32164@unreal/

I mean, Andrew said

	FYI: This code is fragile, and causes issues. I will need to stare
	long and hard at it before accepting it. So i'm unlikely to do that
	until the basic idea is accepted.

which is not a "no", but just deferred.

Dmitry said

	Anyway, I would like to get rid of this special probing in serio core.
	Given that the code path is only triggered by explicit user request I do
	not believe we need to worry about supporting trust notion here, so
	please drop it from the series.

which is pretty much "please drop since not necessary", but the discussion =
did
not consider that it would require special casing in the driver core.

Now, the documentation says

	This compatibility API must not be used in any new code. It prevents
	devices from using the device trust authorization infrastructure.
	New code must use device_driver_attach().

and we even use EXPORT_SYMBOL_FOR_MODULES() to restrict its use to specific
modules.

To me that seems pretty significant, considering that I think your original
patches are an improvement regardless.

We already have quite a few special cases for subsystems in the driver core=
, and
I think it is expected to a certain extent. But I don't think we should add=
 them
lightly, and I'm not convinced this one is really necessary.
