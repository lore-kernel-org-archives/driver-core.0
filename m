Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415580;
	b=NU6km84aR+xPdFbgstzjAJr2aU+d5mlg3Z+DUoflBick22lZF7BVvSolgAfS41H+2/H6
	 L3FvdAWnUloBbJ0CxOxfcuY0buVTHN+CzHAPSjrGL+R+aT6oGTXtVlCEr3Cz7dAeYmSsV
	 KISrJZrufG0a3IS/ZVbX7vRrKco3VK24OZSdidFjDVUd2dl17/3aniP/IsJR/M8uejTtF
	 JHh03m70+AKlrnQtenpn41rQrtoYq7ef2CqIgh0WzEooa9wD8nIZBPUK26NpUNDz854eU
	 w7EG6/qZ7Fob1pHRDAUubXtl2EGfxjNe1y2rQP8rf00Y32S0UYnTvHC7GyrROJUuDaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415580;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bw1744IvWWo/CXiI1Bi8l6fCtujBd/NjQrSrfFeOW3c=;
	b=CsOAhS/6ruRvhQc/Ql21ZmY12QMmN6l8d/yuWd4XQpEWen/4VUEGFUtMZexW2HItpPR5
	 m4rABGdx4sHsNIDNB7m9tv26O/dE99owVc1QFCm4RacCyvEJJOv0jPJqD/YwIOxjJf4dB
	 VBgzc/WjDfNPGKrjeb0Y9MZNeAXcSaAbEeH912YjLvfRfGY3oErxzyQzpRFdfc2ANNbO8
	 VyxgHF1heQGxVVMeu83SQEadgJrlVZgolQ+nGWPlEHEHs18LeM32j7s+4nqnTbHiKXMOl
	 KwYq0gnfV+toilbh2YLlHVeocheO8pxblX1vGCI/omKTPaqRAVNL2Hk0NhsuH4tc7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8puep25;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2833E606A330
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 20:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8puep25
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B3C1F00A13
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 20:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415579;
	bh=bw1744IvWWo/CXiI1Bi8l6fCtujBd/NjQrSrfFeOW3c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=I8puep25k58pCj5Nn1Wqc0o2UZZ04yPlfO47b8lEnjzY90M/xnp6IRklPDWcl23c2
	 1qbSixLVlnqCtZ9HPvKghWvRVNx3ZpI812jMM5/pd8y49YN17XpnnkCliAW7G6GVVe
	 d3Xhzeb0pSBLCEetLpm9s1+RuZ5hL8Rh78vZicaG4BgOMOvkakn/s3zK1sLXquxZm+
	 Ps5+YvbHVVUk5O4FsUZ33i03zS3mr0IGn3Q2MiSp2X/8pamyreZdMf5uqReN86iG16
	 kUHlz8ePxm58yjCih2R9OsZfkvp53V19p1pT+nISBIdrV2NlhoxQTDrnB7LzNMHnwD
	 webTwfJjN8v6Q==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so796292e87.2
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 12:19:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFj9cPDC9m1AVBUub3Q42Kwqlh4ySuw6Ss+PleJSZvztnZLeG/HI3HGva/4fu9dHqKy3aU7SglEAPbvfQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z963xt3HoZQOsBB+RNOiKMTIb4T66JuIhWE+4m2eFuo2Eh15d12
	VO2gca5efFaMIn2CWoNvnhSZKmw4TWfFmKhZ3lhghBTQjFT2hezqqTLFoQ46pM+DQVtbnqYarf7
	Y/d9HfIogeArJSve037fT12oCyHsd+DA=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:a403:60f with SMTP id
 2adb3069b0e04-5c38620222amr846742e87.39.1796415578092; Fri, 04 Dec 2026
 12:19:38 -0800 (PST)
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
In-Reply-To: <axMWoYeF52j6xcP_@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:19:25 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com>
X-Gm-Features: Aa3M54pPhHx4pXHHmozvIjweKyK-W2HZ4wIhgJng76PbUPTQ_iP61VpbCeGGqfA
Message-ID: <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com>
Subject: Re: [PATCH v1] PM: runtime: Check refcount value in pm_runtime_release_supplier()
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:38=E2=80=AFPM Brian Norris <briannorris@chromium.o=
rg> wrote:
>
> On Fri, Dec 04, 2026 at 05:05:44PM +0100, Rafael J. Wysocki wrote:
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> >
> > If the device link's rpm_active refcount becomes saturated or
> > underflows, the loop in pm_runtime_release_supplier() will continue
> > until the supplier's usage_count goes down to 0, but that may allow
> > the supplier to suspend when it is in use for reasons other than the
> > consumer dependency.
> >
> > To avoid that, check the refcount value, expected to always be greater
> > than 0 when read as an int, and break out of the loop immediately when
> > it becomes invalid, instead of checking the supplier's usage counter.
>
> So, erring on the side of "hold reference forever", instead of premature
> drop? Seems OK, especially for something that should be extremely
> difficult to hit.
>
> Reviewed-by: Brian Norris <briannorris@chromium.org>

Thanks!

> BTW, I still think all this rpm_active logic is very strange. We
> shouldn't ever need to increase the rpm_active refcount larger than a
> small handful (approximately on the scale of how many DL_FLAG_RPM_ACTIVE
> links are created with the same consumer/supplier pair), but...

True (I actually had to recall what the original problem addressed by it wa=
s).

> ...we actually can dynamically increase rpm_active forever simply by
> calling pm_runtime_set_active() repeatedly.

If anyone does that, they will get what they deserve.

> This feels less like a refcount and more like a bandaid over poor code
> structure.

So in theory, __pm_runtime_set_status() could somehow avoid calling
rpm_get_suppliers() if the current status of the device is RPM_ACTIVE,
but I had not found a good way to ensure that it would not be racy, so
I gave up.

OTOH, I'm now thinking that it might be better to combine
__pm_runtime_set_status() with pm_runtime_enable(), so there would be
two "stateful" variants of the latter, pm_runtime_enable_active() and
pm_runtime_enable_suspended(), but then there needs to be a separate
way to clear runtime_error (if set) and system suspend/resume enable
and disable runtime PM.
