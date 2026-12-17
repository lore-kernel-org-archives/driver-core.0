Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533567;
	b=4rshXexPUd424JvlTwPS8ZjQyaaXv6wqWHKu/YCB+1Or6pqnMjpfgT37hFUTjfYJ9PRg
	 sZsPciqSQqfJItZBMWEOJqSzR2EhYyLD16wVjo2a7Q+A4cJYm6jwR87z2krz+w0MMsB1o
	 8qeTRt44SyszxPUaP7Pw7jJaLvrBwv6LwIH25fvgypu/8N+s1gwXx7wZu7vPd+J2SV1Dc
	 loTodi0e/HCX9lm4uG0Cp/rlEDUKlqHi+aexE/nlH+xknXiuuBUrSd9x3UeoR4O6wq+8m
	 5Eay92x6BH3j1CgK37zuO9hyCFuN7Akox+IfT9T6IhE/gG68nf3eQykfmddu+3qBAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533567;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=NjI0yIFuWEDRNlV0j/VxEEMmJZjWO07alakcA6XgQSY=;
	b=chOJ48EinaeCMdGWpmpa8d5dsKKERHlj0+Yv993nhjhP9xb7aT5AqQQyCdiHdusUx8kL
	 W7OcmZt1u/29SCTLR/1C620WAKn1Sey1FLxDbCypIXivSVMH1ov/opBWQ/JYspYZvc1lF
	 iHKBR5j7BVSCyK4g5a+U4mPDGDoScBbZ4EpCflqhvUR8XffpujhxXLrCTSQcSYig1f31P
	 5qTw+WbYJnVw8+uVB+vUXootdnVWqLBvEt/wydg1A8s70V+/1n0y2lDlEKRB3yEqGqF9s
	 2uNGH7cdidDHO5nXu8c51kG7znc5QBrMzU2QnqY3jCr8Q+t671bv6uG5aaLPtLBKKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLoem1Xb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9553606A329;
	Thu, 17 Dec 2026 18:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLoem1Xb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D3F1F000D9;
	Thu, 17 Dec 2026 18:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533567;
	bh=NjI0yIFuWEDRNlV0j/VxEEMmJZjWO07alakcA6XgQSY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kLoem1XbWVRj4oPFJxfURuQDFwLVR5gb0vrAGHXxKWLEH6aDk7HPQMUkcUDiv03Yl
	 DpQ8L1vf/92M9DIUXtMg6a7RsWkx/7zIxH6S0f0rlAkrUK2Ph7hy7hWQiYZBrCe6Gc
	 i+5lWAUg/0/LqLXkHxcj2eiuqlO8PvFrwX4gYP1tkN8zuL6UQq/ocr8uh+oUjJL9Nl
	 L2Mzz+bZ60sTeiZFlMfMEnkknR4LBE8H63wZNUtjEzLCiy16e8CLzgWIKCNmoCa+xa
	 giiTXg9uC6oVB7QyznZdbMztLmtuTCb5eL6Guom3PmNj7ubjNHGoj9Y4wRhBevr3Dc
	 0DS6H6bLusAww==
Date: Thu, 17 Dec 2026 20:52:43 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@suse.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Message-ID: <20261217185243.GD32164@unreal>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>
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
In-Reply-To: <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org>

On Thu, Dec 17, 2026 at 06:28:32PM +0100, Danilo Krummrich wrote:
> On Thu Dec 17, 2026 at 4:35 PM CET, Leon Romanovsky wrote:
> > From: Leon Romanovsky <leonro@nvidia.com>
> >
> > Manual attachment can race normal probing and removal, releasing another
> > probe's resources. Callers cannot always acquire the device mutex under
> > subsystem locks.
> >
> > Add device_driver_attach_unrestricted() with a binding mutex shared by
> > attachment, removal and deletion.
> 
> I think this rationale is not sufficient and doesn't tell the full story.

The full story can be seen here
https://lore.kernel.org/driver-core/20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com/
and here
https://lore.kernel.org/all/20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com/

> 
> Currently, this race causes a NULL pointer dereference; with this patch it
> becomes a deadlock, which will go unnoticed because we have to use
> lockdep_set_novalidate_class() unfortunately.

This API is not intended for general use. It is intended for the three
specific callers listed on the EXPORT... line. They perform manual binding
outside the driver core.

> 
> So, ideally we should land this patch together with the converted users, as it
> is a bit odd to convert a crash into a silent deadlock for one major release
> before actually fixing it.

These 3 users are safe as they are having their own locks which prevents
concurrent bind/unbind.

> 
> Besides that, this should also mention that this is not only introduced to fix
> this race, but also as a prerequisite of the device trust feature, especially
> since the device_driver_attach_unrestricted() name ties back to it.
> 
> > This compatibility API must not be used in any new code: it prevents use
> > of the device trust authorization infrastructure. New code must use
> > device_driver_attach().
> 
> Besides the above, I'm not entirely convinced that we really need a
> compatibility API, the conversion of the corresponding subsystems didn't look
> too bad and I didn't read the initial pushback as a hard NAK?

There are several ways to say “no” in English. These maintainers chose
a polite way to express their reluctance to convert the interface.
https://lore.kernel.org/all/20261217114236.GR32164@unreal/

> 
> > Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> > ---
> >  drivers/base/Makefile  |   1 +
> >  drivers/base/base.h    |   3 ++
> >  drivers/base/core.c    |  32 ++++++++++---
> >  drivers/base/dd.c      | 119 +++++++++++++++++++++++++++++++++++++++++++------
> >  include/linux/device.h |   4 ++
> >  5 files changed, 139 insertions(+), 20 deletions(-)
> >
> > diff --git a/drivers/base/Makefile b/drivers/base/Makefile
> > index 435710f643a5..46859eaa81e8 100644
> > --- a/drivers/base/Makefile
> > +++ b/drivers/base/Makefile
> > @@ -30,6 +30,7 @@ obj-$(CONFIG_ACPI) += physical_location.o
> >  obj-y			+= test/
> >  
> >  ccflags-$(CONFIG_DEBUG_DRIVER) := -DDEBUG
> > +CFLAGS_dd.o += -DALLOW_DEVICE_DRIVER_ATTACH_UNRESTRICTED
> >  
> >  # define_trace.h needs to know how to find our header
> >  CFLAGS_trace.o		:= -I$(src)
> > diff --git a/drivers/base/base.h b/drivers/base/base.h
> > index 866b2beb6baa..61f49fc142f4 100644
> > --- a/drivers/base/base.h
> > +++ b/drivers/base/base.h
> > @@ -105,6 +105,7 @@ struct driver_private {
> >   *			   dev_err_probe() for later retrieval via debugfs
> >   * @device: pointer back to the struct device that this structure is
> >   *	    associated with.
> > + * @driver_lock: serializes binding and removal, including compatibility attach
> 
> This is a bit sketchy; locks protect data, and we should properly document which
> data fields are protected by the lock.
> 
> When it comes to the device lock and unfortunately some other locks, that ship
> has sailed, and there's new races found every cycle.
> 
> So, if we introduce new locks, we should document this carefully.
> 
> > @@ -1374,6 +1464,9 @@ void device_release_driver_internal(struct device *dev,
> >  				    const struct device_driver *drv,
> >  				    struct device *parent)
> >  {
> > +	if (!dev->p)
> > +		return;
> 
> I think there's a narrow TOCTOU race where dev->p can be freed and set to NULL
> by a failing device_add() after this check but before __device_driver_lock()
> dereferences it.

Yes, using dev_ready_to_probe() here is probably the best check. I added
dev->p because serio calls serio_register_port() asynchronously.

> 
> As mentioned, it is pretty narrow though, as it requires a subsystem to do an
> early dev->driver assignment (which we should really get rid of in favor of
> proper match() logic, see also [1]), and a concurrent sysfs unbind.
> 
> [1] https://lore.kernel.org/all/DKZ6PZV65PYX.3M9UEZC4ZMLLC@kernel.org/
