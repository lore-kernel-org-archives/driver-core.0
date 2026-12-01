Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132233;
	b=YJ/HujtpT7wI29Q6kaOn2d5n2UolEt3Du24GBHB5WnniRH58yvFNX6ux83VnavztDYv/
	 nJP/6wXtVhS1LwVuS1/YPqnpbjKsXZ5h+vKqgCwek7YsXf5WJGkFRIB/OKdGOTj7S45du
	 pGU/hIsFEGMxkZunA1fq+CQZmHsIX49yeDfDGEKWf3LMNG3ytCsX8OH9Us0HqS5Fwi8jC
	 wBIJ61KEt+k6bBGl3qRvRoXPGgt+9UPb2jNM9BS4MTYul8HuypxXIix+xUpEP90jLg/MZ
	 A0sr/8MW+2j3h2ln3JaXeKuju9XESkyFOOK4v5SC3VpC6CRedu5gvAzThsSeJ2uPYcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132233;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zg5xsA2MtJBryHvyT9DU6QjsX+ri3NAENppLMWa2BM4=;
	b=nrQ/t69ZiXuIz1h+TMHhnxyJPvHoliNtbSSlCIoxOx4/M0tb8BWPzW2WF9AdinqbSGEJ
	 Y1PuUJYK5ZczN/CgdMMrsu0ibcB8Z3xY1oVO+byuVMT35VFRQXAKonD5mWlpFyeeosIe2
	 SThyYvra3Qz/4rXlt+bamHRrFycN8snJv0Rcc8Irw2x1I3Y1ZEBUkg3/OS0XqmOxtjnhJ
	 peW4uJZHZmwv7mB0gIO7u08cLDigD3WAeCq3XiRkowzAEsmT5B/JEKVh5BaEIeHZZmg+A
	 EIAwpSycYfOgKxsT0G4Ntn6yyCsieG3ufycfDMao+LIPlGMTHcWtyW2FE7dvma+3H7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIjrup7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0333606A32F
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 13:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIjrup7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8091F0089B
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 13:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132232;
	bh=Zg5xsA2MtJBryHvyT9DU6QjsX+ri3NAENppLMWa2BM4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gIjrup7cqHG5EO07ZbA9mNzO4OIDmA0PNEBF/VfZ4DhLDTdxHotWC5m9xR6g00f9s
	 jx21Mua/LdDFOBkvtPd7kVLGdp4NvSLcbxNHQO2WlS1jl8zsSHSikYzADJksW8NkI0
	 RgTncN/BsopZW8XSddxoIO0tvCKK9mtX47PoGBwea9IUubGL+3zR7Di/2RVchVWovk
	 JMr+XLc+i2DkKE/tohjrGZ9vY99AYvuKMncqMAqVPy2MMVaokfWiYpXbodtUQwUfTg
	 3ZJZOGFFjBiWZcyHmxtFWPRRmDd0odfkwd/sbifPiSvoRMnYw3ZRPZdJeym10RhF0N
	 6H+9VZTTVN3Fw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso10178104e87.2
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 05:37:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFwPSa6+z//JdlgX1YsOvLJ5yPG6Oq9s29Zk6wVF0VUiXl/npaBbQ9SX0w9D03Rz4oOe9tZhU54FOyOGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cXYB0KJx5mSBDbklw/jl2JZiElSi8OK44WQfRDGIdGu8GCdhK
	3UxQt+fm3aXTLtZv0e/17EsiRWiW1TCdnzdevRe7xZHoko2RGHMzNB/pO6CO2iPNyfuGIJQWvDp
	DKlE+1NeJkW3TxiMndk1nFd/8pk5ETlc=
X-Received: by 2002:a05:6512:1293:b0:5c1:4bcd:c31b with SMTP id
 2adb3069b0e04-5c1bc848c6bmr11771354e87.23.1796132230500; Tue, 01 Dec 2026
 05:37:10 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <5129504.GXAFRqVoOG@rafael.j.wysocki> <3453261.aeNJFYEL58@rafael.j.wysocki>
 <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com>
 <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com> <CAPx+jO8optWjJzF_z_L7c2V3EWNQyZ8PJCYhzHyUd_z2VT_h2A@mail.gmail.com>
In-Reply-To: <CAPx+jO8optWjJzF_z_L7c2V3EWNQyZ8PJCYhzHyUd_z2VT_h2A@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 14:36:58 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hp3_rdOJPKwBBUdTqW1x-kmcVKy0NL2LFKV59U6r4f+w@mail.gmail.com>
X-Gm-Features: Aa3M54qIi9NmspIgIa5Nfo3ZD7FkdYayft0jxBAcVXaGpdqXT3I0Pi-5-tzbyN4
Message-ID: <CAJZ5v0hp3_rdOJPKwBBUdTqW1x-kmcVKy0NL2LFKV59U6r4f+w@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Brian Norris <briannorris@chromium.org>, Alan Stern <stern@rowland.harvard.edu>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:16=E2=80=AFAM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Nov 30, 2026 at 6:25=E2=80=AFPM Rafael J. Wysocki (Intel)
> <rafael@kernel.org> wrote:
> >
> > On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
> > <ulf.hansson@oss.qualcomm.com> wrote:
> > >
> > > On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@ker=
nel.org> wrote:
> > > >
> > > > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > > >
> > > > If rpm_resume() actually resumes the device successfully (that is, =
the
> > > > device's runtime resume callback is invoked and does not fail), it =
calls
> > > > rpm_idle() to check whether or not the device really is in use and
> > > > possibly start an autosuspend timer for it or advance its last_busy
> > > > timestamp.  However, rpm_idle() is not called by rpm_resume() if th=
e
> > > > runtime PM status of the device is RPM_ACTIVE to start with, which =
is
> > > > inconsistent and may be confusing.
> > > >
> > > > Most importantly, if no runtime PM references to the given device a=
re
> > > > held when rpm_resume() is about to return, skipping the rpm_idle()
> > > > invocation means missing an opportunity to suspend the device that =
is
> > > > not otherwise prevented from suspending.  If autosuspend is used by=
 the
> > > > device, an autosuspend timer can be expected to be started for it w=
hen
> > > > rpm_resume() is about to return, but that will not happen if the
> > > > device's runtime PM status is RPM_ACTIVE to start with.  The next
> > > > opportunity to start an autosuspend timer for the device may not
> > > > appear at any time soon.
> > > >
> > > > Address this by rearranging rpm_resume() to call rpm_idle() also if=
 the
> > > > device was already active and drop the direct last_busy update carr=
ied
> > > > out in that case as it is not necessary any more because rpm_idle()
> > > > updates last_busy.  Also make the rpm_resume() kerneldoc comment ma=
tch
> > > > the new code flow.
> > >
> > > While I in principle agree with the change, I am slightly worried
> > > about users that call pm_runtime_resume() and who call pm_runtime_get=
*
> > > quite soon after. I can tell if this is a common behaviour, but I am
> > > sure I have seen something like that. Did you check?
> >
> > I don't know how many of them there are, if that's what you're asking,
> > but they should at least use an autosuspend delay.
> >
> > Also note that if the initial pm_runtime_resume() resumes the device
> > and there is no autosuspend delay, it will suspend immediately even
> > without this change.
>
> Okay, honestly I didn't know this was the case.
>
> I believe the device stayed runtime resumed until there was another
> explicit request arriving to runtime suspend|idle it.

Which may be triggered by user space via power/control at any time anyway.

> In that case, I guess the impact from this change should be rather limite=
d.

Yes, it should.

> >
> > > Anyway, for these cases we may end up doing an unnecessary round of
> > > suspend/resume of the device. Maybe not a big deal, but something tha=
t
> > > could have a negative impact on probing/boot.
> >
> > If this adversely affects anyone, I'd like to understand why and help
> > them to do the right thing because they are probably doing something
> > super-fragile that works incidentally.
> >
> > To me, consistency in the core is more important than preserving the
> > existing behavior to support such fragile cases.
>
> I completely agree, but just wanted to point out the potential risk
> for regressions.

I see, thanks.
