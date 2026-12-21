Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872503;
	b=DDGn6mBIXO+ljpUSgTr17p8QHRYzHUD0Ij+wFD/rUm8kS2yihTmRQTgOiSXbPMmcLxTn
	 jLfs2uLRRofGWa2AvrTzavAmUPlqKrwVOhscWtScoZ1IuPL1JBlB1dnTYH2VNKVu6xGJY
	 m4JbdVy195IfeqKhdFkBcc+fgzGzaiwigi2PcXt2NXIu9blJEIS7rW7no3igJQwEVrlfQ
	 pdndzpFKMEeJvyqG+PN5NBMeKRKGc4cOokX2BR/77lGsmr4qH5lmqDGE0u/4Lu0ypeIEd
	 P8Rp+4jVDAnUmHuooRpsDUHB1QkRZNhX14zSqukUbAlUTg1vwBRKQUaXFDAp9cbRjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872503;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=NB8XKp3B/NhCt+9KceToJ7TQokXd5LM+ttvb/2pdf3A=;
	b=troQFDKpvIK/Zs01VzDY/V5npp17JY5Ocssz8mToH+yQcuKxdMwXVqkuoXS1wYdbFp4V
	 xWcDiVTWPwzxgmf9dwv9dpeJ1csSopgpp/f6WiwwPZ02VNAd0cxjTxEnpfLWEhZv29nJc
	 HxztWsonTZ9t5lts7j4tkMtQoIXLNkF2RfZbk9Psc86VSIf+VXsiKpHbvS2UbDkULJGlP
	 C9CZC84k9kUY0ohkGIi82tpay2H/pF5s7M/AbTD64FJd3XsuOpRcbTt/rAMcbXjr2WuMh
	 FrRFc0eGF6bKMy3sGR2eDq5LRe68fyNLmm5IJiMcNabWxeMO7cGV8lQSsN9jpL++ThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzWoKXJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C89E606A31A;
	Mon, 21 Dec 2026 17:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzWoKXJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517801F000D9;
	Mon, 21 Dec 2026 17:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872503;
	bh=NB8XKp3B/NhCt+9KceToJ7TQokXd5LM+ttvb/2pdf3A=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=bzWoKXJvzR41rDIn9o1iBPVyfnDtQCHYsCNu37BoBwQO6vu5BHclCOarMHLApWWHB
	 0c5Qtabj3lTUqA5wE4ag+/N7HZ1+Z0tMkkDENWQkaqEx8RRdVMjNiVN6Yxek228LC4
	 ya0RPzBW39usnEVL4H59P+6XoDHeM1Q61aF7551conl+MJd07zG2A+wdQ7gkKWOVeD
	 DlHMizsjSoJEfCdP3GKY6utGV6TvJ2HD2M/W/jORCo9pNm51oGFzgRowVeIghN6YwV
	 It3N0UylyhpBhxOuGpCnmvgzA3LtKs8M2ounIj0RQrRGGPFDXjUQKJzriDDaQ7rQuX
	 bUZic9KfhF0RQ==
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
Date: Mon, 21 Dec 2026 18:01:38 +0100
Message-Id: <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Johan Hovold" <johan@kernel.org>, "Tzung-Bi Shih" <tzungbi@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, "Laurent Pinchart"
 <laurent.pinchart@ideasonboard.com>
To: "Jason Gunthorpe" <jgg@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
In-Reply-To: <20261221145933.GB130723@nvidia.com>

On Mon Dec 21, 2026 at 3:59 PM CET, Jason Gunthorpe wrote:

> Every series so far I looked at has included abuses of this mechanism.
> Using it in places where driver bound is already guaranteed, or trying
> to use it to make a spaghetti mess.

[...]

> Making the driver bound contexts clear in C, with assertions/etc would
> be a nicer thing to work on than ignoring the concept and trying to
> push data-bound revocable, then taking SRCU in places we already know
> are drvier bound just to follow some idiomatic 'safe' pattern.

Yeah, that should not be done; in all previous replies I made it very clear=
 that
the intended use is to simplify cdev synchronization in subsystems.

In a previous mail [1] I gave this example, in foo_device_unregister() one =
can
call

	revocable_revoke(&fdev->revocable)

and all struct foo_device_ops callbacks can be guarded using revocable, for
instance:

	static long foo_ioctl(struct file *file, unsigned int cmd, unsigned long a=
rg)
	{
		struct foo_file *ffile =3D file->private_data;
		struct foo_device_data *foo;

		revocable_try_access_or_return(&ffile->fdev->revocable, foo);
		if (!foo->ops->ioctl)
			return -ENOTTY;

		return foo->ops->ioctl(foo, ffile, cmd, arg);
	}

What I like about this is that it makes it explicit what we are synchronizi=
ng
against from a data point of view:

The contract is that the driver's private data is only guaranteed to be val=
id
between foo_register() and foo_unregister().

Now, in C the private data is often stored in the allocation of the class d=
evice
itself, so allocation wise it might live (much) longer. But, the contained
structures and pointers are cleaned up after foo_unregister().

> This is my fear, the mechanism and marketing encourage people to just
> use this *everywhere* without any thought to what they are even
> doing.

I also said that if we are concerned about the name calling for abuse for
individual resources, we can rename it to something that more specifically
points at synchronizing cdev fops in class device implementations.

> For the basic concept of data-bound revocable, I think you broadly
> discovered with Rust that in a properly designed environment almost
> everything is already in a driver-bound context already. The places
> that aren't point to some other misdesign, like missing cdev locking
> :(

I fully agree, and I'd even go further and drop the "almost". In Rust all s=
copes
(i.e. registrations of work, workqueus, IRQs, bus and class device
registrations, etc.) provide this guarantee at compile time.

Technically, anything can provide a new lifetime scope that is simply bound=
 to
the driver-bound lifetime, where the scope synchronizes the entry points in=
to
the driver.

The only case where this doesn't work without limitations is where drivers =
have
no direct lifetime relationship (like through the auxiliary bus or PCI PF/V=
F),
but still share resources. Or IOW, where a driver's own driver-bound lifeti=
me is
is completely unrelated to the resource lifetime.

We've recently discussed DMA buffer sharing, which is an example for this. =
I.e.
the DMA buffer lifetime is completely unrelated, whereas a mapping an impor=
ter
creates from the DMA buffer would be constrained by both, the external life=
time
and the the own driver-bound lifetime.

The reason I say "without limitations" is that for instance one could actua=
lly
come up with a lifetime scope for importers that can be revoked by the expo=
rter
when the exporter unbinds. Now, an importer could restrict the lifetime of =
its
own, say class device registration, to the importer lifetime scope. This wo=
uld
provide the guarantee that all the class device callbacks will always see v=
alid
imported buffers. But it would also be a rather pointless, as effectively i=
t
would pretty much mean "importer shuts down when exporter unbinds", so ther=
e has
to be some driver visible revocation semantics of some kind.

(And to clarify, it was never about discovering this fact, it was about fin=
ding
ways how to express it language-wise such that the API still guarantees tha=
t
safe code can't produce undefined behavior. It wasn't trivial to get to whe=
re we
are today, we had to come up with rather complicated Rust core primitives t=
o be
able to express this, and there are still a few more minor things left to
polish. For instance, it was just recently confirmed that upstream Rust wil=
l
provide a langugage feature that will allow use to prevent leaking registra=
tion
types from safe code, which is the reason why registration constructors
currently have to be unsafe.)

[1] https://lore.kernel.org/driver-core/DNKF0GWWJC5I.3TVSDQAJKB4AQ@kernel.o=
rg/
