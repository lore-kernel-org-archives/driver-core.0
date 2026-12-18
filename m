Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600182;
	b=4KKuUt78qcM7MYQPKt2vHrqT7CNyvPOGNDz5XlbcZheLX0F7WG7qH5nBz7qepr9/Pv/y
	 7SsJZwbfdr7rrZ3HIUJGZ4XfjXY/RzC42LQKcah5MFyuM2KhwxTqGpMk9x8/nV5QtMZpi
	 TPOWmhrUZFrO6MYFQ1muoheiD20bJSy/970pciK6KLslcm/nRRnXnSZ0FcXC4itSUh69Q
	 4rGCKYIFRWoICbeSqzu5MXs9WVF6rhjMMP/c0gERUNtlq6ddUZZZdW4GYgILAO6ebA2G1
	 ZKaDjVb+0wj7ou4lSb0Yb0mDtACM0b4b6U831eBiaiZ+zfZb/Ox6dnTYblXcgHWNe6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600182;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=Lq8BVUR2Pnzk5XbZ21pNVNiRnFOh72uicjaj0Uu5/U4=;
	b=YquP933OWtWilPMSXtRXbJ91mGwp+wTp2b5IIuyNfoTt5hExyTrKFjKZFgRej/0+i3Kz
	 r0Kyc7fDL2MiKNyQsX+pkqOULYk+ligO6nQvph139cJMJSiImCT0GwONoFC9QtMnqFv/z
	 grmMLCDUFW8IJdt3U9ylwZuhe3ps3NqG69u+VK7mK3hWQUOurdM1nIVoe8DNw3Podu8zH
	 45G9GyNUZlf8MdfK/3/euR+WQS+Robg3tjZ2YQx1LrXIgHrw4Aa61ptMqgMK4j3aFmx5P
	 V/pxGs3+V96pMjygMSoExW2k113dKCdlAoN4IOLWxpR/NQkjZ87LMv+dXCz2Md/En8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmC4Nhzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C210B606A32E;
	Fri, 18 Dec 2026 13:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmC4Nhzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0141F008B0;
	Fri, 18 Dec 2026 13:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600182;
	bh=Lq8BVUR2Pnzk5XbZ21pNVNiRnFOh72uicjaj0Uu5/U4=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=jmC4NhzhWSNvPFRSFFzs1o3F6kabIGHyAuUSchzK3lTQMbXALOyyNqN7i8qIcyMHK
	 SpYk3tU82OAqrpzOhPusde+sMM8Hm6Ox1Gn5ffgAHkVGByDgYvyfpnVIn8srHbJL9a
	 Kuv1XyR+DLL9V+eIoMmHX+owSb/umpzbkBad7E8pfx2H1CyC0y8eT1o14Kz0Zb+uZI
	 y9zHvYqL8QxtOWfb6JsPi2dtys5NBSVgwoztZ+43Km5S1FlwAD5kiMMTwtfVHl2CMD
	 4i6spvy+KKMcAuAjT5WWA17SfR45tZm8awLhahhy1ZIcsmY4y11GSrOHdP93a6MK+c
	 /7YO8CkWIvntw==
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
Date: Fri, 18 Dec 2026 14:22:59 +0100
Message-Id: <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
To: "Leon Romanovsky" <leon@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@suse.de>, <driver-core@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <andrew@lunn.ch>,
 <dmitry.torokhov@gmail.com>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org> <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org> <20261218072916.GH32164@unreal>
In-Reply-To: <20261218072916.GH32164@unreal>

(Cc: Andrew, Dmitry)

On Fri Dec 18, 2026 at 8:29 AM CET, Leon Romanovsky wrote:
> On Thu, Dec 17, 2026 at 10:03:00PM +0100, Danilo Krummrich wrote:
>> On Thu Dec 17, 2026 at 7:52 PM CET, Leon Romanovsky wrote:
>> > The full story can be seen here
>> > https://lore.kernel.org/driver-core/20261203-device-trust-core-v5-0-48=
5cc6eddd46@nvidia.com/
>> > and here
>> > https://lore.kernel.org/all/20261216-usb-fixes-v2-0-a9e33604eecc@nvidi=
a.com/
>>=20
>> [...]
>>=20
>> > This API is not intended for general use. It is intended for the three
>> > specific callers listed on the EXPORT... line. They perform manual bin=
ding
>> > outside the driver core.
>>=20
>> Yes, I'm aware.
>>=20
>> What I meant is that the commit message does lack information about the =
race
>> described, which might actually be true in a different way than I though=
t. :)
>>=20
>> > These 3 users are safe as they are having their own locks which preven=
ts
>> > concurrent bind/unbind.
>>=20
>> When I read this part of the commit message
>>=20
>> 	 Manual attachment can race normal probing and removal, releasing
>> 	 another probe's resources. Callers cannot always acquire the device
>> 	 mutex under subsystem locks.
>>=20
>> Since this was sent independently of the device trust series and also di=
d not
>> mention it, I understood the commit message to describe a race that alre=
ady
>> exists today.
>
> Yes, it was general statement why calling binding driver without
> device_lock() is not so good idea.
>
>>=20
>> So, I looked at the code and I could come up with e.g.
>>=20
>> Task 0
>> ------
>> 	rtnl_lock()
>> 	  ...
>> 	    ndo_open()
>> 	      ...
>> 	        phy_connect_direct()
>> 	          phy_attach_direct()
>> 	            device_bind_driver()
>> 	              mutex_lock(&dev->p->driver_lock)
>>=20
>> Task 1
>> ------
>> 	phy_driver_register()
>> 	  driver_register()
>> 	    bus_add_driver()
>> 	      driver_attach()
>> 	        __driver_attach()
>> 	          __device_driver_lock()
>> 	            device_lock(dev)
>> 	            mutex_lock(&dev->p->driver_lock)
>> 	              ...
>> 	                phy_probe()
>> 	                  ...
>> 	                    rtnl_lock()
>>=20
>> With this we would get
>>=20
>> Task 0				Task 1
>> ------				------
>> lock(rtnl_mutex);
>> 				lock(dev->mutex);
>> 				lock(dev->p->driver_lock);
>> lock(dev->p->driver_lock);
>> 				lock(rtnl_mutex);
>>=20
>> even without the device trust patches, which is why I said it should pro=
bably
>> land with the users (or at least not in different major releases). The r=
ace is
>> of course pretty narrow and rather unlikely.
>
> Andrew explained the PHY design choices here:
> https://lore.kernel.org/all/019fceab-1b0b-44a5-8cef-1f77d7d6ac07@lunn.ch/
> The reason this cannot deadlock is that the bind is attempted only as a l=
ast
> resort, when it is already known that no driver is available for this PHY=
.

Sure, but AFAICT this only tells us that no driver is bound at the point wh=
ere
we check !d->driver in phy_attach_direct().

Andrew mentions that the respective driver might be missing from the initra=
mfs.
He also describes a use case where the driver becomes available and is load=
ed
later.

What prevents this from happening concurrently with opening the network
interface, specifically between checking !d->driver and assigning d->driver=
 in
phy_attach_direct()?

I played around with this a bit and I was able to reproduce the deadlock in=
 QEMU
with a stub MAC driver calling phy_connect_direct() from ndo_open().

  1. Task 0 evaluates !d->driver successfully and stops before setting d->d=
river.
  2. Task 1 enters phy_probe(), passes !phydev->is_genphy_driven and stops
     before assigning phydev->sfp_bus.
  3. Task 0 resumes and reaches device_bind_driver().

I captured the lockdep splat below [1] by temporarily giving each device's
driver_lock its own lockdep class.

Of course, that's pretty narrow, but it seems possible.

>> > There are several ways to say =E2=80=9Cno=E2=80=9D in English. These m=
aintainers chose
>> > a polite way to express their reluctance to convert the interface.
>> > https://lore.kernel.org/all/20261217114236.GR32164@unreal/
>>=20
>> I mean, Andrew said
>>=20
>> 	FYI: This code is fragile, and causes issues. I will need to stare
>> 	long and hard at it before accepting it. So i'm unlikely to do that
>> 	until the basic idea is accepted.
>>=20
>> which is not a "no", but just deferred.
>
> This is a chicken-and-egg problem. The change cannot be accepted until PH=
Y is
> converted, because the goal is to ensure that all bind operations are
> performed while holding device_lock(), as the documentation requires.
> PHY does not currently do this.
>
> I cannot convert PHY until trust_level lands, and I cannot merge
> trust_level until PHY is converted.
>
> There are two ways to resolve this merge deadlock. We could disregard the
> maintainers' wishes and merge the change without their approval,

This is not an option (and I know that you are not actually proposing this)=
.

> or provide a "legacy" API that lets them migrate away from it once the ma=
in
> series lands.

Does that mean that the plan is to remove the workaround in the driver-core=
 once
the device trust series did land?  If so, can we please get confirmation fr=
om
the corresponding maintainers?

Again, I'm not comfortable with this long term; locking in the driver core =
is
tricky and I am spending a lot of time with staring at code, reviewing patc=
hes
and looking at subtle race conditions.

Adding yet another locking special case in the driver-core for two subsyste=
ms
should require a very good reason, and so far I haven't read one.

That said, I'm perfectly fine to add this temporarily if people agree that =
we
look into cleaning this up subsequently.

In that case, let's introduce this together with the corresponding users pl=
ease.

[1] Lockdep Splat

[    1.545471] =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
[    1.545506] WARNING: possible circular locking dependency detected
[    1.545622] 7.4.0-rc3-phy-lockdep #2 Not tainted
[    1.545686] ------------------------------------------------------
[    1.545721] load-marvell/36 is trying to acquire lock:
[    1.545759] ffffffff81b1c8c0 (rtnl_mutex){+.+.}-{4:4}, at: rtnl_lock+0x1=
2/0x20
[    1.546151]
[    1.546151] but task is already holding lock:
[    1.546195] ff11000000c00568 (&dev->p->driver_lock#39){+.+.}-{4:4}, at: =
__device_driver_lock+0x3e/0x50
[    1.546266]
[    1.546266] which lock already depends on the new lock.
[    1.546266]
[    1.546313]
[    1.546313] the existing dependency chain (in reverse order) is:
[    1.546359]
[    1.546359] -> #1 (&dev->p->driver_lock#39){+.+.}-{4:4}:
[    1.546431]        __mutex_lock+0xb8/0x4b0
[    1.546471]        mutex_lock_nested+0x16/0x20
[    1.546500]        device_bind_driver+0x1c/0x40
[    1.546529]        phy_attach_direct+0x11e/0x3a0
[    1.546559]        phy_connect_direct+0x25/0x50
[    1.546588]        stub_open+0x50/0x70
[    1.546615]        __dev_open+0xd1/0x120
[    1.546641]        __dev_change_flags+0xb7/0x160
[    1.546670]        netif_change_flags+0x21/0x60
[    1.546700]        dev_change_flags+0x25/0x50
[    1.546728]        dev_ifsioc+0x148/0x430
[    1.546756]        dev_ioctl+0x3ab/0x420
[    1.546782]        sock_ioctl+0x33d/0x380
[    1.546808]        __x64_sys_ioctl+0x724/0x760
[    1.546838]        x64_sys_call+0xba/0xe50
[    1.546866]        do_syscall_64+0x8c/0x260
[    1.546897]        entry_SYSCALL_64_after_hwframe+0x4b/0x53
[    1.546947]
[    1.546947] -> #0 (rtnl_mutex){+.+.}-{4:4}:
[    1.546987]        __lock_acquire+0xd1a/0x1150
[    1.547017]        lock_acquire+0x13a/0x250
[    1.547045]        __mutex_lock+0xb8/0x4b0
[    1.547071]        mutex_lock_nested+0x16/0x20
[    1.547102]        rtnl_lock+0x12/0x20
[    1.547127]        sfp_bus_add_upstream+0x21/0x70
[    1.547158]        phy_probe+0x34e/0x480
[    1.547184]        really_probe+0xf6/0x230
[    1.547211]        __driver_probe_device+0xef/0x130
[    1.547241]        driver_probe_device+0x1f/0x80
[    1.547271]        __driver_attach+0xee/0x110
[    1.547299]        bus_for_each_dev+0x7d/0xb0
[    1.547327]        driver_attach+0x19/0x20
[    1.547354]        bus_add_driver+0x107/0x200
[    1.547382]        driver_register+0x9e/0xe0
[    1.547410]        phy_driver_register+0x8b/0xb0
[    1.547439]        phy_drivers_register+0x2e/0x80
[    1.547468]        phy_module_init+0x1c/0x1000 [marvell10g]
[    1.547641]        do_one_initcall+0xcb/0x230
[    1.547669]        do_init_module+0x63/0x210
[    1.547698]        load_module+0x176b/0x18f0
[    1.547728]        init_module_from_file+0x9d/0xb0
[    1.547758]        idempotent_init_module+0x12d/0x240
[    1.547789]        __x64_sys_finit_module+0x62/0x90
[    1.547820]        x64_sys_call+0xbaa/0xe50
[    1.547846]        do_syscall_64+0x8c/0x260
[    1.547876]        entry_SYSCALL_64_after_hwframe+0x4b/0x53
[    1.547912]
[    1.547912] other info that might help us debug this:
[    1.547912]
[    1.547964]  Possible unsafe locking scenario:
[    1.547964]
[    1.547995]        CPU0                    CPU1
[    1.548021]        ----                    ----
[    1.548049]   lock(&dev->p->driver_lock#39);
[    1.548086]                                lock(rtnl_mutex);
[    1.548127]                                lock(&dev->p->driver_lock#39)=
;
[    1.548179]   lock(rtnl_mutex);
[    1.548207]
[    1.548207]  *** DEADLOCK ***
