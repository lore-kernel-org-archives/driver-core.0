Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619062;
	b=1KHLy92JP0HombWiciXZAoUyx8+/sZdurp1ybFXbRH++BMVEz5yULlHjKQ9sXHElKGIa
	 8in5n9lmt1uqCgPjWkXPzcGpYEe2sUyG72VYLBK6peBOI2JCG2h25Q1YY3G7RA2/gZSeG
	 0yhXouq6OeNyDeWreSGjdWFcPT0nClo+Wk/sGSVgOtIQRhtGq2La2HV/pvnOT7jYM4VOa
	 cu5R1u5Z3uKNrYnpspAsIGS1PgPwrcPgryBCBRzikGysOqj2mk74gqwxOFtuADRgqHMe7
	 Z8CqpkwvyCBfuq9KmhyPh4eRgKtyA1YinmFCgcbu5y1UzVMEsb6H+1ghawr0ZG7gOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619062;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cdzS0V4rm+/Zjwl2OtkQjHf2yEhxiiNNWsaUMQ4MDQ8=;
	b=EK/cprAunB4nVVuDp8PurYyJNz1St04u35QiIU19EN/9WvyS/C+Yi7HnDV5W+KVqEyWZ
	 7wJg92axlE5EKHOMTQrNemjQBVS9tIvlnafvTok4VpdRm6IkyfkUgFKqjg1t/IWxJr4vN
	 5axKHQjM1DxntuKBGqLMvxPVZND38pPcR9hqx16s6VGS9e8u/qRsYV7p9NomqME/dJj6k
	 XNSebT0E5kpQXXNuT5QkgGBXaaNx5WSQT9a8xFxQcX0NLTnr/+OK3C/zgCUCgPkQxY38y
	 uZKdBW64Q+RJk8EyoZHb8Uovye55IEzJ4vsLEulC29zI0uj6QDf1Mooz9cfDn1K+lBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=viWYHcrv;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4378606A336;
	Fri, 18 Dec 2026 18:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4378606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=viWYHcrv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=cdzS0V4rm+/Zjwl2OtkQjHf2yEhxiiNNWsaUMQ4MDQ8=; b=viWYHcrvRirYrwXy/zCw2wxDnK
	52VoAIql9In82mDFivZBDFxot7ArteELcDmalsPq0SZaXoSFlN9BoTaAgZSR9mBe65k+vT5aMFZJo
	ONTT845XHWHpN7pGIs5KFPeOB5L77bG/MHjLUZKisfpL4TC4kxIzUU+1++hfYWN6KMxc=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xecpk-005wr0-K0; Fri, 18 Dec 2026 19:37:36 +0100
Date: Fri, 18 Dec 2026 19:37:36 +0100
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
Message-ID: <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
 <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>
 <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
 <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
 <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>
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
In-Reply-To: <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>

> What does it take for your tooling to properly work? Is it enough if a patch
> series applies to your tree?

Base the series on net-next, and use the correct tag in the Subject:

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html

It will then get picked up and run.
 
> If so, I think we could split out a prerequisite series that has only the
> relevant driver-core and phy changes and subsequently merge it with an immutable
> branch?

That could work, but it would be more normal to merge the core now,
and then all the other parts in the next cycle.

> I'd drop device_driver_attach_unrestricted() and probably go with something
> along the lines of Leon's original patch in [1]. I could also imagine a
> device_driver_attach_locked() helper, which would allow phylib to use
> device_trylock() before checking whether a driver is already bound and hold the
> device lock throughout the fallback attachment.
> 
> [1] https://lore.kernel.org/driver-core/20261105-device-trust-core-v1-3-1e536825b4eb@nvidia.com/

The first version was broken in that it returned EPROBE_DEFER, when we
are not in probe context. So that part will need some reworking. It
can block on a lock, but it cannot fail, there is no recovery path.

    Andrew
