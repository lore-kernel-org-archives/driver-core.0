Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603319;
	b=rmvUnjDJ+H4gfh4NS1gFkkezWm0W12ZYEGSXhXSrPqqyoC5nHLFTN5WEA5qRBoOBgpDu
	 1RfyeBjSUdV/5hkpYhmLt5bcfJVOpD3phbbfptWqJItnREA34Y7e9L1nsY2SviWABET8M
	 ET0GNrhUmyqT85g5ilN7BrGu4eB0wWzDqIl5nRALvnaieA7ks2q2RvjlMWK1ZJQLQs3mF
	 tgFk4q+ruI8mI1POnFQBwLmM+N+ReE9dJipSznkpgYP7lyGr43C9pjA8JQK9pPmNQVL0m
	 QEQm1NzOUNC6UIyZbpjxMx7MdjVUFlVuQQLOR7fUEvGYzZgIzyssJikg8gmX+ZUksog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603319;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3C01UjuCeG3+EZLxcgQ9RqtnBFMG6m+1VbAliEP7d8Q=;
	b=eYN/CGobitfAu82MdHLAAJ8gliBGWir6vmg2eeggwbtDTLrdgyb9jNUxCR++jAdTv34e
	 2pQMbddnp1sBgd3e6qgPK5jW7jbTnF2GnZC3udBBuPsnP8U30NRwH2xaA9Sg6Ra1Smsv2
	 uhu32v9VzsOzWWtQp6LcYEPmP3cNJa5kG9PmU8PfQxJujiUzdo+1cNnc6j5qL3wT7xnGZ
	 Yk7s5FKtnOKSuJy7p82+8G+5KUjorMWRa2DVesy2FHEq+1osOogtjeNs1YXLPdmY0mPpP
	 bfFbLzkmwICIehG5z9JOJruvXGfe2iRT1T0jWIGJp1vkzbxhGb7+QXF5sWIsHQWWHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5HwgB6Vi;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216F2606A331;
	Fri, 18 Dec 2026 14:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5HwgB6Vi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=3C01UjuCeG3+EZLxcgQ9RqtnBFMG6m+1VbAliEP7d8Q=; b=5HwgB6VitFCgXxuOZKfqERhL+J
	IsNRpNG6gq5/ILS/EgbwbObx1vub1NLsxSu2my0c+BL+fv6I/Qt47AWrqOj63If4QY8mEdcmQJDRl
	1NHKJ/C1Qu8eRYGBSPxGm3stlCccirM7TtIgqPeKIhdU6B8YonKaBP/88P+lCnef8ypg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeYjq-005uLE-3s; Fri, 18 Dec 2026 15:15:14 +0100
Date: Fri, 18 Dec 2026 15:15:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@suse.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Message-ID: <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
 <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>
 <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>

> Sure, but AFAICT this only tells us that no driver is bound at the point where
> we check !d->driver in phy_attach_direct().
> 
> Andrew mentions that the respective driver might be missing from the initramfs.
> He also describes a use case where the driver becomes available and is loaded
> later.

I'm not sure how devices actually do that. I _guess_ for some, it is
as simple as down/up on the interface, so the PHY is disconnected and
then reconnected. On reconnect, it maybe will connect to the newly
loaded driver?

But what i'm more worried about is cases where:

1) genphy should be used, because there is no specific driver

2) genphy should not be used, because there is a specific driver which
   is loaded.

This second is maybe racy, and the too hasty conversion of PCI busses
to async load could well cause regressions. But that is a separate
problem.

So what i was hoping is that the core parts could be merge, and then
the networking change submitted using the normal networking
process. That will get the netdev LLM review bot involved, which is
better than the generic bot, and it will trigger all our CI stuff,
getting the patches run on a number of systems. We can then see if
there are any regressions. That is a good start. I can also try to
find systems where we have had issues in the past, and see if i can
get some additional testing done.

We also might want to think ahead for when there are regressions
reported. What choices do we have?

> That said, I'm perfectly fine to add this temporarily if people agree that we
> look into cleaning this up subsequently.

What does cleaning this up actually mean?

     Andrew

