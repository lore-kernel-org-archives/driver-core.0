Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317792;
	b=5EWnyq+1qnGJcJEOF25njh5lUBhckknryvMObUSZFWMh4q9VrFEpd8XX0FKZIgOAzgs2
	 gEiO/CzAxfjCmYhnPHZg0C611yedqJnEtx/BmZ/0r1kLa9FWozE8kMtlpyqoHO9EUKD9I
	 rvchPXoi5/a6BnKFRf1hXlo7gLtDw4Gn2GFFPB0MajWaKJaW/AinZsx61XUM6coNbi5QA
	 CY4UoDLVTZqEmYHTMxpJDoMUnpbfjjv/7U60s8x+KyUlBhnLNZpxqLR89QDel3unSw7gm
	 B/2SdnXficlGHNtDIPHCJfbZ/SvzITxq50EoL064rJl523VNgm6Mlsuwmfr2zAxABdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
	b=5BlPo6BJCGqmo+WaMMk4ec6GJUUOgx5g1JE97S+fValN9dJt/Wtrwixvh4tyySmnd05z
	 PNZbTEYOAPibZkjv5aXijL87ie/lQr1bBNv9l3XiM40/zR5NxLWOuy9rdgJrHinKrGb+A
	 ZWd1pjDpIEgHwy4GC5nejA+GrD4QUQWwgxeb7KFt0PnSvNJ4hxge9MDTC7SINjIw6GE1v
	 rmmQnNTUMy0/NbcvfsKm5La9Du0gpDSKstCGa6CQGjY8ToTrj+PkkgV003nEeU3kc2RG+
	 TI8wxLHBmB+LvNXLMfecs23K+uZYF0npwzGHFdZ0utdqWDAE8hdwttkh3fP0QCvHzmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HmRTrgmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B8B606A330
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 17:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B8B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HmRTrgmz
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-54492d8a988so364411cf.0
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 09:09:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317791; cv=none;
        d=google.com; s=arc-20260327;
        b=I7mE6ENyb7aactTfSgwfJuYADuwkKKSL67H5ZFhemTCqGFuZzEwtHO/S2Yjrexr7F8
         4gkWV4X2FRPZrKJ/skzfvBGUZIRhUluboX1yAsg5B4Nxlzj87I0jFuZB5MF47nezTJwL
         zXQduIMEG6B2sH+uYPg1q+sSTXtngg/TOtSdL1n43ANFDHWoTHIkXDJYvYhYpHODpV7n
         RdxAyyiBt6BvG8YhYsqy4hu3O+qbhFoXLtj/tMt+GadKdJ2qD8uCotWsEnyRFsl8Mrti
         Y9b2OOS+fzTbgk8veldNxt8gMyOYIlPpsMNRrBMAwrD/UHkvA6MPtkxsu+qOrKrLSIX3
         yCbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        fh=TcZ9NZpyrCmbDN+PeG83Dp4LwHU4GfP/V0idkY4YCNA=;
        b=faRNWMIEbEd4QfEAF/8oov+6fNGi4wx92AnW6VBX267NxdzxuT7+ev9IWK8CPGhiDN
         Vp7k/E/dwh7x0LHxG2d9diKgSN56qcCE7kKLTQIp8Zk3botdCdQejGAiVB90CpP6uX6M
         iIKcdAja1RTRA3qm09HSL5MMyhZrIDydjqAbC5yGlGwNFQQr1H1szQhAht3DMgabQTpj
         9No7VmGTDOWiAM1BZbtsCv2BhKl8D8zfyp4w6LHJ5r2g23jbuoccP1aE5kmp/HJuvdXX
         Xm5TGXIH9orNAvL4NBTGg6p6rutq7vyIdWEC1U89FG3iOquU941LLF8jfyUXN1xrUwEe
         4zIA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796317791; x=1796922591; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        b=HmRTrgmzceNpT8MyB/5lLFmwuMJDwF2t6KT0H40PNSbbsLCgnrkR1zUTjZulKEt4gw
         zaq2HAAqnU3Jrem9HeFo/CkP6N/Lj6hGN/Gj8/89hqVMZe36HADgvMT5J6MBMm9bFMhi
         Xsjpbsz4Afyzj/U2KReOvKwzGoUk2KpcassoPyR8egllIjm6OgnbjhmH0cSTQ8zsa7th
         BNiOrsnfUvKpyPpJy6zYDvzkoZHHA7XgpQonT71Jv5QfJKWP5bH9LlecS0Nk+oe0yEsN
         ISf04U6gWZ2Qyg8zMwX54cxQhJ+HrM3bfhqtIibt/OXgtpYLEDBs2a/EjwlGQPy5odAK
         NjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317791; x=1796922591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        b=baBNMN4DsTdjClW/3dLviYAd1WZyZmK7RY6crIEyAh0WgLc6kiJdxF3XWH/vxfAuWF
         xGyIlol31FZtAO/xtymnw/RI8/TYP+4O5Y5cvjloL4io5wIDwU+kkLepw7KB/rh8sfUA
         kuP/lO0CU0T2wIfY/1+Qt9+K5RJ3ObNtQ2CYvcds0TFBHGGZSYycLvSEghn39STMXECx
         glnA1dF5YbsSjqzTwUde2efb/XgWi9kQfT4mV9+eZ+BjLjG1n44dVhUo2j25sKuznIsZ
         5l0zjjS+VHwkwJMevy20oTwzBfYY9SWH5zmGJRRdf3OaDkAywsTIUGHIvWJYhJs8LTpY
         jxAQ==
X-Forwarded-Encrypted: i=1; AL+hErEWpX7QbpT+0amlR6LnM+B4vyIa3Ky9C3aerdqwr3Z506uRZFv8mXddnbDemoNj9Xfhh3ErZkrCqfPG7Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/V48ScpjcE5JkKdOElM+3NX4HH/D9XLfRy8fJDRZj3XuhXzPE3
	e7jPqJHNYRvfocp5fnKLcGg+n5hbSRiAY155BwX/rrP6WXCh/V6zCBWhuLrL1hvW+Jc7p5KUoRw
	RCb74ff5T6ubB2Oufl8e7sY/mDKG6A4ij4C7sA6rSfjmb6NtIlwZBdFdDmdc=
X-Gm-Gg: AZFdTZe2TL3EwhUkG05sxVFOLSpXYwkA2N49QEu1wuEno1JNfmx7e1CAFAsdDGvEbIH
	H+GLvAuiU2Hll/qy5xHSHmTfKs2V2L/8Sb6jqJ4r/G83nOUOK8t727y7n0ZaLJG2cN7IeQf7nCF
	Nr3T+nr7pEiAE4i39SCSdUOmD8tjhtySObBZhX8QsHWOnH/hqc5t2fkJvHpZgkhovZEb/hIVrBx
	YmHwlMMrE7L7WX8gAUeRRTqsKXU9lMdzjmoXUZRykGwLfWIgdjYuom7ohMmYIyPmuh1y4CsQYhS
	ECqQ0DWvBmd+dKeM6OJ8+pOfcfz0iBpVpXMBH9SH7zY/+uc++HN9vlPbltJdgRutXyJj0jA9RWD
	GpsrfJdOCp94HEHquncVwHc2Kn3V89n15Gs4+P13ZaQBlU3V9sgsYWFqa2NC/nuO+Qunv8lLKBh
	l7vD+F6urpOw==
X-Received: by 2002:a05:622a:1f94:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e29b9934dmr14678461cf.12.1796317790603; Thu, 03 Dec 2026
 09:09:50 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130225340.96859-1-irogers@google.com> <20261130225340.96859-2-irogers@google.com>
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com> <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
 <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
In-Reply-To: <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 09:09:36 -0800
X-Gm-Features: Aa3M54oL5MAhaTS8WmoLRPM8ttSqmpCxkYAR-rtVqXjeCpS7wdcDREov1NTdUs4
Message-ID: <CAP-5=fVOXVc-52NT3DDZZsKxEyQt8v1YqhL8_S0WABS_ru55RA@mail.gmail.com>
Subject: Re: [PATCH 1/3] driver core: Require explicit initialization of class
 and bus_type name
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:55=E2=80=AFAM Johan Hovold <johan@kernel.org> wrot=
e:
>
> On Tue, Dec 01, 2026 at 08:36:26AM -0800, Ian Rogers wrote:
> > On Tue, Dec 1, 2026 at 12:26=E2=80=AFAM Johan Hovold <johan@kernel.org>=
 wrote:
> > >
> > > On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> > > > class_register() and bus_register() pass .name to kobject_set_name(=
) to
> > > > register the subsystem kset in sysfs, which fails with -ENOMEM if .=
name
> > > > is NULL.
> > > >
> > > > Annotate .name on struct class and struct bus_type with __must_init=
 so
> > > > missing names are caught at compile time.
> > >
> > > I don't see the point in doing this as any superficial testing
> > > (i.e. registering the bus or class) will catch this.
>
> > You are right. The hope is to push a run time problem into a compile
> > time failure. If we have good run time test coverage a compile time
> > attribute won't catch anything new.
> >
> > For context, I gave this presentation at LPC:
> > https://lpc.events/event/20/contributions/2392/
> > And the series adding the attribute is here, with the first user being
> > kobject::release:
> > https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.co=
m/
>
> Thanks for the pointers.
>
> > The patches here come from a desire to try to capture this __must_init
> > behavior as much as possible. kobject::release showed issues with
> > users not initializing kobjects properly, these changes did not. I
> > think there are 3 things I can do:
> >
> > 1) try to adopt __must_init widely based on inspecting runtime code to
> > try to make runtime problems compile time ones (the approach here),
> > 2) adopt __must_init only when bugs were encountered and __must_init
> > would have prevented them,
> > 3) just avoiding __must_init altogether.
> >
> > For (2) it is also evidence that we can add runtime checks. For (3)
> > the feedback from people like Kees and Greg was that the attributes
> > were useful and we should add them.
>
> I can see it being useful for fields like .release and other callbacks
> not used during registration/probe, but for the first two patches here
> it really only helps a developer with recent clang before the very first
> test run (e.g. in the theoretical case that they forget to name their
> new bus or class).
>
> So maybe start with a variant of 1 by adding it to structs where there
> is a potential benefit?
>
> > I feel this change doesn't introduce much noise. There are advantages
> > in terms of documentation and for new users, so overall, I prefer the
> > change (and approach 1 in general).
>
> It does add some newlines and clutter to the declarations, but I guess
> that's not too much of an issue.
>
> > Do you feel the change is excessively noisy and creates churn, so you
> > don't want to see it land or are you just kind of meh on the
> > __must_init attribute idea?
>
> No, I'm fine with this. It was just seeing this applied to two instances
> where the benefit is essentially zero that threw me off.

Hi Johan,

Thanks for the clear feedback =E2=80=94 that makes a lot of sense. Focusing
__must_init on fields not exercised during basic registration/probe
(such as .owner, .release, teardown/error-path callbacks like .remove
/ detach_ioas, and flags/masks) matches where the attribute actually
caught real bugs in-tree, whereas class/bus_type::name and
auxiliary_driver did not.

Going forward I'll follow that "variant of 1" and prioritize structs
with clear non-probe/teardown benefit (plus any registration-time
fields subsystem maintainers specifically ask for - e.g. Guenter asked
to mark both owner and start on watchdog_ops once __must_init reaches
v7.5-rc1: https://lore.kernel.org/lkml/0cb20041-13a2-4b10-a019-facefe8d18ee=
@roeck-us.net/).

For this 3-patch series, I'm happy either way if you/Greg/Danilo
prefer to drop patches 1=E2=80=932 and only consider patch 3 (fw_upload_ops=
,
where cancel/poll_complete aren't necessarily exercised on basic
probe), or take them as-is.

Thanks,
Ian

> Johan
