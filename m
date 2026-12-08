Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742582;
	b=BAeo6VSAOykYWUCWJ0pYeXncvsYFn2rhjQzUljd47hPqpgpo1+Enb0Z+VP5H4hHO7PJT
	 ODf8pdglKIPRAAYRA6kOi2ncAglsA7AV9FrkbAEIHx1gV0QzYXeWcHsJHRhkxiSKbJln5
	 HHLPdPK1oLKRs2YTUuYaJwMYM8CmV1RXMSd+iDFNZnSJrR05Qd6LvslIVK7bIQbhmw637
	 1kvQB0OWjcixK5S3N7zrXTf/MnNwCBE0a89Uudh6t3THcNLQB6Pj6dgTI/Ze+EwJUZjDq
	 0Rxw9JxhaTTAZLisPR/f7uP/yB7Ei+19PaLtGkbJR5lle+n/qEWNIrmXrSsNInwrZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742582;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T68M+XDNOFLXvgdBFvy3JXJihrA6VS17oFh815IgEHw=;
	b=YFxzQJUILdweesRFdWwkSPFCSwwlrqam1FZvBaJHcnCxv5GJqXoY833kRYtIo7o4MDZn
	 xZarO6MArUD5DWQAINsC3rtuqt5oe5eadikCDeuzMTF/W2MeLpYdTASPKpxA3Pu39lkXl
	 DaN7cDH4sxxNHlxLUMTyN+vup4YySW/n0SHR4byzJFxKm+LRivsqeArsHirNaUIVREW48
	 GIA4dEwqv3MLA+meBLHlRkezYRjFnH9YN9oZ8RYia+dDOUlRSSckoB7qAX36xjtVN1nLw
	 xycRYIFUKZHQE945GHXDZvhpvtOv6q90LY33ZEXjOQFED5va301EP2ze0x+EhK7I7tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPij51O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 29229606A31D;
	Tue,  8 Dec 2026 15:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsPij51O
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D5D561F00936;
	Tue,  8 Dec 2026 15:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742581;
	bh=T68M+XDNOFLXvgdBFvy3JXJihrA6VS17oFh815IgEHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nsPij51OquPd6YjzxH1kyf2LCQJc1mAmSHtSIIh/+kSfiMtIu5i6hoJd5ina9jWLe
	 Woj+bvgrDvGdiPVTOagITpFEPDY+ft/t+QilYzsDZQVI9Wi5F61HN9hHrPi5zJZ7dK
	 lrnfZeuex5EC98cP4vm5jwG16zQZZXTgOBOstM+uDvwi56QmtYvx1W3q2OOlfstrw4
	 hoq0L2RhbCzBH0j68T2T0WdhaZ0BvNZaVvGSzWu9UeXttKZsEb7ZyUkRhBXJd271aV
	 tpwAcNKhFwGx0O82bO9RzKJPQtzkmUf7t/53lagB8R+GrnsP2UiLoMfL205bOAuUJL
	 /LYrgC1wD/i4Q==
Date: Tue, 8 Dec 2026 16:09:38 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Johan Hovold <johan@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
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
In-Reply-To: <axK3MOd2_xpJeyMt@hovoldconsulting.com>

On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:
> On Fri, Dec 04, 2026 at 01:18:06PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 04, 2026 at 01:09:07PM +0200, Andy Shevchenko wrote:
> > > On Fri, Dec 04, 2026 at 10:28:46AM +0100, Johan Hovold wrote:
> > > > On Fri, Dec 04, 2026 at 11:13:28AM +0200, Andy Shevchenko wrote:
> 
> > > > > Doesn't matter. We should not lie to the users of the traces. If size was not
> > > > > shrunk, it is not changed based on what the caller of krealloc() asked for.
> > > > > If you want to add that to the trace, it should be an additional field or
> > > > > so, not the lie. OTOH you can introduce memory shrinking support to krealloc()
> > > > > but I have no idea what will be a perception of any of these approaches.
> > > > 
> > > > I believe krealloc() can shrink, unlike devm_krealloc().
> > > 
> > > Do we have a test case for that? Because as I read the __do_krealloc()
> > > I see that *sometimes* (if some conditions happen)it might allocate a new
> > > buffer with a smaller size.  kasan_krealloc() in all three cases returns
> > > the same address back without any reallocation done.
> > > 
> > > Where am I wrong?
> > 
> > So, for krealloc() required alignment is hard coded to 1, so the only way to
> > shrink is to use __GFP_THISNODE, but node is also hardcoded to NUMA_NO_NODE,
> > so no, there is no way to shrink memory with krealloc().
> > 
> > Please, correct me, if I'm wrong.
> 
> You're right about reallocation, but it seems devm_krealloc() do fail to
> honour __GFP_ZERO when shrinking.
>

You mean growing? IIUC it should zero memory *beyond* the old requested
size when growing?

I can send a fix if that's what you mean.

Bart
