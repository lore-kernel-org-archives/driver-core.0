Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247352;
	b=lbFOyn0Pvj9eilRPACeuDRq85J9w8Bh7mfLBM1317IdFxoSsXGEC1eDfNVmy1wEjHOUK
	 FN95eeZH2QdC/pBoEHK78TFR5WA9Q9kGAqfaRIXZdCLpFvJm2besJdLAAxpaBaWB7BoZH
	 zfp/Pg8h8RmSzS0ZLMreA9zhOoaIT6I48v6FiiWOIEyLZ8XD9XOkmH40T+nm2RCXawYOn
	 mGdys2l9ki4R2my0olmk0JzH5H3HtF6EAIiG+agtSewUHx9N7dLBsiZPtFowRn/omXSIl
	 gvwqJApttH3BF1zgCiaTHDIqgB+t+XEMrz5G+O4pm4qbw7l1M4mRfIJWMDDwchkBQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247352;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=BzOp+S1nkRVYD2opI7l6EpNfawl66x+A4rLtc8NTEAY=;
	b=Zs0uqFSF79eCv+ei6l5fM3rtE1tuJVnmXtJyDDddlZiiwPld2+HL0eQ5UiQQXEMCxvYC
	 lL0HW9+TADcxFUVRbyia2hKKJap1q7I/w2rvH8S3BNKZUFt892c9U9vCq94h6cuHCtMn8
	 SykuQs7eIU29bmtUKwnnowNbVgoWpIp59vmjbAdSr3k5cxTbZAcrOWGqtetSLA+NhDm1u
	 SJrqLIjtF9U9X90W6QX53qrCIrUk4sGc7W2mzk2KOTP43S0q9ty6+xzcLgB0iJWnYScr3
	 CZ3/wDWrM7+y4NUg5/f8+941ClOTlv7P/u7PzkIHLrvy2Cy3UXqll26s4Ztb0Y30n9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/PQU9Dj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B72A606A693;
	Mon, 14 Dec 2026 11:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/PQU9Dj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C741F01569;
	Mon, 14 Dec 2026 11:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247351;
	bh=BzOp+S1nkRVYD2opI7l6EpNfawl66x+A4rLtc8NTEAY=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=L/PQU9DjdQHAtJO0lIYxpTMiOkTo1ZxlP4TYHxwlQv/9X7FO5pTTpfV/xjrJ0LmsV
	 sykQz2bZ9KiepQdw+tvk5NZPzlp5/GckaaDxqW4AcwokLQvzOEwLHiC4TYv0EM8x1j
	 2U5ufP4KpRcXZ2diH8F8RTiu59qGYSG1Iqpdf6uDCxkcHUtai8+wCvUrW5mLk+pxM7
	 3Gkip2UmBQNYCBJ1N/b+J2ZgIWIU9TXOui7uMWI68OpqHFltllOBkk6QPbPBtpC/N4
	 htNzCYxIz2vpKue6EzQ3K6SEq7Nmbtm5P5XtEVA2LFttmc3J6IBi4nta9AFKnXZrCW
	 tjzl0fIVIhv0w==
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
Date: Mon, 14 Dec 2026 12:22:26 +0100
Message-Id: <DNKF0GWWJC5I.3TVSDQAJKB4AQ@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Tzung-Bi Shih" <tzungbi@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>
To: "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>, "Johan Hovold"
 <johan@kernel.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <20261214093856.GI2111496@killaraus.ideasonboard.com>
 <2026121433-sliver-foam-c656@gregkh>
In-Reply-To: <2026121433-sliver-foam-c656@gregkh>

On Mon Dec 14, 2026 at 10:59 AM CET, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 06:38:56PM +0900, Laurent Pinchart wrote:
>> On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
>> > [ +CC: Laurent and Jason ]
>> >=20
>> > On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
>> > > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
>> > > > Tzung-Bi Shih (4):
>> > > >   revocable: Revocable resource management
>> > > >   revocable: Add KUnit test cases
>> > > >   gpio: Leverage revocable for accessing struct gpio_chip
>> > > >   reset: Leverage revocable for accessing struct reset_controller_=
dev
>> > >=20
>> > > I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio=
 and reset
>> > > can go next cycle?
>> >=20
>> > I don't think this is ready yet. The interface and implementation does
>> > not have any Reviewed-by tags and the macros that change control flow
>> > stand out a mile.

I did have a look at it over the weekend and used it to synchronize a char =
dev
against driver unbind in a class device implementation; please see more bel=
ow.

>> > My concerns were mostly with the API and implementation, but I haven't
>> > had time to look at the reworked interface since the revert.
>> >=20
>> > Others had more fundamental issues with the idea, not sure if anything
>> > has changed on that front since the updated interface. If the impressi=
on
>> > was that this is not going to go anywhere, that may explain why people
>> > haven't really paid attention to this yet.
>>=20
>> For anything exposed to userspace, I think this API is a bad idea. And I
>> still haven't heard any convincing explanation why it would be better
>> than proper reference counting at the cdev level.
>
> But this is not _just_ a reference count issue, it's a "provide access
> to a reference counted device that is around in memory still, yet the
> backing device is gone" issue.  It wraps the complexity of using rcu for
> this (which is what rcu is good at), in a way that _should_ be simple
> for a subsystem to use.

Exactly, a reference count does not help to deal with a bounded lifetime mo=
del
that the driver model implies, we have to synchronize against driver unbind=
.

Let's assume we have a class foo, then drivers want to be sure that after
calling foo_device_unregister() the subsystem guarantees that there are no =
more
callbacks from the class (i.e. fops callbacks) reaching into the driver.

For this, foo_device_unregister() would simply call

	revocable_revoke(&fdev->revocable)

and all struct foo_device_ops callbacks can be guarded using revocable, for
instance:

	static long foo_ioctl(struct file *file, unsigned int cmd, unsigned long a=
rg)
	{
		struct foo_file *ffile =3D file->private_data;
		struct foo_device *foo;
=09
		revocable_try_access_or_return(&ffile->mdev->revocable, foo);
		if (!foo->ops->ioctl)
			return -ENOTTY;
=09
		return foo->ops->ioctl(foo, ffile, cmd, arg);
	}

The other accessors, such as revocable_try_access_or_return_void(),
revocable_try_access_or_skip_scoped(), etc. are very convinient as well.

Of course, this can also be implemented with raw SRCU etc., but this API ma=
kes
it more convinient.

Thanks,
Danilo
