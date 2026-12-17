Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496029;
	b=J+krG4Nb38sKM5uOFRaxbeC77uMXZr1DpFVyAJtTY20uKzQxyIZnEeqAgftjfD1O7XXF
	 QoOIt9maiRh75StpyFpDV+Kp4Ig8RcBR7WtFwpxBKntyq72SCLdXtwa/AhpXo2qLPxRTo
	 VD+MXXuEuVyZWXOdr+6fJ2rRmHRaqArbOqcwt/7DJrtok+vuZOAZSAMZqoSVR+NOR1cQh
	 1F87ev460/2w6J/4hOOB9U6Ko2BaRAPJX9Wbk3Bol5b76YCAabjUVwe1JptNKoCzcpCUt
	 zCl2avzkYD27qDKbDV7oa+ShRuNreoehY+krIjHtHKWU4amtLOmQBP2NATRkk20XdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496029;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5mb7JwTMagON6TrL5n1UO4HAw6F9eUi7oStAgGbvEIo=;
	b=4VuEhodvsVGU35iR89oPixQK+uR5mwU8O7yzfdTQ4wiR/Qv4NK4n3P9gAYcMG0UeDWIL
	 POi46OY3ygIQFztcW2oELpu326//OvF/4S53bfitBef6izwY8sXQiWMOJZOmmHc13gzdI
	 s+xvFztQ8OijOq16pGjjeh2NYT6A544JUoTJpRFQNG2Ph25jqBB2+ET8GwrJ392AKOpX7
	 MRX21+VDd46jDtcknBc8gu4LEbczJstEyLQLjPP20emfAvhRkOvWWityGwcvs3yxAAG8y
	 688U/xNE811lge7IGlw9dh2hQpvR45o1mlAouu5a1PbjSO7z4LBv/EFY6QIt1rfwECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXdFZRck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F8B606A32E;
	Thu, 17 Dec 2026 08:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXdFZRck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C4E1F01564;
	Thu, 17 Dec 2026 08:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496028;
	bh=5mb7JwTMagON6TrL5n1UO4HAw6F9eUi7oStAgGbvEIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dXdFZRckTHq8S3mf1KiTixM5KW60CmEWOqF819vSiArtJNGLniq153NUnioG775mk
	 Ig8VcrVNF0k38NusJhiegcyCGguXHc5FgUDvGXFMWwKojxtV0per6UCqpr8DjFJPk7
	 pwsiJSzK59zKOEaJBkimpEy80fdJ3t0ZpGbSq9hZGDi1JrDs4lN47MD1P+gZ4NpKh2
	 uSoYUkuvCQhyOgmUhHazMy0Lwr1Nr/2FVVd3NOgZ61k7g6ofRCIqIopTXRYZs7lQRB
	 YStPaW1khUAkrr6q702XLiDFqXyrZRVGwxbLSp/W6sAx8HOER/hZs6x6ndfItDmWhC
	 TrzwyAATIdVmw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xe6pO-0000000CnW4-1E8s;
	Thu, 17 Dec 2026 09:27:06 +0100
Date: Thu, 17 Dec 2026 09:27:06 +0100
From: Johan Hovold <johan@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <ayOc2m3w74jJvnFE@hovoldconsulting.com>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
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
In-Reply-To: <DNMBHA09SS7T.1X578I917BUGP@kernel.org>

On Wed, Dec 16, 2026 at 06:01:39PM +0100, Danilo Krummrich wrote:
> On Wed Dec 16, 2026 at 5:13 PM CET, Johan Hovold wrote:

> > I spent a lot of time reviewing this leading up to revert last winter.
> 
> Back then there were indeed some issues that needed to be resolved first, and I
> also pointed out a bunch of them.
> 
> > And I'd really like to get a chance to review this properly again before
> > it is merged.
> 
> This was left for review for over 10 month since it was deferred, which seems
> fairly generous (also considering the scope of the change).

As I mentioned, I was under the impression that this was not going
anywhere given the strong opposition expressed also after after the
revert and didn't want to waste more time on something that was
stillborn. So it's rather 10 days (since Greg said he wanted it merged)
than 10 months.

And it's not just about the implementation, it's also the implications
for the driver model where random resources can now go away from
underneath a driver that is still in use (just because someone is
hell-bent on causing mayhem by unbinding random drivers through sysfs).

> If we really defer it again, please let's keep it reasonable for pending users,
> and make sure we can land it early next cycle.

Sure. I'll look at it again after the holidays.

Johan
