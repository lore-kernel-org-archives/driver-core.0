Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612728;
	b=d3Gi8XdT2i3EfXTjI8/E8yb357dk054rwmBlvdu4v/VhWVRqycQNN4SA7fFN7PmYodr6
	 u8SD92TiyzQ9qaygGMh7696dtOeYVlIfwCfpg/US1iLf7RJQvJByrF7h4iNna8+bPb0sm
	 T/mL/8P7q+H+Kqhen+AOp9QOWIlg7wyfVL+11ljiUsOdKKeqlYu4aDvylk0jN04lgyvYf
	 wL++y9iVKi8oXSIOAQXAif3eiXtPbWor2Ezn/ULOTtF2WZJ2i7YtVdH8AUptsNGgvoGEl
	 EXhRulOQp59Wy1PrwYVkXux5suCU+r17+IgTGM8/ERonyoBa7YH0L/u5UwFjpfgGTLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612728;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=FAL6msgwwnv0eXpH6/2YUbYfWryq3SWZ9nEU1obmgf4=;
	b=EhFDMzGWzF+DDO4FZu0ekn+8TWV4HtUnXohSj1J2k7GpDS1LnZgVKZ2y68lqDP+NYj+q
	 Bw5vwbOjS/Ybb0ac1cq2jvahX2QXolUqEu8ABX1MfreO0cXtPxofsOSMPlNtBBM0wme+n
	 AsP7ffWKErXnEcK7m4Ndku+v1tmuo4T6TiZojrQpuOf/6pfudFkbNmedui0+M8JGan0jk
	 FrCfIwIHbQjtQqAbSpKDGqcvrsXTGoE6li5MYKedVeZ9Yb+qV996H7xrdLiKawjR7ulo6
	 v0ETE1DLx3DUQd03MdnRVk8PN1ryu7wp3xgd1xo6ORSj8Z2Y27XvEWJDDeWA9zu6Aaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTacEre3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C8B606A334;
	Fri, 18 Dec 2026 16:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTacEre3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B136D1F000DB;
	Fri, 18 Dec 2026 16:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612727;
	bh=FAL6msgwwnv0eXpH6/2YUbYfWryq3SWZ9nEU1obmgf4=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=aTacEre3l4afOCsmyNYRlC1Fr0Vr35HnNU0FTAStk0a7lFwFVgI9W61fFyEivTlVj
	 vIpiz0VmAQoEcPzoUG5IAXmMHmpg8r6T3S6z4H0gon2zmkCAiwt00HHUMZozB7j//n
	 x9kg0M9qzzkATgzBIz6D4Hy6/KbU9W1vQ2hSl8e2aOAJep2Aj8Vf5j3EMWz+RurqbJ
	 02KuHBvdMrD0CmoobWenzjEzSvUYw0vR4NRsGyd6p+n98k+6xtVueStlXBRGB3xnnJ
	 bNBznsU8jZhNpgA3s98XYuGnD50GmZB6lCRns7uhOmlxC72tcJsENld+pQ3WX94Uy5
	 74SDm60v0sFWQ==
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
Date: Fri, 18 Dec 2026 17:52:03 +0100
Message-Id: <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Tzung-Bi Shih" <tzungbi@kernel.org>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, "Laurent Pinchart"
 <laurent.pinchart@ideasonboard.com>, "Jason Gunthorpe" <jgg@nvidia.com>
To: "Johan Hovold" <johan@kernel.org>
References: <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com> <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
In-Reply-To: <ayVXqi8FBOhq6OvB@hovoldconsulting.com>

On Fri Dec 18, 2026 at 4:56 PM CET, Johan Hovold wrote:
> On Fri, Dec 18, 2026 at 04:15:18PM +0100, Danilo Krummrich wrote:
>> On Fri Dec 18, 2026 at 3:22 PM CET, Johan Hovold wrote:
>> > On Thu, Dec 17, 2026 at 01:24:05PM +0100, Danilo Krummrich wrote:
>> >> On Thu Dec 17, 2026 at 9:27 AM CET, Johan Hovold wrote:
>> >> > And it's not just about the implementation, it's also the implicati=
ons
>> >> > for the driver model where random resources can now go away from
>> >> > underneath a driver that is still in use
>> >>=20
>> >> There are no (new) implications for the driver model. The driver mode=
l's
>> >> lifetime contract is that device resources must not outlive driver un=
bind.
>> >>=20
>> >> Class device implementations have to synchronize unregister() with th=
e file
>> >> operations of the underlying cdev, such that drivers calling unregist=
er() from
>> >> remove() (or via devres) can safely release their device resources on=
ce
>> >> unregister() returns.
>> >>=20
>> >> IOW, we have to revoke the association of the underlying cdev and any=
 open files
>> >> with the driver and drain in-flight callbacks to complete before rele=
asing the
>> >> device resources.
>> >>=20
>> >> Subsystems use different approaches for this. The most common ones ar=
e srcu or
>> >> rwsem and some flag; the revocable implementation makes this more con=
vinient as
>> >> patch 3 demonstrates.
>> >
>> > No one is arguing about any of that.
>>=20
>> Great! But then I don't see a reason we can't go ahead with this.
>
> Because it may not be the right tool for the job.

Well, it generalizes what what every class has to open code in one or the o=
ther
way. And yes, it would be nice if chardev could already solve this instead =
of
providing a helper, but I don't see this happen any time soon for the reaso=
ns
mentioned previously.

>> >> In general the goal is to synchronize an asynchronous scope with driv=
er unbind,
>> >> and not to revoke individual resources.
>> >>=20
>> >> (However, there may also be a few cases where this can make sense on =
a subsystem
>> >> level. Patch 3 also provides an example for this with struct gpio_chi=
p. AFAIK
>> >> there are (legitimate) cases where a gpio consumer has no lifetime re=
lationship
>> >> with the gpio producer through the driver model.)
>> >
>> > That's the concern, that this particular abstraction promotes the kind
>> > of thinking that this is about individual resources that should be
>> > allowed to go away at any point in time and leaving a crippled device
>> > behind.
>>=20
>> I don't see a reason why anyone would need to do this if the subsystems =
already
>> provide the corresponding synchronization as discussed above.
>>=20
>> If this would be a huge intrinsic motivation for drivers to do this kind=
 of
>> stuff, then it would be an indicator that the synchronization of the
>> corresponding subsystem is insufficient.
>>=20
>> Otherwise, this is nothing that drivers couldn't do today with e.g. SRCU=
+flag.
>
> Perhaps they should not be doing that.

What I'm saying is that drivers will find ways to do odd things regardless =
of us
providing a subsystem helper.

>> Maybe picking a different name narrows the scope enough to make it clear=
 that it
>> is a helper for class device implementations?
>
> Yeah, that may be a way forward.

If you have a good idea, please let me know. So far I couldn't come up with=
 a
name I find reasonable.

>> > GPIO and reset providers generally don't just go away unless root is
>> > unbinding the driver.
>>=20
>> AFAIK there are hot-pluggable GPIO drivers (e.g. USB ones) and there are=
 dynamic
>> GPIO aggregators, etc.
>>=20
>> So, a GPIO provider can go away without root having to do anything.
>>=20
>> Now, I don't know if it is possible or whether it makes sense to always =
enforce
>> that GPIO consumers are unbound before the corresponding producer comple=
tes
>> unbinding. If so, that'd of course be the better solution.
>
> We have device links that can be used to unbind consumers when their
> providers go away, regardless of how they are unbound.

Yes, I'm aware of that, but I'm unsure whether a strict link works in all c=
ases,
e.g. maybe some of them are optional, etc. Let's see what Bartosz says.

>> >> > (just because someone is hell-bent on causing mayhem by unbinding r=
andom
>> >> > drivers through sysfs).
>> >>=20
>> >> I'm not sure why you are framing this as if we only need this to prot=
ect sysfs
>> >> unbind; class device implementations don't know about the underlying =
bus of
>> >> their associated parent device. So, they have to be capable to deal w=
ith device
>> >> unbind e.g. caused by hot-unplug.
>> >
>> > Because this is largely driven by that. Module references used to be
>> > enough to prevent root from unbinding something that's in use. The sys=
fs
>> > unbind attribute added a backdoor without any safe net, and 15-20 year=
s
>> > later this becomes something that's suddenly a big issue for a couple =
of
>> > developers.
>>=20
>> It is not driven by this at all; remove sysfs unbind entirely and class =
device
>> implementations still need the exact same synchronization because the un=
derlying
>> bus device might be hot-pluggable.
>
> It sure seems to have been driven by that (gpio, reset) even if
> revocable started out as a way to solve the chardev issue (for misc
> devices because of an implementation detail with those).

I don't see how you get to this conclusion.  Anyway, my point is, the fact =
that
subsystems need to implement this kind of synchronization doesn't go away
regardless and is completely independent of sysfs unbind.
