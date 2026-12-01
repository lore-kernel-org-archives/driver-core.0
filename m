Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143001;
	b=zF7znRW05Mp9fkeuBY1OfiCJEeXGeGmYxKbJDnSbV1xyy+st2f3UJAFgXBGWChmquRz9
	 Ph/Ga56YUjFn5w4vKXc2mNU4CFDS9eBTkoOJKKRnGHjxw0vehy+itADhexuJ5B36EqfM0
	 7P04nz8F6CD8JuoQ1V5HdnsbV1hbcvtnxOFydpB9uFM/SQTame627KOemNzU4R3aHmAfw
	 yBTkhS/0y7YqaPIBHS3yjb9/mFkGlFEgdSo+5gMkIdP2iGtxYaIe/wSTLs6HP28l1Td0E
	 K8otiIXMqcG7Lo8KE/XOutxXLGvSIlBQKPYOLyeg6g5+csF4rqtz1VJInL7nPaleCJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
	b=kwla+QoPXZrtTcz9D7nMlXUQJHndNuhCI2g9zFPgvjLAlRwTks4NruZUfXkf/CkvATa/
	 6xvbQ+CmdfNn35bTahvyxPJt9lapD7pCEINKoA+Fy9Ek7VhBz9CH26wmcPFH/UUIQG/43
	 uGCc723l+VyUzoyKL+bK3J+FkxhJQFWwcGrELIEuC4Wd1YkC8JL/W/fdB7Dxdn3uU3StO
	 kiOrA270+aUsDMjnBSWssNooVDJj88L8p2xwGjkNU5ZjCtBz2tnOWgbnEOP2zd1k045R4
	 UxT3oAgPKu8fHDzanj2AQLMZ78f/V2qn6qN/UcAhpwI9XttEaa7BWIgrVuBRzFmBLgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="j8/IxEse";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C281606A322
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 16:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C281606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j8/IxEse
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55be673e029so2808371cf.1
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 08:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143000; cv=none;
        d=google.com; s=arc-20260327;
        b=DgDpXdKU0EUkyzSBeYVV0p1WkjWkPsznY8/adM1R1BkFxzn1O48T1v4mlIzKz4cEy9
         wUVBBuKJbwxnHztxOM19G2ZyaoVBxODlSywMSGK9J6LH/y31DxkGCv0WaPlpgND8jIYn
         2CIcKWaBuVV1R5FU1iyBXBE/aKpmVsqDZ0752vqslOHqsMSTobbCRqZgnXOlYSU4TQzY
         6BRDdvDmBvo5jc7npg4mlvVfEvPVf4kuj8WyeaVKRZkAoQO++3jLh1EmyPYoghwu9GrF
         6dR64SvJZMoKuPFAu2iqqpSbM4QYY/GBivDUN24AxXBrO5UOyKuwVW2kdso3oIZX/i5T
         +evw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        fh=diX8O/gkXlaz+oIGwJGPMLCZriSunTcEOWL10oZIbdI=;
        b=sfeFweyyWHA+LGsSawiv4x1+tGsRyMeQ65WcEdCRkRawwttATGt9BNwdZjAWlHed5i
         Ui46zGosNOQi7JEWYgppAmTQNskRElwnw7fzeSmJDyTD/ecv4XvoDTlUKJpLvDnrWJ/8
         zKbCpLNoGaZYauxwsofR9BQeVLzrylSduTDYAJcHZQN5zf8TO1JsM7WvzIJ4SBzI5RmL
         nNn18EqTvk8aISpZt7aSSvFfpJnG1Z99OnEovQ8APUP2sVCF7PacExYBtGMtpmzAgvVT
         LXbTli6pU00XEMiTJArrrigD3CTY/SBm1onFOPGoTU3m0QFem1HgAfGv7wRvE/xrdD+7
         N2LQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796143000; x=1796747800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        b=j8/IxEseVDI+L5cHPOUJX5MYFfF3aJuWMONZxMmjKp3pm3ysopJAbAS6ixIOhIIyt4
         E2Y8yEg6mglamDXyqyGnE/AorFhwLLYuYeWCkB/oYpPWHtVlRioFjaF/Pt5CtIW1Ow/V
         DL5lY6s08+LWV4S+4VPS3W46FbaPHi4HFguu6IkSSY9mk7Nqq2DdFIapuBXn9yW91UUS
         G4sYy4ydRprdHzCia+sq+GQlRmOLABYJFG/8FMiVg0WtZ3065noy03jcnhUe+nPyzOct
         LpaiUVijcU0/Ymkw1A88RrMgb/MuE4wejT19N2w10w9GVD/Pgw9TSwPyi04gyMChZOU8
         5ehw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143000; x=1796747800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jD5AqPszLjg2X22l3cJWo5BGJx28lKMg0g44dn/5F4=;
        b=AM99/91v0IWHu27sL7h/S8kXmlzOTIObxNcuGUQeO3bVDG436vi7rzvbncAzGksEfW
         eTex3n9+q8+5D1veTyiVaLKgBUdLEfamkHxQfL5azwJNFEsDlwnKslHU39T8iT5CSjKo
         IuGHf74Nud+ntMnblRbmJkXhoGPYbbbaf7xFY7jQ080fHea9YYF7Cg6cNLURW8MS5Wk9
         iZydtsw6hxRWudcBIVG/rS0fYyyuGucsOBsI4yep/Waop5uUjhMl5X/TrA3Dc7qtjiy9
         G1gPTNYQuy+YuRHKE+2MKsiiS2iv68X5ykVEYbOXHrWELO8ti6oMJsICq+iD+5wvEMFT
         cfmA==
X-Forwarded-Encrypted: i=1; AL+hErGOr3kUM5lw96Y0MSddsHR42QggaROT/0+MP/iMpvrUQmalyMSx+Ew7H9eysFnr7rsjTBEhPkOmQdsIkg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8zCz+/ct25PMtaJq1usqVjnqN7bNiYkmfPSPCHj4H/yDsymq4m
	HyT2vUj76XNS+C+zjBXltrbeYV3Hbjm8CTiNOXUnK6HV02ZKUuKtRekmdel+pq+NzwXISzx7lZT
	3emFpfVvUxgdPPmOG0TnTMBvL6ee7+OpX2eeFQuT8
X-Gm-Gg: AZFdTZfKmImWrec+CvSY4JtDkkF5iAUghWX05iop+mP3egG1T5js98ZzUuSyd+w0egr
	kJ2tm9EZ10KGB5aaQamZo3RwSA+ZgFBfvtN75PcjPvxXB/kCIzwiC3OUnr7g6tb+TGMvkiBbUeO
	dK/62x7akNytH5rU6h569Ol39BW18YR7gKndH4y370jWI90ehp6OInp0dj+lyYZeMlVzpFXld67
	WnLCxQf8tmm4gfW2kV8TnlfRWsScaM6RJDhJhh7Sl+yOZ4J+unhBeohZGQOszPiXBi5lL4HHpPH
	Ue5i7jM4DsfR0GygXkewEb+wRaPNzvAJlzrNUl5YXFlf7BoqqcoCOVHqNqG8PPXKfv7ve5UpBJx
	8XcdVLbcJzU2VTPR6KG7HUxDckQou/lgY0QtFbzNqSJJ0dHZO3d6DjPyUTUTMpokHiPU=
X-Received: by 2002:ac8:6107:0:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55d89075aeemr88932621cf.13.1796142999547; Tue, 01 Dec 2026
 08:36:39 -0800 (PST)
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
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
In-Reply-To: <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 08:36:26 -0800
X-Gm-Features: Aa3M54pueIRCPMHI04XmYYPCRUitSxVOFlNkll_7epai4FkslnSODhpyYvkybGo
Message-ID: <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 12:26=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> > class_register() and bus_register() pass .name to kobject_set_name() to
> > register the subsystem kset in sysfs, which fails with -ENOMEM if .name
> > is NULL.
> >
> > Annotate .name on struct class and struct bus_type with __must_init so
> > missing names are caught at compile time.
>
> I don't see the point in doing this as any superficial testing
> (i.e. registering the bus or class) will catch this.

Hi Johan,

You are right. The hope is to push a run time problem into a compile
time failure. If we have good run time test coverage a compile time
attribute won't catch anything new.

For context, I gave this presentation at LPC:
https://lpc.events/event/20/contributions/2392/
And the series adding the attribute is here, with the first user being
kobject::release:
https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.com/

The patches here come from a desire to try to capture this __must_init
behavior as much as possible. kobject::release showed issues with
users not initializing kobjects properly, these changes did not. I
think there are 3 things I can do:

1) try to adopt __must_init widely based on inspecting runtime code to
try to make runtime problems compile time ones (the approach here),
2) adopt __must_init only when bugs were encountered and __must_init
would have prevented them,
3) just avoiding __must_init altogether.

For (2) it is also evidence that we can add runtime checks. For (3)
the feedback from people like Kees and Greg was that the attributes
were useful and we should add them.

I feel this change doesn't introduce much noise. There are advantages
in terms of documentation and for new users, so overall, I prefer the
change (and approach 1 in general).

Do you feel the change is excessively noisy and creates churn, so you
don't want to see it land or are you just kind of meh on the
__must_init attribute idea?

Thanks for the feedback,
Ian

> Johan
