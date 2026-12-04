Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409248;
	b=5Vmc/Gm62B/5QCsJ/eP/UpKroEcFhdmP3CQS9r8OCfdp/lV+iXjxoApR7N3Re6+8L8xD
	 mw1/3JpjiDHfvXVCyhOF3Lv7fLfmcK+TascEbDV3dZqVpurhOtqTVx9gd9IMEkBfVzbLL
	 qhNCb0ZQbsv7VwrdYdn08gdEr2I5X4uvmMwif0TEmtyy2RQVBUENeaPm/QOmEdYXnm+4p
	 mcOjyXhTdNqdc84D/8Utu/zgN4da91PzKdhq6pR/f508YMh9EpWj5AwKX9UHYyV5AXkrk
	 46Cp2vw5pukFKiuHbKWG+0f5mHMD5uYsQKgqI/20okLFJCWpClCn4XB/PBdKH2WsHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409248;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dmUbjx2WdB3HCXSVGscXG93h7JNhwxBX2VCgQ1kC5KY=;
	b=cT55y5/9fPdL8p0rZ8DrSVIEielNLVMyiSZIUctGMo7byKDmclhu3FnvpLYe9+ObTGmQ
	 fFc2s3bC9bQPgvwsOR000p/odHm5ESViEgltEddr/hEStjFuDPZQIXFO0+wcjYhv6g3sc
	 blGtfpP8OTRtY+8EQHDs9qRK7Rm/ZDYIMMybmN4vDen4vtFXgpGdzWcZuIiWtCBh6y4OD
	 ftMfP4pK6yb/TIB1pgWdNP4l2fYIWNohLMnCu1/Os0jPnrVQUp70MkOgSMlIWMIyGDd02
	 VszFn28OOcusgy5ztNIfxf4yXfOx3mErNuKDyrEQP3b2G9r73dkRe71d9NhTTyiEpyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV0blv88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E887C606A337
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV0blv88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CA731F00A20
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409247;
	bh=dmUbjx2WdB3HCXSVGscXG93h7JNhwxBX2VCgQ1kC5KY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YV0blv884SXA8EFoR5oVs3xBgqGRq+2xwmXfhDcog5kMNJ7m+y5HTlx5LMkZ5AFnx
	 o/CBTaPoHIi8ij/JoLNRfxtevesd3iJ3MW14vSlyGCCVyabv4M6jnfIhEYfWgEJb/M
	 AIKX1NOV7A4g5IVWOl/zY0k/0DxlRlwWU9un1qSgPk6mLVP8QHI5Diy9m0CafZc7Vf
	 JD8lgEA0TUgmayKszo/Rye4P6VeW/9PkJeajDvx+7rPeUq7f0mxtF6ilMsyAL4d7Kf
	 MDz4eqdSieAjJogTZ5J41qOWISCEHr/Ih3Et20BVsUAMvWn9BBstSa5rU1ARtZGicQ
	 X6YZsODFYi2lA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso1040726e87.3
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 10:34:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFAUhXEjoZXfDEtPn7jdACB237CMnF5wY620poNDT0EISu/iAhhejbIq6gwAS2xQs6uSCg1b6mB3eqhw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/KeNwestyZYAhwohI4Fvo3xX/B0gN2vB+Cr7967V4WzkHIdueJ
	SXcfoYol1wwamq83RNKl/kyovbVh9THDNsk6SZpyfLtMLFL7qANtJPgiE6qbRszNIbMkUB5525B
	vMHuscrXn1UbaeTndkDpnSFzB9Geuucs=
X-Received: by 2002:a05:6512:669c:20b0:5c1:4cce:b97a with SMTP id
 2adb3069b0e04-5c38887a3d5mr351785e87.64.1796409245890; Fri, 04 Dec 2026
 10:34:05 -0800 (PST)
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
 <axMETGgCJy3ivXda@ashevche-desk.local>
In-Reply-To: <axMETGgCJy3ivXda@ashevche-desk.local>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:33:52 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ich6wdKr1+JjSLCXO9a5=tofSMbJwDyut+j4BiKBsosg@mail.gmail.com>
X-Gm-Features: Aa3M54rNq8NVvBvQ8xU1P6YKBV_StlnVsBtmM5LRKRp2UHYVFVQCfsz6qAGTZbg
Message-ID: <CAJZ5v0ich6wdKr1+JjSLCXO9a5=tofSMbJwDyut+j4BiKBsosg@mail.gmail.com>
Subject: Re: [PATCH RFC v2 0/9] ACPI: ARM64: Implement IRQ mapping probe
 deferral for static table devices
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Danilo Krummrich <dakr@kernel.org>, 
	Hanjun Guo <guohanjun@huawei.com>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:20=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Nov 30, 2026 at 09:54:32AM +0100, Lorenzo Pieralisi wrote:
> > On ACPI ARM64 some platform devices (ie SMMUs, MPAM, MMIO MEM timer) ar=
e
> > created when the respective static ACPI table (GTDT, IORT, MPAM) entrie=
s
> > are parsed and the platform device resources, inclusive of their
> > IRQ number are stashed in the platform device resources to be used by
> > device drivers at probe time to retrieve the resource values.
> >
> > For IRQs, this works well as long as interrupt controller drivers
> > managing IRQs for those devices are probed before the code creating
> > the  IRQ mapping out of static table GSI numbers is run, in that the
> > interrupt controller drivers create the IRQ domain that allow the actua=
l
> > IRQ mappings.
> >
> > So far, that's always been the case on ACPI ARM64 systems given that
> > IRQs were routed to the GICv<5 interrupt controllers (wired and MSI)
> > and those controllers drivers probe earlier than any code creating
> > GSI mappings out of static ACPI table entries.
> >
> > With the advent of GICv5 - wired IRQs (former GICv3 SPIs) can be routed
> > to a GICv5 IWB; the IWB is modelled as a device and its IRQ domain
> > is created when the IWB driver probes - that might be later than
> > the device drivers for platform devices created out of static ACPI tabl=
es
> > probe, resulting in failures to map the IRQs because the IRQ domain is =
not
> > registered yet so the IRQ mapping cannot be resolved.
> >
> > This RFC series aims at solving this issue and should be used as
> > a starting point to build a solution and hopefully get some feedback.
> >
> > PATCH 4 is a fixlet, I included with the series since I noticed
> > while updating the arch MEM MMIO timer driver.
> >
> > Herein below, some technical details behind the patchset decisions
> > and questions to be addressed.
> >
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > Misc design info
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > The main idea behind the patchset relies in augmenting the ACPI
> > static fwnode with a structure backing to stash GSI number,
> > trigger and polarity (and possibly its "name") so that the device drive=
rs
> > can retrieve their values in a uniform manner when the device drivers
> > probe, the same way it is done on OF.
> >
> > I converted IORT table platform devices to provide an example of
> > what it looks like and check whether that's the right direction of trav=
el.
> >
> > A question I have about this approach is that resources for a given
> > device are stored in separate data, struct resource for MMIO address
> > space and ACPI static fwnode for GSI data.
> >
> > I decided to handle the arch MMIO timer conversion differently as
> > a point solution. Converting the arch MMIO timer to ACPI static fwnodes
> > would require creating an ACPI static fwnode per-frame and would
> > complicate things for not much. Instead, I just stash the GSI
> > number and properties in static data per frame (that exists already,
> > struct arch_timer_mem_frame) at GTDT parse time that can be
> > used by the driver later to map the GSI when the MMIO timer driver
> > probes.
> >
> > acpi_register_gsi() was augmented to return -EPROBE_DEFER to handle
> > a missing IRQ domain and therefore enabling probe deferral.
> >
> > The fwnode API was augmented as well so that device drivers can actuall=
y
> > retrieve IRQ numbers using standard platform device APIs:
> >
> > platform_get_irq*()
> >
> > when the fwnode itself is an ACPI static fwnode value.
> >
> > I tested this on a GICv5 FVP model by re-routing MMIO timer and SMMUv3
> > IRQs to an IWB and checking that IRQ mappings and probe deferral work.
> >
> > Feedback more than welcome.
>
> It doesn't look awful in my opinion. But claiming them ACPI static nodes =
seems
> too premature. These are for IRQ so far, perhaps name them accordingly?

I agree.

Making it clear that this is IRQ-specific would help and there are
some details to iron out, but overall it doesn't look horrible to me.
