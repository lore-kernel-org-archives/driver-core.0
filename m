Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437595;
	b=HeRv2UK5WFvIkEP5FPyXj4QjwXS8EvFWl2FhbT/vAj0RZUgDf8FHushsOMhZta16tMe4
	 OrFCWi1jzOSjFzQFJ6so5Uhs2otpQWu7e7Y0jrBT6QHnOPAjw16M9a8FJ8Oyab6XotaWc
	 rJGlVoaTdGbcS2KR7KswwgyaVwEpDAE/t6I1KUVL1P8I4MCalVRcjYTTb6IX0ch7uosWE
	 f35QmmDRtMHE4ydFGCjfjWgZS8STDAC0hwZ1zOZW2eCNEyUvrlFvmreo/mcfJWJAkLYdt
	 HpmtCcR8q6/qC2KHvlaHRQV3FAqV+bZI9fIiAW/vrZMpdXW/pwQn3nTFCUxy8sxMD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437595;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A+rY9me+p1Ww/EasTI4iUnjA3NwN0e0F10GTwqfOyhE=;
	b=WezBXcDYzB//89QzLO24oHL3OJFzj/HdMcoyZz/aFHbUSmWlVONzFiO+b2cJadj2H4+b
	 BSlJlN4jG2PXebZR7ZMgzGzI4OUlAGVdaEPpXiRdQapsSgPzxtLR61vynoRz9LMzMIgvo
	 ErnEnAgrRFvlTV2j0VzIll5l/YeVLo+1GTVmJOhaBgMAWhAwIhucvjlspn/IHMGyMcc+E
	 9jAkSUG5fL76Tq8NQnaXlZ8a9gImCUHlvZ1o9i1okRV72CSK9ZwIBbkjJBqaZ7y4DIiRQ
	 O1XYpEo5yzlvDThleCTzmF2ooaXcHW94TjzB8z+xkooKzNdTYK5uRpX6ZxjYK6bBdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otF7sTdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58150606A31D;
	Wed, 16 Dec 2026 16:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otF7sTdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2101F01567;
	Wed, 16 Dec 2026 16:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437595;
	bh=A+rY9me+p1Ww/EasTI4iUnjA3NwN0e0F10GTwqfOyhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=otF7sTdDXALVdQ+3pkG5iDINHw555YDBn+UTr7CydP5dqMLeUhtAEondv/vJjqlEb
	 5om2+2Znmr5ZW+XVUA2bWyWUHEtQeHLJ6frkaIWy9fRj0lHzkqkDgZJL8o6ogBfIEX
	 5RreA3rPuRHvKU2GuPbnsYxOJIQXaGp7XS+3DFqEjHkADXTD5zveXQfWh9u5AzrNkD
	 PqmUOKD3GeVbbb0i+GaNwdsSSJUBA0ZJ4LxYAXB6EvRUhHQ42+BqGleLoh2zqwwPOp
	 zBknMfvSHTbemLEmfgO4XKUbbEYK8IEBe2+k9h2IzC/HtA4TKzUde716Pjo9/LpBZt
	 slP7ZM//SAxLQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xdrcu-0000000CiJ9-0w40;
	Wed, 16 Dec 2026 17:13:12 +0100
Date: Wed, 16 Dec 2026 17:13:12 +0100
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
Message-ID: <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
 <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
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
In-Reply-To: <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>

On Wed, Dec 16, 2026 at 04:41:58PM +0100, Danilo Krummrich wrote:
> On Wed Dec 16, 2026 at 4:13 PM CET, Tzung-Bi Shih wrote:
> > Regarding the macros, they are optional convenience wrappers on top of
> > revocable_try_access_with{,_scoped}() and make call sites shorter.
> >
> > If those macros are a blocker, I'm happy to drop them and keep only
> > revocable_try_access_with{,_scoped}().
> 
> Personally, I don't mind those macros, as longs as the their names make the
> control flow obvious, which I think is the case.
> 
> In fact, after using this, I'd even argue that they are a significant part of
> the simplifications the API can provide.

Generally speaking, magic macros that change control flow make code
harder to reason about even if diff stats may look impressive.

> > Also, Sashiko flagged some issues on v17 that I plan to fix.  Given we
> > are approaching the merge window, would you prefer to pick v17's core
> > patches as-is (and I'll send the planned changes as follow-ups), or
> > should I address these along with any API feedback in v18 for the next
> > cycle?
> 
> Yes, I did have a look at this before, and I think it should only be a trivial
> change for a separate lock class key.
> 
> To me that seems simple enough to land it now and avoid having to share a branch
> next cycle (or delay other work).

I spent a lot of time reviewing this leading up to revert last winter.
And I'd really like to get a chance to review this properly again before
it is merged.

Given the time line so far, there should be no rush here.

Johan
