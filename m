Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538584;
	b=e0L5R4qd6/8ebwKNZBvtCeojDXwg87Fw0O/+B7tSddqp47gaycPeIhm2gPgukNFty2Tf
	 TrSKPRbGKZe0G1+O2vAwuvxHXTx54WRfDb3n76yefYYen9ecNy7+0uRdkO5L+knyP+S4B
	 EWnBODfadtDQ4XB/2PiQ+R4BcuY3qTs/d+toxd0Y3IAITsKdouLuaPzqqXRnu6y3f0Rhm
	 EPI5ha+XAg8lSkybaZOjkHP5zyL4tJKxv29H8r4DjoFB4j/pT6E+MN3/QTkBIqMH6MCSO
	 vrvHm5KWU+f3Ue32WAxke8/kvDBdxXaU3vAwt8yVgFua59HRruPVCISTMQyPh0RDlmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538584;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BRpWhp3yOtjxgP6TeuEOmgIXHmEcEzjSbi1DacA8/I4=;
	b=2Wwx9kaD2qa6+apKqVidfXH5HyvggUX4tAmK8ZZ/n4sFKuTHzm6delqNXT+lVPmTwJMh
	 Op4pr/5XpRH7UfCXSP5s6wWIKkarzKAqZ6ozZ21EQ13uX0bepASjvdXav8hR/f/f7z75a
	 QSMKQjiOfs7nlIhdLB5lBgpAaMFfOlZ/8nI6pTnuCYIFeURp5m1RsrVZ4UNPS9mc9Gubu
	 +I1PIjwpgOWk+Zz7qt6zlQyu0dKR2VBnZPAWauONFmKZNi7se+bvt0JfQFiLq/aCplpzz
	 rhWdssY9ad5wJ6PKif4oyUs9oVIr4KK4rir3fMrECbmehrW3+coVy7EmOGgauo/+1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hznt4Xc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9832606A31D
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 20:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hznt4Xc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B451F000DC
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 20:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538583;
	bh=BRpWhp3yOtjxgP6TeuEOmgIXHmEcEzjSbi1DacA8/I4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hznt4Xc6ZNnFEaz8UXMcp1tPztQEMl+nRyFZtU9EaA2UL2abTYchicm0PkH7IaYVG
	 ithJDD4w5sdsrh4awZKtmU5WPu21Sa4kj3h92CXSXjorIwDBukSZWk/roIdlPokOow
	 i1qZ7CRY3m/avYz9oXL83t2Y+/O/LzvCLFOlDkLMLmccAVndg9chEkwpHKvulb90pW
	 URREzqaeppPNTBZmixzgm09FyyIFTTjl7N4kfoYIcPrSJ/8Q9QVNsrf2mSgcNgluTs
	 P5yX+Wk+8dabQqIIyjZVHFdpz57Xw5F3HxIpzFA2GUYpr50TmIhOb6eO4YdgS18s9f
	 8EOD9J+PWotaw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so4671911fa.1
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 12:16:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFu4gjXxK1rrrlHyS4RGxEsgBulb5E0pc0qxMx0EMcpb9QCA0tpjhna7qrHpRARYEcj4CbEDKP/BZG5ww==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQDYH2kAHNBs+mwfIaE5aAv1qnawdllCfwtIZXh8HqgPUXEaYf
	pKqVqJBzrNmwcaLCem+yVb64AQfSr42FY9U0s1A3TluY30djC7ug+SMBAzm+0aoHz4ls9uYUC42
	lRxoIIuk+zOHajALyDYiqZlWqGl87GQs=
X-Received: by 2002:a05:6512:b98:b0:5c5:3c5b:2a67 with SMTP id
 2adb3069b0e04-5c55af1e59fmr1086669e87.52.1797538581967; Thu, 17 Dec 2026
 12:16:21 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6056379.DvuYhMxLoT@rafael.j.wysocki> <axMWoYeF52j6xcP_@google.com>
 <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com>
 <axMntHtiGfqGBaoe@google.com> <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>
 <axrYGHBB5sDd983b@google.com>
In-Reply-To: <axrYGHBB5sDd983b@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 17 Dec 2026 21:16:09 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gKe7cK=xg8dY8nxsm-VHeL1v-7JH+U4=j6LwCzbdQ6Sw@mail.gmail.com>
X-Gm-Features: Aa3M54ogyhWoEl_WpT-Utn56y_O4CPJYASdICmZDKgd6PwU9G6X4omNLUjYMfsg
Message-ID: <CAJZ5v0gKe7cK=xg8dY8nxsm-VHeL1v-7JH+U4=j6LwCzbdQ6Sw@mail.gmail.com>
Subject: Re: [PATCH v1] PM: runtime: Check refcount value in pm_runtime_release_supplier()
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Brian,

On Thu, Dec 10, 2026 at 5:49=E2=80=AFPM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Rafael,
>
> On Mon, Dec 07, 2026 at 10:05:04PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Fri, Dec 4, 2026 at 9:51=E2=80=AFPM Brian Norris <briannorris@chromi=
um.org> wrote:
> > >
> > > On Fri, Dec 04, 2026 at 09:19:25PM +0100, Rafael J. Wysocki (Intel) w=
rote:
> > > > On Fri, Dec 4, 2026 at 8:38=E2=80=AFPM Brian Norris <briannorris@ch=
romium.org> wrote:
> > > > > BTW, I still think all this rpm_active logic is very strange. We
> > > > > shouldn't ever need to increase the rpm_active refcount larger th=
an a
> > > > > small handful (approximately on the scale of how many DL_FLAG_RPM=
_ACTIVE
> > > > > links are created with the same consumer/supplier pair), but...
> > > >
> > > > True (I actually had to recall what the original problem addressed =
by it was).
> > > >
> > > > > ...we actually can dynamically increase rpm_active forever simply=
 by
> > > > > calling pm_runtime_set_active() repeatedly.
> > > >
> > > > If anyone does that, they will get what they deserve.
> > >
> > > Haha, maybe. Although it doesn't seem all that impossible today;
> > > consider system suspend/resume for devices that never go through runt=
ime
> > > suspend (e.g., .../power/control =3D=3D on) in drivers like
> > > dwc3_pm_resume(). It forces a pm_runtime_set_active() on the resume
> > > path. Now, suspend your system INT_MAX times (lol) and...
> > >
> > > That pattern is even sort of in the docs:
> > > https://docs.kernel.org/power/runtime_pm.html#runtime-pm-and-system-s=
leep
> >
> > Yes, that was written before adding suppliers handling to
> > __pm_runtime_set_status() which admittedly wasn't particularly well
> > done.
> >
> > > I think there may be some other similar paths in smart-suspend, which
> > > could potentially apply to lots of devices.
> > >
> > > > > This feels less like a refcount and more like a bandaid over poor=
 code
> > > > > structure.
> > > >
> > > > So in theory, __pm_runtime_set_status() could somehow avoid calling
> > > > rpm_get_suppliers() if the current status of the device is RPM_ACTI=
VE,
> > > > but I had not found a good way to ensure that it would not be racy,=
 so
> > > > I gave up.
> > >
> > > I didn't think too hard about that one, but I gotta believe it's
> > > possible. Maybe I'll spend time looking at it and come to the same
> > > conclusion :)
> >
> > When I look at it now, I'm not sure what the concern was TBH.
> >
> > Since __pm_runtime_set_status() increments disable_depth, the only
> > thing it can legitimately race with is another instance of itself,
> > which is not prevented from happening anyway.
> >
> > So if I'm not mistaken, it could check dev->power.runtime_status =3D=3D
> > status right after checking dev->power.runtime_error ||
> > dev->power.disable_depth and incrementing disable_depth, and jump from
> > there to out_set if the status did not change.
> >
> > Note that the dev->power.runtime_status =3D=3D status check is already
> > done there before taking care of the parent, so the parent is
> > reference-counted only if the status actually changes, unlike
> > suppliers.
>
> I'm not confident in this area, but I think you're right about how one
> could tweak __pm_runtime_set_status() to avoid unbounded refcounts. I'd
> review/test such a change.

OK, I'll cut a patch for this, but not any time soon I'm afraid.

> But the more I look at rpm_active, the more I feel like device_link
> creation has some very strange non-refcounting behavior outside just
> set_status().
>
> For example, the following scenario is strange to me:
>
> 1) consumer is RPM_ACTIVE
> 2) device_link_add() with DL_FLAG_PM_RUNTIME (but not
>    DL_FLAG_RPM_ACTIVE)
> 3) this leaves rpm_active 1 (no link-provided refcount); and so the
>    supplier may still suspend (as long as stuff like
>    'supplier_preactivated' doesn't prevent it)
>
> It seems like maybe the expectation is that such consumers should be
> providing DL_FLAG_RPM_ACTIVE? But then, our favorite
> .../power/control=3D=3Don means many drivers may find themselves RPM_ACTI=
VE
> even if they didn't initially plan for it.

This is based on the observation that if the consumer is already
active when device_link_add() is called, it can live without the new
supplier, so it may be fine for the supplier to stay suspended after
the link creation.  The caller of device_link_add() is supposed to
know whether or not that is the case and use the flags accordingly.

I generally think that adding device links with DL_FLAG_PM_RUNTIME
after enabling runtime PM for the consumers is risky, but then I don't
see why it should not be possible at all.

> (Looking around, I see several drivers that add device links
> post-probe() and post-pm_runtime_enable() -- in component_master_ops
> .bind(), for example.)
>
> Currently, pm_runtime_set_active() provides a (possibly accidental) way
> to paper over this. But with your proposed change, that would no longer
> work.
>
> (I note that commit 70fb9a252317 ("driver core: Document limitation
> related to DL_FLAG_RPM_ACTIVE") documents a somewhat-inverse limitation
> and workaround. I find that excessively subtle too, to be honest...)

That piece of documentation is outdated AFAICS because of commit
e0e398e20463 ("PM: runtime: Drop runtime PM references to supplier on
link removal").

> I feel like:
>
> 1) we could do even better to turn rpm_active back to a 0/1 atomic_t;
>    it'd only require patterns like the following in device_link_add():
>
>         if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) {
>                 pm_runtime_get_sync(supplier);
>
>                 if (atomic_xchg(&link->rpm_active, 1))
>                         pm_runtime_put(supplier);
>         }
>
>    (That elides error handling, and needs to integrate with the rest of
>    the function. But it demonstrates the concept.)
>
> 2) DL_FLAG_RPM_ACTIVE and DL_FLAG_PM_RUNTIME have somewhat unclear (or,
>    difficult to use) meaning, and perhaps could be consolidated. See:
>
>    * PM_RUNTIME: If set, the runtime PM framework will use this link.
>    * RPM_ACTIVE: Run pm_runtime_get_sync() on the supplier during link cr=
eation.
>
>    But it's really not obvious that "runtime PM will use the link" has
>    some gaping caveats for already-RPM_ACTIVE consumers; and so it's not
>    quite so obvious under what conditions DL_FLAG_RPM_ACTIVE is also
>    needed.

So it should be obvious.

If your device is already active and you're adding a new runtime PM
supplier for it at that point, you're doing something far from obvious
and you need to be careful.

>    We could derive this from the consumer runtime_status, instead of
>    tracking it as an additional stateful/semi-refcounted link property.
>    (Example reason: we should not allow an RPM_ACTIVE consumer to create
>    a PM_RUNTIME link to a supplier without adding a usage_count to the
>    supplier.)

I'm not convinced here.

If the consumer is RPM_ACTIVE already, why is the link needed at that
point, actually?  The creator of the link needs to know the answer and
that answer and what they need to do follows from that answer.

>    This isn't trivial to do, as it would be a noticeable change in
>    behavior. But IMO it would still be good to simplify device link
>    handling; avoid major differences for links vs parents; and avoid
>    quirks like commit 70fb9a252317's.
>
> Sorry if that's too much text.

No worries.

Anyway, I wouldn't touch device_link_add() unless totally unavoidable.
