Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617387;
	b=JvGs4GssuoD05LBhVioUdD/bZINlNhLnm1Y7r3ZtRwnlCfD52WQvaTO6OEqwLkUtB+zm
	 t76Sgs/q0xYWY3QD5bggLlHy65Fw/YqYDgm9Xle+SecA7/46Gys681df11X1Lsw18RFjc
	 Ws+65moxDT0OgOsRRf+Zp8c5FPA3EwhNl+205OwycvEDX35n8GEyJeG8tX58FnPY3olEb
	 AXnhN6aEJumJ29V+mLSS6tSHtfA34VZrlAKM8TeA72H13ez098WMkJODuW5M96JAJYd37
	 Wf7cOZSYWRtrgA15MVP2t7caesP9IzD3N2Z4Jzb1lpgDBi8LT++YEHtPC2CgLrDRbjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617387;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=XsEe00JEO7iZsInbqYtRQWmiHLvcHyiEa/qxL/9IOSg=;
	b=k0x/rfes/W8Dpjn5MRf5pTl/0iwVCRq/fGb94+R0NTAgj6CricuNp2fYw3Ai0pEHG2cW
	 EBqg3s2XleqdTC6rPAzfKIvtrOvyy0t51kz6tS57QofQzgsc3Vm1mwnkUrLFalvcmmVff
	 DG4cGgODG50Da8jD75sFone+AY3otOjWqqxU/szaLIW4eI1u5HNjLDWwqG/JBO3YFjvZw
	 6gBjfNCcZIfI7fj3UId5eFZYEzIhs2gkAh/VcU4vbPPIGpf9I0jLtkD3juFOJRa0CAfZf
	 27mzh45u40ZHUNjvUbpZ8eQAZNCZUA4FT7t9PneTYR0uJe1jaiW9wCU8Xj26YmKhFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhuYhXSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD3E606A32D;
	Fri, 18 Dec 2026 18:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhuYhXSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E63A1F000D9;
	Fri, 18 Dec 2026 18:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617387;
	bh=XsEe00JEO7iZsInbqYtRQWmiHLvcHyiEa/qxL/9IOSg=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=QhuYhXSwZi9PJ19WYkOMIHAyaeGgPwZzlDzefR/LfueL+fIsozUK/FDbPyLrfzjtF
	 HdwVk7J6U/R2wN1XSu0juxei4jMyOW4543rMT8m3iGVcgzarCTKx12Yq2Qqj3edqRS
	 zlJ0MAqVNjZkFkvBv07his+a7zqxzEnoNibvXLLWAaK45PgdV6alejiYHqC5FTljJA
	 4V47g9Y/E9LCNm48ajmnETU9qvdl1eUKCPOSYvhBtczjD/thrZUVanLwFck2BX4TK1
	 TjVEQgn0Ym+BE+PJGBqi291RNjn4LjCedtzf4EomTFOIPsY2hT+MHaeqMqU8RqJxyK
	 BddbKdZmo7qig==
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
Date: Fri, 18 Dec 2026 19:09:43 +0100
Message-Id: <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Cc: "Leon Romanovsky" <leon@kernel.org>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Johan Hovold" <johan@kernel.org>, "Greg Kroah-Hartman" <gregkh@suse.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <dmitry.torokhov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org> <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org> <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
 <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
In-Reply-To: <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>

On Fri Dec 18, 2026 at 3:15 PM CET, Andrew Lunn wrote:
>> Sure, but AFAICT this only tells us that no driver is bound at the point=
 where
>> we check !d->driver in phy_attach_direct().
>>=20
>> Andrew mentions that the respective driver might be missing from the ini=
tramfs.
>> He also describes a use case where the driver becomes available and is l=
oaded
>> later.
>
> I'm not sure how devices actually do that. I _guess_ for some, it is
> as simple as down/up on the interface, so the PHY is disconnected and
> then reconnected. On reconnect, it maybe will connect to the newly
> loaded driver?
>
> But what i'm more worried about is cases where:
>
> 1) genphy should be used, because there is no specific driver
>
> 2) genphy should not be used, because there is a specific driver which
>    is loaded.
>
> This second is maybe racy,

Yeah, I think there are preexisting races around the access of d->driver in
phy_attach_direct() that can cause NULL pointer dereferences.

> So what i was hoping is that the core parts could be merge, and then
> the networking change submitted using the normal networking
> process. That will get the netdev LLM review bot involved, which is
> better than the generic bot, and it will trigger all our CI stuff,
> getting the patches run on a number of systems. We can then see if
> there are any regressions. That is a good start. I can also try to
> find systems where we have had issues in the past, and see if i can
> get some additional testing done.

What does it take for your tooling to properly work? Is it enough if a patc=
h
series applies to your tree?

If so, I think we could split out a prerequisite series that has only the
relevant driver-core and phy changes and subsequently merge it with an immu=
table
branch?

> We also might want to think ahead for when there are regressions
> reported. What choices do we have?

In the worst case, I think we could temporarily revert to today's
implementation, although this would require a driver-core workaround to all=
ow
genphy to bypass device_trust_prepare().

>> That said, I'm perfectly fine to add this temporarily if people agree th=
at we
>> look into cleaning this up subsequently.
>
> What does cleaning this up actually mean?

I'd drop device_driver_attach_unrestricted() and probably go with something
along the lines of Leon's original patch in [1]. I could also imagine a
device_driver_attach_locked() helper, which would allow phylib to use
device_trylock() before checking whether a driver is already bound and hold=
 the
device lock throughout the fallback attachment.

[1] https://lore.kernel.org/driver-core/20261105-device-trust-core-v1-3-1e5=
36825b4eb@nvidia.com/
