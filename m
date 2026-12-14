Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241143;
	b=sChYuxdn9bVmF70yx7IcgTPRgr9aobXEBIyqqsPQGeyfU09UNAwqF8kKVt1P1GLIn5/p
	 NXpVf0k+C7ptVJYO/spc5UTebyZBLjA6ExZPyWywmXdYgymVV3gyzw1veUgBFoBqxiu6O
	 elcZLzjGibw2RP0b664tLPDwJ9eVWGvcuwB8k9j6K3OUEn8R1KderGs+RQM8xrsy2enxH
	 MIofsrIReN67W+Gg5DrQao7JzY0uHqnzhnrrkJPwwO+1BoXWIvW9Djw7TmtQLqTlwFOT4
	 infhzmN48rK8mr0oa2LYAABt57eXcYwjcDrrgbRwV08GIt8xO0BY6yt6XtthzjtsQPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241143;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IWIYn2NcUGbN0kND5A36lCsCEorIDNVRL/b23Ass0Fc=;
	b=OzwYfCS8qnQtWiRi7ylLysGUDtb6x4kRGPkeyY/JNymnuHySTWEWF+8CH42zKT5rKk5M
	 asZekM8jptwqW1pR49Pnw9iJ/KRiJdHMh7IEgvGIH/Jx4Mgo19HY8Buz4Ar2QVrF6aveW
	 ZgNKS4HGm1TheoCg9KZxwRNpZ9p7h+868ZygOYby3+0mWxfejiZn587Q3QNNWXgBw9JTs
	 /v+1mk9u4c4HdNvHoR47NsCIpbS8BzmP0eqXe2kbqN9W06pVU0Du+e19T4lPEf5WN4P37
	 IO+5iTLv4uUzpCGoBLV+hKhKOzzKhDVhGMZsZsq2FCxlvHXIP0lZQ3M4nqfXG485EJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cS61bDHF;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8967606A327
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 09:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8967606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cS61bDHF
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 271CAC59;
	Mon, 14 Dec 2026 10:36:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797240972;
	bh=FXI37JUcm8biHgQV0LjUwQ0/KNRv0CuMNMWBW+nDHt4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=cS61bDHFpk79ogWb5t9XKc5yRJyVirzMzZ1YSdTyrTd/Em1yDa9g4FWy+r/t48eDm
	 26uFYkc619vbQoIFknOMpqIDuiveHhxOH+aoWZ1N3SZS1e4fm+l1KWsazzIn/p2v9c
	 7YeSveEckH654EMGlMtzEZQpQ76mFN1tUcHiqR0E=
Date: Mon, 14 Dec 2026 18:38:56 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Johan Hovold <johan@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <20261214093856.GI2111496@killaraus.ideasonboard.com>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ax-fTqnkq-EmLz3d@hovoldconsulting.com>

On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
> [ +CC: Laurent and Jason ]
> 
> On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> > > Tzung-Bi Shih (4):
> > >   revocable: Revocable resource management
> > >   revocable: Add KUnit test cases
> > >   gpio: Leverage revocable for accessing struct gpio_chip
> > >   reset: Leverage revocable for accessing struct reset_controller_dev
> > 
> > I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> > can go next cycle?
> 
> I don't think this is ready yet. The interface and implementation does
> not have any Reviewed-by tags and the macros that change control flow
> stand out a mile.
> 
> My concerns were mostly with the API and implementation, but I haven't
> had time to look at the reworked interface since the revert.
> 
> Others had more fundamental issues with the idea, not sure if anything
> has changed on that front since the updated interface. If the impression
> was that this is not going to go anywhere, that may explain why people
> haven't really paid attention to this yet.

For anything exposed to userspace, I think this API is a bad idea. And I
still haven't heard any convincing explanation why it would be better
than proper reference counting at the cdev level.

-- 
Regards,

Laurent Pinchart
