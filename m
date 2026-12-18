Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603780;
	b=ak/7OVbJr16ind8qlIFKQBMw34Qf3/N34TzA2Js9DTZGVhODiNwotFPik4e0H8OPcl+D
	 PTQmm0Pt2UuuZO2Jr2NksbfSeIW15KokoTDfYZRUGXaNesr0fuAK4Ua8B4Phz3jAstesE
	 0wha+RGkOomH+0KJ3eimOu0r3GpOx4dQt0lFvdd1Hu1jHmEXkXLDZi3KHoa371Jy5+u9n
	 T3nXTCy5WA2+Wm0T01p6w5t4cnWAu9ODNpiekiRneYRCWFvxWoujH6VuQ7s5pmGhiAMvv
	 fbJRqVGONrVGhR3fqTbdiNcT6It1rjM+ycgUeF6ytp7o8XNr+zbSRzovf1l2d1DeNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603780;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=syrAHbKN3Bq3if4ocl9pHEd4H4Nn9gjGFxM9Y0ozGpI=;
	b=tJxKWRkjU6QC3V7QcusK3mrwCwPjVcQAFRoflHJtGcH3fInDQGmPI5r7/LKQHvgEM6kb
	 uEhdl+L0dTtcO/rwFOyUGJgqfrs0u6xYGHrmiWsi7xpBaMIPaURyxm5kUjy4stXs8DyUW
	 I6NkHRHf0sMqtk+UjTntOE3qsgI1G6cf0c0NPPR73rbyavTA0cT70XMFGdY59UOxn94S8
	 yAIdAj+v6sT/ohMV2ihIcGhnvKKZP2slnmuaIcpgFpTmQ/j/tD9dPS90K2wGqsk9TRi5C
	 gdo74XBMT2IyrW4YVUA3PJiHP1hQ9ZWxbc5UqzoNs6pQy5C5YFLjzG1jMIlOi52FwIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUAwok65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092D6606A32D;
	Fri, 18 Dec 2026 14:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUAwok65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9835D1F000DB;
	Fri, 18 Dec 2026 14:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603779;
	bh=syrAHbKN3Bq3if4ocl9pHEd4H4Nn9gjGFxM9Y0ozGpI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RUAwok65IcCuCB0ZPpAxlfI5+XfR2tYJvCtKmwgac3w2AXaPMDwurvFtkBPNouI/t
	 hQ2OKQU/Z82htoYH6HaG8j+da6v8kHFdXG/R+Ah98n7Iasx6Y7j6jAONPknO9oBh8v
	 JBsJzDh/x+c0dmc8rCQKOh/lgHwTHCxIAlppmj76OB+JxKffGi/7MRlHFgdDXz0oi5
	 n1n2ZYQxOCa/IPSx7LcbaqtgR0ASrKx8UiiJIXwc8kUW909CO3wefTItj+ONgG4tYR
	 Od3Tp5+gOBMuig114vwPu2YbEtXXNMlQc3jnGnRu7EY/QIGsNfZdOuX1jrzDS7OG42
	 HWzMdtIQCFQvg==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xeYrI-0000000D2M6-39zd;
	Fri, 18 Dec 2026 15:22:56 +0100
Date: Fri, 18 Dec 2026 15:22:56 +0100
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
Message-ID: <ayVBwFveJMcD--Ws@hovoldconsulting.com>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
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
In-Reply-To: <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>

On Thu, Dec 17, 2026 at 01:24:05PM +0100, Danilo Krummrich wrote:
> On Thu Dec 17, 2026 at 9:27 AM CET, Johan Hovold wrote:
> > And it's not just about the implementation, it's also the implications
> > for the driver model where random resources can now go away from
> > underneath a driver that is still in use
> 
> There are no (new) implications for the driver model. The driver model's
> lifetime contract is that device resources must not outlive driver unbind.
> 
> Class device implementations have to synchronize unregister() with the file
> operations of the underlying cdev, such that drivers calling unregister() from
> remove() (or via devres) can safely release their device resources once
> unregister() returns.
> 
> IOW, we have to revoke the association of the underlying cdev and any open files
> with the driver and drain in-flight callbacks to complete before releasing the
> device resources.
> 
> Subsystems use different approaches for this. The most common ones are srcu or
> rwsem and some flag; the revocable implementation makes this more convinient as
> patch 3 demonstrates.

No one is arguing about any of that.

> In general the goal is to synchronize an asynchronous scope with driver unbind,
> and not to revoke individual resources.
> 
> (However, there may also be a few cases where this can make sense on a subsystem
> level. Patch 3 also provides an example for this with struct gpio_chip. AFAIK
> there are (legitimate) cases where a gpio consumer has no lifetime relationship
> with the gpio producer through the driver model.)

That's the concern, that this particular abstraction promotes the kind
of thinking that this is about individual resources that should be
allowed to go away at any point in time and leaving a crippled device
behind.

GPIO and reset providers generally don't just go away unless root is
unbinding the driver.

We can deal with that by telling people to go away when they complain
that hitting themselves in the head hurt. And we can enforce that
message by tainting the kernel when they do so anyway.

We could even consider suppressing unbind attributes.

And if we really want to spend time on this (when we at the moment are
drowning in real issues that need fixing), then we should look into
unbinding consumers when their resource providers go away.

> > (just because someone is hell-bent on causing mayhem by unbinding random
> > drivers through sysfs).
> 
> I'm not sure why you are framing this as if we only need this to protect sysfs
> unbind; class device implementations don't know about the underlying bus of
> their associated parent device. So, they have to be capable to deal with device
> unbind e.g. caused by hot-unplug.

Because this is largely driven by that. Module references used to be
enough to prevent root from unbinding something that's in use. The sysfs
unbind attribute added a backdoor without any safe net, and 15-20 years
later this becomes something that's suddenly a big issue for a couple of
developers.

Fixing this at the chardev level for the valid hotplug case may
therefore be desirable rather than forcing every driver to handle any
resource going away at any time by promoting an abstraction like
revocable.

Johan
