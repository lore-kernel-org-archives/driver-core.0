Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626006;
	b=Z5WcTEQiTEtHL9doWb/+NQdhULlG2PFjHuf/rPfxnms/iESjuJDh4CPRgxaPvIjhA9/z
	 6r1t0sTdp/OniVW32KKY9Np2mEyTGuR+othpj6Vd+x7FycfEXtaQm6blflt0mrLhh2kfh
	 bZbxAXJUudOABoAcks6isjsy60ILeahZNLoUulqEyH95ZgFeqqAnI4lON0ieNIAooG2te
	 wJukgSiEEa9EgpmwXOHUmhJmXlrXqCzPTF5rSs4KMUq83ij9dWlNDRmbjl2SiVnunslvu
	 fFUaK/X+90iULCDdxoMWdHEt2TATrjliZiFTY6oH8bh0jvPeqC58avOBVobXCKcb88w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626006;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=KkxN2cV7CUR980oyPpISmbAdAoZC/UEc6igSR0rDLxA=;
	b=ebqLT5oNjVt50EOGbf8xaR844kR/MEFR/TZywWl/dwkFM0HWYaHDKeyiHJGFVy3cf70e
	 DR1l650G3+7q8YXgIX5wQ0lOht/kWZurfxgihw2BVlr4xmgp6a7MA893GFUzcm8jA1VKT
	 3cSQRloXLBomoW74RjkrUeemjawZ67MYVRjr+zmqi4iEk9oz/vw1yllViCYC6ozXxIwYd
	 I6+MbC1vkjTrAShLXzXx9g9dUzvZfXhx1M29IPes/UpAn3m+rZV7caXX4a03CidaZv1H3
	 h4k01MqX0jKHD+Hf2Ow4VcoSg3EVq/jQlLq+OOblV5osUg1rWvvXNmw4t+o7svzAgVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/NWy0dx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC00606A32D;
	Fri, 18 Dec 2026 20:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/NWy0dx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5331F000D9;
	Fri, 18 Dec 2026 20:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797626005;
	bh=KkxN2cV7CUR980oyPpISmbAdAoZC/UEc6igSR0rDLxA=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=d/NWy0dxY5015EWXGhTCDfXqZbJcjBf+CClOvZ3RlLSIVVNBcxKqb2mWg1jzJFx7g
	 InRLWBleWeJDzxcYpfczqamMUlbcBZAC9YJpB9zb6EJmTxn6KCvBNWFH++tjlmZwv2
	 2QGaiDGmCoOhjzfqrXhaxwhg7QzjsLP1uQQzG8jgTXD1b4oduySTxyc9YzY6hO0Vt3
	 8DVbqSK04KZ7z4pt0dMwhDB8xv6UnYTEgp6FqaDMvC2Nwq0MKd4sCPf1Ms1rs+NATB
	 etEHrg10QEzfrzljelbvYUbWjotfZ1dRhkqmfQbpqU895t+tc0vFVBwOeyK1+rfS0G
	 tGLGpkGJehqiw==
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
Date: Fri, 18 Dec 2026 21:33:22 +0100
Message-Id: <DNO58GWOMVVD.3Q9DWS59YQEDR@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 2/2] driver core: Add a compatibility API for manual
 driver attachment
Cc: "Andrew Lunn" <andrew@lunn.ch>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Johan Hovold" <johan@kernel.org>, "Greg Kroah-Hartman" <gregkh@suse.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <dmitry.torokhov@gmail.com>
To: "Leon Romanovsky" <leon@kernel.org>
References: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
 <20261217-driver-attach-legacy-v1-2-64c90fd93600@nvidia.com>
 <DNN6OEKFDGE4.7A1CQZ3DUL6K@kernel.org> <20261217185243.GD32164@unreal>
 <DNNB8M70HSA3.1VKO6I24X9EQV@kernel.org> <20261218072916.GH32164@unreal>
 <DNNW2Y07E8KZ.3VU1W4S1V707Q@kernel.org>
 <cb1894a0-804b-43d1-a1cc-981b89208840@lunn.ch>
 <DNO26HJM78MB.2XEED3NM3E44I@kernel.org>
 <eaab10e5-77ae-4d27-a1fc-87116999009b@lunn.ch>
 <20261218190248.GI32164@unreal>
In-Reply-To: <20261218190248.GI32164@unreal>

On Fri Dec 18, 2026 at 8:02 PM CET, Leon Romanovsky wrote:
> On Fri, Dec 18, 2026 at 07:37:36PM +0100, Andrew Lunn wrote:
>> > What does it take for your tooling to properly work? Is it enough if a=
 patch
>> > series applies to your tree?
>>=20
>> Base the series on net-next, and use the correct tag in the Subject:
>>=20
>> https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html
>>=20
>> It will then get picked up and run.
>
> It is a little bit awkward to send driver-core series which is supposed
> to be applied by Greg and/or Danilo with net-next tags.

The series would contain a networking patch and if we use an immutable bran=
ch it
would land in both trees, so that seems fine.

>> > If so, I think we could split out a prerequisite series that has only =
the
>> > relevant driver-core and phy changes and subsequently merge it with an=
 immutable
>> > branch?
>>=20
>> That could work, but it would be more normal to merge the core now,
>> and then all the other parts in the next cycle.
>
> Agreed, given that the merge window is almost here and we are discussing
> just one function call, needed only in driver core.

Sorry, but I don't see how this patch could make it into v7.4 even if I wou=
ld
not have objections.

We are discussing adding a new lock into the the absolute core code paths o=
f the
driver-core and v7.4 is expected to be tagged in two days, so this patch
wouldn't even make it into linux-next before the merge window opens.

Something like this would need significant soak time in linux-next.

> I am also unclear about which part of driver core we are discussing.
> Andrew and I are talking about providing a "legacy" API with minimal
> changes to PHY for now, while Danilo is proposing a full PHY conversion.
> Is that right?

No, although eventually that would be great. :)

For now I'm proposing to *not* add a new driver_lock, but do something clos=
er to
your approach from v1 (or rather use device_trylock() together with a
device_driver_attach_locked() helper).
