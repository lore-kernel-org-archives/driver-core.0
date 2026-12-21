Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895878;
	b=TR+NJS2I81TKJXYdvE08SUHR9lb63aUyj4hUAGHhgdwGsIRlfAet11Mh/7721e6Rv6Fo
	 BQmHVxUdCXvUsBEekdCoEhHU7uiFwIBbg70HBTanE/lqwZ1aU2rtO7uvXVT7WiqCVCfBh
	 kcl8wgt/odCLglgazY+bfyTsWs4/aYNdg9yR3riBdekS6KFhSUGDQ4iG8JrQVxYeOl3Um
	 /XgQ8URumfKIA+OaV521xlv3HQ+zRJ1eYV9M1pj9ajVFyI6e4xsDiuoF7jBzh29Fd/E4L
	 zfqDQHnHAr88+py8qOpRparSeLDe5zr7pf2bIffRSoyMaksFjjDIaMcHt3IyupCrDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895878;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=334mV5a/9bs2p23u060OpZjvlCIe85V8eIl0ZdsfN0M=;
	b=OSFChCeYmAeVlvLM51l6Ssxg1nlSb5aGtHrDay3Dsd3n1qi3qe3Mss9GOUjR2mLfzh9T
	 ZLQ5OtYBFsvMGTNb+mKzl3a4g9mKWEU0S0OpadWFt8fiOAIf/9AL7wUo4WFOliNwkcySM
	 VUM+PY7VJyz/26ZshQwcPn3jl3ftBvnN/Fw+15TSzkHpr0qwYSLcyLcp14ek0wIw5fLa1
	 3m5rIXp549MF095tZ46ci7INZhYFzwr81ebk08eyJkEsLrLo8ORUxENvdz3jyxaxjhbHg
	 bMqWgKeZvCJvXexpvxixdXUj/Nr6cXc4zOfglnnCZjeKblfjp6yhd/1exb7ZxDghL8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/Vjza4/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990D3606A31A;
	Mon, 21 Dec 2026 23:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/Vjza4/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F1E1F000D9;
	Mon, 21 Dec 2026 23:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895878;
	bh=334mV5a/9bs2p23u060OpZjvlCIe85V8eIl0ZdsfN0M=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=Y/Vjza4/FScR9enpbpRnpUsnRH7bdtsqUeVf2C2cAw2WEMrmfcsFDRWJdiaX948HG
	 PS5//zc5t21wuhMriEp+PLmQrh1oEdSP0byZ4fg00ugDPFZUQM0OcwR+51cdaLAhHR
	 +KveSi4yGXmS7bo5OgJuVrREE5WSwYI42IOIrpDYr/fRDQtJsn6Jhz9YGNVaN3TI0c
	 dYZPhpxK2dGdgsxfEFP7bACTuQnbbnaKhst4U0lakuNQQ5XEdxgTunQmahtr/KEMRK
	 f0eJ7fpt+SzebEnn8Kp5nD5T2UfJVFXjL0a/0Qx3VrHQlIx2HVPh/as/Ri/ibj7JW2
	 kuL6uLhbzJOXQ==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 00:31:14 +0100
Message-Id: <DNQSWAB88P54.1RLA9YZ98198R@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Johan Hovold" <johan@kernel.org>, "Tzung-Bi Shih" <tzungbi@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, "Laurent Pinchart"
 <laurent.pinchart@ideasonboard.com>
To: "Jason Gunthorpe" <jgg@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
 <20261221170923.GG130723@nvidia.com>
 <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
 <20261221201400.GJ130723@nvidia.com>
 <DNQP4DCSG1V2.3JF2EBZ4Z9MNT@kernel.org>
 <20261221210823.GA357007@nvidia.com>
In-Reply-To: <20261221210823.GA357007@nvidia.com>

On Mon Dec 21, 2026 at 10:08 PM CET, Jason Gunthorpe wrote:
> Okay, but what callbacks do you imagine exist in the kernel that don't
> have a sync unregister callback operation *AND* that we shouldn't be
> fixing to have such a thing? So far we only have talked about cdev,
> and largely because cdev is so performance sensitive it is hard to
> fix.
>
> irq, timers, workqueues, notifier blocks and many others all have sync
> unregister options already.

Of course, if the underlying primitives already have the corresponding
synchronization, then it should be used.

I was thinking of struct vm_operations_struct operations and some more nich=
e
things like RTC receiving NTB callbacks.

Another thing I thought of is dma-buf, although I don't see a reason why dm=
a-buf
couldn't implement synchronization to a certain degree on its end.

Interestingly, in IB a dma-buf release() can reach drivers via
uverbs_destroy_uobject() and is synchronized via hw_destroy_rwsem, which is=
 also
used for fops.

But as mentioned, I think there's no reason from a dma-buf point to view to
reach into exporters for "the last dma-buf reference was dropped.  Instead =
the
callback should probably fire when an exporter explicitly disconnects from =
the
dma-buf, i.e. something like dma_buf_unexport() handling the synchronizatio=
n.

> So some nebulous 'asynchronous worker' has to have already been
> created with one of the primitives we have that already has sync
> unregister option.

Given the above, I can see how picking a generic term like "asynchronous wo=
rker"
was maybe a bit misleading.
