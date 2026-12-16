Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440504;
	b=vzd1NAYrCD/nwbtIreTCJWSYwWUomHnL3CG6mRBzNIJzEizYMi5keDk0hey7keZrJohs
	 KaMlRdLAY/BYAroq+vHcquj5V/0KtiMLXFyNaHGQW4aqEBM+vU7kkmUUaegpIVYgP7EWJ
	 rOBV9g3zvs8N47frYsGtl1eRT/JAiV9kBFNaHYEt1fxILkeR4eWy5Y1JSm+037NNORbLk
	 gmpU52xfAcyv26kXmF3LzMgRv/hei3yLu460UXlhGhxhKQSGSZt7GTxVdpoPBDrLhOKXN
	 DW+Nl5h1iC64WxLT7sHZ1rqMPrcQod41RB7ee3b54FBJcqq3LUTOClrnkXPp5pZ1pvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440504;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=G1G2c7USzC08MDuwi4tiCQAnEpvIk+GucYUgPZGGfBM=;
	b=lwcWi4kQ61p5J4Rlhg+eEo0ebH9I0F6eqrk6LTgrJXsQ2M/i/Mu7Cm8W36jFxJkTuvjq
	 OprgEtpOwxc1TRmNHs8vigaOofKLiSDshXIS7l8kfJI1mfkL+Py98bVhO5cMYmtPpTHfZ
	 wC/8EqCUNuiBsbdAFJRIokOl6sbo7MInMg+oMsK3xp9kPhu8nAVubBHx11wX0OXdG3+Tu
	 EUCOiek+137fWUWF3z6XogpcYqOUosldYLvis7JOwITHKnsXCKTFQnNAnalZ+jpyx1uzy
	 mIYtzAasLe9Io5ECCkkvjqyQEkwhHZXBoQXmYvBc7w0Oo2uhwCsI8e/Y7PrABE6J2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJzJNrfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C1E606A327;
	Wed, 16 Dec 2026 17:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJzJNrfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0622F1F0156B;
	Wed, 16 Dec 2026 17:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440503;
	bh=G1G2c7USzC08MDuwi4tiCQAnEpvIk+GucYUgPZGGfBM=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=SJzJNrfIXYydTP1wT5kaueddriDdYGjNWJvWFWNHumPFlyH2DmGO/5r711uSic/YN
	 W6oWZsvVKOY8EStFA4V65h9hQ6iRu+1ut0jQ/JV9a6hxsQ+1HyGIYY2hE1O4kuG3sc
	 HKVg+WIk/oeuBTXBU/u4Tt01/oQVJHpJhv1hCjSFAQwiIT2HfqHQnlX5AYB9jW3qys
	 dAGsZlNJ3YTYNBNFwPbhY4Ww/Z6hMFeoJ32CDwxtT2XIeMgZfTeDiW0ikPvdL0t/T5
	 XffTYB/4OxUN1izw3NxXd3njPNySuZ03rMxgXX+8SEIsPg3HOw2EvyBqJWAArGblp8
	 +5uF3VQHUAuqA==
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
Date: Wed, 16 Dec 2026 18:01:39 +0100
Message-Id: <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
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
In-Reply-To: <ayK4mBvTmt5VJJNs@hovoldconsulting.com>

On Wed Dec 16, 2026 at 5:13 PM CET, Johan Hovold wrote:
> On Wed, Dec 16, 2026 at 04:41:58PM +0100, Danilo Krummrich wrote:
>> In fact, after using this, I'd even argue that they are a significant pa=
rt of
>> the simplifications the API can provide.
>
> Generally speaking, magic macros that change control flow make code
> harder to reason about even if diff stats may look impressive.

It's not about making a diff stat look impressive, it's about making the co=
de
simpler and avoiding potential for mistakes. And after using them I think t=
he
helpers achieve that.

I suggest to have a look at patch 3 and convert it to open code things with=
out
the helpers.

> I spent a lot of time reviewing this leading up to revert last winter.

Back then there were indeed some issues that needed to be resolved first, a=
nd I
also pointed out a bunch of them.

> And I'd really like to get a chance to review this properly again before
> it is merged.

This was left for review for over 10 month since it was deferred, which see=
ms
fairly generous (also considering the scope of the change).

If we really defer it again, please let's keep it reasonable for pending us=
ers,
and make sure we can land it early next cycle.

Thanks,
Danilo
