Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624841;
	b=Q+wIDGhCdny2l4TvOslTElhGKKfj0/M51jROIFF1RFwl4ilbPAJpkhfuHqhQLyBPKZLd
	 O4V0w5H6vvURzCySTOne/lZKs2lPD1SFMBofmRYGznoF0G0FOY4JAwkMpuie567mHNs1C
	 VqwsOS17qN93uvLdatK52ZDz2B5YSE1I/ArB19Pq6IYso9CC7jhVLuC6o1pC5OwL6wvKK
	 caVLFnm/ciBaErnDmpNENyAsd6Wf65yWOS246lmCJxl00DXNkgXdkY5LJBh8Zx5Ude4F8
	 YfnMXlBsdlr9P3R6pC4b67gfXj9aIeXCuJXOJ0CbRbeUxAwKKQjwCJXLjJRUL8h+Z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624841;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=zzuVyuhq2/DJShWABU/ikqpyUTf0FY5SmeOE02A69eM=;
	b=h16QxEx767oPlA99aQ7QRZlQH7LCIKMKoVaS6wqZm3NnrApO6ZrHWOg2m7TEzscolwgC
	 fjV6B/f0I4WkiCMYxHyWRGQ5F4zliDSmlPguhI/wdTtxKyUudPqfYatJ0M4oXt7TdtCrQ
	 g/vks/uty/0gVnNyBPJEFh+DtZMaBQcxlTU5Ii9VNEwZpk3Y/kjQfuDV42HUN2eo++bIf
	 K1S1sdRNRVZ7rJgtx0ala0aSlLOqPpuXANHOXi2QrBhtYFlpMzHG1FvbUGzJ48TCuzACv
	 HFNscoNYFKp/Z7pajiVMdbyyQe8uKI6EarMAUiIlpsT+cjtJvFivI4y19Xyvv3MCsPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhLh5XS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DB4606A32D;
	Fri, 18 Dec 2026 20:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhLh5XS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9A21F000D9;
	Fri, 18 Dec 2026 20:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624840;
	bh=zzuVyuhq2/DJShWABU/ikqpyUTf0FY5SmeOE02A69eM=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=MhLh5XS5uLC4quAQW4xBqnwjmg9wMSptEiQ8xmR0nUSqQWxar0UWZlg36/zTX2BtE
	 fGBGzPQ8L3zON8qbGwLknm4xEE6VTJO2/WblPXPk7OoDZiGMmOTl6ncqj3nwRTkrUZ
	 z2quv1bZwtN2gVRbtjewUmeCSkh6zci6YYeDAE1rr6TZro2BRY1YeZSiKTkI4pgTnU
	 7qkHASjVNDbFpmkYHwHoNLttIOWY3F59vs3WUv+JdE8hsv7y7gKYNlHbknh5bPvq+r
	 0FuCrdxCJAeqlVnlruUBb06+TySttLnCJM2kMUkKHMQEfTIkOaW8rjO+NouaczA+Jp
	 p8WTDPd33C1vQ==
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
Date: Fri, 18 Dec 2026 21:13:56 +0100
Message-Id: <DNO4TLHQQ4GW.E7ESG0VVLQAV@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Cc: "Leon Romanovsky" <leon@kernel.org>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Johan Hovold" <johan@kernel.org>, "Greg Kroah-Hartman" <gregkh@suse.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <dmitry.torokhov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org> <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org> <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
 <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
 <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>
 <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>
In-Reply-To: <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>

On Fri Dec 18, 2026 at 7:37 PM CET, Andrew Lunn wrote:
>> What does it take for your tooling to properly work? Is it enough if a p=
atch
>> series applies to your tree?
>
> Base the series on net-next, and use the correct tag in the Subject:
>
> https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html
>
> It will then get picked up and run.
> =20
>> If so, I think we could split out a prerequisite series that has only th=
e
>> relevant driver-core and phy changes and subsequently merge it with an i=
mmutable
>> branch?
>
> That could work, but it would be more normal to merge the core now,
> and then all the other parts in the next cycle.
>
>> I'd drop device_driver_attach_unrestricted() and probably go with someth=
ing
>> along the lines of Leon's original patch in [1]. I could also imagine a
>> device_driver_attach_locked() helper, which would allow phylib to use
>> device_trylock() before checking whether a driver is already bound and h=
old the
>> device lock throughout the fallback attachment.
>>=20
>> [1] https://lore.kernel.org/driver-core/20261105-device-trust-core-v1-3-=
1e536825b4eb@nvidia.com/
>
> The first version was broken in that it returned EPROBE_DEFER, when we
> are not in probe context. So that part will need some reworking.

Yes, that should be fixed.

> It can block on a lock, but it cannot fail, there is no recovery path.

Both [1] and device_driver_attach_unrestricted() in this patch can fail on =
lock
contention.  The same applies to my suggestion of using device_trylock()
together with a device_driver_attach_locked() helper.

However, neither [1] nor my suggestion requires introducing an additional m=
utex
in the driver-core.

If we want to allow blocking acquisition of the device lock, we'd first hav=
e to
resolve the lock inversion with RTNL in the PHY probe path. I suspect this =
would
require a broader rework.
