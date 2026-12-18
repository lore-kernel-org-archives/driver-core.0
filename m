Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627625;
	b=2/F96wQlas46O3O51OzChICoKuMgea7y93s7d/iMXv86YJ7BJAdh3cH0oUnrLriW7PLy
	 7a0jLbb/EZYGva02pKIw3Q6RfW+PNSffJGUiBNa2dOA9b4UFCi9tBs/+ODkCsRGvFChWQ
	 R3LeOt3cDExU4e4pVzpWLIVR1FqN3JTHZ/JSXJBdUImSDoIaD3IBgmHWOmgSwIU0B1zqB
	 jyo6ULl8fwru1WKCZKeIkNtifNfnr5oNxgd9P6w7zFuLdQnGKp564c0nJinAAaYBZODJz
	 HwsMExY8subAkj8m7wPNAQtsPoWThGwqomN2ftXntNfS7Rh0p84Ql82M5SDe/rGF/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jAPEhorQmR3W3gqJ5cjv6ANmPnJtyMZ6K1vWWhR604U=;
	b=NhUdKJ6qPkiOzG2xkwGGn2IT387/dMHTccKhq92b8rdw3DhU8m89uhe22joFeOPoVhu/
	 IlruI6mN4vVjRYdl+Xu6HwsEBqQ8N2EVb31/bB0DO/Bj17T2QtaHljbjh0L8NtbuTICUV
	 rjRV29fVYu2Z/dbLcWmDlTIHLlYWDMiyu6hrwrCBwEd5LZwIV4NT5OI+TXGoMqQWH4VZ4
	 jtPmZR3Y/pkIwsocjgwv1gAtOPTTGH2rRTkiUB1xxxcRIyMMNN7bXIuhDU8MSSD4/UpQd
	 vYYwhAGCvqU8KDTWFhAyJoyBSKv7JvtBb1uBFpUsXOGGbHJtxkECizbKnux8XfxqYkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImGEvTuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA000606A32F;
	Fri, 18 Dec 2026 21:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImGEvTuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20CC51F000DC;
	Fri, 18 Dec 2026 21:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627624;
	bh=jAPEhorQmR3W3gqJ5cjv6ANmPnJtyMZ6K1vWWhR604U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ImGEvTuwblgPkfmRRC8JUTlrJPiv/slWKZjN7P1QAyXsI1JOUVGSp3J2aXNqPjEFn
	 CG/grflWz3qiuHUpc7h0iV943Z6MAQxoobJ4b7TcnlMcYQQg2B16CbVjqAkNKeEqyQ
	 Gf+Ce69tj5uZW2xeu+AUbPt8ltmHkbvcI4P3+OZmghG6Ci258jpSlHTczHhtGdXXVB
	 uZIvverpF17O8chKFe/QQGVhnIJGxxefGhI18HR5sc2yIHmYJOD6zt34C6FANUt0uX
	 b6iFqohe865JOJio5hGNl80AAE0qjRj8hx017SqLbjTmKZSYb5t2wOo18gdotSZ1ch
	 WFaDst8bK+olw==
Date: Fri, 18 Dec 2026 23:00:20 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@suse.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Message-ID: <20261218210020.GJ32164@unreal>
References: <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
 <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org>
 <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
 <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
 <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>
 <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>
 <20261218190248.GI32164@unreal>
 <DNO58GWOMVVD.3Q9DWS59YQEDR@kernel.org>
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
In-Reply-To: <DNO58GWOMVVD.3Q9DWS59YQEDR@kernel.org>

On Fri, Dec 18, 2026 at 09:33:22PM +0100, Danilo Krummrich wrote:
> On Fri Dec 18, 2026 at 8:02 PM CET, Leon Romanovsky wrote:
> > On Fri, Dec 18, 2026 at 07:37:36PM +0100, Andrew Lunn wrote:
> >> > What does it take for your tooling to properly work? Is it enough if a patch
> >> > series applies to your tree?
> >> 
> >> Base the series on net-next, and use the correct tag in the Subject:
> >> 
> >> https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html
> >> 
> >> It will then get picked up and run.
> >
> > It is a little bit awkward to send driver-core series which is supposed
> > to be applied by Greg and/or Danilo with net-next tags.
> 
> The series would contain a networking patch and if we use an immutable branch it
> would land in both trees, so that seems fine.
> 
> >> > If so, I think we could split out a prerequisite series that has only the
> >> > relevant driver-core and phy changes and subsequently merge it with an immutable
> >> > branch?
> >> 
> >> That could work, but it would be more normal to merge the core now,
> >> and then all the other parts in the next cycle.
> >
> > Agreed, given that the merge window is almost here and we are discussing
> > just one function call, needed only in driver core.
> 
> Sorry, but I don't see how this patch could make it into v7.4 even if I would
> not have objections.
> 
> We are discussing adding a new lock into the the absolute core code paths of the
> driver-core and v7.4 is expected to be tagged in two days, so this patch
> wouldn't even make it into linux-next before the merge window opens.
> 
> Something like this would need significant soak time in linux-next.
> 
> > I am also unclear about which part of driver core we are discussing.
> > Andrew and I are talking about providing a "legacy" API with minimal
> > changes to PHY for now, while Danilo is proposing a full PHY conversion.
> > Is that right?
> 
> No, although eventually that would be great. :)
> 
> For now I'm proposing to *not* add a new driver_lock, but do something closer to
> your approach from v1 (or rather use device_trylock() together with a
> device_driver_attach_locked() helper).

Okay, I think I know how I’ll spend my winter holidays :).

Thanks
