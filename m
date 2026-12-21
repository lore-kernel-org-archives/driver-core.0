Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882756;
	b=qrTQlAgQA7/f0J+e3+aho2geD4y64OohUvRJwKrymaltK90Gf1m0NRpL0olNddbrJwoz
	 XtLebC347NSxMV8sQafIE87aeNaqx+MjgvxDc0N4zFkdLQKwe4t/pbrTWUzHa38Ve6ehG
	 Q/4GqnN21UU16gWS8CVBCO49M3drwE9WeVi78P/8SVkWbRMSOfjRGzZDXYw/nDH6qA7ST
	 XvRZd9nzxCDu6JYiYBHk7PUsC6VrBm9C+pqyl9yKkxe4v1QpUsIfO7zAVEfGq8SZnQXpn
	 pSbrdCtILt2yZjLgZx1LcBjbUScsOaTw4P+VcIT+yliVo8p/zv3Vy4QoMn8Us89lgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882756;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=fZQxZCse5OHwgWD7KdTtUiHuQO7V9RQ0LBABd7MJzLI=;
	b=qeIGyiWH6H2nD36T2/eE0b9LZI+Gxy1K5I5Yzj4cst14+ocLO6Xx//10IYqgaEJZEEgT
	 HEuU2WXq5x/Et2VO0zPv3qPTTU6lUfSDOYrHPx4NGGI2x5e7pdSoSr3iWTQ133ZG9eKR7
	 V75CqQ2mti4YF/hkeQTiaCIxmz8hwMOlOpIsqQBPn3hwrNP0WYkz1lf0Le5iDATSBQdgP
	 wbc4ftxn4QiV9H1pst5WkT+ZrApcnbCxPrUDGuwJJQtkwpmolWSx8D4iMn3YfPoY8ThvD
	 cVnH8+QyRZeH4KJAw94aiKQ7TIv6txhURO4f1lcXiQusWCP0wanKoYVZNWXCkI0dPcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PL+uRHvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E2A606A681;
	Mon, 21 Dec 2026 19:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PL+uRHvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086AC1F000D9;
	Mon, 21 Dec 2026 19:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882755;
	bh=fZQxZCse5OHwgWD7KdTtUiHuQO7V9RQ0LBABd7MJzLI=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=PL+uRHvfuUUYuF85auWBhD+jM1LW/tvxXNc0j8ldN+BQfYoTFlOvkuwjkUpWH9PG/
	 lQM7XZn/Mm+7C3/3P4PS4zY0FmO6g/TNEXDbgSua9QGwdbLN0c7GnY+JI/6u4PZx+B
	 mwFGKCRnuqFgVl0Mmh1gFV6RnL+2+YVSzdTvxrugtJY9gQk04HPiTClf6nY+8caFND
	 k41y4PecaD9yRyiS9KcA+vKscu2xoGO5wHS/zBcpN+2bd8tRJ+gd/SKQlVbSSP7GL8
	 Qlwb7F21gI5U/Ck46roYkt2JuuNcjDlplvNMNCY8PS3VzF57FmjSN4747ipKmXLCCO
	 wTL2YGIaNlDVg==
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
Date: Mon, 21 Dec 2026 20:52:31 +0100
Message-Id: <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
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
References: <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
 <20261221170923.GG130723@nvidia.com>
In-Reply-To: <20261221170923.GG130723@nvidia.com>

On Mon Dec 21, 2026 at 6:09 PM CET, Jason Gunthorpe wrote:
> If you have narrowed the purpose to only be a helper to only fix fops,
> I would call it exactly that (fops sync or something) and I'd look to
> implement it using the negative atomic scheme kernfs uses and
> generalize that existing code.

Maybe fops sync is a bit too specific, as there may also be subsystem callb=
acks
that do not (directly) originate from fops. I'd rather name it after the
synchronization point, which is unregister() of the class device.
