Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904774;
	b=xDSHcYxLQmz7S3MsLJxj5l8JJkeizGNTNMFXMD9PQkKGCkJk7ex7uxQqss/GwinLpl7v
	 esRS4RlY1/DHmS0eepyXWVlesdWKGjms+ap5RwgPRZ/b7OilwG7Xeob+4lEIy3B43qiWV
	 3s4k9LAK0g0ELlRiKZS8jCVB5qZyJDAKh9ZVreO/aRBP0+cZN0a9t3f5e4dTvWpxmkjJF
	 9ArTvQMrdM1v2rTrfW78R0kkHTg/pvd4udeLS3QXx7oLhyy5zmlPzhqB747R3C39xXKEA
	 HzQXpadn0TZ4dTrF/bMFEEwsUwU5dzGv76erKmHl3w5DGw1njV0dYaj7avt9TSI31aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
	b=YIt6yq4tKTLs09bQs9MIjQ+k9pIlAPX15+VG09Kmj55iH+xNDgKQbZCWvSyMzl+ZcM8+
	 r+m+eh/jGTChnwVb3UZ6e8PhM0+6Aauu+zc5+qUMtJFdUaVqCvWIfuctr4RIYNQjmsjko
	 L+DvY4HkFNGB7F0i07YbzVXVX3l8O8PGfpZuvQkgulK+j7HX9uiAq8cm4KtQaTKA3xlX+
	 bsbuY03qSk1xn0APXcUiLpoqgdgO/7Li/cLIuCU9f6jeBmlD5cW+XqTDh9ndtemaVvpkW
	 QBGQjMwlWsVCZCb/bTJmP3j4i1eFyojNhbwrVxn8a01EDHCZPWSb9Lr0IgHoOiTlI+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtOPtPQQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AF6606A31D
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 12:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtOPtPQQ
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8643070b8d8so286540a34.1
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 04:12:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904773; cv=none;
        d=google.com; s=arc-20260327;
        b=CJrup2bRAQvhOvhFCGHUGqcFZynyIogn9h9HVYfelMvmn8+h0BtRzRleevz1t4v0II
         OgSeJlI1gj3v0v6K0NzI9O+xsIgh52SyV8/sWv7veW/qPiFaHXIGden6DS7XDP58tzVj
         IZj1pBNrBB9Maf/ZlDqeqBFcyb+9JNVlAr97E5maZ3g9mfk+pCwhFyA2gG+xMMmQpe9Z
         bdUVg/h+gegc7yXcPxPvTEY0EK3WVPmnkplrj3ZtZMuSM+yBMc0BP7skOFMsrKsTTJYM
         0vwa24k2717y0/vjTn/cnECmxceOg4Xj6pWnetLuL3D90W8BlrB83ZOQDWpFBFO16LUH
         VevQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        fh=E1Fp23lmX0l3kLMe6J8f9YqbCM7iU/OH8YdSw5VRu+8=;
        b=JVlz0m5swuffG5kT7DfqI9iRJ9u9nYvcCKybtgLhIWQenZxC/2ztyQmW5M/bSPNMr2
         YORxrQt+StzLZT2MsifiWv9YghA5OFDSdrji3j1YJ/hNIsuTatTXBqW0L7Q7XmvKb4IQ
         HwodF1BWM6fTrPbdnVHf0pMXZ9YKRZvTNmGhPEdZopj4mWz9oaTgtcMIlzLubW8S4Bvb
         zpp/WVbOzZdMIn2xyGVcrnEvNWLVrURcF9FHErNoa0tbo3y3kilOT8OiXUEJ3rkgOZCI
         XF7dP0hwkvFG1p817bboxO6KDzoAWXmTdlkTjMrcM7oBl5Q2WQK+UHAELU6hHse0FunV
         Toww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904773; x=1797509573; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        b=DtOPtPQQU4peUIQn0pYtr0UYGcZVtWsjzS6JkdTdnPjT2NWm8o0QL0bNheGTv+Mm2L
         OZGGak6Jk66mOlg+aqRlDyQpNubYnGuK6IYKIxlVUB1Loa72Gzx26at9/KQD+yvAjnr+
         Hm7V1GJy8KxLhDtma8Y53rLUDusJOn1PKRR04V8cUYfCp5RvTvNqqXmvzNk9oUbRtVJl
         zzJmuABW/yRHqDXiK6O+p0geDUjW/oQhTV8xbAsJUSrJ5P5iMnUPjA5xglup0Gk0LusL
         OgIZuPCgTrmwDASWRQ3/CWfEF7hJi+3iVq4QzG/FxLJsIoWbSY4E266+kdsiwx+tLRsi
         Ow2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904773; x=1797509573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        b=kF0+c9D6wueQXoAMt2moVIvwoWA09OR4AtOezsynyDdDtKVn0Hs4HjodTbVKNDFQtP
         eOzig289+KLKzVujMs6LSKSk+RnVNaiZNhYuHmf3GtktMl84MPXp34xzCuCPNOZy8+3g
         w1xT1z9ExD5xamF7gtXuY4TQbTPvAVdaNMhV+JYzCqyFxzGmuHRb7UxH8H4U/EHVgHbv
         sAQE/F0dzAl1pU/fZNAEwu9fyJvOzCGb17iA1lGtyVHP+ws9Xe9LMQ4+SvncBcZOVZS7
         e65+buThU18iGvUyaJJVuEZdbad/avdNAqEcCaXHrr4Rd7aehrh5mjtd9+p+tLu/MvOb
         pHyQ==
X-Forwarded-Encrypted: i=1; AL+hErFYyelF/gEB5MyM4LGPMYvXlLqzOdhxcyYU/i9XIFORX1hlJUlnA70XBeIFHzXfYEc7AtCTPSbpH0rjkA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9BOJ/pXInTc6dpO1JGmuN3ydeOz2JfflEBsiGYRPI3erRedCo
	8GaZgUyhT7wgs4IH2RmL1oom7sZd9nywZ3SrkJjMMRqNmreepYyeom3tf55RQRgk25k7LsN4alx
	2B44e4jwzK8M68OUGPvI5beMDVR32LCU=
X-Gm-Gg: AZFdTZdDJAUy4F+La73OHT0CrzTN8hOA48mX/yBJA25y25QfkO3CnyxGo14u3/7iRmg
	AgA5Yo2FuG1V2dW0k1VTy51+ILEJvOjyxYnZnySIS/Bao+bGe0cQU10t58p8UXqfZksS0yPURk+
	9ygbSrx6yeh76/f9hfgu7K/mtOgSoB4AwfbnHbH3UxvkFoE4wJ8DQ3Yuq2y2pT/OBkkcWO/lwdR
	gy/JyBa8vXCwo1hhKdLxy7irWhTBi651bcBmyAjTn4eDPBKuxoKmjgpnSDmmrxeq0ByxTsC4l8g
	ikngLJen+JKYkR54fqhiSrh2qZa4p7uelusm0+rlf7FPE835Y/loAH5hvul3dp+mS51SO6RuaAa
	SrmzHCZZO8clozSIyx6nze0hxntWxp0QFoOxpqq93AogdUf0pAuW+vr+XkBfZcD+lpwe+SsC522
	kASyoq4ebUyP0XdIcKtmI9oTKD9dFPPycJbsZR3ipBBFpen0O6KtIwJIFcqnhQ6TjxAUKZh4LrM
	RRtlSmqquIdjy/N9TN219OLPHc04z7Xm9p5NR9vR/dNGoxXhIZAQVp9NxR25xtfwkxtwWHDaTk=
X-Received: by 2002:a05:687c:428c:10b0:4a7:fe04:7dfa with SMTP id
 586e51a60fabf-4f61bdc899bmr3616570fac.0.1796904773320; Thu, 10 Dec 2026
 04:12:53 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:12:39 +0100
X-Gm-Features: Aa3M54rhO1jnT8YebBiCBu4zxBrmeEFjdieEYELsMsW4ldwo9OgJHivcMq-fDIE
Message-ID: <CANiq72myr7hMx4LkOv6D7+gA=AzAsRQP5pR3B+8HTWAUBB0iKA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust: add `#[macro_export_scoped]` for scoped
 declarative macro
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:58=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rust's declarative macro scoping rule is confusing because it was
> historically purely textual scoped and the path-based scoping is added as
> an afterthought.
>
> `#[macro_export]` will make the macro available for use outside the crate=
,
> but it also adds the macro to the root of crate. This has the issue where
> it prevents us from cleanly put things in modules where they belong. Macr=
o
> 2.0 is supposed to address this issue, but currently it seems that we are
> unlikely to get macro 2.0 any time soon.
>
> There is a way to approximate the scoping -- hide the macro from the crat=
e
> root using `#[doc(hidden)]`, and then re-export the macro from where they
> are supposed to appear, and undo the `#[doc(hidden)]` with
> `#[doc(inline)]`. We have used this approach for a few macros already.
> This is not fully bullet-proof; users can still reference the items from
> crate root, as it is hidden from documentation but is still present in na=
me
> resolution.
>
> Introduce a macro `#[macro_export_scoped]`, that implements the above
> trick, so people can create new properly-scoped macros easily. Also, adop=
t
> a solution where we assign the macros non-guessable names, and then just
> re-export them under intended name. This removes the possibility of
> using the macro from incorrect path unintentionally.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- tags still welcome for a day or so!

    [ Rebased. Updated the new `alloc/arrayvec.rs` as well. - Miguel ]

I have created a merge commit to keep the cover letter, since it has a
few extra details and serves as an introduction to the feature.

Cheers,
Miguel
