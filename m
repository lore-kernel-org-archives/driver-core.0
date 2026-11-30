Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066737;
	b=w7LcG+lWurIHhELPzcR/PQEptr7Uj1z426RSFYep84Whf9Q6yjQ+ZaaYaVfszOY9YlaJ
	 +0Q/mA2gH6vfl63zo68JHJkFUXVYJ/9woqutS0r6xeLW0YnZb81crlzlyRCN8Qwvn7Ltm
	 sjBSH9Lkqut4HyRgKpoHbb6D1zcBlBgRoQe7zSvbd5ZMLdbH0ya9ojJQO9M+rorNFALx8
	 chs024XmbQAr76ctNfgj9ru5jCdntx+wlJ6OpOEuRTVzvPe8njoQtciNP4OFFUbV4/OOZ
	 uuArvYhitskkWG2Cc3xBbLRo3B0GCCKM+BJQSjUkCS9i33l+b2itNQTV5Fj3jw4dUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066737;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mLM98BDhZrhbZkr6BwyiKzXuiwW0gXlgLZC9hkFfxBY=;
	b=gR41hjLXZe3eWMIjkE2ynFGdioLsMDoZryhqkl0P2iO3PWLAae/4bIqdemQTDgjMPeXZ
	 pyylHajBRePtbqS3BBL2A3LBGAo6FabUwFMHRfv/caYIdOiA8DKWsUKOjd/gHFPEdxduW
	 CbuvyB+33kPGw7P/XNuoWtyFq5JVB6d8z6N2pDJrOLy/L4nI+aRGnuM703Sl5GUEj7D7j
	 wOiXJrbIhk3DVfg6aC+uJ8s/jWYtfl9oRNUUw0Bacf3gmts9mleR6ue9v2HoYO1aXAlLk
	 VORxHbOxPNUs1lOe7raqluxxdSQIRStPWgovJwiRu517DEwPpU1dK6Hmeqb/EHzb0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9nhaYnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FD6606A320
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 19:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9nhaYnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6351F00898
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796066736;
	bh=mLM98BDhZrhbZkr6BwyiKzXuiwW0gXlgLZC9hkFfxBY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=L9nhaYnP6J0Uh3BgObW/CidWj5SYXN6pZFlbyQRAPU5wZ8x4cSZvF9V3LokHaY2OE
	 ZQOfk2cXgXtINqjUS/q8zAcH8KWNbLmbgznS9IUNvcq8rB37qyNqYj8ooigGxfYWlZ
	 V5hHSBzrIR+wy+Na+ECzLHg2FgND49HtR89q99/hX3fqH+8XE1f7nF1Ouj9WUWoz2S
	 IYqiJWq0RrZzqZJaojAnzjl7kpIDvLDqu0HTnibVHIxDe7CAj3omxbUrBRS0hT3s1z
	 4dc3MX3g+xbXJyfIpPIeRhTS8lxB6wZWvhH5sdUucUVSwFU4A4Fn+4ySRpa3aDAlwf
	 a/4sz1p4ftAbg==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso319164e87.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 11:25:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2Xzk4NHFdNdZTR3evOZEqIsjSyT/3NtwEGcMOmQoFBaIa2lOUif0/Geh1oD0Ba0kkgxI383zDzpsclQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z94G/2v56gB5L05O9BRRsitWaB4MWdh2sBUJ/t1dz/SN1FePNNT
	Dh5/oN2Z5sIKGCpDkifyfRMFhqDaTarHcrvYdqTzaE/2Jltv8CC8Gpt7IQJawOPFgh8EanatVE/
	JWqAdV3fc1JFL+QF2fkET220/CkydCow=
X-Received: by 2002:a05:6512:3093:b0:5c1:590a:ea5 with SMTP id
 2adb3069b0e04-5c1bc82196bmr10627845e87.36.1796066735185; Mon, 30 Nov 2026
 11:25:35 -0800 (PST)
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
 <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com> <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
In-Reply-To: <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 30 Nov 2026 20:25:22 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hXKK0ACrA43hpQQ=d+WP5BDNECzctxUxMQyPbrE=yAqw@mail.gmail.com>
X-Gm-Features: Aa3M54quPxgy-d_mBoFTs_j9EscFoRAfPSWhbabeBLYAH9FqfCdGUqRsucusmhk
Message-ID: <CAJZ5v0hXKK0ACrA43hpQQ=d+WP5BDNECzctxUxMQyPbrE=yAqw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linux PM <linux-pm@vger.kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:24=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kerne=
l.org> wrote:
> > >
> > > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > >
> > > If rpm_resume() actually resumes the device successfully (that is, th=
e
> > > device's runtime resume callback is invoked and does not fail), it ca=
lls
> > > rpm_idle() to check whether or not the device really is in use and
> > > possibly start an autosuspend timer for it or advance its last_busy
> > > timestamp.  However, rpm_idle() is not called by rpm_resume() if the
> > > runtime PM status of the device is RPM_ACTIVE to start with, which is
> > > inconsistent and may be confusing.
> > >
> > > Most importantly, if no runtime PM references to the given device are
> > > held when rpm_resume() is about to return, skipping the rpm_idle()
> > > invocation means missing an opportunity to suspend the device that is
> > > not otherwise prevented from suspending.  If autosuspend is used by t=
he
> > > device, an autosuspend timer can be expected to be started for it whe=
n
> > > rpm_resume() is about to return, but that will not happen if the
> > > device's runtime PM status is RPM_ACTIVE to start with.  The next
> > > opportunity to start an autosuspend timer for the device may not
> > > appear at any time soon.
> > >
> > > Address this by rearranging rpm_resume() to call rpm_idle() also if t=
he
> > > device was already active and drop the direct last_busy update carrie=
d
> > > out in that case as it is not necessary any more because rpm_idle()
> > > updates last_busy.  Also make the rpm_resume() kerneldoc comment matc=
h
> > > the new code flow.
> >
> > While I in principle agree with the change, I am slightly worried
> > about users that call pm_runtime_resume() and who call pm_runtime_get*
> > quite soon after. I can tell if this is a common behaviour, but I am
> > sure I have seen something like that.

Out of curiosity, where have you seen it?

There are not too many direct callers of pm_runtime_resume() in the
tree and the majority of them don't do anything like this AFAICS.

> Did you check?
>
> I don't know how many of them there are, if that's what you're asking,
> but they should at least use an autosuspend delay.
>
> Also note that if the initial pm_runtime_resume() resumes the device
> and there is no autosuspend delay, it will suspend immediately even
> without this change.
>
> > Anyway, for these cases we may end up doing an unnecessary round of
> > suspend/resume of the device. Maybe not a big deal, but something that
> > could have a negative impact on probing/boot.
>
> If this adversely affects anyone, I'd like to understand why and help
> them to do the right thing because they are probably doing something
> super-fragile that works incidentally.
>
> To me, consistency in the core is more important than preserving the
> existing behavior to support such fragile cases.
>
> > > Note that if the device is prevented from suspending when rpm_idle() =
is
> > > called, the overhead of calling rpm_idle() boils down to checking tha=
t
> > > the device in fact cannot be suspended, so it should not be significa=
nt.
> > >
> > > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> >
> > > ---
> > >  drivers/base/power/runtime.c |   18 ++++++++----------
> > >  1 file changed, 8 insertions(+), 10 deletions(-)
> > >
> > > --- a/drivers/base/power/runtime.c
> > > +++ b/drivers/base/power/runtime.c
> > > @@ -833,7 +833,8 @@ static int rpm_suspend(struct device *de
> > >   * suspending (deferred_resume) or wait for it to finish.  If the RP=
M_ASYNC
> > >   * flag is set then queue a resume request; otherwise run the
> > >   * ->runtime_resume() callback directly.  Queue an idle notification=
 for the
> > > - * device if the resume succeeded.
> > > + * device if the resume succeeded or the device's runtime PM status =
was
> > > + * RPM_ACTIVE to start with.
> > >   *
> > >   * This function must be called under dev->power.lock with interrupt=
s disabled.
> > >   */
> > > @@ -872,14 +873,8 @@ static int rpm_resume(struct device *dev
> > >                 pm_runtime_deactivate_timer(dev);
> > >
> > >         if (dev->power.runtime_status =3D=3D RPM_ACTIVE) {
> > > -               /*
> > > -                * The attempt to resume the device means that it is =
needed for
> > > -                * something, so update its last_busy timestamp as in=
 the case
> > > -                * in which it actually resumes below.
> > > -                */
> > > -               pm_runtime_mark_last_busy(dev);
> > >                 retval =3D 1;
> > > -               goto out;
> > > +               goto success;
> > >         }
> > >
> > >         if (dev->power.runtime_status =3D=3D RPM_RESUMING ||
> > > @@ -1009,8 +1004,11 @@ static int rpm_resume(struct device *dev
> > >         }
> > >         wake_up_all(&dev->power.wait_queue);
> > >
> > > -       if (retval >=3D 0)
> > > -               rpm_idle(dev, RPM_ASYNC);
> > > +       if (retval < 0)
> > > +               goto out;
> > > +
> > > + success:
> > > +       rpm_idle(dev, RPM_ASYNC);
> > >
> > >   out:
> > >         if (parent && !dev->power.irq_safe) {
> > >
> > >
> > >
> >
