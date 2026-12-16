Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434146;
	b=mb4kXUusVAUMtJi0Z/KcNQUD6tFDjX1u1F+mI1m9vvREOHcgL4JXKVbRWUnFuCbb/H1L
	 tYRYiMGsnEesjOtaH37OBBe51kvuI8QJNhlQFq9ODCI5wXbk54X+Kbwcfa6YJrQWdS1+L
	 0Z+uJwHsnhIgfRBVnU6Uq1HlwF2lQgeNkyN6kf9vEPedvWtcktIMkFEf1un5gQ+f5ZEip
	 uglMJFwo0r+W+vuWjm9KayltEAizZd+5IXOJ/zdjWcgMSJNdH4OOcGxKl9Aj8VXhP+xsy
	 16oswFnt1vC/DvZ6Yn5b0qV35Bi5JTCCym6c9+PtSibxyhTAsPliDBnxQ66c2qybarw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A6b9Q/DFNmpC2vgP29aRH8i5wAKc+5yLwADrB0F3s1A=;
	b=saGjXv/INcWeQZSod1kpz/Yf61ZfGdAMEUqynTgjP2tD3B3NH+SkV+3x+2lcPbN1DHHY
	 qiAULGfeO04EEAihgS6mBfuZ9A+wNKR7gTeHhEpjJzE3EWdc4lr1mODPl+xBykBK/k1f6
	 JBSwtrqzVx+jash8rKo6loW8NgDOWzTQUQRNNf3qwB8bS743HpSHm59grFFNEYuWnccCD
	 e45K+BPjZkTvEUB/DdpCue3aOMYUM+7zL/6ZXNOPW0PmDZ+CL8c7d9qx27CCRVJ6nluqr
	 GQDPd/QQIWZBI6jrYNHoL3EbsVbtscgmTDeOncXf7rj+ODZxheRp4kSTvqwvMiy7Zyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgM9YsBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9A583606A320;
	Wed, 16 Dec 2026 15:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WgM9YsBz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5336E1F01566;
	Wed, 16 Dec 2026 15:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434146;
	bh=A6b9Q/DFNmpC2vgP29aRH8i5wAKc+5yLwADrB0F3s1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WgM9YsBzOcMof8grVZRbTblKQRuRF7BkSqK8DjP9McDy3VRuu9KDSzc4ihXbWmATQ
	 cWVWk3bwtWCdrNf7BMX0THQXYopvj0Q8nh9v58L1+bPbypg1hjaA1B81Svo0XFRPgV
	 bFayO8Sth7UZ1T6yqf4TaznzbGE/TapR0J0IRH2/Y2n3GJoorMmKnFmOVZLijJNMbN
	 UnxF/wbedjp5wjlW7N7dGGjH0l1pLGcK5eyUD7RFe8aCWEDUsJxlBvQILLFQZ6h0CG
	 tZmDdsWnapwsVecsyelNealKIMecaik3jZVNyGEsl6m4IDN9JMYk+OsQ2vPaV5vf5e
	 tx9TLnQ5MwL/Q==
Date: Wed, 16 Dec 2026 16:15:42 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <pjxhkjxl6qd54mljkhojoc6sson2du4udabfk4drx4vfyfkhvh@6lkcscbmeszs>
References: <20261207033612.161242-1-tzungbi@kernel.org>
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
In-Reply-To: <20261207033612.161242-1-tzungbi@kernel.org>

On Mon, Dec 07, 2026 at 11:36:08AM +0800, Tzung-Bi Shih wrote:
> This series introduces the "revocable" mechanism, a synchronization
> primitive designed to prevent Use-After-Free errors.
> 
> - Patch 1 introduces the revocable which is an implementation of ideas
>   from the talk [1][2].
> 
> - Patch 2 adds KUnit test cases.
> 
> - Patch 3 transitions the UAF prevention logic within the GPIO core
>   (gpiolib) to use the "revocable" mechanism.
> 
>   The existing code aims to prevent UAF issues when the underlying GPIO
>   chip is removed.  The patch replaces that custom logic with the
>   generic "revocable" API, which is designed to handle such lifecycle
>   dependencies.  There should be no changes in behavior.
> 
> - Patch 4 transitions the reset controller framework to use the
>   "revocable" mechanism.
>

...

Regardless of where the discussion goes - this code encapsulates what we
already do in several places in the kernel in a convenient API and as such,
I don't see why we would reject it.

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

> 
> Tzung-Bi Shih (4):
>   revocable: Revocable resource management
>   revocable: Add KUnit test cases

The Ack is for the two commits above.

>   gpio: Leverage revocable for accessing struct gpio_chip

This must not be queued that late into the cycle, so please leave it to
me until at least the next cycle.

>   reset: Leverage revocable for accessing struct reset_controller_dev
> 

Bart
