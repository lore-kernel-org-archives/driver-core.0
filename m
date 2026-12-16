Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409492;
	b=ZqU3Iu5lKyO0pvuMT1qp8zXd9eAOOEOOQ/hPtStqMv9cdaxXslMIKYvsLqYznwk1SOsv
	 HZ7Pf3xsNdRlXayQGDCxYxgIamSCH0+XH+BHHdZroZIiV45WpYBJ4qBbSlTm7y5YMUd2K
	 6yEOSscwR8Qw+dK375llcng1zYrQhPflrbCxf0NN5dFr+qg6sL61PE98mn9o7pxp/S664
	 c4Um6dZ/oEyiM1df+JocVHJ4MpXbKUrxedJLywv7xjT7sQLCYy76B/f8h/ai20nN22hO9
	 Fe3NaHu0P1L2JjAuyksQZW4k6Pgl9kvrtLXeQU4q2Edv0m6J5N4X/RaCdD51avDJcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409492;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zdLD+g3eTwBN/MRAslDdYpLcFnkcCYbeztUr5h5AiNw=;
	b=0j2ShDKRAdKVftKcSofO7Qh9zV9NJ8EHnHVBTc+SU0MCGPDwoF1Ya8ymtGOJR1dfvZSe
	 UR/THXpTRJksUZ35e1YSpaUphYmVeOrfXKeel3ew1nE8r5SwVGyWzuIwv2BJCqGX/jZRL
	 ZYT4gkMSegVS/VwMP/g5nqxHBZb/sozMrj+/2cmUlYsxnRqaGp+40U56NLYi/8zUh2A4z
	 b/5+MMZ0vDe5QAwGuX5AhufNr/S6FH9mlddGa742nsC707UgrPwC31OpetcNBttcVj1b7
	 HAvD9ErD1Mc7w2rVPY8VeSnSkby34P9p0L7Q21MKUYSCQN3bBNWY0CWqkWOKadZQYCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVkuastM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 213D8606A31F
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 08:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVkuastM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B711A1F00936;
	Wed, 16 Dec 2026 08:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409491;
	bh=zdLD+g3eTwBN/MRAslDdYpLcFnkcCYbeztUr5h5AiNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GVkuastMVElfy9z7kLXMJTSllercSpTttygvcSVYWmxxv7Q8FeREpu+r9GLk2qDk4
	 +Z9p7Rbq9lmGOoKkjzSp0zAtDwDymZ6FdPPvdomtY46u7a3nfMPe8OzENqBz1ycvoI
	 khYG5XWLal2SPShzPYNf20AA1ZAam5iD5sGuZnhpn/+CCxZG573GLQWKO9kTKKuafR
	 lotun16Dpr9P3zoXQKHORPzRhdpVoYJvGwcsWnrlUfklBNlaGyBp6AWgXx3IOcVWKK
	 REH6mh2iip8V04uUakBCluPPotwzsuiy8qikWU3mgYtNKIcIquckhqhatE38oAKIEW
	 FrScCaIYRzLNg==
Date: Wed, 16 Dec 2026 09:24:47 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev
Subject: Re: [PATCH] devres: honor __GFP_ZERO in devm_krealloc()
Message-ID: <fbxqgoit45voteawc57ls5ct3dfdntk5dj32nb6dxlnqei2zsw@nzq7m24dzopd>
References: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com>
 <DNGN8E08CQGE.1CA6MRPRCFDCI@kernel.org>
 <axqrzU2Tx673dN1Q@ashevche-desk.local>
 <DNH4OG3IJSCS.3A2ER55A8ROGG@kernel.org>
 <ayHsHKWuMF9Uq136@ashevche-desk.local>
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
In-Reply-To: <ayHsHKWuMF9Uq136@ashevche-desk.local>

On Wed, Dec 16, 2026 at 03:40:44AM +0200, Andy Shevchenko wrote:
> On Thu, Dec 10, 2026 at 03:38:33PM +0100, Danilo Krummrich wrote:
> > On Thu Dec 10, 2026 at 2:40 PM CET, Andy Shevchenko wrote:
> > > On Thu, Dec 10, 2026 at 01:58:16AM +0100, Danilo Krummrich wrote:
> > >> On Wed Dec 9, 2026 at 4:51 PM CET, Bartosz Golaszewski wrote:
> 
> ...
> 
> > >> There have been quite some follow-up fixes since then messing with kasan tags,
> > >> etc. (see __do_krealloc()), none of that is really straightforward.
> > >> 
> > >> It's quite unfortunate that implementing devm_krealloc() on top of krealloc()
> > >> isn't straightforward either, due to the node update that is required.
> > >> 
> > >> There are a few options to make this work that came to my mind, but they all
> > >> seem rather undesirable:
> > >> 
> > >>   1. Bring back __krealloc(), which was removed in commit 1c948715a159 ("mm:
> > >>      remove __krealloc"), which leaves freeing the old allocation (if any) to
> > >>      the user.
> > >> 
> > >>      It was removed because the last user went away, but I personally find it
> > >>      rather abusable.
> > >
> > > But __do_krealloc() doesn't free memory. The user(s) of it does.
> > 
> > Yes, this is exactly what we want: devm_krealloc() would use __krealloc(), and,
> > if necessary, replace the node and then free the old allocation.
> > 
> > >>   3. Always reallocate, even when shrinking, with the obvious downside.
> > >
> > > This makes sense only if we pass the page size boundary (or rather switching
> > > slabs) either direction. Otherwise there is nothing to do except optional zeroing.
> > 
> > There is also the KASAN bookkeeping. Even when the allocation stays in the same
> > bucket, accessing memory beyond the new requested size is an out-of-bounds bug.
> > 
> > krealloc() updates the KASAN bounds in that case, whereas devm_krealloc() does
> > not.
> 
> True.
> 
> > Being able to use krealloc() (or __krealloc()) to implement devm_krealloc() is
> > therefore desirable.
> 
> So, the bottom line is the best fix for this and other potential issues is just
> to move devm_krealloc() to use one of the existing *krealloc() implementations.
>

I have a thing in progress, I should get to sending it by the EOD.

Bart
