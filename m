Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130386;
	b=G1UDYAlO8qewAlTUjhlV0kM47SqNC0XyiuOj3J+MEon5tq9zeUl6nt79LfzaHbLwWiaF
	 fgoEFopNrT2DSxuo60vlED2e9VtRd16Dw9Z4ESJd+G/WwOozj4tzDIoT/YW40iH5GEYgX
	 OmY2+vvXIMRdZa9pgedPK1EeqtPOZItzhv0VRNMuN5ALM43QnGDlIQdduT5i9po3epEQ7
	 Ki9Ipy/Yk0/9C1vbrhpizvaG9l834UW5DLxvrnRSvU6Rp3SNdIN1s0ZNybOAG5YY/SptT
	 fzAVbMDieH0PTE1AEJnKX5KSPYXfrzfrqVFno4gp6g1PIcXilwp1c2p/rVUknE0iOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ls1z2XNLVjjpB7JtamMq72ADbqtUQ4DKHicDDmmHfIc=;
	b=bltLeJ5dftAS40y4nSS1UJ704KzPdE0+0JA9gqQpeUybbbrSYo+Bs6FUk4szWT+gW/HE
	 XWl8AkKj4TKtc64rvQd9JagHPkIL8C9QavySwA1LwMqdc+JmUlmin+Ju6wkZXekg/Avqu
	 JBpFJRhLbLuitoBqDcl65qbcX0efpdYB9lOLsys3FyHUWwQvm29Sa8t46MWE9Kyg63HeA
	 /6u14FBmG6ZZY0sc+hreFLyEpTTkRNX6ujkbCSAC7y70nzDoFIsTPMFl0MiP4te0S2Otb
	 r7mqjS6WGcs/SvGsSKC/nXEkQhWaNCpgMbsPjspQKZfAriqeqAWGb828+z8IEPv5KsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPhe6aIU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B680606A320;
	Tue,  1 Dec 2026 13:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPhe6aIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151781F00898;
	Tue,  1 Dec 2026 13:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130385;
	bh=ls1z2XNLVjjpB7JtamMq72ADbqtUQ4DKHicDDmmHfIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YPhe6aIUJan+4s5UMqD7WOz1uWNOw9DPCZBnvCJUhlLeSGyRKZwPdASnssKnFMl00
	 x/ZWIWGfiRTuH8RydZajvu1+vJc/RxhGTvuvrt0ACBiiS6SP58Tyd3Mwn5G4aYntGw
	 YNd6hFpm6b3KbxhotN9mQp1vSo0WtQusiWIqGPE6waTStCgUzUOFF2FBmE5PtIytzn
	 Ut2fi2hbQ9TKs7D4icEvav1JLc/ScWsaQ4RrMmCeF8LmP2Z89YpUAlJKUqb5EOfcq2
	 O0ddEWeX8WZjjl7cUKc+DWI2SQwaUbsJsKp2d29BoZb8c0EEzOL+jfSoTGwnNz9cAv
	 OUhvUydkoZ7HQ==
Date: Tue, 1 Dec 2026 21:06:21 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v15 4/4] reset: Leverage revocable for accessing struct
 reset_controller_dev
Message-ID: <aw7GTd24-La9ZQXP@tzungbi-laptop>
References: <20261102161710.24076-1-tzungbi@kernel.org>
 <20261102161710.24076-5-tzungbi@kernel.org>
 <3abe1332fa65f8b901c5e7f66598c46764152f27.camel@pengutronix.de>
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
In-Reply-To: <3abe1332fa65f8b901c5e7f66598c46764152f27.camel@pengutronix.de>

On Mon, Nov 02, 2026 at 07:02:40PM +0100, Philipp Zabel wrote:
> On Di, 2026-11-03 at 00:17 +0800, Tzung-Bi Shih wrote:
> >  static void reset_controller_remove(struct reset_controller_dev *rcdev,
> >  				    struct reset_control *rstc)
> >  {
> >  	lockdep_assert_held(&rcdev->lock);
> >  
> > -	list_del(&rstc->list);
> > +	/*
> > +	 * reset_control_put_internal() may observe a non-NULL rcdev before
> > +	 * revocable_revoke() runs, and then wait on rcdev->lock while
> > +	 * reset_controller_unregister() already detaches rstc.
> > +	 */
> > +	if (list_empty(&rstc->list))
> > +		return;
> > +	list_del_init(&rstc->list);
> > +
> 
> See also what I said about the fix series. If this were split into
> list_del() and module_put()/put/device() parts already, this wouldn't
> be necessary.

Dropped in v16[1]: reset_controller_unregister() moves rstc to the local
list (with kref_get()) under rcdev->lock before revocable_revoke(), so
reset_controller_remove() is only called once.

> > @@ -909,17 +873,9 @@ static void __reset_control_release(struct kref *kref)
> >  {
> >  	struct reset_control *rstc = container_of(kref, struct reset_control,
> >  						  refcnt);
> > -	struct reset_controller_dev *rcdev;
> > -
> > -	lockdep_assert_held(&rstc->srcu);
> > -
> > -	rcdev = rcu_replace_pointer(rstc->rcdev, NULL, true);
> > -	if (rcdev) {
> > -		lockdep_assert_held(&rcdev->lock);
> > -		reset_controller_remove(rcdev, rstc);
> > -	}
> >  
> >  	mutex_destroy(&rstc->lock);
> > +	revocable_put(rstc->rcdev_revocable);
> 
> I think now we can move the kfree(rstc) back in here?

No, we can't.  When rstc is still attached to rcdev in
reset_control_put_internal(), reset_controller_remove(...) accesses
rstc->list after kref_put(...) returns 1.

Hopefully this is clearer in v16[1], and we can follow up there.

[1] https://lore.kernel.org/all/20261201130303.14530-5-tzungbi@kernel.org
