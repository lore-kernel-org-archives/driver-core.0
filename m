Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798724326;
	b=hy9pxEl6hTejQBSzpZbbmzsncT001QTL+er0Gq7ia6VB+tSAKRdVXwI99r4kurpW0kA8
	 zvSHOaIRLEc1sZj5pD0fhcc1ln85JrOEWwq3taFBIyr0Z3zRfbwo601ngioPcibbV5eAo
	 Oa4kjVrDN2deP3wVPvi5VTPrbB8m4tAV5nU6s9+lR1fbuvBUDQOfvTbxkeZuNVgtulMtY
	 mdGl4RS0C5z3Khxx6ucAnMW7y+iJkpDIWk/O5f6JCaXLXaZEfjCetem0xHLgAQf1e3oJc
	 YVUqYoib13/Z85JZKjtpHAC+zaflTrmbxAwh4bF/CcV2gSOAT3WO56Aepk7YyWeLJCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
	b=y5Tf1rUJmY5a1AnCYs7kmFWgyIuEWQG8N0fgW0cAxrq7zDa8UgGlooUf/AkQxz3bezXi
	 hYUZ7+YDmE1AWcwWQ3EMecmIPHT7HmSawAxGOKyNvzTqUuBhlHFXI8aXT/2kb8MPqhV1X
	 kU55k7VIN1O0ikW+8ymm6l7TetKjW2NdTMAVhXDbaOPPZSiwYGnIWbO77yXg/ERmknfzX
	 emw+4XH2uatkDZ1v+SPF0rC3eYwuQaca4toGzAjdv1NOzrdoHK01xkaVQOOoLZtLg/0fZ
	 WFsgSHkuGgr9AJFfpcr0vjS1bDywpgWoaed144ZlSDhdM056YhMzQBypKarAW/AY33w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m3vbVMUq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7A3606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 13:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m3vbVMUq
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8ba89ef6792so8764407b3.1
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 05:38:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798724325; cv=none;
        d=google.com; s=arc-20260327;
        b=cUcGDRkQ05wQh1grlLd898912tiEYoonVdJMuKJ+5mPU4/DCohjJw456Tkzm45M1wR
         t6AmXVB5SSzm0cvs8hN0uGg73w3N0gziqMiDmrFy2NdO6h3VQgSOntVLfEOluyWfF0yN
         iCzFl80sJGp6mhUHIHISfFr6CBnueAaEJ3pBTUQdyMTq5e20U4sY3yxOM00ZtV2rv2rF
         TUqGIr174vbGZCYlB0YAjYSBwgLLY/GHklZfy0Bj9hZS884pFWaU8qch4OqfJhJV2Kxf
         9mECMTSSBfKM/8FjP87QOHE+vwk/DlcROEHSaOepf9tMEc/blb4rYhgH3sd07bzqvED4
         5qig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        fh=/4jYwVRIaUE3b3P5wg/KGU/Cj4Jk3P48dJPGhwZx90E=;
        b=LGIwml1fQLNAMRaS8uMOZ91Y9/H2ssTe5Ovw1kyBbMDONActwsvyWp0a9GFjKVhV1K
         zoAeZRR/jAnZjDCBlOhqZ48jJ+YS3njcKa39Ct5m4dUf0ingYbLur1r+LcQbmoFC+1Xh
         FcMxDqpzKmZ0Nd5nxlDyaYmy+zHWZQpMRrswV9Q3JiqBr+xbMv1O1Ir2ySqTP/JYD87e
         UEfqDSCxo4Y39h5eeB4iRZXh5qaMN2sx30Bv5Uh8HKO7ulLppp5DLLHpccDve0xkEPAe
         XvrISGBuMZmz1UKMncqx9f6hQYyf0KnGCtVYMbakFw/eknUgcQO/SVuchwQvMhbDxLZI
         86rQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798724325; x=1799329125; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        b=m3vbVMUqn8+ds//28plH4/8rjR/VjE5tpjmcUFihWAkxyETLtDmDFdcZ+aHelQNtYJ
         kqVlnObbwPaB9palkMfh/bZcklie04rAOuPHJo3LagaiVEzRl8nYXmM0QUIPJFy8aYZg
         NpO+6VxP/s03LGS1rd5le82r3DXRr1YfeRZOo1XuC/9GQcUEA0RE9DM3RAFD3jbnKrsJ
         94vBpt3fUd5V2MYQvSRx+aLUQ7vyRcKaYJiJRxtfj/no6ed5fzzyM0NiOVqPwjzxjwha
         yUaOEj41eblOeW3twU3A7jR1b9+XqQgOHnORzwK8i6gh3YTQaZqP+DJWUKzvcMAPazuc
         X0tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798724325; x=1799329125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AdndTM68ob6rJi2mz8yABKRLylZgjdHzJwF9AdkfCng=;
        b=Sm/9YKMLlZKS05XK7qbQGSvT5xFHf6EDeZCV05fyLRDnzlYL44TiqyZN3j4cxo7lR4
         3pYWu5WPomfPbYmTkI1yC0Alr7oirc9DpGgKDdJFc3yljpyPLoNGloJJsEjpnw4YRRIM
         6CraVJdFmHtUYNHti7lW13gXEJeg7BG2uLYOWNLHzdJJwzahnVdRNZKj7djalMeS2UY2
         KyV6GRvfK4e1Z6UL/rnC4F0Qzjpqfv3BxdpEQmqkhRk/hnVdYSJ4rIOMBtMY/FRkmV9a
         o/Hr5RPc2ucfWgbuZYwE2x7/BXYjrxLeO8JNzW1XOHgGDjC98Ws5CVwRNQKizTTUXBdU
         KiJw==
X-Forwarded-Encrypted: i=1; AL+hErH5L32UhqQeU08wyOWtkm0UaRe+AHpJOb5ApdD/YajaUg91x1MDRJy6aTU1ndy0tvEhIRU3y8EsWVTfuA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMb/T+dDQbX71u9wFiBaZLULgMXfMORQh9FPm0ZMcaCc+gGsN5
	ALbyScPKRgiJf3DSzflabhSGAuuBqfdMCGPrNkPz/Bx8AmnhGSWrZKg1WY3pCfp7Og7puGIPXw4
	HEqAp4hJ4PdJff6F8M8aOIbmEc6v6ckbfO9f459cXmw==
X-Gm-Gg: AZFdTZfIf65ePfeZ7Y9B5iP0dBnwc+Tx0S+ce9m7ti+htKK2NdoRVOskGbkwrPJRXv6
	ubnanFpfXjN6PNAt1Mn7SzYgBMzwC5bHapB+8sALb7EAJNL0CkWqBcDH4ojJ+zZ7etmHnMxIz04
	KhzRoAuPo41X1Fwfs1qzgdLndokSiUThRb/mea0DmTbn714sNY7pBkjj/l5gSsN1nrRyIaPkgPq
	ymS84Tgy5dnd7uQjMtIah47TrHgIz8SZvCJVRu0lutNdjuNM0zWshd+B7U+RRC8QC6UfIaZ3mhN
	GKy9heTYm4QOVzV6nvWwVuh3e8OtIe6HRnxHzNn4ScyMvL2UdToQSbFyiu5aD7hdxcIReh4F+CS
	v1LIk4n/lkMGrAORQg+dsPFx7+ldj0D1zx6MNsdPtJ6o52p0b4fy+sLX6SaeGS3ekBzxhNWCwm2
	3CNJzuXAWNPCPnqrM=
X-Received: by 2002:a05:690c:e3c5:b0:8b8:db6a:33a7 with SMTP id
 00721157ae682-8b919297edcmr88970547b3.42.1798724324502; Thu, 31 Dec 2026
 05:38:44 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225174039.3339366-1-luciano@lucianonery.dev> <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
In-Reply-To: <07faa14c-02cf-43e3-a08b-db380a2ab73b@kernel.org>
From: Mathieu Poirier <mathieu.poirier@linaro.org>
Date: Thu, 31 Dec 2026 07:38:33 -0600
X-Gm-Features: Aa3M54oyjwe6T9ITmV73DV-TnedtrJ0epploDJ6WN1NzRFRBuFZ4EfdtSofUMWk
Message-ID: <CANLsYkyJbkcuRimHJZTcdTZ5Lu91wGtUynBzSsoVkGPFE73=Hw@mail.gmail.com>
Subject: Re: [PATCH] rpmsg: char: Allow binding through driver_override
To: Danilo Krummrich <dakr@kernel.org>
Cc: Luciano Nery <luciano@lucianonery.dev>, andersson@kernel.org, 
	u.kleine-koenig@baylibre.com, arnaud.pouliquen@foss.st.com, 
	linux-remoteproc@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 12:32, Danilo Krummrich <dakr@kernel.org> wrote:
>
> On 12/25/26 6:40 PM, Luciano Nery wrote:
> > Since commit 9472d33e3998 ("driver core: Disable driver overriding by
> > default") a driver has to set .support_driver_override to be matched
> > through the driver_override attribute. rpmsg_ctrl and rpmsg_ns do that,
> > because the kernel itself binds them that way, but rpmsg_chrdev does not.
> >
> > rpmsg_chrdev is bound that way from userspace. Its ID table only has the
> > names "rpmsg-raw" and "rpmsg_chrdev", so a channel with any other name
> > gets a /dev/rpmsgN by writing "rpmsg_chrdev" to driver_override and
> > binding the driver. Commit 39e47767ec9b ("rpmsg: Add driver_override
> > device attribute for rpmsg_device") names this as an important use case
> > of the attribute. The demos in OpenAMP's openamp-system-reference bind
> > their channel like this first, and exit when the bind fails [1]. It fails
> > now:
> >
> >   # echo rpmsg_chrdev > /sys/bus/rpmsg/devices/$dev/driver_override
> >   # echo $dev > /sys/bus/rpmsg/drivers/rpmsg_chrdev/bind
> >   bash: echo: write error: No such device
> >   # dmesg | tail -n 1
> >   rpmsg $dev: Denied matching to rpmsg_chrdev via driver override.
> >
> > The driver does not depend on the channel name, so allow it.
> >
> > The bug was found with the help of an AI coding assistant, which also
> > helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> > Sonnet 5.6 subagents.
> >
> > Tested in QEMU with a module that registers a fake rpmsg channel: the
> > commands above fail without this change, and create /dev/rpmsg0 with it.
> > Not tested with a real remote processor.
>
> Those two paragraphs should go below the '---' separator and not be part of the
> commit message. Otherwise this looks good to me.
>
> > Link: https://github.com/OpenAMP/openamp-system-reference/blob/4cec7f818eb2077ad46851c2a909eaba750f8b92/examples/linux/common/common.c#L66-L138 [1]
> > Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> > Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> > ---
> > This is the same kind of fix as the opt-ins in "[PATCH 00/10] driver core:
> > Follow-up fixes for driver_override", for a driver which that series does
> > not cover. As the commit in Fixes went through driver-core, I suggest the
> > same tree for this one, with an ack from the rpmsg maintainers.
> > https://lore.kernel.org/r/20261220231616.2142382-1-dakr@kernel.org/
>
> Bjorn, Mathieu, please let me know if you want me to pick this up via the
> driver-core tree together with my other fixes.
>

Please do.

> Thanks,
> Danilo
