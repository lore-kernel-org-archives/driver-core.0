Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234514;
	b=UBtaDk1Ek4R/wYoJlTwebVwn6MOMONrkEjf52ZVYiidM7kDp/FOAYsgHug6m1F+eZVTG
	 pjBl8OWdv1OiG3ScoIFW4rOBJonzp4Jpk9p+Z9Lp/DpD1tFSds6y4ZV6VWL/x789wSbWM
	 FuLQa1tsj55J9fXy1Srp8M2YK8W86tAzdO7FW3HMvcT7GXXudxnUijhIeJqoPyargwQao
	 LxAOTZpIBtwE4ETTeYaX15Ae43DaBs/mOIuUnPkU44IecOO6ZOjAalgctzGGvRT5NuxF+
	 UA2hCc4Vt5VpAvH89EAdYCHZrvuVl7874oT8DHaUm+8cQWGVB1Ez8vNQNRqKw6R47iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234514;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DTUzMmnualhVatB2sGjVJ2AbNDt8lCJsl4ycNfwqJbk=;
	b=e5Xf+2CsF66NsUl04jG5U2Hmobqv2bZVSyTrgkLgEAht3XEb0y8EvXTVdH2dIeQf+7Su
	 bvHekgQxQNz7mdXaVLpxOKcGzKLuIRnIQLevqnA4IRwsYK6OIGbKgax48edqz8Jqd2lbK
	 BI4QJeK7HQp0lYDK0++xm+YzZhAdN49OJApPKMA8pM4HbYhnPWrYSPZ3d+FdPhM/er4/m
	 UvQe6zKRZanUef8o/ljyTHvqPj08iR44jGlX5W4s3REhVvNj34wcUy5V5r7XlUGaLiyNZ
	 dWXfOSef24amDulxYptaZHWTOxRFGZb90QfvK3/FodfJBrKXJjUA6dm33Esoq+SVoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtera2PG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06727606A33C;
	Mon, 14 Dec 2026 07:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtera2PG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914781F01567;
	Mon, 14 Dec 2026 07:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234513;
	bh=DTUzMmnualhVatB2sGjVJ2AbNDt8lCJsl4ycNfwqJbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jtera2PGuM1XYES5sSKjGvFpFRIJjMhovskBlfJF6Syl5Iped/i/Ykzw3DDgHVok5
	 m/iK5hu2UKdfa5jeFnMiOzyxVpbCCzmwvo46ZlSTw+kwJcjHUG3lBdIIOUgze0Y4aN
	 RX3wj2nNpklQYmbNSscxyZwUquO5KwMgmIKXDfk+GFWKsqgRvk/jXDivyUW+I4ilef
	 5ljGrmE/75+2kAFEwbQ9Smhj61s9kBXeYtNsNHTVyOBpnSl9A8P07byeqEB24xeh41
	 KHcn5J3qpuGVyB49VzOxYUzwM6Fbx0jNWgmw5nhfZHBf8HMYjMqORtZqBGx9C/n6Q6
	 H+QjB8tTsXGMA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd0nO-0000000AAhr-3kAy;
	Mon, 14 Dec 2026 08:48:30 +0100
Date: Mon, 14 Dec 2026 08:48:30 +0100
From: Johan Hovold <johan@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>,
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
Message-ID: <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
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
In-Reply-To: <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>

[ +CC: Laurent and Jason ]

On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> > Tzung-Bi Shih (4):
> >   revocable: Revocable resource management
> >   revocable: Add KUnit test cases
> >   gpio: Leverage revocable for accessing struct gpio_chip
> >   reset: Leverage revocable for accessing struct reset_controller_dev
> 
> I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> can go next cycle?

I don't think this is ready yet. The interface and implementation does
not have any Reviewed-by tags and the macros that change control flow
stand out a mile.

My concerns were mostly with the API and implementation, but I haven't
had time to look at the reworked interface since the revert.

Others had more fundamental issues with the idea, not sure if anything
has changed on that front since the updated interface. If the impression
was that this is not going to go anywhere, that may explain why people
haven't really paid attention to this yet.

Johan
