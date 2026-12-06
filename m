Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598823;
	b=tYwDbd2oUJwUqjCE4o6Wu4J/y0dMSicuowN2pDPfvg5zAjNkb/xoS9xgbLXfl7y4+e6T
	 IR3q+rCVQodoWb9FlHte2Sqk2VJrs+vy0x+agp1nYlqD2c/IGbi8p1rzeiSEr1eVI+O+U
	 d97/I8NdeMoTA6d5L7jUwhEim8gWeXP5hp9oTWZrFB7ZJOzrBDid1SYI/6jrQGj5pp7vO
	 +8pEu10ifOoVK95veDSx39l6QZ23U26br9zRc5i0vDpWfBTyc5pT1dPyz4bG4dzg7VQvy
	 wgINGIXglgPApaaxNtunGrxQzRlBltkYt+AVFU7PrHLpsDHr9EUC2DSW0xC/KLcilIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G/qDOGk+Lj1WKQRSILRQV3/90UG2rxVMNhr+dcOfbVc=;
	b=qnJsXnhd0ysxDcAjrRVyyxmVFdwcelJ71YEln4zyq7FrqOBLu3N1g/Iwtcr2FBpKghMI
	 9UmiwdYJRK1Gn7wrS1HFiSfkgwQbvAoqeZYkP5+zkbest2b2C5+luasw1ufqAkJmd6Yg7
	 oLM4HwNFk1e9UpNPtOTOJOYvfTcU0aTD0ES4Nu95yw/iYBmVPJf7g3T8xRLyExMHnZCkx
	 8gaWD3WrszwxeZ171iXewmEAakzjk2cVOMV42Rs7qoV1G6EzdGFXHIDrBO86ZbwZpeLJt
	 W5rmoOcNLMhbfki7wdFsTeq8QCITUMJb8i54aZLdDzZic5Yzxy27F4SrwYGVg+y2BGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lx2uthxX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148FE606A322;
	Sun,  6 Dec 2026 23:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lx2uthxX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF091F0092B;
	Sun,  6 Dec 2026 23:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796598822;
	bh=G/qDOGk+Lj1WKQRSILRQV3/90UG2rxVMNhr+dcOfbVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lx2uthxXX8IUthbkDq4pW/H2pHgUms50Imqa3ulxG790oIWXSYcJ47ljVyPcP0Ytk
	 4YG8QGUoLX6sgrN+Io55SCt+94SqZfd4v8eh6QIoDYjMKcZvcU5QgroDUvy13ujDdv
	 oYYibxjce6BIfJsxotZcqNN4BB9/eP2XZpSYYM6I=
Date: Mon, 7 Dec 2026 08:13:37 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v16 1/4] revocable: Revocable resource management
Message-ID: <2026120733-fancied-flop-4bbb@gregkh>
References: <20261201130303.14530-1-tzungbi@kernel.org>
 <20261201130303.14530-2-tzungbi@kernel.org>
 <sashiko-outbox-243373@kernel.org>
 <axWCiOyPC5RcH8Gq@tzungbi-laptop>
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
In-Reply-To: <axWCiOyPC5RcH8Gq@tzungbi-laptop>

On Sun, Dec 06, 2026 at 11:43:04PM +0800, Tzung-Bi Shih wrote:
> On Tue, Dec 01, 2026 at 01:17:41PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Low] revocable: exclusive context lock annotations used for shared
> >   srcu_struct
> > - [Low] revocable: missing Return section in revocable_init() kernel-doc
> >   comment
> 
> Verified that these are valid issues.  I don't plan to resend the series
> just for these minor fixes, as I'm still waiting for a go/no-go signal
> from the driver core maintainers.

Sorry for the delay, been busy with all of the fixes instead of looking
at new stuff like this.

Yes, I still really want these patches, the idea is sound, and the fixes
are good.  It should be used in many more places other than just these
two examples, which is a good thing.  So if you could fix up these minor
issues and respin this, maybe we can finally get it merged...

thanks,

greg k-h
