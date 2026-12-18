Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606923;
	b=1dTE2gwIgAwvU2+2XekttNoXwoQ3CnsrhixGrmEWCVMt/wvvDC92cboLTQv+LwelwU47
	 1bIwRjSDXtnGXMlfxGFnHcJUYk7sn2I3wGGHYArLhq6XnypcZOhf0YuiKdX351gpqgqox
	 vCxE7O6zWUp/BZaRY5TGSg9PIPvv4xEBN75dqB8ukeAB4vNoWECDTtKjcWOvnobpIPEjJ
	 tn1+wpMjoyuDWPpRWdfaZoRIMpfF6cRBdTEfDb3uyTWZVd1MGCRClhbJ4cNL+E4hhw+Uj
	 3AmpWvd86+kZvriz7vb6hlL3hS9mETm5p828tWarsr4WZHvXnmvXFo8R4FT19ycOz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606923;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=Z3nsrT6VErcIoTlQx6Z2UfL1fAnpVOZhpaioog67tj0=;
	b=3S/GmFYCOvVRa7lfbFtUeCYan3gE8y7MRvV51a1O5p99WofTeGY/cu9v0/VtReC3B3ai
	 1eqTj/mSOG6w899A+Gzs02/6pT62dclZ3zZU6fRB6oe8VhIqKSHwxQBA3My0qK5pO2Y4Y
	 8SLwYx+/1l2ApJTywmQiZOz5aw2OvT11sQSrC3IlE6XU+yNbRaZ6UK1Xxs0ImdRcRYCvO
	 2JWkQmUZocsSK1EEvoX5bUsWFoIOBfrwMNG35/H1dpKr/r4mFg+5Wt6B6T1uiPPtP1FVr
	 Efu+c4IgQoPHzXGyuWtnt55Vr1ctaDKNGs3cmpzf/zlxxZx5SWmVBICDiAUQi7ucNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IErWE5gW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A48606B103;
	Fri, 18 Dec 2026 15:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IErWE5gW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23821F000DD;
	Fri, 18 Dec 2026 15:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606922;
	bh=Z3nsrT6VErcIoTlQx6Z2UfL1fAnpVOZhpaioog67tj0=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=IErWE5gW9BWU6yiCp7JoWGOs1kPeLA0GfYwgEgUq9MnmTNRZ0Gs1EjChmCu4VyAQh
	 PaQ+tcmUg6lxyl3ba4n+ALaLhjSvlZf6po+8co1xYycVNpQUCZj4/tKX2WawZu4kq9
	 OIs6oKfRrUCMfsxTlj/684Ve94n5GlJ/Zv0nfIpj0AspMrIZFY4/BqMkN+S/29ZEZT
	 JwIkXgzrOQL4mqh5TOwPWum0CD4kVprcOyedNn7WzjzLPDpKK17LNELodu9+a1HLe3
	 ZsocD1oxaJt1OSV+U8RhPYtOkEEzgPJ/vcYDsEzSEoT7NzuTJkThUHULnI3G4xnyuW
	 HdZCc79NsY14A==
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
Date: Fri, 18 Dec 2026 16:15:18 +0100
Message-Id: <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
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
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com> <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
In-Reply-To: <ayVBwFveJMcD--Ws@hovoldconsulting.com>

On Fri Dec 18, 2026 at 3:22 PM CET, Johan Hovold wrote:
> On Thu, Dec 17, 2026 at 01:24:05PM +0100, Danilo Krummrich wrote:
>> On Thu Dec 17, 2026 at 9:27 AM CET, Johan Hovold wrote:
>> > And it's not just about the implementation, it's also the implications
>> > for the driver model where random resources can now go away from
>> > underneath a driver that is still in use
>>=20
>> There are no (new) implications for the driver model. The driver model's
>> lifetime contract is that device resources must not outlive driver unbin=
d.
>>=20
>> Class device implementations have to synchronize unregister() with the f=
ile
>> operations of the underlying cdev, such that drivers calling unregister(=
) from
>> remove() (or via devres) can safely release their device resources once
>> unregister() returns.
>>=20
>> IOW, we have to revoke the association of the underlying cdev and any op=
en files
>> with the driver and drain in-flight callbacks to complete before releasi=
ng the
>> device resources.
>>=20
>> Subsystems use different approaches for this. The most common ones are s=
rcu or
>> rwsem and some flag; the revocable implementation makes this more convin=
ient as
>> patch 3 demonstrates.
>
> No one is arguing about any of that.

Great! But then I don't see a reason we can't go ahead with this.

>> In general the goal is to synchronize an asynchronous scope with driver =
unbind,
>> and not to revoke individual resources.
>>=20
>> (However, there may also be a few cases where this can make sense on a s=
ubsystem
>> level. Patch 3 also provides an example for this with struct gpio_chip. =
AFAIK
>> there are (legitimate) cases where a gpio consumer has no lifetime relat=
ionship
>> with the gpio producer through the driver model.)
>
> That's the concern, that this particular abstraction promotes the kind
> of thinking that this is about individual resources that should be
> allowed to go away at any point in time and leaving a crippled device
> behind.

I don't see a reason why anyone would need to do this if the subsystems alr=
eady
provide the corresponding synchronization as discussed above.

If this would be a huge intrinsic motivation for drivers to do this kind of
stuff, then it would be an indicator that the synchronization of the
corresponding subsystem is insufficient.

Otherwise, this is nothing that drivers couldn't do today with e.g. SRCU+fl=
ag.

Maybe picking a different name narrows the scope enough to make it clear th=
at it
is a helper for class device implementations?

> GPIO and reset providers generally don't just go away unless root is
> unbinding the driver.

AFAIK there are hot-pluggable GPIO drivers (e.g. USB ones) and there are dy=
namic
GPIO aggregators, etc.

So, a GPIO provider can go away without root having to do anything.

Now, I don't know if it is possible or whether it makes sense to always enf=
orce
that GPIO consumers are unbound before the corresponding producer completes
unbinding. If so, that'd of course be the better solution.

I'm pretty sure Bartosz can clarify.

> We can deal with that by telling people to go away when they complain
> that hitting themselves in the head hurt. And we can enforce that
> message by tainting the kernel when they do so anyway.
>
> We could even consider suppressing unbind attributes.
>
> And if we really want to spend time on this (when we at the moment are
> drowning in real issues that need fixing), then we should look into
> unbinding consumers when their resource providers go away.
>
>> > (just because someone is hell-bent on causing mayhem by unbinding rand=
om
>> > drivers through sysfs).
>>=20
>> I'm not sure why you are framing this as if we only need this to protect=
 sysfs
>> unbind; class device implementations don't know about the underlying bus=
 of
>> their associated parent device. So, they have to be capable to deal with=
 device
>> unbind e.g. caused by hot-unplug.
>
> Because this is largely driven by that. Module references used to be
> enough to prevent root from unbinding something that's in use. The sysfs
> unbind attribute added a backdoor without any safe net, and 15-20 years
> later this becomes something that's suddenly a big issue for a couple of
> developers.

It is not driven by this at all; remove sysfs unbind entirely and class dev=
ice
implementations still need the exact same synchronization because the under=
lying
bus device might be hot-pluggable.

> Fixing this at the chardev level for the valid hotplug case may
> therefore be desirable

Did you see my reply in [1]?

Can you please tell me how you do this at the chardev level as of today, gi=
ven
that it is not aware of individual minor registrations?

Subsystems currently have their own synchronizations in place. How are we g=
oing
to ensure to not regress them? Who is converting them?

> rather than forcing every driver to handle any resource going away at any=
 time
> by promoting an abstraction like revocable.

Again, this is not a new requirement, the driver model's lifecylce mandates=
 that
device resources must only be acquired and held between probe() and remove(=
), or
technically devres_release_all() in device_unbind_cleanup().

And drivers should *not* require revocable themseves to deal with this. The=
 only
thing APIs need to do is to synchronize their asynchronous scope when
unregistered. free_irq(), destroy_workqueue(), canel_work_sync(), etc. all =
have
this guarantee, and so do class devices.

It's just that the pattern class devices have to implement is mostly the sa=
me,
so revocable makes this easier.

[1] https://lore.kernel.org/driver-core/DNKI3EHNXAIU.3QV3CHW3LZPZ2@kernel.o=
rg/
