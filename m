Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234246;
	b=Pf0hCPfTthLwUb54uzcprBHCI50ljov+BAvUwMCw/5CNgIKYhkbBHD9EEcG1WNTEE0Gv
	 5Gq+KE7lqJfDmEADVxkFgp7ym7gr5TAZ1mNyp5lZ8EtbfbHiq7JfO79Pr6sdVE/HFoIDf
	 xTtlEKnlivt+bta7hvUd79Zf7GjqayjrSwfAURM4LOrH3VnnEM6Lr37afRTYjqWRQII5w
	 Q/tjVlCAN6nkR97BKFoy17t2/GqnUZRL7cEoIl5P9L9SD4wvFQH0uqpgr1eU/ma3tMqwj
	 EkLtLKjx5t4HADCfJw6fosb2QgL538sMwYa0Bx9XaISFBbXWiKEGliJ5einutoyBVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234246;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Dd5F11s2idftF0QhL4Tx7MrwYpcskM090qRxMnq3VHA=;
	b=TfaZLXzf16Lzhhf3jzXaEyGZQhVcW2MprNlRkogq18+X7CmxykF5gYYDtnYkbAWiS189
	 uwVhycr0NFTJmutvLIkmPQ+P6+epduUIA/VS0Lq9TTCNzuyCUExext3PPVhms9xAfGE1j
	 gf3/86B4GJTWmAKUjeLAL9/b1M/l2+OkxUwH+JWAvxPjpZkKlyqXYsyzHv7NwvDd++B/6
	 /wzUhBh1/A1gRqY1eVecVFeC0a7JQm+vn8zb+4JYdcgaM8aMLlss16Tmn+ICouRbn2XQP
	 JBNXWJXoRL8vo5XRoM+M6qFLEvp8q51MZhmKMqPXj3k68I7FSMczIhRwxYxgOJtDq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MoTMtQ2r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FCD606A334;
	Mon, 14 Dec 2026 07:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MoTMtQ2r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0D91F00936;
	Mon, 14 Dec 2026 07:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797234245;
	bh=Dd5F11s2idftF0QhL4Tx7MrwYpcskM090qRxMnq3VHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MoTMtQ2r0K6gwF2nVDmJmlj07B284neO/aJ6uEO4aUMIUMeg7+oWZm18vzyVhA1/8
	 HOfbIMv24pzSyNtN9gfLTb1DAY7KGPtIMGg8xKpiHtVaeQf/TWKZ1qrPsSLPccNplI
	 5hmfQJqOsNQV34U+BsylYFbq8gy78XvoNGVY/W0k=
Date: Mon, 14 Dec 2026 08:43:48 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <2026121432-bagging-fraternal-0bbe@gregkh>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>

On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> > Tzung-Bi Shih (4):
> >   revocable: Revocable resource management
> >   revocable: Add KUnit test cases
> >   gpio: Leverage revocable for accessing struct gpio_chip
> >   reset: Leverage revocable for accessing struct reset_controller_dev
> 
> I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> can go next cycle?

I agree, this should get merged, at least the core bits:

Reviewed-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
