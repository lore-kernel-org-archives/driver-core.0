Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136505;
	b=oSlNiL8CWXmT3CTnjo3my8o+dTDMbKO97Jud5k4VzOUN/sqPEq9gWl2TA78Hu3K/JmOw
	 X9pKNoB1bFw2A4pCWgO6+XXuR/caD5eZ84FwmzT2vR7Y8XBuitW4XRjJCVHndqJ+oOxW+
	 XzaFxw2408X2D2NhEgFxw+9+L2TfcUc+2+qjwF9DZXCEQ6OpIEoE8hzYnCQXCZwTn67EO
	 6EhFcCKNNK3YtvHY1gtbzBi7/jVIQnPbUBKrMxKO9UObpkdZK5bBi4RyoJN+T3V1RAcyV
	 YxMZyNv2hhfKB8lHIkB/8O8bXE0p6DNUoBvcNktd2bVLuNRRaQtjWL/sJdtmqfRJoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136505;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZUO0RCCy1pmxmYv3YXmAk7lvGrnnvRwzd5P1IpFMilw=;
	b=ebylgzU15sowthynJVjYA3iAiZTdDFxhSegDoX4hBoYzd+1IixaJ2yrOF773gZKyu9NA
	 IuGXVOoVfQqBGzel6VAoR6lDDCQ1ouI8R2mVxTPZJZAbQRwUjge12HPgbkDxLtnEv5dOz
	 1wjQh/eB4JMEFWg89pKBJrtm2+4jdGb0i30Im6nVM3+LUC0QKhVE3SS24RNuK3v7TrxCJ
	 FOU1WL4dcgYC26h4aDcRNJ8sre3SFdEztvFETaeoFQaACC2ku8vyKL/UfK3I0QEBEClHb
	 bOwKO0D1cIl9lbejWpEPhs1YY5cQ/iNM0au4BcR1h1nVnJLWXtP7QVsB9Oisdjwrz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJe8W749;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070DB606A320
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 14:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJe8W749
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BBC1F00925
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 14:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136504;
	bh=ZUO0RCCy1pmxmYv3YXmAk7lvGrnnvRwzd5P1IpFMilw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YJe8W749R/0/RTYKzD5pOzW8ZSZBciYT2RDJKbbb8Hjg0lPTZpKo9gK/hC4ABti9Y
	 oyhSSZm8S+G4svePJXrNSc2v7PA7rCl95iUI8/0emsq/h9urka3OqAVwFkxrVZOa9O
	 l+RueQ/TRZNzdqOaOZJnvfzj5u+h+nlnaHUkM5KDjAYwU/Csk5TXaOjpkO+S/t2UUE
	 ZOd1eEqoiOsGx6hQ9rIRUEZhDDjFjcWZ9atqZQsZVFeC1YSshuWAHpMKn2TgTJimE5
	 d3afsPX/m0ZHUPdQTYcifTBoXG5a2nFM0B1AUeDcaN/aozKa3KLtauZhPD5YIVy02S
	 Yk9zfu2qFI17w==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso9748496e87.3
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 06:48:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXIt88x838nICADfukWWJk3kVnerDUNvYs8R+RphXy0Wvp5QUjhPwWORZ5ZWxBFqMdmAgE7pvvbXfZiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z++b1nj7G5UWXoVUpmbMy6ntvvNYJa4QptNEeKKPnvx2LqkOh0f
	csvPcnAPEoyPNtN7StngRZ3ePeoAGdJAsIMsPgWyVHL6DaXzUi8MUibMFsgZ7r2+ikBFExzTL2j
	B1S4I1hwrwkpwy8dJ5Y7rDtz7f99fKuk=
X-Received: by 2002:a05:6512:4021:b0:5bf:d9c8:6e8a with SMTP id
 2adb3069b0e04-5c1bc8c783fmr10241297e87.50.1796136503091; Tue, 01 Dec 2026
 06:48:23 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <4779892.LvFx2qVVIh@rafael.j.wysocki> <23323169.EfDdHjke4D@rafael.j.wysocki>
 <aw37DdotgnnweR5O@google.com>
In-Reply-To: <aw37DdotgnnweR5O@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 15:48:10 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0i6FwYqueY+F=WuufMixtkjNdX6wVNfK=fJSC+tH288wQ@mail.gmail.com>
X-Gm-Features: Aa3M54oA6FV_PEfP6UuNv7hd1ckgJmn4FE2OW8R0r4wW6fvIXQlF8otVktMZxrM
Message-ID: <CAJZ5v0i6FwYqueY+F=WuufMixtkjNdX6wVNfK=fJSC+tH288wQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] PM: runtime: Update stale pm_runtime_put_sync()
 kerneldoc comment
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:39=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:
>
> On Tue, Nov 24, 2026 at 04:39:01PM +0100, Rafael J. Wysocki wrote:
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> >
> > The pm_runtime_put_sync() kerneldoc comment still claims that it does n=
ot
> > update the last access time which is not correct any more.  Also the
> > suggestion to use pm_runtime_put_sync_autosuspend() or instead of
> > pm_runtime_put_sync() for devices with autosuspend enabled is outdated.
> >
> > Make that kerneldoc comment more up to date.
> >
> > Fixes: 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_=
suspend() in rpm_idle()")
> > Reported-by: Brian Norris <briannorris@chromium.org>
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
>
> We're halfway between recommending using the autosuspend() variants, and
> not. e.g., pm_runtime_put_sync_autosuspend() still says, "Prefer this
> API over pm_runtime_put_sync() for devices that use autosuspend", while
> you're (rightfully) changing pm_runtime_put_sync()'s recommendations to
> be a bit weaker. And there's even more in
> Documentation/power/runtime_pm.rst that suggests using the autosuspend()
> variation.
>
> But that's a larger thing to rework in the docs. We could either wait
> until we remove .runtime_idle() (so there are zero differences), or we
> could start changing recommendations to the rpm_idle()-based helpers
> (since they are a superset of rpm_suspend()-based / *_autosuspend()
> helpers) right now.
>
> This is more a request for input, rather than a request for you to
> change things. Perhaps I can take another pass at the docs, pending your
> input. In any case, this is a fine start IMO:

The documentation needs to be updated regardless of the plans to
remove .runtime_idle() and it need not be updated all at once.

I'd say let's start updating it and if we end up making more changes
to the code in the meantime, they can be taken into account as we go.
