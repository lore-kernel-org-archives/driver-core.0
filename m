Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571870;
	b=a18xHTQ2yuM+Nnqr5ok3HrfTQyXXxFw3lIpai6h5wrQyZeRlnPnjoLZoREhdAbRBoETU
	 8yOiddFIu5We8st/1CTpEn8tHcxc8/3+dFr2cXYOypBH9hSnduJKKF9Pu1fVbbzn+wn0w
	 +/h3boONtDwKaRnJ8sgCntPNspNDQ5sL9eJhlxprffy6PesuXTYulmeln8Zb6YM/cFjqo
	 PPUcn1SXW17dKPmOEO1pCsJ+vdAA5BcttBEQkXNAhO+hrnIFJdB/fcpSxxX1Vg1wy8VI2
	 sBY2M+FJbkSibEJVHZZUfG1Wwxg9HEOx5dHUWbkuWsQ63yZX/MsHnd7ekaQccRQeXvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dvCw+5V7QB8j1o5KRa/eTIyvq0BuYpWPXjm4ZpYUE/U=;
	b=vFnrDxceb9gyI7nn4Z0XQ5+h6izDS1iHwW7u374vcNSgiDDjQzbutKtY2/qz13Og0RA5
	 DQr5UxQDvbEMcUR8oqnwl7CGrfdIox+Dpj4qsTn4oq6omUkWpbgu4bMgvA4Vw9hPYg02N
	 6Q/+s3jjte5Cu6LoKo12GJM8LJ27QAJ4JMBCzh5nAOBeYI3WFeq3VA2LqXBp1TowCKilH
	 5VmoMGBeKzoT+mwO4FpsYX3D7MRQOm/ibstXt5P40lxVK+hdPbJs21XLQA/Fmyw4cmIbD
	 0RmCU0/0G2I6SlWF9T7a0P2RMxATB+pKRHAmjA+mS/mvkisEdb+VjvpS2GIP+tfXn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlxruFbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBADD606A31F;
	Sun,  6 Dec 2026 15:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlxruFbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF56B1F0092B;
	Sun,  6 Dec 2026 15:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796571870;
	bh=dvCw+5V7QB8j1o5KRa/eTIyvq0BuYpWPXjm4ZpYUE/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZlxruFbocOkPpdtPV8HdinveEq5rbvT71yAh09vB5MtlKn8YsDfsX9tQunKov7L3b
	 Y3ytIHw5Mr8pLKWFbKkp8rglGO9S6ZADXVgL/JQFYO+K60wZUJs53i+tEaZ5ROTtCc
	 aiDqOKALnaGizb1kzKc3YB7ZNjlGcwI87rG2bsjNatN2zwmk4XwYVPjkVao1azgft9
	 ixJoXUoMXcSPqh+q8uMhAOGVzL1H6PbP2DoQNYb3CT1aF7ZPATUecX/3N775cM2LRD
	 pkLyDIK+QxB5Qmm2xveC8Vnme7N4brDdhNMYN3nI/ZFrpkGDCLby7MSZulqVWwI+1a
	 2dyhWbghH8MQw==
Date: Sun, 6 Dec 2026 23:44:25 +0800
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
Subject: Re: [PATCH v16 4/4] reset: Leverage revocable for accessing struct
 reset_controller_dev
Message-ID: <axWC2agcFUrD573E@tzungbi-laptop>
References: <20261201130303.14530-1-tzungbi@kernel.org>
 <20261201130303.14530-5-tzungbi@kernel.org>
 <sashiko-outbox-243364@kernel.org>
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
In-Reply-To: <sashiko-outbox-243364@kernel.org>

On Tue, Dec 01, 2026 at 01:15:05PM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> > index 0bff49d9b5586..afc17a3c698af 100644
> > --- a/drivers/reset/core.c
> > +++ b/drivers/reset/core.c
> [ ... ]
> > @@ -197,27 +197,29 @@ void reset_controller_unregister(struct reset_controller_dev *rcdev)
> >  		 * Numb but don't free the remaining reset control handles that are
> >  		 * still held by consumers.
> >  		 *
> > -		 * Hold a temporary reference on rstc before clearing rstc->rcdev:
> > -		 * once rstc->rcdev is NULL, a concurrent reset_control_put_internal()
> > -		 * will not acquire rcdev->lock and could otherwise free rstc.
> > +		 * Hold a temporary reference on rstc before revocable_revoke():
> > +		 * once revocable_revoke() clears the resource pointer, a concurrent
> > +		 * reset_control_put_internal() will not acquire rcdev->lock and
> > +		 * could otherwise free rstc.
> >  		 */
> >  		list_for_each_entry_safe(rstc, pos, &rcdev->reset_control_head, list) {
> >  			kref_get(&rstc->refcnt);
> > -			rcu_assign_pointer(rstc->rcdev, NULL);
> >  			list_move(&rstc->list, &reset_control_head);
> >  		}
> >  	}
> >  
> >  	/*
> > -	 * Run synchronize_srcu() outside rcdev->lock to avoid a circular
> > +	 * Run revocable_revoke() outside rcdev->lock to avoid a circular
> >  	 * locking dependency with paths that acquire rcdev->lock inside
> > -	 * the rstc->srcu read-side critical section.
> > +	 * the revocable access critical section.
> >  	 */
> > +	revocable_revoke(rcdev->revocable);
> > +	revocable_put(rcdev->revocable);
> 
> [Severity: Medium]
> Can moving all handles off rcdev->reset_control_head before
> revocable_revoke() allow a concurrent reset_control_acquire() to succeed
> on an already-acquired exclusive reset line?
> 
> Previously, rcu_assign_pointer(rstc->rcdev, NULL) was executed under
> rcdev->lock alongside list_move().  Now the resource pointer is not
> cleared until revocable_revoke() runs after rcdev->lock is dropped:
> 
> CPU0                                  CPU1
> reset_controller_unregister()         reset_control_acquire(rstc)
>                                         revocable_try_access_or_return()
>                                           // gets valid rcdev
>   lock(&rcdev->lock)
>   list_move(&rstc->list, ...)
>   unlock(&rcdev->lock)
>                                         lock(&rcdev->lock)
>                                         // rcdev->reset_control_head is empty
>                                         rstc->acquired = true;  <-- bypasses check
>                                         unlock(&rcdev->lock)
>   revocable_revoke(rcdev->revocable)
> 
> Because rcdev->reset_control_head has already been emptied,
> reset_control_acquire() does not see the other exclusive handle with
> rc->acquired == true and returns 0 instead of -EBUSY.  If the second
> consumer then calls reset_control_reset(), reset_control_assert(), or
> reset_control_deassert() before revocable_revoke() clears the pointer, it
> can also manipulate the reset line while the first consumer still holds
> exclusive control.

Verified that this is a valid point.  Will fix it in the next version if
there is one.
