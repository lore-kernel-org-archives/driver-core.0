Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408482;
	b=GfKC6oZv2GmlLvkSEG3kUgyGeyXnTGaPKmOK1xxbZH2dDy3/fyBzABiquooF/A67xlDR
	 ft5dEJxk628DeFCmydxugrFOii+ul8Ni+jM/sizSAoY1TSd0BX7tg+Yfe1RxJ/IfG98dQ
	 BRieyCct7rIm7PSpQfrERVtk+YvdLnEEtixMlFZZawbUmAcIknc/Iaw5qFnE2A9ShlBOb
	 9ImVQRZyM2GKeEd3AZ/7xFMU2nlcFKSKsyPgISGgd3zRk5kGWMo9RZbexkmwcUxWVTMcq
	 bZ8cK4IEA9SafAzw7Ig4nCzGrddATjy8ukG3txfMroVmkgoHTA+8ks5x+cr/SOVj+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408482;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GGUuAtCj63fkQKT3eSdH8qEmwNRy8o9aMzG+3sFJhCA=;
	b=goW+aZFeHpIConreIRixgkwMkWa/BmySr+WjWqd7cJRyTkYsIC6NR2QnVd91DYBsd7OB
	 F0cHlSm5VHDdpVY5DnU5tQDD2huIZvZNVdaJd7zsPi4Qc7vfvaC+mvHo6gpmlNfRWBQPL
	 WZOiXE6tyjdebwMSqkeqfj7exiDZpyXE+/S4VrH3hfgKQLrK+JQf6kvfhLTZ6kR8kF7VI
	 Q3cw7f11HirdVW8z8z4FkPMZhLo6JTcfcviPWFWlqXPQShwmM74/B1FGDBE0OP5Kj5ccb
	 7rOjrb3jWe8SOjENWGYQjCDlh/PzZ16SbWtvYfN9ICb1LYPnzxADE20ilh03Gwl4log==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMlvw1na;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB6C606A322
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMlvw1na
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B142B1F0093B
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408481;
	bh=GGUuAtCj63fkQKT3eSdH8qEmwNRy8o9aMzG+3sFJhCA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CMlvw1na171Gfo22tjhvEQnfp807YeRxkSprOmTE4GHHV0IgDDUpTm8a9SS81jSgK
	 bdAd36mnd1t5rSJgF0c2wR0yLlOQcqp5DNqSAiyckeBuyHfAhUtZtTrdxisa42Yvmo
	 UML6zvWhcfX+XX4kwrEGRDBGmp07xSwdp+aXWV5b7X+UcUnZIphJH0zE6gN9gqQnPh
	 ovAA5lOkeMwculm3+DFFCBBZya3aoKD58MLlthlW2IwkZVv2CMct/JMKBJkO2mnbb8
	 avPrkFa8f8szSDGEbKPN/ZGAf7lL5HbOZN05TdLZIdtVYWng+Gyz+6ivpwiaJ4s9mQ
	 il8V7FQvpIvLw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b00cf8f411so1590261fa.0
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 10:21:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbq+UwiyR8ajww7ihjZnPwPglGdG0L+M26LOawjlUxtYsEMRdN/LajiJgMcPVC6fM/Ge87Zfvq7uX2pA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9AdUwllZ1nRKKqJ/Y9gbT9kP7HixjHeJdU8W3npeJCOx4c4BfW
	7QnLygryWTwlt6UXg8HKm5OeX5U70kPmMgdh2I94iyvkqTvE8lOd6YrCgdPdVPRLwz5/NkQa0J1
	q50QcNKg5y8cCL4GA0tG6zW3IB3swCwU=
X-Received: by 2002:a05:6512:2381:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c38616c10emr769918e87.12.1796408480077; Fri, 04 Dec 2026
 10:21:20 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org> <axMB-AftnQYL0-e6@ashevche-desk.local>
In-Reply-To: <axMB-AftnQYL0-e6@ashevche-desk.local>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:21:05 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
X-Gm-Features: Aa3M54p_CcAnzU_8Gsh-Qp8uGnP-FiOO83MSom43VUdz8t-kBxlRPUWN4r-9oX8
Message-ID: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Danilo Krummrich <dakr@kernel.org>, 
	Hanjun Guo <guohanjun@huawei.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:10=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Nov 30, 2026 at 09:54:34AM +0100, Lorenzo Pieralisi wrote:
> > To describe and map GSIs for firmware nodes created out of ACPI static
> > table entries in a uniform way later than at static tables parsing time=
,
> > it is required to store GSI data (number, trigger/polarity and name) in
> > the ACPI static fwnode for late retrieval.
> >
> > Define an ACPI static fwnode structure and add to it data that can stor=
e
> > GSI number/flag/names to describe GSIs and their trigger mode/polarity,
> > and implement irq_get()/property_read_string_array() callbacks for stat=
ic
> > fwnodes so that core code can retrieve and map IRQs for ACPI static fwn=
odes
> > in standard manner.
>
> ...
>
> > +static int acpi_static_fwnode_read_string_array(const struct fwnode_ha=
ndle *fwnode,
> > +                                             const char *propname,
> > +                                             const char **val, size_t =
nval)
> > +{
> > +     const struct acpi_static_fwnode *node =3D container_of(fwnode,
> > +                                             struct acpi_static_fwnode=
, fwnode);
>
> I find the following style slightly better to follow
>
>         const struct acpi_static_fwnode *node =3D
>                 container_of(fwnode, struct acpi_static_fwnode, fwnode);
>
> > +     unsigned int i;
>
> > +     if (strcmp(propname, "interrupt-names") || !node->irq_count || !n=
ode->irqs[0].name)
> > +             return -EINVAL;
>
> Okay, so it's stricly limited to IRQs for now.
>
> > +     if (!val)
> > +             return node->irq_count;
> > +
> > +     nval =3D min_t(size_t, nval, node->irq_count);
>
> Can we avoid _t variant of min() please?
>
> > +     for (i =3D 0; i < nval; i++)
>
>         for (size_t i =3D 0; i < nval; i++)
>
> > +             val[i] =3D node->irqs[i].name;
> > +
> > +     return nval;
> > +}
>
> ...
>
> > +struct acpi_static_irq {
> > +     u32 gsi;
> > +     u8 trigger;
> > +     u8 polarity;
> > +     const char *name;
> > +};
>
> I see a big potential of reusing this data type elsewhere in the kernel. =
Can we
> have it somewhere in acpi.h or close enough and name like struct acpi_gsi=
?

It is defined in acpi.h AFAICS.

I like your suggestion for the name change though.
