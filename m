Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571790;
	b=paB1VEy3aYLEfD7imLkydgejaXkQoxNiDC1q2gIYq+0XREeNgUeyoqB26l/c1zbWhlKg
	 L4QDnlsQ9zwZX2E7LKYhGQqhjZu/RWanaL7GZl/ASE3xBTJahi3RDmTpw5G633HdE6voW
	 G5P1RPbJfwqgz3p78/Y7GxlXfAkbJKR1hpOk/DRiy7DBm/J2MJIqNcv8YFmtcVk/cyGoW
	 El22pr6P0YQWT0lzE/mXwWpimxU3wiPA9nN7kkQcfIpEdC5VlNvWX8KZKaucgufmbZdDc
	 7iSVslKCzE6W28PICJXgr5wZ4i0eaPsYTJaNLXM3LvnuX/hNph/M0r3J4YlLu7sYBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571790;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xMNy2q9gSaG+h2cEH05FFXMQAfGpS+xd0dKbvF3c/1E=;
	b=Eol7s7OcHHQkfrKaBdzYjdXtfd8zAaTcpRcfmYnPXf5R8Hx1ajMfo8PT7FBLiCEko133
	 li8E9JjdL/cxvQRyXiMb11EQWPvUT3sxtd77Vxem6GsOX4r8I0pWGqzfEnY1qjQX5ED7Q
	 iPMZlDLEQ98DYIgO7JeMF/UEM9C2kk2bEcZ0+wWRakpjtLaUT7DW01biAt6tb+VDUR62j
	 9bnBZLJbVa0DWYLwzynMCJBl5Xvmhh/eTflSg19HIhCisjceRuVuZmgYbt951HlNM17Q6
	 3Xj8eT7NgJHJXoEd2TdlK1JiUOcFV4ddU9FJV9pPPwGX7cnhKcovZVuwJaGPslwQpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+v6Nzo3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1AD606A31F;
	Sun,  6 Dec 2026 15:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+v6Nzo3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19AE1F0093B;
	Sun,  6 Dec 2026 15:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796571789;
	bh=xMNy2q9gSaG+h2cEH05FFXMQAfGpS+xd0dKbvF3c/1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c+v6Nzo3EXsasIHRvqp5m/dd2Vqd1B2Z6zEGIUZuj/uiBb3sdeGh/zaNJVpcX4U1F
	 WZwGhnQ0yG58T4FO3wEguuzfyf605Dqy+CWwNyG5SFsdV5NWmeZsd+NfT2HYQX8bQD
	 fkrQnvvzQAhAOdJONxK0M/hevztnyuO6Bx5BIK2XTbJ4+uq+TJKPJc9Jh3Cl71QdJD
	 Ljdp3kI6t/QrebqM1tF2zq657jVcT3m4uEJygUUMNmKlry7Qz4bQ4Ifalwo+6pYaYp
	 tRZJfVnUeI1Di2D3CTXwJ8Lglu4yyAqCtSNlB/HhLXn8QEmIMbzARKMAA+AhVTf7PU
	 N0w+FU5Fa/87A==
Date: Sun, 6 Dec 2026 23:43:04 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	tzungbi@kernel.org
Subject: Re: [PATCH v16 1/4] revocable: Revocable resource management
Message-ID: <axWCiOyPC5RcH8Gq@tzungbi-laptop>
References: <20261201130303.14530-1-tzungbi@kernel.org>
 <20261201130303.14530-2-tzungbi@kernel.org>
 <sashiko-outbox-243373@kernel.org>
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
In-Reply-To: <sashiko-outbox-243373@kernel.org>

On Tue, Dec 01, 2026 at 01:17:41PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] revocable: exclusive context lock annotations used for shared
>   srcu_struct
> - [Low] revocable: missing Return section in revocable_init() kernel-doc
>   comment

Verified that these are valid issues.  I don't plan to resend the series
just for these minor fixes, as I'm still waiting for a go/no-go signal
from the driver core maintainers.

> > diff --git a/drivers/base/revocable.c b/drivers/base/revocable.c
> > new file mode 100644
> > index 0000000000000..a7fcda012f3c6
> > --- /dev/null
> > +++ b/drivers/base/revocable.c
> > @@ -0,0 +1,305 @@
> [ ... ]
> > +/**
> > + * revocable_init() - Initialize struct revocable.
> > + * @rev: The pointer of resource provider.
> > + * @res: The pointer of resource.
> > + *
> > + * This initializes a resource provider handle embedded within another struct.
> > + */
> > +int revocable_init(struct revocable *rev, void *res)
> 
> [Severity: Low]
> revocable_init() returns an int, but its kernel-doc comment has no Return:
> section, causing scripts/kernel-doc to warn when run with -Wreturn (such as
> during W=2 builds).

Ack, will fix it in the next version if there is one.

> > diff --git a/include/linux/revocable.h b/include/linux/revocable.h
> > new file mode 100644
> > index 0000000000000..577ee1a8dc17e
> > --- /dev/null
> > +++ b/include/linux/revocable.h
> > @@ -0,0 +1,220 @@
> [ ... ]
> > +void *revocable_try_access(struct revocable_handle *rh)
> > +	__acquires(&rh->rev->srcu);
> > +void revocable_withdraw_access(struct revocable_handle *rh)
> > +	__releases(&rh->rev->srcu);
> > +
> > +DEFINE_FREE(access_rev, struct revocable_handle *, if (_T) {
> > +	revocable_withdraw_access(_T);
> > +	revocable_handle_destroy(_T);
> > +})
> > +
> > +#define _revocable_try_access_with(_rev, _rh, _res)				\
> > +	struct revocable_handle _rh;						\
> > +	struct revocable_handle *__UNIQUE_ID(name) __free(access_rev) = &_rh;	\
> > +										\
> > +	revocable_handle_init(_rev, &_rh);					\
> > +	_res = revocable_try_access(&_rh)
> 
> [Severity: Low]
> Should revocable_try_access() and revocable_withdraw_access() use
> __acquires_shared(&rh->rev->srcu) and __releases_shared(&rh->rev->srcu) here
> and in drivers/base/revocable.c?
> 
> srcu_read_lock() and srcu_read_unlock() acquire and release srcu_struct in
> shared mode (__acquires_shared / __releases_shared), so the exclusive
> __acquires and __releases annotations trigger Clang -Wthread-safety warnings
> when context analysis is enabled.

Ack, will fix it in the next version if there is one.

> In addition, _revocable_try_access_with() and
> _revocable_try_access_with_scoped() call revocable_try_access(&_rh) directly
> in the caller's scope while relying on DEFINE_FREE(access_rev, ...) to release
> the SRCU read lock at scope exit.  Because DEFINE_FREE() generates
> __free_access_rev() with __context_unsafe and no release annotation, Clang
> context analysis reports &_rh.rev->srcu as still held at the end of the caller
> scope.

Ack, will fix it in the next version if there is one.
