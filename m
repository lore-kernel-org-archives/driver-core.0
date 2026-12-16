Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434025;
	b=IAxuKWiywshj25Nd3UPGuWumW2E4jvbIVVPMq4fvPLs32s1kHiUmHLumH18vaQkEPDdA
	 0TTublpH8wYSKIymnAtvYxf+6YYJ1/xiI+r0Oflqy4UZztCR0MxJZnRYjN/tpujBuQ/Ia
	 KNL6JT0Pz/IX/pF+Eq6H6PbceF4m3cQvZiSqk8qopLLu1XeNu24eHmnyA62oK6M1Z3u0t
	 uqZ9kfT1u9f7JEYt/6rubyq3JJmBhj3sGlFKcId08iOWEq0JFlfwqHhJR2l+f9Forbpre
	 rh0HOVPFB3BfAj4nRo7S5/FPwDhqQiM5+d2GtQc7MPCkfR4HOJ0X/z5s2DmeWGZaDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FRkcJz8UKt8d52wQI7oQ+DZahTjd7HcUSWEVL5iOLDQ=;
	b=gyDK65uMyfWLL1h3zMjYdyUneF6ia+kxiyViQjNko4smpzsPeuYTLbnhe+a6LE1QWOM0
	 neQBjZ1UDf1Z4CD1onf3RIaPX5A+rPlpRx6uodJSgyjajUn4bAnOqql/E3++o/KxN5OCN
	 FiwX/Amzt97x0SYDEOxNLaFxwBCTxr74tIbb3CwjwRLBZCYJli0xLCYKRdh4L+Ty7Ep8q
	 G6J5KGAaQXnBtPkI0veKs3EcHCPRfBP5Y3hinsh6jg16zYnRxgITr4qUHjCWpEPh+Y+d5
	 94y3smRwCW0n8mAgQjhVvu74uznBXtLkYMIHG38xlDRozQXyyixIor+U72e/ucBwd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZL7N95K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824B0606A31D;
	Wed, 16 Dec 2026 15:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZL7N95K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00B91F0156C;
	Wed, 16 Dec 2026 15:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434025;
	bh=FRkcJz8UKt8d52wQI7oQ+DZahTjd7HcUSWEVL5iOLDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TZL7N95KJTspLmbsRxDKCLtg6ptXHoqHP8NSS5/8CtaIJk8iBOw48j4hO8dioXA+c
	 pQeKazWW/LHZdsqzDKQzINqSmyfDtZ9k1CkJ6j3ZKHTRrWocfZhAQ4gJlJ701JFhS8
	 v8UGhT0X2MEagdlfNVEK3oGN5+3EJZy21u86A7QjOFyt+Kou3ebBvL4NB7ZV+hMYE2
	 wyxKHS//WSOnlVRYoIRSQaUrXBjHnVWBkIc02iGJO0kAvS2Vj6sLTvLA4brfwOBOTv
	 i6vJzN4dnetl1GC68KvjBTKVPPJfl83hIahFn+/yO4XyyOs68jcdgYfF00oUZzOtl4
	 t64p7E1QD0CXg==
Date: Wed, 16 Dec 2026 23:13:40 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Johan Hovold <johan@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <ayKqpChUiPuq5_1e@tzungbi-laptop>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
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
In-Reply-To: <ax-fTqnkq-EmLz3d@hovoldconsulting.com>

On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
> [ +CC: Laurent and Jason ]
> 
> On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> > > Tzung-Bi Shih (4):
> > >   revocable: Revocable resource management
> > >   revocable: Add KUnit test cases
> > >   gpio: Leverage revocable for accessing struct gpio_chip
> > >   reset: Leverage revocable for accessing struct reset_controller_dev
> > 
> > I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> > can go next cycle?
> 
> I don't think this is ready yet. The interface and implementation does
> not have any Reviewed-by tags and the macros that change control flow
> stand out a mile.

Regarding the macros, they are optional convenience wrappers on top of
revocable_try_access_with{,_scoped}() and make call sites shorter.

If those macros are a blocker, I'm happy to drop them and keep only
revocable_try_access_with{,_scoped}().

Also, Sashiko flagged some issues on v17 that I plan to fix.  Given we
are approaching the merge window, would you prefer to pick v17's core
patches as-is (and I'll send the planned changes as follow-ups), or
should I address these along with any API feedback in v18 for the next
cycle?

> 
> My concerns were mostly with the API and implementation, but I haven't
> had time to look at the reworked interface since the revert.
> 
> Others had more fundamental issues with the idea, not sure if anything
> has changed on that front since the updated interface. If the impression
> was that this is not going to go anywhere, that may explain why people
> haven't really paid attention to this yet.
> 
> Johan
