Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240419;
	b=dxnld9wyn3fybZo78UF8vrDnZ5AOTN17Ur/PsEyFreHmgB+4iihU0dIjTtMrz0Gue1B7
	 87ODOGrWxK1t9UixBPsARf0gcDeXBvs1skE0ChSyGu3oe4Se7wdqJ8p7fWCSLl00CIoZH
	 GDwM0ZLMgHe6XFtkDi9HO5JzkMqIdJa9Y8KRrEyQQSvRR3qbHWdqn0Xq0dbP4NJBjbt9m
	 AX1JP+V4vtCnZQrNlEyHFWsFp/7/h0BpsFd791A+79T1U2U2f0pW8EUME72Ga8dcRO/p2
	 tOHkRQ0cQn+aa+DA2JXpSXP1rccukOoW8tdCHWxHkaBjS7rINvqxRzVFZ1BSYhESBlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240419;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5WfSCPPaMA6cvBeZoSfteRvQrqqiTAv+uY4WFCPjOyY=;
	b=FW/QRL09VEpaF8ljYN6KYagZi/36XUSVFK+/rIodPed2EwwgPRyjdZooodLCl3Ajzi8I
	 kelc3yCqmrj7PwPKbm3RvXxJt9yjBDGkpR4lIFAoy9715mPShfrB7eSK9Tt3vQkCyA1hb
	 9ybsWE9cXXILJOoWYBAgSRMGKZz4VhuIVPE4C/3vr71Mcm9FwVgMXBtjlB0qpFdosRu0l
	 a1FiKLJ2fQh04c9K/nUPGxYx0X5tVjp4O/gvmtLneEaZ82GdC8ZMTGmu6PwbdajzNXTZQ
	 sVSA2Bra17s5c55gkVSK66Qoycg0+Lat9jhUG0DVo2IQtVUgwjDLo5T637GrxeXM/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbOm50Xj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E3032606A330;
	Mon, 14 Dec 2026 09:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbOm50Xj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DF8381F01563;
	Mon, 14 Dec 2026 09:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240418;
	bh=5WfSCPPaMA6cvBeZoSfteRvQrqqiTAv+uY4WFCPjOyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RbOm50XjV/mCMOrssX6T4UmsS8k6sFCpl3gqkjB4zdQB/WCgLiLaZ64drz+Kb2iPk
	 +1onGwFzcrTuHJHb/Gceu2lFREyU7rEnlpugUIWQ68EaKqQgc78YQFi1VbFsLSZafU
	 9TgkGOgJ4pyQ8DpphN5JjFXsWGmEgJ6Y6jegJBDqKdFj62n0iGSJxXJKwOqhZWN1Ur
	 PpPLhMVAWXY3ZmvaP3CibYNgskZ1N+rqS/29XQe05wXeQcRZGNJOkSwMknsstc8EBB
	 UnnmwnxmWq6CpuWM9PGJVDKE9FUWXbUeapCvjdyOZp7hRLSGzJ5ns/mcILrUgGzatQ
	 SjNNHal7rW8Bg==
Date: Mon, 14 Dec 2026 10:26:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Johan Hovold <johan@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Linus Walleij <linusw@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Jason Gunthorpe <jgg@nvidia.com>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <o44bwhvbto43oxf4zwhs3lpedvp3y7gnrgq3tlwzfbjwass4hq@4nairyvn4slj>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com>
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
In-Reply-To: <ax-fTqnkq-EmLz3d@hovoldconsulting.com>

On Mon, Dec 14, 2026 at 08:48:30AM +0100, Johan Hovold wrote:
> [ +CC: Laurent and Jason ]
> 
> On Sun, Dec 13, 2026 at 10:23:02PM +0100, Danilo Krummrich wrote:
> > On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> > > Tzung-Bi Shih (4):
> > >   revocable: Revocable resource management
> > >   revocable: Add KUnit test cases
> > >   gpio: Leverage revocable for accessing struct gpio_chip
> > >   reset: Leverage revocable for accessing struct reset_controller_dev
> > 
> > I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and reset
> > can go next cycle?
> 
> I don't think this is ready yet. The interface and implementation does
> not have any Reviewed-by tags and the macros that change control flow
> stand out a mile.
> 
> My concerns were mostly with the API and implementation, but I haven't
> had time to look at the reworked interface since the revert.
> 
> Others had more fundamental issues with the idea, not sure if anything
> has changed on that front since the updated interface. If the impression
> was that this is not going to go anywhere, that may explain why people
> haven't really paid attention to this yet.
>

I'm mostly fine with this, and I think I had left an R-b before under
patch 1 but Tzung-Bi must have dropped it due to changes and I never got
around to re-reviewing it in detail.

I'd like to give the GPIO part some time in next so it's too late for it
to make v7.5. For the core part: I'm fine either way, whether it goes
upstream now or if it gets on an immutable branch next cycle.

Bart
