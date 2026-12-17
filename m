Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510250;
	b=RXdbsoDHjWQUpTFJnBObF9BnBZuggfpuKFEqnUzPH6q572WFyeyql40+Njy+Hz2sUOHF
	 ky6EQxayBAyZPa2e74W4sQ45KlIImx4IQcEO0lqmMwCQsdVq1yw6VS6Gl06ac027NDEZ3
	 hsMq5hCtKyBvofzzVg7ULfxe+NXXAVk3kEZAxSb99Xjs/5wq4Y/mfsr6AuSdK8UzKc0rL
	 wxhqXU5ULtHFMsVAsupPVyxAKvQXHR2RyCBt5M0rmJvmL8HMGcm5LJNUdR09VD7VSQMsa
	 /dXiIw50lu4qaKKvRt8C3uv1/WqIhnMglsYsR2dG1KTdjCoMGJw+8t6bWK28FceinAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510250;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=+3zkdeyY5P81R/rh6ZCkzvcqE7/fdBQUzFq7c3YtAKg=;
	b=AopVWLb3Dvgqf4HzuBmQwikHzMEvkHFeM6Vsyx1picg07EQcT/PiiJmPQ8n/voWldqa6
	 Jl3McDjS7QNT8qkY+W6TEVjzA1TZAV0+wAtB26EMhc+Mpt52MZ81dao1HXK+4I6aSrvYd
	 efBSx1B169nQLoZbWhSc/Zo46Y8NvuvIXGyzmdFJUCn/ZezjXkKDkInwp+nn/grZ/39yk
	 j+qZg9VJ/5vqqw5cpflYMLdg9bphHFx76Vz0MuOui5B0fTgPseDEYlEZD12LMWlOXE47Y
	 QilT8Q3KTTN+XQ5ga0QSXEB+ds89Hxm6IloliAQk4n2f5kmjwonoK967JBEWrUJngwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr0lQt1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A51606A31D;
	Thu, 17 Dec 2026 12:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr0lQt1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E862B1F00936;
	Thu, 17 Dec 2026 12:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510249;
	bh=+3zkdeyY5P81R/rh6ZCkzvcqE7/fdBQUzFq7c3YtAKg=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=Cr0lQt1veoST9H05J8b3F6wGTduWH8lUVzvg0FALiNR5F0GhJPTv6LKpOI3ttYpYa
	 DD3b4UZy80pNDq+Nh8LZAZt1a73XqWE6IHcpoaipkbH+AfDZkNFRKePRn3EwNKzajo
	 aEpQuS968Y3qou19h7g1zuc2Fe5qe3EpN7Y9wMWiicx93J2d/SDsZ/aBVG2fnWy7q0
	 EhoE0rjHVNqZHDxrMXYx42jemPW4oDD9qKNkXcFyUkdG8d11P8HVLiMc4T6b0fBxf5
	 Mk3/0UtA3oLb9QboZP219XLolqZ8VojJZnEtV+phLTIaETE0flwpLecgLLlgDdXAPg
	 Q4OdabrDpRH6A==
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
Date: Thu, 17 Dec 2026 13:24:05 +0100
Message-Id: <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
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
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com> <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
In-Reply-To: <ayOc2m3w74jJvnFE@hovoldconsulting.com>

On Thu Dec 17, 2026 at 9:27 AM CET, Johan Hovold wrote:
> And it's not just about the implementation, it's also the implications
> for the driver model where random resources can now go away from
> underneath a driver that is still in use

There are no (new) implications for the driver model. The driver model's
lifetime contract is that device resources must not outlive driver unbind.

Class device implementations have to synchronize unregister() with the file
operations of the underlying cdev, such that drivers calling unregister() f=
rom
remove() (or via devres) can safely release their device resources once
unregister() returns.

IOW, we have to revoke the association of the underlying cdev and any open =
files
with the driver and drain in-flight callbacks to complete before releasing =
the
device resources.

Subsystems use different approaches for this. The most common ones are srcu=
 or
rwsem and some flag; the revocable implementation makes this more convinien=
t as
patch 3 demonstrates.

In general the goal is to synchronize an asynchronous scope with driver unb=
ind,
and not to revoke individual resources.

(However, there may also be a few cases where this can make sense on a subs=
ystem
level. Patch 3 also provides an example for this with struct gpio_chip. AFA=
IK
there are (legitimate) cases where a gpio consumer has no lifetime relation=
ship
with the gpio producer through the driver model.)

> (just because someone is hell-bent on causing mayhem by unbinding random
> drivers through sysfs).

I'm not sure why you are framing this as if we only need this to protect sy=
sfs
unbind; class device implementations don't know about the underlying bus of
their associated parent device. So, they have to be capable to deal with de=
vice
unbind e.g. caused by hot-unplug.

(That said, drivers should follow the driver model's lifetime rules regardl=
ess
of the unbind reason.)

> Sure. I'll look at it again after the holidays.

Thanks!
