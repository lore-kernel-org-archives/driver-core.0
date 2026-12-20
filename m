Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758737;
	b=ObKNG2qFxAF1JR5S5Iaf4T9AP6EcNWkjPRcBMdl63Q1Mwjvm8BvnoCD17jE7upGlJMJY
	 jbaMXoSvWXg1j1ujDCCq2elXgjvMXvf3txsbYdAkB6W6fskct9NTQV6dQQ6mqJvyix6Gj
	 HxCCJnrmDpP9tzUJlMregQc3uTjfFbYsc/z7b8H2d+yoKKHFJ0HfHNMGnd9RB/ehx6NTB
	 jVgL+rK1i7GdFRYESApupyhwnbk32G8yiY7MoD9m0EkrVIaFZW5c6dDw1vVMRVbmQWsA5
	 ZhZXBaQmNIW3UDx9OhAGDXGqF922zQnI1janorQHIhIVX3iIkMKEslv5b75Xi5fFNsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lGy7rZBtfhuuTu0gVGAboIiPuzqRNKmo6CQq1YF2aR4=;
	b=BY3h/JMjbQHhNhdbElYiW4q0hALlvPk2sgCOfqMtahhzLEBbLhHNXXsvuyUuSsn4sL+i
	 R7DGM7kRQai/1D5Olotp7top3zmgjDdRsbHosfuoE+2Sub/5M0sx75eBfDMQbZcs/utON
	 Uy06KSQAVzWyBF1klCZFlDVi00ItYvXnf/B9RXlwx/D+zATWNJ65dx7yrQWy/SxHuxj67
	 z+o1q+WHvfJUdExkCmWOaPyKFegZ/6y1bE3MLFu6MTFQ+RlocM6UsHtt+kwLodYm3yJOt
	 GxP4dk5RMwoyL4pQ4z2aVwvLMXcaRqLaIZO6dpB1ooHCxZ9UzN4Qhm2j2xsIOOuJ5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvW4gRKg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8D2606A31A;
	Sun, 20 Dec 2026 09:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvW4gRKg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9491F000D9;
	Sun, 20 Dec 2026 09:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797758737;
	bh=lGy7rZBtfhuuTu0gVGAboIiPuzqRNKmo6CQq1YF2aR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=uvW4gRKgpO8nMNrCwu9Ha6ul0LsTy+hTQ8Ql79FNvXbQJPQzN4pJyIgskk2IZYutI
	 dWPiVJz8gRgHfwQFQRef0j1fwL2KgSFiUmpT7voW6kWXRNhsdNT9WQ2oU/k9t3/ODx
	 WvkOoCwDZkC8PTl+p/BvwhAGPBrv475WWBk5EhBM=
Date: Sun, 20 Dec 2026 09:48:16 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
	driver-core@lists.linux.dev, linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] driver core: bind an already claimed device even if
 drivers_autoprobe is 0
Message-ID: <2026122040-flanked-outfit-346b@gregkh>
References: <20261220083029.57763-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261220083029.57763-1-vineet789thakran@gmail.com>

On Sun, Dec 20, 2026 at 08:30:29AM +0000, Vineet Thakran wrote:
> usb_driver_claim_interface() can be called on an interface that has not
> been registered yet. cdc_ncm does this for the data interface from the
> probe of the control interface. In that case it only sets dev->driver
> and leaves the bind to the later device_add() of that interface.
> 
> device_add() ends in device_initial_probe(), which does nothing at all
> when drivers_autoprobe of the bus is 0. device_bind_driver() is then
> never called for the claimed interface: it has dev->driver set, but it
> is not on the klist of the driver and has no sysfs links. When the
> device is disconnected, cdc_ncm_unbind() releases the interface with
> usb_driver_release_interface(), klist_remove() is called for a
> knode_driver that was never added, and klist_put() dereferences the
> NULL n_klist.
> 
> Only root can write drivers_autoprobe, so this needs a privileged user
> who changes it while such a device is being probed. It is a crash, not
> a way to gain privileges, and syzbot reaches it with an emulated device.
> 
> A device that already has a driver was chosen explicitly, not matched by
> autoprobing, so it must be bound whatever drivers_autoprobe says. Do not
> test dev->driver in device_initial_probe() for that: it is read without
> the device lock, and a concurrent manual bind through sysfs can set it
> and clear it again on a failed probe before __device_attach() takes the
> lock, which would autoprobe a device on a bus with drivers_autoprobe 0.
> 
> Always call __device_attach() instead. Give it a flags argument in place
> of the allow_async boolean, and let device_initial_probe() pass
> DEVICE_ATTACH_BOUND_ONLY when drivers_autoprobe is 0. __device_attach()
> then skips only the branch that looks for a driver, and does so under the
> device lock. A device that already has a driver is bound with
> device_bind_driver(), and a device without one still honours
> drivers_autoprobe.
> 
> Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
> Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
> ---
> 
> Notes:
>     Changes in v3 (Greg KH):
>      - No more boolean parameters. __device_attach() now takes a flags
>        argument, DEVICE_ATTACH_ASYNC replaces allow_async and
>        DEVICE_ATTACH_BOUND_ONLY replaces the new autoprobe bool. Callers read
>        as device_attach() -> __device_attach(dev, 0), and device_initial_probe()
>        sets DEVICE_ATTACH_BOUND_ONLY when drivers_autoprobe is 0. The logic is
>        the same as v2: the check is still made under the device lock, in the
>        branch that looks for a driver.

You should split this into two, one that makes this a bit field, and one
that adds your new change.  And don't use an unsigned int, use a field
that you know the size of at all times (or an enum?)

And this is for the next release after this one, the tree is closed for
7.5-rc1, there is no rush here.

thanks,

greg k-h
