Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126496;
	b=p+EYEM1IVFlBUKnr97aiHpi70AQhgbpoKb1mmw2mT+oLBc2J8l/fHBxylD7iDnkbarrC
	 EG3P7ExG5koAgMJqnhFXWeLNj/F/ay4GhGP4gBVEP0+YQD1oD2tB25jkAAl5TlK+LAoas
	 2VuvbEOUHS3/8S/n4S11AXhoysNJAosl41h6jzX8y8/B8ZzG+70cG5vFO3CtsX2aG60Fj
	 xUzYzksNTaV4Fe27pxX72KVf4S/kE5U2GhyeUg4VPkg7Gc460SJ7ZpRfzRJst2avJvq42
	 BDXgpDfENTjDB8Kelm+RYTlvFNPkmMvRovjaixxSn2tdRTydcRD7LyNj9GbzqWMoqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126496;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CIOO71IqsYxFjp1rI+rg5MylsTrUL8XLZ6YDJH32A3U=;
	b=ET0+tNqnh759rS6UI3FViUz4fAliltmnu/TnRR2d5oJgfjJLESlBBm1JBSWjCkBnj0NO
	 eQFseFIL7M5fP00JMXvL1HtxawvgY3ZwavaYBOvYP6OrbViUUrYtA2M2EYOCGeHTunzGk
	 BzwDh4oGbeFi02p0tHvXUThyh26NHV2VDSc+IUfK3wHmVfROZlqPMg4MqpnbJmfxXrL3K
	 PaT8bJKBpjcmQ5I4q8rE2FjSvVHV0y4e1o8I7rEVOB+L0QFQ0OL3pDCgH2zGB7YuAGGnV
	 TmBIUkUMRO6gPGxgowYwqCKYNAxMLcQe0OrWKXODnu58sVytqkgaL2tvDgkNQW1VU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/5u4oBi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A3E606A31A
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 12:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/5u4oBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307971F00899
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 12:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126496;
	bh=CIOO71IqsYxFjp1rI+rg5MylsTrUL8XLZ6YDJH32A3U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l/5u4oBimHrdUMjl7EUwLWi9BmhcvXURA03g/9iK6E17pmRYJYg8BJhxeyXM1Pgv0
	 M19Ojv8SLwITlU2Pmnn4gcCQevTBnE5eOFHqXG1UbjfnOoKn7JOE5PKcTikOmQ0VkI
	 NoLQgpi/5w7xDWjuRVYlRkvBmoBLatIFcunqDmMhbHcL1GZ6u/1EjtXcUFSf4bJBZw
	 Wb8x48+xcxMfNHwCoToz2ooaQjnWpYe61mn6AcMMmM8tCmi/SnLRQwIGejLfOL/ZgO
	 idUyYHuZsI80qYggMitwbmm5VsMuvxUEiaoRy0ruNqI95Eu2xbSdM/N43mar4vxMCl
	 JAIJ/aqvKrGsw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso10073907e87.2
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 04:01:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFscr33jU5IONyKbxNSvMfKJZ/rsv7U28MMh0hf7Wb8S22TVcepYV1l12M3dGA37fs5PK/s5wybDTCHYg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/YAkpDnpFFMoaldPfmkhDp86ikENOuhQlbspsxfBDgdxUgHVBM
	wquT6zOjExmasn6aFG2pdp/z89J5W+KDNx2uMK4d4v7212US4SKY4XJIY3+M0lkZ4SJGDllkhh/
	8XbvHnvamHEOQLugyK2D6kje7KVfitqg=
X-Received: by 2002:a05:6512:3e02:b0:5b6:1a7c:59dc with SMTP id
 2adb3069b0e04-5c1bc8c9cc9mr11275999e87.54.1796126494594; Tue, 01 Dec 2026
 04:01:34 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <4779892.LvFx2qVVIh@rafael.j.wysocki> <3450859.44csPzL39Z@rafael.j.wysocki>
 <aw3635h4xXhLGlWF@google.com> <aw3_5A9wlL9-Z5gO@google.com>
In-Reply-To: <aw3_5A9wlL9-Z5gO@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 13:01:17 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gUE0JL3E+6VTXgo6TuVx9tbLKUJ3p9KZXdbmYmSwD-sA@mail.gmail.com>
X-Gm-Features: Aa3M54pJCogvETdjI0mjffubGFENufR4Oc-IVBHceBAKd-VY_vFMzcXHSuHOpyM
Message-ID: <CAJZ5v0gUE0JL3E+6VTXgo6TuVx9tbLKUJ3p9KZXdbmYmSwD-sA@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] PM: runtime: Avoid suspends without respecting
 autosuspend delay
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:59=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:
>
> On Mon, Nov 30, 2026 at 02:38:23PM -0800, Brian Norris wrote:
> > On Tue, Nov 24, 2026 at 04:35:08PM +0100, Rafael J. Wysocki wrote:
> > > @@ -333,6 +336,16 @@ void pm_runtime_release_supplier(struct device_l=
ink *link)
> > >  {
> > >     struct device *supplier =3D link->supplier;
> > >
> > > +   /*
> > > +    * Since rpm_suspend() may run as a whole right after the loop be=
low,
> > > +    * prevent it from suspending the supplier without respecting its
> > > +    * autosuspend delay.  The last_busy update cannot be reordered w=
ith
> > > +    * the usage counter update in pm_runtime_put_noidle(), which is =
fully
> > > +    * ordered and pairs with the read memory barrier in
> > > +    * pm_runtime_autosuspend_expiration().
> > > +    */
> > > +   pm_runtime_mark_last_busy(supplier);
>
> [...]
>
> > Perhaps this this last_busy update should go inside the 'if'? Or
> > otherwise refactor this function to be less subtle.
>
> Sorry, there's no 'if' in pm_runtime_release_supplier() -- it's a
> 'while' loop.
>
> We could move it into the 'while', although that'd probably induce
> redundant mark_last_busy updates. So perhaps the "otherwise refactor"
> option would be more attractive?

A rather obvious thing would be to move the
pm_runtime_mark_last_busy() call right before pm_runtime_put_noidle()
which is fully ordered and only called when the supplier's usage count
actually goes down.

I'd prefer to cut a separate patch for that though.
