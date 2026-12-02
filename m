Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196847;
	b=Cl8VlAexTLGjit0IDQbR2F5BHPh+A72BjJJjU8+BNT2zuIYKtgsWLoqkj0Rpv39HPtPo
	 cvK0FkGoOptpJhHOKlgs38Wz2hbI3T2BUgQ/kcWGgNKGBixPNBcT9WeUgH6ClCsCmyy9n
	 Jg2R6URB2lmm+/xKP/E9BPysqqBBB8IA2jGDbg18bjW6ow1BToHvIRErrhnBLkVVIDYPs
	 KiysHkQTGeo8SG+I7eA45Eu+DywMRxmjBaoUX18hmIfldJCZ1KIQXjws0xuo76axk4pmx
	 mVrBJas0eC1HuO/6UD6sv4XEky3c85Z6CJrpf3jk6QzuVcE254a9oGLsHtm9YrHYS9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
	b=C7cKf+khvLjcirijmetngVS3yrdoNTiABsOSWTYWAw24JvVkT1LaOKwysAJ+JLCOw1Z+
	 ZxWQYLtKt17nymvSBIz6f31GoD4tlQsdufym/FR3PI1xfyeHYeDq3+MAe/AHVY7YpmQyB
	 cIxKG0S54spgDIA2w455occkjOKlOQzbqU2AeSkITAMV5a/oJEUhPql/eMLEbU2ARuq9J
	 4SWJgCCasN7C6adC4v0jdk+99kxnrxgLZES1XL7iBIffRfUQdaLui0Y8jAIpnuSmQNwQW
	 AxH8wJXVYHOpApT2VS23kF0zlVHWy1A1KFZ38U75BwlyAJ0t03aJrrtssjLyCfdrhtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tq64nmDg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E7A606A31A
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 07:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tq64nmDg
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-572a102ae27so3435295b6e.3
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 23:34:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796196846; cv=none;
        d=google.com; s=arc-20260327;
        b=s96MVIExYwJ91wad7Uj1OsJRLIX4gEXPSjvYd/kZGkrh4gXfhoAlTJEFDmPbmE5VUZ
         489Nso/yPrv0cT4UnZeK1ntvvSJk5BbsctPy5t2QUSbUL5Kv2z3XEcO8kyYigiho31qO
         uGJNp093BgVFeqngwfWxxl+emaqmj0KxmtMbjIPUFs5nlcm7aWCC//xT0d3JRYU7nu34
         Vv6MXmrXREbzDIhJU6NIMzzlv3QczxxsGcqkLGHth1f6y3+GdG+QAGpYK+vEuw4g2tfN
         oY/StV94P3xXn5e0hAfcYBfDovCWtc1EJX0zcxPHqBUiVVMSkE24ENWSTpG+amiTBHRl
         u8ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
        fh=3AkgTuAPhHll3w+feI8rzgx/UP7JzD97MN2Q6C8hvQA=;
        b=l+vye3fDe7v2TjuX5g/OvUaWP/AaUB/TYfYR5ERT1tFE1IScx7N0bhIOo7HNsMHWmo
         XnZ6p4foJqGPilE02yjUK3L7FmthMSNiaSu8Uc5CgGsCuV2DjXHQjGR9st96rNa5AzxU
         Jkw8EvqjWh7PdfLdELAZjP7U6uVA6HgFGs5T51aMcsE8WOn2fR/YhXiGrkJ2RVWbfTS3
         92TB+H1Nl9MF3hUjd42zaAaJcJMK8J5tvt0tetsyE75RVw9dmuC64sXlDVLL+jewv6yd
         8HRFOMw4rdFPXrH5OqQq7ImIowc4whIR/k8S/3VmatMOlz26B9Clx+nBb6qK+jtbNxsD
         JlAA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196846; x=1796801646; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
        b=tq64nmDgkRhKp/RG9fZm+VhYrv2vp7xu6cxAa47c0ANgoOTscMwGkP4z9XJ1ltYeQs
         lNFVqMo/7UZWIAuY1VytJNtBp7DDcca+sYstHJi1PrhaDsOm8HxBokIdGHXUDdbJ1F9g
         VsKd56JE5bOoiO1xSdi+tCxvYp9PYlZihvIGBltUtzfFl6S1qBzjnqFvxwj/nfPq/s7m
         iKOJ3wfytCZMLvETGLWczpUHtaJAnz8/xk+PNeIQk5YqMu5tHOVTHqXVGyCQt8Rw3p60
         WZmB1iYWfsHfqnslRxBNjRLhihbmC/hKkAe0UsE1zo+UY8oz5pfbkJm5PEGXsNhPaGZe
         ue3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196846; x=1796801646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRz4f7PpJuJncNoaj/VrLOuUVR97kwLaPHvj4RbCkLE=;
        b=HljJyp0RcfTpIiiy3hc9Uk9QQU43m07bBNdHOxVwKdPo4a/eRkBIf90RsOwjsiQTWf
         WVCl9e84/2GogmKf9OZo4xeHZUvcD1XX212TWYvDwPNZhsPYYyzGUcrafjoosGB3PODz
         bvVoLoAnIUH11Owyd5JIiBPTUp5+z2V/ZCrrcORzZIl6xO0EioZ3pKYnb8ODODm1BJxB
         9gZ4OWwspfzL9MRtxHi+vey3vRGkx4BVuronoehAPMIxqI/uAqSKGZ3xEfAGJk33V55c
         rD7oLlRD499qrWZ+mWRzS92/IVDbj4ialNSxoKNzDWSDyw/q0yp630BWRx8c6lc47waY
         pROA==
X-Forwarded-Encrypted: i=1; AL+hErEOtD8mDVi4MoSGmAjO93gMCOXbRWNrDWsUr/S/WWdDMptDPNOTKjn5Ke1ASHRm46Rc+aizhWegbqSGbw==@lists.linux.dev
X-Gm-Message-State: APuU4Z86Hzs0m3k18SsuJLo8PEVLYIC+mnJJDVGcE8B3dx/DHFAlo4Ol
	woewoUWFuvnwgel2+UGCKJf0YIxwnPBVeqmVrydmhygkWiMgIDSf7l4fy9h4k0Vi3yzcqTCvK0j
	t18Blsp0RBixzkOt9QqeHdOeNwngB/Cs=
X-Gm-Gg: AZFdTZe38HymJgpmywxGGSjSqr0EMJmjSh4mTHIXNynJLiRwmZdVqXVwPHQT15BsKp8
	ypRxdeaYJUhx80oml4npuhcN6XG4cp1z01GiS7qHCpcrzCCzlaMXT0ZaajlMrLKNxVmiD3EImdC
	JfIAOSi0Rh6wPfAdIfPZpcTSJkh2NNhmTozVKzPDaZKOhHuPOVDmOPhe6iysdMoceHJM8eTpzBD
	j/j3+b8Muc1CaDDU6IRcgQWj6b3SrBBhARanoXp+sIKybiygDB9RGeBI1B5uBdGaqODRruD14xr
	Bp4Lw/lFkolKi4UIDjWoah/lYAkafCjPkKUBiHWPfOnVcR9e5J15cSxV0WH8y8wMmkCcC8V+Rcg
	JuGfyxZc/fwYETHySlE1+MX4l4EPp5U62CQNpJ1Shtl1qbQkpwkdRiybfJzpl1Jt3GajO
X-Received: by 2002:a05:6808:6711:b0:4c4:9f7e:92ce with SMTP id
 5614622812f47-57a0af38396mr44209628b6e.38.1796196846500; Tue, 01 Dec 2026
 23:34:06 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
 <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com> <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
In-Reply-To: <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Wed, 2 Dec 2026 02:33:55 -0500
X-Gm-Features: Aa3M54o2QBAu73uLUJ96XlqhwvVoJ56s0sd1ZPmLVP442AHfeWenvq9QnqcQdHs
Message-ID: <CAPmuOwA_6ay+VjV=QeQ3S=zb5bHX+cr+K8nxGCJYb=aapjo89Q@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, rust-for-linux@vger.kernel.org, 
	Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Boming, do you think you could produce a v2 that does this,
> and turn the overlap check on by default after updating the couple of
> bitfields that need an exception?

Hi Alexandre,

Sure, I can do that.

The syntax off top of my head would looks like this:

#[overlapping]
53:8    table_frame_sys =3D> Pfn;
#[overlapping]
32:8    table_frame_vid =3D> Pfn;

where table_frame_sys and table_frame_vid would escape checks.

On Wed, Dec 2, 2026 at 1:23=E2=80=AFAM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> On Mon Nov 30, 2026 at 7:34 PM JST, Miguel Ojeda wrote:
> > On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@=
gmail.com> wrote:
> >>
> >> I propose adding optional overlap checking to bitfield! and enabling
> >> it by default in register!, while keeping it disabled by default in
> >> bitfield!
> >
> > Hmm... Why would we keep it disabled by default for `bitfield!`?
> >
> > The commit says it is because it is the current behavior, but if the
> > check makes sense to have by default to avoid mistakes, then it can be
> > changed at the same time.
> >
> > Alexandre said it is a feature, but how common is overlapping expected
> > to be? That is what should drive the decision, I would say.
>
> Overlapping is clearly the exception (currently 0 overlapping register
> definitions, and only 2 bitfields) so having a safety mechanism enabled
> by default does make sense to me.
>
> Ideally the escape hatch should be per-bitfield rather than for the
> entire structure. Also some syntax like `#[overlapping]` would be more
> idiomatic. Boming, do you think you could produce a v2 that does this,
> and turn the overlap check on by default after updating the couple of
> bitfields that need an exception?
