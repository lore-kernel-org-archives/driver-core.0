Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885227;
	b=CZN1ET6Fz0GyjkPVUNT5T4NwpZWGXk6pctX8IHJ3HBg6ZsTwCYjQx7MKofAae7XCq8XQ
	 2p1RdI8/j7coQMLPzxTMY9CWGLQSHoPiqS9HW+9esKoiRcX6fExmI8DiZBj3Ji1zb/rTk
	 QtjKlGeos/VwQwdHDQAa0jBJG9K91kosJHekc3Wq8C11wHJamzvdULrmp8qqBxpc5twp9
	 zbz6Ghf6h+pgAaARhVBNboC+4jdOBxgBpFk/+HyHc/P309yVqvrJAYdqY76u5kLdCSDKl
	 IPMPCbtABNRtK/smU1wGqfbGdSnJtt3IJP4nAs4vZOBxKAQMccmcl35vKql2znx8H5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885227;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=eXU8cfzz+H1TacvcR0KNIj+r6FPhxc1yyJOgVZqDm2o=;
	b=ASh+8RRl+jYuT6JA5FUT/kuaK/LCzXLwr/Up/gIN83n3g3HMBPtOOBwV4SvciwX2tHUJ
	 Nfml0yaoZt0AaPouXgL5/zkDnjUDnPa/wZgn52AwhgWvW58/ZYongNxSCEuEs2BpSN1LN
	 DcmO02OnKuVuFxAq7m5BqIMD5bswqJfv/O3+oFYYT0Qr7O3xTPS9IO4TuNfNA1WSV6xsZ
	 33lHmidC47pSC/avxJVyf1ydDabUcIiSWM3HWxu4cX+LczqyKBk4HAEp+B1qhB7lVDAb3
	 FWmWULrU2hEPo9ekMaleVBX201z1VFLD2NFex7gzl56mHKdKZRGonCQYe/lJLD/Q8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXCrdSud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6786E606A31A;
	Mon, 21 Dec 2026 20:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXCrdSud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916611F000DE;
	Mon, 21 Dec 2026 20:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885227;
	bh=eXU8cfzz+H1TacvcR0KNIj+r6FPhxc1yyJOgVZqDm2o=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=ZXCrdSudtksRDlD3IekJ3LAqsEDXvPtbndkibSEN+kIFwq0C5SojNZwiwK7vcuJH1
	 6AF74hGeTNroQ/VP3KQHDBQaAX5je4yRqzwKqXvBMfDPE5r/Ly/ySmpzI+VYomRlFK
	 DRKPJ19c/94HGdnxgRByd9xkzH57qq5m9+PNR10hwWNYShi/6UKBQg/aO8j8UTRK3Y
	 GCNQQpFZKZ3iAovCubZ6MPKvQah7uf+UbCChzMNMQVbYhD3e4SbSxYv4EH4RsCeYBO
	 ihFuvIlw3fD43f9z8rld7ditc3uPdLq9k6NTy0PIrZGUyLGqPjX3uX1TLRqxcpKdQX
	 eefT72WHj6XiA==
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
Date: Mon, 21 Dec 2026 21:33:43 +0100
Message-Id: <DNQP4DCSG1V2.3JF2EBZ4Z9MNT@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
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
References: <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
 <20261221170923.GG130723@nvidia.com>
 <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
 <20261221201400.GJ130723@nvidia.com>
In-Reply-To: <20261221201400.GJ130723@nvidia.com>

On Mon Dec 21, 2026 at 9:14 PM CET, Jason Gunthorpe wrote:
> On Mon, Dec 21, 2026 at 08:52:31PM +0100, Danilo Krummrich wrote:
>> On Mon Dec 21, 2026 at 6:09 PM CET, Jason Gunthorpe wrote:
>> > If you have narrowed the purpose to only be a helper to only fix fops,
>> > I would call it exactly that (fops sync or something) and I'd look to
>> > implement it using the negative atomic scheme kernfs uses and
>> > generalize that existing code.
>>=20
>> Maybe fops sync is a bit too specific, as there may also be subsystem ca=
llbacks
>> that do not (directly) originate from fops. I'd rather name it after the
>> synchronization point, which is unregister() of the class device.
>
> Yes, but that's a broken subystem for not providing a 'sync'
> unregister function. They exist surely, but do we want to encourage
> the direction of drivers hacking around it vs having the subsystem do
> unregister properly?

Yes, that'd be a broken subsystem, and no drivers should not hack around th=
is.

There seems to be some misunderstanding here.  What I'm saying is that the
*subsystem* is responsible to synchronize all its driver callbacks within
unregister().  This includes fops, but it could also include callbacks that=
 are
not directly called from fops.

Imagine a subsystem has some asynchronous worker that regularly calls into
drivers via some callback for some reason. In this case the *subsystem* als=
o has
to ensure that the asynchronous worker won't reach into the corresponding d=
river
anymore after unregister().

That's why I'm saying I rather see it as "subsystems synchronize their clas=
s
device unregister() function", independent from the synchronous scope (e.g.
fops) that produces the callbacks that need synchronization.
