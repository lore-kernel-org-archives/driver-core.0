Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253048;
	b=jXDUw+KrvTmEGxR2US9vxg1FKNdmxcaJ9YDldIND3TxrY66pyAYDqeQgkQLhTXaQTfm3
	 lBPBN7c9zudSy3F0xUwYkdNg9ZvSAuqbfDGhgExJ95XeK0sa/K9XIejcoDMouRaN57bt3
	 N3KlGHFJ+Jdvwxi87rx2hpQDYXe6YCePTd00NAKy5NJze94jf21s7INwhju2NsFxwSFFN
	 2Ja4T3h46OKmwpYxTA1SFcXsjecgyCrjKqCLJMon0idFDa7cVPdYcf2lUaqkk4cHX5ghG
	 jqtjdQlylB7SsLrahucAvVVRpzvN8tfTK6NfDhi4lNiTjGKLl0xhsuhs4njcQkV0wFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253048;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=txhbTI2qQnJSrZczWJ3C0gorkFdZotmSzZ7g3v+ciqs=;
	b=YNdxTySRIoKMONn1WnjOyswPsWBnOSbgAPcZwkMarr2rzNz/nPUtNbnpUGJC6IlhHO3A
	 ce2SBDOoDDylaY4f+ABB8DNedjvJ+wA3uiTgVwLwUN+SfoAsofOBHS/iouQ1/tS9ii8XF
	 70oSRzL9ep2y0JgqjmAvc2DjkNrTthGIHvoxlWfY1lDjpFoJpFamSR2Vg4IOapmWZ0Qwl
	 ibeD0nOqy6a8HyOsxeQJPGOY/CKoMwUqTTahul1dq2EqRobnYxsz6iKzl0qU3eBOBbO01
	 6zEWncPYnB5DNS+exmvr+cEOZD/SgvKLwDWeifqlJDIV6aOYf5ZoGomxui7+3jUk14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=wKoTCpnL;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF9D606A327
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 12:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF9D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=wKoTCpnL
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id EA0AC177;
	Mon, 14 Dec 2026 13:54:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797252877;
	bh=EeuUS1pazmsJ652LOdNVvJw2+UI/bf1lEGxF2xVcIEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=wKoTCpnLrBlK5sCbezYDMWaxZmHuNpuW4QjhnEOIqarZkWsLe4H0kDk1ZN2oDDNW1
	 nVVFB75/1z/whCIpeQfVroA1cXd2Ks3byDDQvh6UZz8/GpcVWA/DHjcMD9nXdGFIP/
	 SjaH7iRdDX+kPqQwq4EYpR8BkMHjwq8pL6Pn/RaI=
Date: Mon, 14 Dec 2026 21:57:21 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
Message-ID: <20261214125721.GJ2111496@killaraus.ideasonboard.com>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <20261214093856.GI2111496@killaraus.ideasonboard.com>
 <2026121433-sliver-foam-c656@gregkh>
 <DNKF0GWWJC5I.3TVSDQAJKB4AQ@kernel.org>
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
In-Reply-To: <DNKF0GWWJC5I.3TVSDQAJKB4AQ@kernel.org>

On Mon, Dec 14, 2026 at 12:22:26PM +0100, Danilo Krummrich wrote:
> On Mon Dec 14, 2026 at 10:59 AM CET, Greg Kroah-Hartman wrote:
> > On Mon, Dec 14, 2026 at 06:38:56PM +0900, Laurent Pinchart wrote:
> >> On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
> >> > [ +CC: Laurent and Jason ]
> >> > 
> >> > On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> >> > > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> >> > > > Tzung-Bi Shih (4):
> >> > > >   revocable: Revocable resource management
> >> > > >   revocable: Add KUnit test cases
> >> > > >   gpio: Leverage revocable for accessing struct gpio_chip
> >> > > >   reset: Leverage revocable for accessing struct reset_controller_dev
> >> > > 
> >> > > I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> >> > > can go next cycle?
> >> > 
> >> > I don't think this is ready yet. The interface and implementation does
> >> > not have any Reviewed-by tags and the macros that change control flow
> >> > stand out a mile.
> 
> I did have a look at it over the weekend and used it to synchronize a char dev
> against driver unbind in a class device implementation; please see more below.
> 
> >> > My concerns were mostly with the API and implementation, but I haven't
> >> > had time to look at the reworked interface since the revert.
> >> > 
> >> > Others had more fundamental issues with the idea, not sure if anything
> >> > has changed on that front since the updated interface. If the impression
> >> > was that this is not going to go anywhere, that may explain why people
> >> > haven't really paid attention to this yet.
> >> 
> >> For anything exposed to userspace, I think this API is a bad idea. And I
> >> still haven't heard any convincing explanation why it would be better
> >> than proper reference counting at the cdev level.
> >
> > But this is not _just_ a reference count issue, it's a "provide access
> > to a reference counted device that is around in memory still, yet the
> > backing device is gone" issue.  It wraps the complexity of using rcu for
> > this (which is what rcu is good at), in a way that _should_ be simple
> > for a subsystem to use.
> 
> Exactly, a reference count does not help to deal with a bounded lifetime model
> that the driver model implies, we have to synchronize against driver unbind.

That's what I meant. Sorry, I'm tired of repeating the same thing over
and over again without anyone apparently listening. Every time the
explanation gets shorter. Have you read previous discussions on the
topic ?

> Let's assume we have a class foo, then drivers want to be sure that after
> calling foo_device_unregister() the subsystem guarantees that there are no more
> callbacks from the class (i.e. fops callbacks) reaching into the driver.
> 
> For this, foo_device_unregister() would simply call
> 
> 	revocable_revoke(&fdev->revocable)

It unfortunately can't be that simple. At unbind/remove time you need to
split this in two parts. First, a call is required to ensure that no
*new* call from userspace can reach the driver. Then, drivers need to
proceed to unblock ongoing userspace calls that may be waiting (for
instance by stopping the device, synchronizing interrupts, and signaling
wait queues or completions). Finally, a call is needed to wait for
ongoing userspace calls to complete.

> and all struct foo_device_ops callbacks can be guarded using revocable, for
> instance:
> 
> 	static long foo_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
> 	{
> 		struct foo_file *ffile = file->private_data;
> 		struct foo_device *foo;
> 	
> 		revocable_try_access_or_return(&ffile->mdev->revocable, foo);
> 		if (!foo->ops->ioctl)
> 			return -ENOTTY;
> 	
> 		return foo->ops->ioctl(foo, ffile, cmd, arg);
> 	}

This part needs to be implemented at the cdev level where possible.

> The other accessors, such as revocable_try_access_or_return_void(),
> revocable_try_access_or_skip_scoped(), etc. are very convinient as well.
> 
> Of course, this can also be implemented with raw SRCU etc., but this API makes
> it more convinient.

-- 
Regards,

Laurent Pinchart
