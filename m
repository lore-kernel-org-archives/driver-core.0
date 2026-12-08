Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744682;
	b=nEYUFRxvwTwEhLreSzT1U/+Xvx9RTod4MVz99/p0G3ZbvjJWAYxKcmF+mNKLqfPK2Jg1
	 XPQJ94RfbIBxAghdtGJRf8P14F7wLJgl31CH/Ae/MLaWfo0mhl5rUnhu7vYXe62QuM35e
	 AasC+tE2szJ/1IA4K2HAzhIWWGP6EDtmd/uMf/TJ050OPFQ4eduBde1Pkl3hiEhqeWsv3
	 57FTp3rrzTzEz45TB3Cnj+Wtaa5iLEGkc0+j/RT2Oj6aexZpsURx4cMPiJwkSMVuA8dNm
	 NGyQp24fJfGXf5D4D0NQcmkpIEb2Wc+C1q4l4O00a4NESjSAbxbe31kjDLyHA0be5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744682;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gYHvHnHF5m//5YSHgOmIMvRmv+r0Odsm9v3dTk16KKQ=;
	b=oyvoRNRxOWWoJ0RZawbPegtSe/Jy0rlquF893qPWu/49DqJLY630WUS/OCrrsKJXFeuO
	 5u6UfU6RgEZrwBhEE/qkL3tmB4B6sAsukvofJRIvZpZ3gOqAuIx/hFhySe44ad+Ww4zva
	 cosMVrbykOCEfJ27fzpMxNfKDu5PNEBd4y1zUpa06r93wNXaa5YgvFYnvRQ5u8tdtxfwL
	 1lFZITu97YC4i+68akHXYi75BQRkeQvjAjwvzCgSVCDPe3XLhsYuSVTNv2HPBt6vrmUiB
	 JVZGTzJ2xhUm9nhKMOfwH2G6T7/DKhfnbxNYn5/KHrfnBt5U3Lnw+f/3jD/E5OvPrdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSoXXOaA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2227C606A69B;
	Tue,  8 Dec 2026 15:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSoXXOaA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3591F00A04;
	Tue,  8 Dec 2026 15:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744681;
	bh=gYHvHnHF5m//5YSHgOmIMvRmv+r0Odsm9v3dTk16KKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZSoXXOaA6lB0mdpviSColjw3maPpAwUb/cVhl0GAONRxfxlTRaL8Q927JyFvNV7jb
	 oGHKSMspPeQcdUmtSSGuDtoyryA5DYswEkJNW/Nxq1vpI936ILcq//YNYyPa4hx9JR
	 YgopUroKFUaUXZyuGx0M9IuGI/jEdvjcayUDZyUqOhmjTgbEv6M2m60zTB86Q544N5
	 Y+Ly89bBFlapoyNL4hFkaAB6EbrtxXDUi3SX20gPOtNpZvExt2qt8MBvsy7GKyQLyy
	 cnRK/k1GSu+hlsBhwDtTy1kgB9aDu9BQ9mPAItOca5Rx2GktcR17vIdom/4KsHqy9n
	 EyYUDu+49JEEQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaxMt-00000007iFc-0I15;
	Tue, 08 Dec 2026 16:44:39 +0100
Date: Tue, 8 Dec 2026 16:44:39 +0100
From: Johan Hovold <johan@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <axgl530fcnfts3la@hovoldconsulting.com>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
 <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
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
In-Reply-To: <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>

On Tue, Dec 08, 2026 at 04:09:38PM +0100, Bartosz Golaszewski wrote:
> On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:
> > On Fri, Dec 04, 2026 at 01:18:06PM +0200, Andy Shevchenko wrote:
> > > On Fri, Dec 04, 2026 at 01:09:07PM +0200, Andy Shevchenko wrote:
> > > > On Fri, Dec 04, 2026 at 10:28:46AM +0100, Johan Hovold wrote:
> > > > > On Fri, Dec 04, 2026 at 11:13:28AM +0200, Andy Shevchenko wrote:
> > 
> > > > > > Doesn't matter. We should not lie to the users of the traces. If size was not
> > > > > > shrunk, it is not changed based on what the caller of krealloc() asked for.
> > > > > > If you want to add that to the trace, it should be an additional field or
> > > > > > so, not the lie. OTOH you can introduce memory shrinking support to krealloc()
> > > > > > but I have no idea what will be a perception of any of these approaches.
> > > > > 
> > > > > I believe krealloc() can shrink, unlike devm_krealloc().
> > > > 
> > > > Do we have a test case for that? Because as I read the __do_krealloc()
> > > > I see that *sometimes* (if some conditions happen)it might allocate a new
> > > > buffer with a smaller size.  kasan_krealloc() in all three cases returns
> > > > the same address back without any reallocation done.
> > > > 
> > > > Where am I wrong?
> > > 
> > > So, for krealloc() required alignment is hard coded to 1, so the only way to
> > > shrink is to use __GFP_THISNODE, but node is also hardcoded to NUMA_NO_NODE,
> > > so no, there is no way to shrink memory with krealloc().
> > > 
> > > Please, correct me, if I'm wrong.
> > 
> > You're right about reallocation, but it seems devm_krealloc() do fail to
> > honour __GFP_ZERO when shrinking.
> >
> 
> You mean growing? IIUC it should zero memory *beyond* the old requested
> size when growing?

I assume devm_krealloc() handles that when growing already?

And I meant shrinking, it looks like krealloc() clears out the rest of
the bucket when shrinking with __GFP_ZERO.

Johan
