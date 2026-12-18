Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620573;
	b=FUTv6IQ788lVqD2NjMgIw+Re35/FzUB66lFmvncLSCv29jvjtCSMEXF6NHi/u+p3a3GU
	 9DFxuo91bne9ALTBLp2b+mQpvBD3teR2Rg9gUDuL1XqiUYGkp2Dz3e/VRor10/bIZTrST
	 YSJ2jQzJXgYcVlYO9A5u60q+5bn/egVSSzz47X+f46pJsBuUa3wIG4ODR6sgnQ9AF66Oo
	 St6y3Vb4tqpCywxLMqwpTmzubMJoD3rPeZD1xD894srOmBxV1tTywtLFqmraBPqo6vrib
	 bon0IsDraluw4UYdZ8dn/p3ZpjmgtpV77CbzoEzJVQKtvXWytaQRyyOTWxxj3KxH13g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620573;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fGPqdZ7qS44Fhbp2YPMZp3YtoO8Jsrac1pZNSxRoEpw=;
	b=xfabbMCkd4gewPiy6rY6PDUbvlXP0BVk2M7CNsftmOPB8srTspXPmy4rvYjAwEJ9QKsK
	 wb5UW9M0+yJi0qAtkOItgGLhSdbHEn7NSerfkSA4jFR5ZdXBrYF8pNFEQglXduMFeub8w
	 6pNZrtUNUc3vsXaq3bDSqvL1PAMddlJcVZLQYHyD/q3yUEGSGaN28QLPZCFOXFgEdk3TU
	 2JkFXUZ7o2bekfv0xWndwgo+EgII6t2D0XSGmoQiurMOMDVHi9IjBRv7hBbSqT8Hp3v0z
	 XG674TkJQNiqfbQlvemYxpBEDC0QXXPgkCoiWyfzXVRZNdG8vWMRMQduHu7qjL2+Y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLwqXplv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE43606A336;
	Fri, 18 Dec 2026 19:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLwqXplv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0BB1F000D9;
	Fri, 18 Dec 2026 19:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620573;
	bh=fGPqdZ7qS44Fhbp2YPMZp3YtoO8Jsrac1pZNSxRoEpw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kLwqXplvPDqs6oS4j2EX/UKtcwwtwyw9/HY+3Sekq5ifO9ur3GH8MTAFV7ia/qyCb
	 hUHIFDGVWSxXXAIfRtcT8XfvxC/MDJxOKQGVjKbabiHsTLyH75cUf3nKnTEehz/Ddd
	 DT0CWSfXShtQjlgnok8lgIopWzB6zr0uzApkug5yVxoF9Y27dUfnvK/GnXozt/vTgk
	 aAVWXLFrZYFFyA2qwiyu3CxZIaaNx2Nbzm6RKxOKTatw4eJWn97nxb2knjWqIEwG+W
	 BwvDaAe6tVseqCk97aRMJ3c+XpemHLLEXVxlSNx7yGJsGURF40Dfn7T2ZVQUoEX/BU
	 xXCTggTAqJFrg==
Date: Fri, 18 Dec 2026 21:02:48 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>, Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@suse.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Message-ID: <20261218190248.GI32164@unreal>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
 <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>
 <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
 <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
 <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>
 <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>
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
In-Reply-To: <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>

On Fri, Dec 18, 2026 at 07:37:36PM +0100, Andrew Lunn wrote:
> > What does it take for your tooling to properly work? Is it enough if a patch
> > series applies to your tree?
> 
> Base the series on net-next, and use the correct tag in the Subject:
> 
> https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html
> 
> It will then get picked up and run.

It is a little bit awkward to send driver-core series which is supposed
to be applied by Greg and/or Danilo with net-next tags.

>  
> > If so, I think we could split out a prerequisite series that has only the
> > relevant driver-core and phy changes and subsequently merge it with an immutable
> > branch?
> 
> That could work, but it would be more normal to merge the core now,
> and then all the other parts in the next cycle.

Agreed, given that the merge window is almost here and we are discussing
just one function call, needed only in driver core.

I am also unclear about which part of driver core we are discussing.
Andrew and I are talking about providing a "legacy" API with minimal
changes to PHY for now, while Danilo is proposing a full PHY conversion.
Is that right?

Thanks
