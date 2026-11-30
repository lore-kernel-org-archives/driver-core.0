Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059512;
	b=Ua+w44tVmKXm5PLjYJ2yA0x0zqdbLoCLRLycX06hPBZkbbk5ozzoIq/j6FO4UY1jp7y8
	 YuJBkQZjPAek/dfWDaBbtCk9DVfYs+mNrqszHR3KXQXd0RV3El245JIsDgA2XVRs0CZoX
	 MgHrvLFmZkUZNAeFZ4l8vJT7O5UKu/7EjkO13c0EpvprlMokt2+kEIafU3UAnlwX6UXT2
	 QtSb1wtglp4pOBJuCL4nmjWyicxZ3BMVpgVnWRYSmFxF5kIXqCl2Sjbu9ZFGoIOJrhIJO
	 6Ld7Uuwsx8CD3wDb06sDnv9jnapJvIS+PX6yY9h+r1vm7zve2F8Lp7Rgvzn+GN+GkEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059512;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PbR+m8rpbxgrR4rkgwTMXbJy2IiCHxMoFt8r4x9dDiU=;
	b=z5P3Bf9rU3jLZkeRuiTTjZhHb7QQv2Cu1eqLZWTFpyDzBDt9faQFBYq+PBBUhNciUW7H
	 YvE+jTKILWdvHlBNBXrydHjI+uMatUsYsulghRsembaS/E0qp9vUsUg1jsqH1O1D12SoX
	 3uUFB7iDgRpSqRGkPWFrGm612/fakzJyPdVqnlcFEXDY6NMUxfU/4jGX9rGFzWRxA8V0u
	 CPL+JPhHXiaCOF+V3ojYq6AEcZHTWi0Jl5XUOgyWpq3LDRHMgyL20doL37nu1S/bqUXrQ
	 bav6ONthzTAdbraoe/E7KoRvpFFd+6ZalF1fgNLPZQppz3fjU6Xvc6SRLFs1e6F99YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFTJ2HMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7460606A31C
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFTJ2HMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DD81F000C1
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059512;
	bh=PbR+m8rpbxgrR4rkgwTMXbJy2IiCHxMoFt8r4x9dDiU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HFTJ2HMex5w0iA3VU2pMtaQf0pHqOoO30EaKDknEMldkds++sIKPgCyji88W4SDBu
	 7gVmeTHQJWkKpUS8c0X3rBiOcVKv3tbp4gwVxPcv7DJFr1TGnWgV4xqNicqlf+SikT
	 seNnkgU8lu1nL//i+pu4x5bMviO4l90D40IADnBzDt31v4eM1Glo/T+KWkTF3HlPcS
	 jCyuA/7j+l6N1ct9ma69s53mccGEzlXZzYQwLnnwNmgzI7hthH7nKhGERNPiKuFLk7
	 azd+NoVZSGc8Fn8Qp3Ehevzicfqoa5pzcbJqcp0OwE1f16tyqsSKvyjDkafhY0YIqe
	 bDl5Gu1nuTdaw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so96393201fa.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 09:25:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzpek/eDcSIfFF4jDhPp//MvpvmgENuJ/V7dUZjN1hFEGqH0I68nJ3M3pOoEqo3JtRODmil8kCQhPVyA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8vdeoouKrnyi76/L7adrAh3wEOkaMRZe/nwQTFQrydW8qtxQOe
	ulKE/zJ3pnVHCoOHINLNrHK5Dvj8BZWdPUcNZBPRPqbRImQjE9EhTvN7M9emmqFw5/2Eoj3qOb3
	vapx5BcZhfwHPCgyk9gK/L2GnS+jxrFA=
X-Received: by 2002:a05:6512:2389:b0:5c1:acf1:974f with SMTP id
 2adb3069b0e04-5c1bc7bb27amr11066488e87.22.1796059510670; Mon, 30 Nov 2026
 09:25:10 -0800 (PST)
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
In-Reply-To: <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 30 Nov 2026 18:24:57 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
X-Gm-Features: Aa3M54r4WEbwSHzyueu8cZKplsivAOF1QU_RTrxwHNZj_2AN0lRkxMm9vbojZlw
Message-ID: <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Brian Norris <briannorris@chromium.org>, Alan Stern <stern@rowland.harvard.edu>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kernel.=
org> wrote:
> >
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> >
> > If rpm_resume() actually resumes the device successfully (that is, the
> > device's runtime resume callback is invoked and does not fail), it call=
s
> > rpm_idle() to check whether or not the device really is in use and
> > possibly start an autosuspend timer for it or advance its last_busy
> > timestamp.  However, rpm_idle() is not called by rpm_resume() if the
> > runtime PM status of the device is RPM_ACTIVE to start with, which is
> > inconsistent and may be confusing.
> >
> > Most importantly, if no runtime PM references to the given device are
> > held when rpm_resume() is about to return, skipping the rpm_idle()
> > invocation means missing an opportunity to suspend the device that is
> > not otherwise prevented from suspending.  If autosuspend is used by the
> > device, an autosuspend timer can be expected to be started for it when
> > rpm_resume() is about to return, but that will not happen if the
> > device's runtime PM status is RPM_ACTIVE to start with.  The next
> > opportunity to start an autosuspend timer for the device may not
> > appear at any time soon.
> >
> > Address this by rearranging rpm_resume() to call rpm_idle() also if the
> > device was already active and drop the direct last_busy update carried
> > out in that case as it is not necessary any more because rpm_idle()
> > updates last_busy.  Also make the rpm_resume() kerneldoc comment match
> > the new code flow.
>
> While I in principle agree with the change, I am slightly worried
> about users that call pm_runtime_resume() and who call pm_runtime_get*
> quite soon after. I can tell if this is a common behaviour, but I am
> sure I have seen something like that. Did you check?

I don't know how many of them there are, if that's what you're asking,
but they should at least use an autosuspend delay.

Also note that if the initial pm_runtime_resume() resumes the device
and there is no autosuspend delay, it will suspend immediately even
without this change.

> Anyway, for these cases we may end up doing an unnecessary round of
> suspend/resume of the device. Maybe not a big deal, but something that
> could have a negative impact on probing/boot.

If this adversely affects anyone, I'd like to understand why and help
them to do the right thing because they are probably doing something
super-fragile that works incidentally.

To me, consistency in the core is more important than preserving the
existing behavior to support such fragile cases.

> > Note that if the device is prevented from suspending when rpm_idle() is
> > called, the overhead of calling rpm_idle() boils down to checking that
> > the device in fact cannot be suspended, so it should not be significant=
.
> >
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
>
> > ---
> >  drivers/base/power/runtime.c |   18 ++++++++----------
> >  1 file changed, 8 insertions(+), 10 deletions(-)
> >
> > --- a/drivers/base/power/runtime.c
> > +++ b/drivers/base/power/runtime.c
> > @@ -833,7 +833,8 @@ static int rpm_suspend(struct device *de
> >   * suspending (deferred_resume) or wait for it to finish.  If the RPM_=
ASYNC
> >   * flag is set then queue a resume request; otherwise run the
> >   * ->runtime_resume() callback directly.  Queue an idle notification f=
or the
> > - * device if the resume succeeded.
> > + * device if the resume succeeded or the device's runtime PM status wa=
s
> > + * RPM_ACTIVE to start with.
> >   *
> >   * This function must be called under dev->power.lock with interrupts =
disabled.
> >   */
> > @@ -872,14 +873,8 @@ static int rpm_resume(struct device *dev
> >                 pm_runtime_deactivate_timer(dev);
> >
> >         if (dev->power.runtime_status =3D=3D RPM_ACTIVE) {
> > -               /*
> > -                * The attempt to resume the device means that it is ne=
eded for
> > -                * something, so update its last_busy timestamp as in t=
he case
> > -                * in which it actually resumes below.
> > -                */
> > -               pm_runtime_mark_last_busy(dev);
> >                 retval =3D 1;
> > -               goto out;
> > +               goto success;
> >         }
> >
> >         if (dev->power.runtime_status =3D=3D RPM_RESUMING ||
> > @@ -1009,8 +1004,11 @@ static int rpm_resume(struct device *dev
> >         }
> >         wake_up_all(&dev->power.wait_queue);
> >
> > -       if (retval >=3D 0)
> > -               rpm_idle(dev, RPM_ASYNC);
> > +       if (retval < 0)
> > +               goto out;
> > +
> > + success:
> > +       rpm_idle(dev, RPM_ASYNC);
> >
> >   out:
> >         if (parent && !dev->power.irq_safe) {
> >
> >
> >
>
