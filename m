Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578960;
	b=r4pqysy16Hjiff1ljUMYCO5GMhTH3keQOym9dm2n2Ofs6hxqJ8l9ENlW2Vph2ZME2TEG
	 RDf632+sNK45h9XcTsxxhzs20vRzyfhshze4pxpZ9pbmq4GNOuhH10BKhE7d9DhRAg99J
	 ZkCTAZXoddRzI2tR90hMPpaNv4Ry88BOVqPvShopjfbHzEv3nkt9z3QnLSoj2Nz3TkrzK
	 YQoLcGYd/QH8HypfmsMJD70xVb/tTD1Daak6gtRHk33khyGItyc/sT+Iy9kpFQZBws/sR
	 r/d5PSFk8fmXDIhHW4oGPyqzLcfyIaJmU6G7EGZI0pECg5vSbTa+ev3xjF2SW+gG0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JD6aVFryo1V81qv8rTQr/DkeqeLpBlhglhOiZUiX/DQ=;
	b=zbiECiyhsnGAWBplmoOz5elqq6IOqplvMiCjMgnyq5m9etCy5NRDczWjpzXPvinUlAZ/
	 7IYFNkKlVjDDeIxmAz+KSXX56PTrOWnabOaym4BkgrLobVTL471LbCCJ+uEaEnKPkBrtb
	 nYRFtALeM+d8/FCQN13HRaUUBwmzkIQhzGXEUex0ZMgZ/YslLCFcXItwU7jUVoxt7IbsH
	 z//JsEkuHc8Amp948KRhHyhlJWKXdaUFiB+PD4RekeWbG6wXDIue+RwRJHaT3NXmk+/lh
	 k9Su//bfUGtUTx21BuD2l+eemNtH9uvEWacfQjLCXYzM9qwdP974t2+g55SslLzlgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bizTVe5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26FE606A68A;
	Fri, 18 Dec 2026 07:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bizTVe5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B171F000D9;
	Fri, 18 Dec 2026 07:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578960;
	bh=JD6aVFryo1V81qv8rTQr/DkeqeLpBlhglhOiZUiX/DQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bizTVe5XxVCsm7Z2CU3oJp7smm1WvlHUotDwCdfFkRlaTT1SMSNhG+QDTy7e0gnB8
	 n35D5oYHRI5+1ZVcrTQtuCc/wYrfshatTV1RRG73nj89bt4CQ6tKvuLYPKo6ocnZ5P
	 RI8C1FExlhoAU9PtEKW6FYOJ9tkdqMNzM8stPRFqI1/uCrkKvYEfFr/4jeIZiF2KEl
	 Tw50AseNr3vRKTMqxv1633f5iicBA5VSBA7/pOh/+cmZE3CSx1CvkoRvIl3KN7G+k6
	 SZLeQSLMRkI8cGxI5jGKTNSOkSLsQBxhuYV9tPhv6H7nwDAF1oF+MKVhwkMXpd14ZA
	 h4aGGdc8xe0yQ==
Date: Fri, 18 Dec 2026 09:29:16 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@suse.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Message-ID: <20261218072916.GH32164@unreal>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
 <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>

On Thu, Dec 17, 2026 at 10:03:00PM +0100, Danilo Krummrich wrote:
> On Thu Dec 17, 2026 at 7:52 PM CET, Leon Romanovsky wrote:
> > The full story can be seen here
> > https://lore.kernel.org/driver-core/20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com/
> > and here
> > https://lore.kernel.org/all/20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com/
> 
> [...]
> 
> > This API is not intended for general use. It is intended for the three
> > specific callers listed on the EXPORT... line. They perform manual binding
> > outside the driver core.
> 
> Yes, I'm aware.
> 
> What I meant is that the commit message does lack information about the race
> described, which might actually be true in a different way than I thought. :)
> 
> > These 3 users are safe as they are having their own locks which prevents
> > concurrent bind/unbind.
> 
> When I read this part of the commit message
> 
> 	 Manual attachment can race normal probing and removal, releasing
> 	 another probe's resources. Callers cannot always acquire the device
> 	 mutex under subsystem locks.
> 
> Since this was sent independently of the device trust series and also did not
> mention it, I understood the commit message to describe a race that already
> exists today.

Yes, it was general statement why calling binding driver without
device_lock() is not so good idea.

> 
> So, I looked at the code and I could come up with e.g.
> 
> Task 0
> ------
> 	rtnl_lock()
> 	  ...
> 	    ndo_open()
> 	      ...
> 	        phy_connect_direct()
> 	          phy_attach_direct()
> 	            device_bind_driver()
> 	              mutex_lock(&dev->p->driver_lock)
> 
> Task 1
> ------
> 	phy_driver_register()
> 	  driver_register()
> 	    bus_add_driver()
> 	      driver_attach()
> 	        __driver_attach()
> 	          __device_driver_lock()
> 	            device_lock(dev)
> 	            mutex_lock(&dev->p->driver_lock)
> 	              ...
> 	                phy_probe()
> 	                  ...
> 	                    rtnl_lock()
> 
> With this we would get
> 
> Task 0				Task 1
> ------				------
> lock(rtnl_mutex);
> 				lock(dev->mutex);
> 				lock(dev->p->driver_lock);
> lock(dev->p->driver_lock);
> 				lock(rtnl_mutex);
> 
> even without the device trust patches, which is why I said it should probably
> land with the users (or at least not in different major releases). The race is
> of course pretty narrow and rather unlikely.

Andrew explained the PHY design choices here:
https://lore.kernel.org/all/019fceab-1b0b-44a5-8cef-1f77d7d6ac07@lunn.ch/
The reason this cannot deadlock is that the bind is attempted only as a last
resort, when it is already known that no driver is available for this PHY.

> 
> > There are several ways to say “no” in English. These maintainers chose
> > a polite way to express their reluctance to convert the interface.
> > https://lore.kernel.org/all/20261217114236.GR32164@unreal/
> 
> I mean, Andrew said
> 
> 	FYI: This code is fragile, and causes issues. I will need to stare
> 	long and hard at it before accepting it. So i'm unlikely to do that
> 	until the basic idea is accepted.
> 
> which is not a "no", but just deferred.

This is a chicken-and-egg problem. The change cannot be accepted until PHY is
converted, because the goal is to ensure that all bind operations are
performed while holding device_lock(), as the documentation requires.
PHY does not currently do this.

I cannot convert PHY until trust_level lands, and I cannot merge
trust_level until PHY is converted.

There are two ways to resolve this merge deadlock. We could disregard the
maintainers' wishes and merge the change without their approval, or provide
a "legacy" API that lets them migrate away from it once the main series
lands.

We chose the second option. Are you willing to merge the change and send a
PR to Linus using the first option?

In addition, Andrew wanted to ensure that the PHY patch goes through
netdev CI, which does not run when I send patches to branches other than
net-rc/net-next. This is another reason I need to split the "legacy" API
from its consumers.

> 
> Dmitry said
> 
> 	Anyway, I would like to get rid of this special probing in serio core.
> 	Given that the code path is only triggered by explicit user request I do
> 	not believe we need to worry about supporting trust notion here, so
> 	please drop it from the series.
> 
> which is pretty much "please drop since not necessary", but the discussion did
> not consider that it would require special casing in the driver core.

If I provide "legacy" API for PHY, it is natural to do the same for serio.

> 
> Now, the documentation says
> 
> 	This compatibility API must not be used in any new code. It prevents
> 	devices from using the device trust authorization infrastructure.
> 	New code must use device_driver_attach().
> 
> and we even use EXPORT_SYMBOL_FOR_MODULES() to restrict its use to specific
> modules.
> 
> To me that seems pretty significant, considering that I think your original
> patches are an improvement regardless.

Thanks
