Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242411;
	b=nx3yY9dFoiasllEJCDxk9Ru7TpicSymD8rNxZ8BLeAfgabdYam4cy8kXyMAdq8u37fiV
	 HDAO5UAQs/PQhxkMH0P/hVK2opo/XqW8OIpaqQJDjZIJu9Vs5eqjRCANLoba0Vm2y92v9
	 oETT2A/3n8OJECx/x9HE9QG38ec7rGc/Rg9XfZ03+8MI/7FVAcWCWiFkdzpi4S5adg7YS
	 kGGzlR/17+rfxjzl2croLEmqy7Z242X99bXr/9oQPJxQ7fp3Nplp51UGcZaSvTjAwWyeI
	 w0LJ5txAFqx9GGNhXt0JIXZjLnvMu+1c8VuX8K+s05xRr6oNDl50W7m/w1k4r1vY+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242411;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m76FmsxP6meLQNKLMmbTu7pN5fr2bim6Nbl+PXiVtrY=;
	b=IFU6mMWYJ8kUN2a2TxGh5kdW8yRgR98eSeFvKycg7C2ePbRVqOW5l8qEP6O40bh1/JNT
	 9R2CkVSpy041i5A3Yn55s8BXc23Sh3rfMlKl9Km0SOO4onimlOYJr54LxVQQeyidPFeII
	 xAECeTyLhy2NgcOQStv5YgBTV9n+EYP+IHvDYy1wHf/PV+dB6b7M4Hvp6n1usJ9nDslCt
	 PaZ0MPt8xFFapzvNbYBosEeLbFq+2qbO2nKc2rjfTdu1jrlVjFcRUmJfNOFMww80kiciG
	 78SBFDVD21e6PHjM+JrpJ6sghNbqMCKk5UmsD4noD3zJO0ztnjk/r/kQpcLIl+o3oxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObC7010r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B53606A338;
	Mon, 14 Dec 2026 10:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ObC7010r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D394C1F00936;
	Mon, 14 Dec 2026 10:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797242411;
	bh=m76FmsxP6meLQNKLMmbTu7pN5fr2bim6Nbl+PXiVtrY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ObC7010rPidxc8f7RqhKulIxD0BnRE8VxClw29gyBxLKN/Dn0g6y4oBC367wG1tBQ
	 uO4txEWKTy9QEM5VCw5tnlvB9HsGmYbWKV3whpjwU3uqVDUu5t+dsQDVRt1CPxOIlZ
	 hEE0WkJEFhAasFMqNujFP87oCK07QHlg+agxBb4k=
Date: Mon, 14 Dec 2026 10:59:54 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Johan Hovold <johan@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <2026121433-sliver-foam-c656@gregkh>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <20261214093856.GI2111496@killaraus.ideasonboard.com>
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
In-Reply-To: <20261214093856.GI2111496@killaraus.ideasonboard.com>

On Mon, Dec 14, 2026 at 06:38:56PM +0900, Laurent Pinchart wrote:
> On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
> > [ +CC: Laurent and Jason ]
> > 
> > On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> > > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> > > > Tzung-Bi Shih (4):
> > > >   revocable: Revocable resource management
> > > >   revocable: Add KUnit test cases
> > > >   gpio: Leverage revocable for accessing struct gpio_chip
> > > >   reset: Leverage revocable for accessing struct reset_controller_dev
> > > 
> > > I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> > > can go next cycle?
> > 
> > I don't think this is ready yet. The interface and implementation does
> > not have any Reviewed-by tags and the macros that change control flow
> > stand out a mile.
> > 
> > My concerns were mostly with the API and implementation, but I haven't
> > had time to look at the reworked interface since the revert.
> > 
> > Others had more fundamental issues with the idea, not sure if anything
> > has changed on that front since the updated interface. If the impression
> > was that this is not going to go anywhere, that may explain why people
> > haven't really paid attention to this yet.
> 
> For anything exposed to userspace, I think this API is a bad idea. And I
> still haven't heard any convincing explanation why it would be better
> than proper reference counting at the cdev level.

But this is not _just_ a reference count issue, it's a "provide access
to a reference counted device that is around in memory still, yet the
backing device is gone" issue.  It wraps the complexity of using rcu for
this (which is what rcu is good at), in a way that _should_ be simple
for a subsystem to use.

thanks,

greg k-h
