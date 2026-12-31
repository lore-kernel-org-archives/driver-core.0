Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722853;
	b=A1P30z8uKOjIg1VZQyP49bA8MwPUpjiuWKJFtgRBTvkrhLN6YApmkqHGg7sOu1Qqyrrc
	 zO3JoWgBwNJdzCkIbKoU1GXmu8zse9SrJeYgFqrJ9LpHzlgemzdS9vY28rWEd1ZG+M/KO
	 mwZ6O8qzlOoYmlaRzwhjJsiY2V9J/tz1tDRPlrK6mhGi7nmdCpFmMlML1rXl46813e31X
	 K7NzgyipZKw7/5csgXY55/0WGQ36Ojt/0Lty2s7ozGvJ7CmGBmeBuuG7Fkn57bCPNAbDv
	 bE7egsA7VyoAVShqnJ20MBwDW3zrvaHTbh1HWypLcMIdykL1JUKWTlrWOA3hwZ9IMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ftGUC8vueBmqAyxoSxCF/+XikbweZlZpxMSnJOC3lSw=;
	b=mhq9zjXyyhsdELrbpDvyiGdIiBQC3RKTo7B4P3aBjqfADhDwh/LQGoGwaXuJ/nk3oSF1
	 AeU4V3S5l3ZMr0trNqHm7qYoKKNhDSIdkpjofMerTMtQXSxuDnvaHHvAe9yXWMJSGEW5g
	 ZvekAXZI2T+Q2m1S93I1Xay+8J1LW1m5HBvvyFpHpibZRJPCSV2ZzcpRnILENNYxzIayB
	 VTK1nXpKfbGNmQKMbggU27IjlqFOYjujV3cc5cy67sU+gXARLctdzrexik7Imz00BprZo
	 W+8V4XpDcJeYeWqg5KN2W5+kiIRVEuiTZDfbmaVGdqXZihADNyemz1BVun7mZ8dwf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HkbYNXcp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56C9606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 13:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HkbYNXcp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21C11F000DC;
	Thu, 31 Dec 2026 13:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798722853;
	bh=ftGUC8vueBmqAyxoSxCF/+XikbweZlZpxMSnJOC3lSw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HkbYNXcpg7v4JGy1wFEw7nLxuLnR26/TDtQfjbJ+QSsDrdeQhJA/HrXGeCAUWhwAd
	 MzGKEUrN6hVl6MhHkZBRkW1ZCQ8wLIZlidmgoK7QXp0Vb5s8onVOlrczfGTKPpOv5j
	 gQ/NSiH/iciqNtv7i/6xC6XqzQCO1gnRK3rl6r60=
Date: Thu, 31 Dec 2026 14:06:38 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>, Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: Re: [PATCH 2/2] firmware_loader: Fix recursive lock in
 dev_cache_fw_image()
Message-ID: <2026123157-labored-fraternal-1d3a@gregkh>
References: <2026123100-unfazed-wired-8397@gregkh>
 <20261231125930.82514-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261231125930.82514-1-ankitkhushwaha.linux@gmail.com>

On Thu, Dec 31, 2026 at 06:29:28PM +0530, Ankit Khushwaha wrote:
> On Thu, 31 Dec 2026 13:04:02 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
> 
> >
> > > this bug triggers when memory allocation inside async_schedule_node_domain
> > > fails,
> > 
> > So not a real thing :)
> 
> It may fail in real life, since async_schedule_node_domain() use GFP_ATOMIC
> flag to allocate memory.

GFP_ATOMIC is not allowed to fail, right?

> > > and then it does firmware caching in caller's context instead of
> > > scheduling asynchronously, causing deadlock.
> > 
> > Why not unwind differently if the memory allocation fails and just abort
> > everything as obviously the system is hosed.
> > 
> 
> It may not be good idea to abort everything, since in this case only memory failed
> to allocate for `struct async_entry` with flag GFP_ATOMIC inside
> async_schedule_node_domain(), so now it runs the scheduling function synchronously.

If a GFP_ATOMIC call fails, you better bail out of everything as
something went horribly wrong.

But even then, unwind on the firmware side here, don't add complexity to
the firmware code for no reason.  Or just don't call
async_schedule_node_domain() in the first place if you can't handle it
like this properly.

> even we are not tracking the return value of async_schedule_domain()
> whether it failed or not inside dev_cache_fw_image()
> 
> See:
> 
> void dev_cache_fw_image(struct device *dev, void *data)
> {
> 	...
> 	list_for_each_entry_safe(fce, fce_next, &todo, list) {
> 		...
> 		if (fce)
> 			async_schedule_domain(__async_dev_cache_fw_image,
> 					      (void *)fce,
> 					      &fw_cache_domain);
> 	}
> }
> 
> So one of solution of this can be to schedule firware cache entries
> after dpm_list_mtx mutex release.

Or again, just fail it all as the system is hosed.

thanks,

greg k-h
