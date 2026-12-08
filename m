Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746188;
	b=Vwaqc+xQ0esgqpdOWLBQ/hy8wO7M9MEP3mzrVri6xMOtKMAsX6dcCtkPxdZt+RL4IWrx
	 2NQ1TIMlptWWwtQAxtf2vz3vquzSuAwe0p5KHLKQulOvNQyhNhUmLg9HaC8tFeS/nBVla
	 grA9GF2H34yjJJ/TFYd/WswtMPWPqNcvFOhcKab7WRll4ZWJLUOKX7FZXT1rn5qbg3Ua9
	 iIoDHazF10r2x3mG7Ms5YQgXHKYBRNbHWhD0lOBpymWFcjuqdQIbKo64elSXJRS2FXEdj
	 /IvogtOKPxgX494qDlBmEaVBfbhH1QVGBUYfyZdCeTMKo1l5XnFZGnJh1gNyiChHl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1zvizOMlxzlbnIguZn73q/4PEQd7qWxGPBWuc151h+0=;
	b=E8gAaoXtbwK/wnsPRgaVpn1AXbo9bycUihh2P77lDCbn2kd4UH4NW/d11B/9Z3MleInV
	 K16zzKq3mzTxd1bI1QHyomDh7Les9CmUMqVCBvbMAXmWDOgmdlOxOr12nqC5GQWUh9LOi
	 c1UGNh7xzKBR6lEYpXzBvTg4F5/XxQBt/36hT8by7PbHY4e3hw/FqJrWJW33srM58lnn4
	 FdJ43K4Uglz8q2E6b1b+bYoRrD7D6bCxvqzQIx7nlSAIZ36Ek28d9x3YuK+0no5fqUMxo
	 cmEy7WcRyh4M3bDOhdgkD6BiGwJ6t4AYcYWiUNhJIdJobQjtoF7t8rD7/ojmEPfYABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRN7gpjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B3940606A31D;
	Tue,  8 Dec 2026 16:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRN7gpjR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E1FC1F0092B;
	Tue,  8 Dec 2026 16:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746188;
	bh=1zvizOMlxzlbnIguZn73q/4PEQd7qWxGPBWuc151h+0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WRN7gpjRw9cd4J8W37t94b3WgATcLMy4WUS8olzu+jrPfC20Oew53Xa04bVkuLUYB
	 Un3glrIVpdn7+9dEnZa+FLYGuFi9Uio2Xqqpt7SNTw3Adh2C+ix4+UjsGJ7qZhr9cn
	 vXyO8K+2XqabiSc7W7QL4lrbKvKj2d9q5IeM2XyK3OlMtQzL6v5+Dy4X4dMyxwwJFV
	 Pq6pQwQvIXY4ZN2gsmo2EoNYowkZ1DDapdITe/JFymgJyNxRCLQilP52lfsqkTglZL
	 H6TIvyIXxbhg3mIWafRewSQg0kP1MNf9PQe668n87S6NGTOARecQptt2Ir36kLtvAD
	 exakoH3OQ/rRA==
Date: Tue, 8 Dec 2026 17:09:44 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Johan Hovold <johan@kernel.org>, 
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <d4gkykp7qbjuhibbclw5tkjgajnwi5nc4kr43vrnpdm3wlqhoj@lch5ie3u5fet>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
 <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
 <axgmvbYslb72sFLL@ashevche-desk.local>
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
In-Reply-To: <axgmvbYslb72sFLL@ashevche-desk.local>

On Tue, Dec 08, 2026 at 05:48:13PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 08, 2026 at 04:09:38PM +0100, Bartosz Golaszewski wrote:
> > On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:
> > > On Fri, Dec 04, 2026 at 01:18:06PM +0200, Andy Shevchenko wrote:
> > > > On Fri, Dec 04, 2026 at 01:09:07PM +0200, Andy Shevchenko wrote:
> > > > > On Fri, Dec 04, 2026 at 10:28:46AM +0100, Johan Hovold wrote:
> > > > > > On Fri, Dec 04, 2026 at 11:13:28AM +0200, Andy Shevchenko wrote:
> 
> ...
> 
> > > > > > > Doesn't matter. We should not lie to the users of the traces. If size was not
> > > > > > > shrunk, it is not changed based on what the caller of krealloc() asked for.
> > > > > > > If you want to add that to the trace, it should be an additional field or
> > > > > > > so, not the lie. OTOH you can introduce memory shrinking support to krealloc()
> > > > > > > but I have no idea what will be a perception of any of these approaches.
> > > > > > 
> > > > > > I believe krealloc() can shrink, unlike devm_krealloc().
> > > > > 
> > > > > Do we have a test case for that? Because as I read the __do_krealloc()
> > > > > I see that *sometimes* (if some conditions happen)it might allocate a new
> > > > > buffer with a smaller size.  kasan_krealloc() in all three cases returns
> > > > > the same address back without any reallocation done.
> > > > > 
> > > > > Where am I wrong?
> > > > 
> > > > So, for krealloc() required alignment is hard coded to 1, so the only way to
> > > > shrink is to use __GFP_THISNODE, but node is also hardcoded to NUMA_NO_NODE,
> > > > so no, there is no way to shrink memory with krealloc().
> > > > 
> > > > Please, correct me, if I'm wrong.
> > > 
> > > You're right about reallocation, but it seems devm_krealloc() do fail to
> > > honour __GFP_ZERO when shrinking.
> > 
> > You mean growing? IIUC it should zero memory *beyond* the old requested
> > size when growing?
> > 
> 
> > I can send a fix if that's what you mean.
> 
> But that should work. The question is about a corner case AFAIU, id est
> when the new_size is smaller than the old size and we just return the same
> pointer without zeroing the range between new_size and devres full size.
> 
>         if (total_new_size <= total_old_size)
> 		// here is the problem
>                 return ptr;
>

Ah, ok I get it now. I can send a fix for this tomorrow.

Bart
