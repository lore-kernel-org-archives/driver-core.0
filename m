Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256044;
	b=Ncys/m8E0NLYneY0DaexY0KGZqUSiYhsz/PSJYwJ9WCKM15FRnSbwcMr9ZOYRi1SyZj8
	 c4uWC6pvqr2i7CPtqJzLSKosVRcOysMFtv/SQsjWu9G4rxlMm3/0r1zCf9GngJHgoWa06
	 DbmN4BzZYSblWgtSmK84tRN8hs+ZHHpTs47/TA3QHVcUKxQqoUfcowl008oKQZeFeRiUU
	 nLSCxNrKNGGqQPxM3qWMuvYil7bR2/NnZw6siZPnuc5hPHniwf6Lt4TIAALxOmpUH96kT
	 nQa7k72BOWKUU/IxEy/+AkmWQTTZ0LczIfniPVr4IcV+A4+JWNgSd7BENGfnewWlLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256044;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=/8Zj2XrqXr9Wxo79B2um08QGd1UwOUrCjQMjAKe3z+Y=;
	b=5NcB4b6SS+aIjd7rWPyYooovFfSkXqcAe6rTE3i6iyb0FXBQTKbS8A1m6PtAF/1y4dE8
	 71QyV+k24gyz9xhI30kiTYcy2t9u+vwZVpGLqVp10hRETTLYTDFObXCILDFWeMaJyZgYd
	 1gEa0ckrj2Rx9G08u8j4QKu4bemEujzEgdsAbflZTqP2JVNeSaxRbRzyBJjTZRp7KKRvq
	 tdzmOP2XGNeylt3WkOqtFYzSSyXze73oH9CrN3kHsstUIQu+p8xEDNs1u+lr9oEHMVZmD
	 f9DgrsGE7Tg82QBBMY6kpTapylyj3NWf5W1waVgE2RCMquAKMFDby7Z0Ntw53TfB4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+O5jJfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A2C606A31D;
	Mon, 14 Dec 2026 13:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+O5jJfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5847F1F00936;
	Mon, 14 Dec 2026 13:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256044;
	bh=/8Zj2XrqXr9Wxo79B2um08QGd1UwOUrCjQMjAKe3z+Y=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=S+O5jJfBDKcmQLKERCSgv4WDsutBBPZOOjBRsusNuD3MR0EfPq+4qozn0GeU6IEEw
	 JCgAjlzkMw36ef8guUbvddXF2kRWRY7ohC6ZRI5xDnHDgfEZ+roG/PylJ/GH9PMtQH
	 iF3w7atdE/WJPETEZwPmOXr84yH5rjJw6JeskzuT9prGJsOPt86wOMd3xrE7r16qkV
	 BVEutT42SWNh1ZurXGVEpzI/LDcMVBHJ/oNS7yhYjysX6XH7rM8XW4/3eUTtVC9Shy
	 r6FkdFoaJXAQN9qSZUe5A70UfBfk7ta9W6vXKtcO+6rsKZjgBaCGqvo1lEvEXO8SQY
	 j0cgRYJj27bSw==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 14:47:19 +0100
Message-Id: <DNKI3EHNXAIU.3QV3CHW3LZPZ2@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Johan Hovold" <johan@kernel.org>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Tzung-Bi Shih" <tzungbi@kernel.org>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>
To: "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <20261214093856.GI2111496@killaraus.ideasonboard.com>
 <2026121433-sliver-foam-c656@gregkh>
 <DNKF0GWWJC5I.3TVSDQAJKB4AQ@kernel.org>
 <20261214125721.GJ2111496@killaraus.ideasonboard.com>
In-Reply-To: <20261214125721.GJ2111496@killaraus.ideasonboard.com>

On Mon Dec 14, 2026 at 1:57 PM CET, Laurent Pinchart wrote:
> On Mon, Dec 14, 2026 at 12:22:26PM +0100, Danilo Krummrich wrote:
>> On Mon Dec 14, 2026 at 10:59 AM CET, Greg Kroah-Hartman wrote:
>> > On Mon, Dec 14, 2026 at 06:38:56PM +0900, Laurent Pinchart wrote:
>> >> On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
>> >> > [ +CC: Laurent and Jason ]
>> >> >=20
>> >> > On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
>> >> > > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
>> >> > > > Tzung-Bi Shih (4):
>> >> > > >   revocable: Revocable resource management
>> >> > > >   revocable: Add KUnit test cases
>> >> > > >   gpio: Leverage revocable for accessing struct gpio_chip
>> >> > > >   reset: Leverage revocable for accessing struct reset_controll=
er_dev
>> >> > >=20
>> >> > > I'd like to pick this for this cycle, Bartosz, Philipp I assume g=
pio and reset
>> >> > > can go next cycle?
>> >> >=20
>> >> > I don't think this is ready yet. The interface and implementation d=
oes
>> >> > not have any Reviewed-by tags and the macros that change control fl=
ow
>> >> > stand out a mile.
>>=20
>> I did have a look at it over the weekend and used it to synchronize a ch=
ar dev
>> against driver unbind in a class device implementation; please see more =
below.
>>=20
>> >> > My concerns were mostly with the API and implementation, but I have=
n't
>> >> > had time to look at the reworked interface since the revert.
>> >> >=20
>> >> > Others had more fundamental issues with the idea, not sure if anyth=
ing
>> >> > has changed on that front since the updated interface. If the impre=
ssion
>> >> > was that this is not going to go anywhere, that may explain why peo=
ple
>> >> > haven't really paid attention to this yet.
>> >>=20
>> >> For anything exposed to userspace, I think this API is a bad idea. An=
d I
>> >> still haven't heard any convincing explanation why it would be better
>> >> than proper reference counting at the cdev level.
>> >
>> > But this is not _just_ a reference count issue, it's a "provide access
>> > to a reference counted device that is around in memory still, yet the
>> > backing device is gone" issue.  It wraps the complexity of using rcu f=
or
>> > this (which is what rcu is good at), in a way that _should_ be simple
>> > for a subsystem to use.
>>=20
>> Exactly, a reference count does not help to deal with a bounded lifetime=
 model
>> that the driver model implies, we have to synchronize against driver unb=
ind.
>
> That's what I meant. Sorry, I'm tired of repeating the same thing over
> and over again without anyone apparently listening. Every time the
> explanation gets shorter. Have you read previous discussions on the
> topic ?

I don't know, depends on which ones you refer to.

>> Let's assume we have a class foo, then drivers want to be sure that afte=
r
>> calling foo_device_unregister() the subsystem guarantees that there are =
no more
>> callbacks from the class (i.e. fops callbacks) reaching into the driver.
>>=20
>> For this, foo_device_unregister() would simply call
>>=20
>> 	revocable_revoke(&fdev->revocable)
>
> It unfortunately can't be that simple. At unbind/remove time you need to
> split this in two parts. First, a call is required to ensure that no
> *new* call from userspace can reach the driver. Then, drivers need to
> proceed to unblock ongoing userspace calls that may be waiting (for
> instance by stopping the device, synchronizing interrupts, and signaling
> wait queues or completions). Finally, a call is needed to wait for
> ongoing userspace calls to complete.

Well, yes, but isn't that exactly what I did sketch out here?

revocable_revoke() will revoke a pointer, which makes the below foo_ioctl()=
 and
other fops (including foo_open()) reject to forward to the driver, i.e. no =
*new*
call from userspace can reach the driver.

Subsequently, revocable_revoke() calls synchronize_srcu(), which will make
foo_device_unregister() block until all in-flight callbacks into the driver=
 have
been drained.

In terms of splitting this, I think it depends on the corresponding subsyst=
em:

Some subsystems are fine with 1. reject new calls, 2. drain in-flight calls=
, 3.
tear down hardware.

And some subsystems might want to split it up; nothing prevents us from
providing e.g.

	revocable_revoke_nosync()
	revocable_synchronize()

once needed. For instance, I think VFIO has this sequence:

  1. Prevent new opens,
  2. Call device->ops->request() to ask userspace to release the device,
  3. Wait for all registration references to disappear.

(Which I think also implies that userspace can indefinitely delay driver
unbind.)

>> and all struct foo_device_ops callbacks can be guarded using revocable, =
for
>> instance:
>>=20
>> 	static long foo_ioctl(struct file *file, unsigned int cmd, unsigned lon=
g arg)
>> 	{
>> 		struct foo_file *ffile =3D file->private_data;
>> 		struct foo_device *foo;
>> =09
>> 		revocable_try_access_or_return(&ffile->mdev->revocable, foo);
>> 		if (!foo->ops->ioctl)
>> 			return -ENOTTY;
>> =09
>> 		return foo->ops->ioctl(foo, ffile, cmd, arg);
>> 	}
>
> This part needs to be implemented at the cdev level where possible.

This would be a separate effort, currently (most) subsystems implement thei=
r own
synchronization on top of cdev.

Besides that, many subsystems share a single struct cdev across multiple
devices, i.e. a struct cdev covers a range of minors and the subsystem reso=
lves
minors to individual (class) devices.

Examples for the above are DRM, ALSA and USB; V4L2 seems to have separate s=
truct
cdev for each struct video_device?

Not saying this isn't possible, but synchronization at the cdev level would=
 have
to account for the lifetime of individual minor registrations, which the cd=
ev
infrastructure is currently unaware of.

>> The other accessors, such as revocable_try_access_or_return_void(),
>> revocable_try_access_or_skip_scoped(), etc. are very convinient as well.
>>=20
>> Of course, this can also be implemented with raw SRCU etc., but this API=
 makes
>> it more convinient.
