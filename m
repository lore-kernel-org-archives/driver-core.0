Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822769;
	b=NGuaJ1OvIMadb2Zw0AsDY9jAkSRsdESYOneEvOdeAJzS4uKKmwaiRvn67DORc0f7spIJ
	 VGbcvJVzwBVvBHXQVwlOarxCAmocCg+UCTqfRI81bqe5uorxkwbqeSVBaslzZKf3kPLuj
	 SDk6U8ebRFNqRQC1H+KybjFlIh1tY101Jag6WTwkTWasQaHdjHfEisyFX6R/xz5fDqFxZ
	 VfRYDnqmIGKXrFhqyVPwdN4THxfhSrhRCT4NVBhnloH8Rh444QLVxq16SrRwtiQqqZrx4
	 DOpT9W6NXU6kDyx4lkzSQr2vQiLXYsNvmcLx95JEIHDVGaNOw3DnR+SFU834NyH+N9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
	b=wTD6ZphERvstbr3jGSphhN6gKJ3hntCxmKQiQpPxCopeTPFbNIdC6efMvsY3B6CivrQ2
	 z4iWlxR2xDsUK4EvQgdB4VMIWj5imDfZEh4zzTplcsPLn2nxnb+wlDpyHrgZryEsi/YBJ
	 +2uCyYotOn/JkdIwPBxhvQ8wDPda4Y2ljVompn0WcIw8hSjUkjMqMvrB7Q2VIVIc5k3Iu
	 MN9d5nakM5kFLTOcfpq0EBpRJIuLRrGWAxXalgzyNYkA37TDaJHEn5xO0HvTDLwodNxAs
	 ttHsU/W/AbioITiwMBsdKJ2aUTJ0bJHFKoTZayn7S0hV0VFQ6nNiTk+CHhjQmPGsMHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUMM61v4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE4A606A32F
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 13:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUMM61v4
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so95020e87.3
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 05:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822767; cv=none;
        d=google.com; s=arc-20260327;
        b=m8Ilwvr4jL2EDBxC6jdtFNLOPJ9NxroQklvnkzOEvEU46k0pFgW2yz8/KvnCJOa8IP
         BhZfUBrRQyFtWlgjNqLh1TKizYOrISozuDv80VY/+AjJHEtdkZyaZ/CES/MuTkYkIDVt
         Cls5plYth+W90SX/JFbg3saEb1EYFrA5s8JKRepAz5bU4zsd0cmPNi/Hk/moA1A/i+ZZ
         we7HdDOt7n+6wsxQ8sDxINpbvEN3n71UXUCjDPbdlXnC6k5mR3Y44gbEd1LXMbU8Hbgt
         6aFvGuqYFouwI3P3JVHEJVvXA8En9ba2J9lqUyvuspmzwhVl+FPJqNBcGz15HjAW00bi
         1Ybg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        fh=wS3N6e3nn/x/m4YtzbbPh+6u0mmS7JeGVWficBsJqSI=;
        b=VnHQXijCSX55gYWcIHx/XHX82SrQUjb2yqPvrvnlNQaUfJSiTtyAAIqeKHmP2gHym/
         nEx8p1Sbc5hJ/dSVbl6kmwfl+HNUYJunxaQbSuzz32Zp7XdxkIEZA8LrcUzD0p+7qZvl
         73BqTFKFU2dqeK87w7ilHgdAT3x1IBTeFp/YSBF4b7dXYmU8dfn6Bb6QKcMgUdaWvNg9
         r2hF2FO8A6AKUB82I0XHkHN7mmmQTA9kXQYzu89TfRMEm1KPtlwov97Nv13gOBOpprN+
         ct3JMpG2i5mEXKiLOi/mcgXXsMrWxtzLgnlhaJrTrPqgBChi/SHT2HX0pkxwBe9A+bBN
         XlKQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822767; x=1797427567; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        b=mUMM61v4vyRpf6lcIzqxnQjCUXM6vf5angzEOxb/sWx4i71CaDiGD0P0Ex4C6+CF4S
         5I4FiI+US9/uMTE5Nj9MqsrRG0ckYOQGfKsm0CyX4UhoAjFPYPvvGesQivpY62FxHFzV
         1XqTpLBd2ma5mxFEFUPghnvXk+aP/8fF2p2Me+P/ebFWrDZE+eiYPIl92zATqdiXZdtB
         +y/VNzACNH/GwYpqPa+8eioOvHml6/kJO1ik1+5ghKse3dwEjGS/qE+aCIwft5xmC6qb
         TOpQ3qaV2cHy/rqdUqkQj6XAZHJfEnG0q+iCn5daNCGextgSXIrzfvPyAPrSVS8uvCYr
         9rjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822767; x=1797427567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//hRdou+stHdzRg0mx4P61ya4W9rV+TQOux0kYXPcUY=;
        b=xM2RmMRk2IH/07YIoHqN3ofJzAM2nqB47haZMN1BMrbF4H/PGhSG0csXSQ4PpeEtMj
         ClzRZg6n7Y7tZijk3rGIynJocDrO6XEHtO3YWRLuFGWJ9uAlOucLImV/ByFTlJnIHcYK
         yf2q48Umo9gymJ0XwNik54aaCONxypuWXW2IgPtx/YF9CdW6ziFgMgOHP8S80sdurZaX
         9xN3QICX1Mkf7N6nL7vJJQB5UzO4nyzS4aAE9G6vLUoYhSFCnSj2YHdBopM4YksK2kuR
         G62KmLPB/ABGTjUKsl9n6ZC319CQkX65mNQeSxfWRmvC5/8tSBL/+fDm2yBld7Mh1Rx1
         M0lw==
X-Forwarded-Encrypted: i=1; AL+hErGZDUIhIW8DZ615Dbyo6+NUDZDksA8pCzHkXsDGeK1DIKP9edn/ioQFmSbT6esS0wF0lYq/PUpxg0KTaQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uElEpniqwBR9t/aYQg4BHRd770m4Fg33DivpeYadc+0KZ91TGqp
	haI0ldtAE011GB4+cs4+o37w65GbpikuHUkj1nQ9atac8Bt2mKKGYo4uP4NQvr0Bp6FWSorv79N
	+unnOJ4i4OCpWvHcO/1xzwSzTzM1btjw=
X-Gm-Gg: AZFdTZfvI/YPJiLW8Dd0lK5r4w+UGAQVAHoFeuV/T9w/MdRjNnZIIHldMzylPiokonO
	b2mbcJVzLlvcXExdm2ck0HzgP35rh42LtdzHxCJjuJgoRedA8XQEOcc3wvWjt8en5vNab7YMwmw
	RpiVScBAfNp86pdMo7xkXRz6qKJSjB5BW5AodAY1dht3680C6c0dROsY2itlkcsape48pCykPeF
	9qmxxBwGvtBE0gDyerke5lRj07rAvlVClj/dyZMc8ErfAzfZV7hHmxNl8seg34k8BtN9CjkW9//
	NePA4a39HCbIwCBFJD5Qd7MSrU8Zzy01DDQYCXURRskVFfPHiSgCgOaVTrli7Ogbm8i+UJWJjLN
	ctrBG/G9jRpn2LcBKZSEhPwcyL4aM9gX/LTxQW3EVAEbQy7f8WJ45+zTHTJ+ienUuSxvXnfeMTr
	wEbVvm0FcuioRdUCiIoEL6SrPKLF/y2M4wudDVBDFZfv/eFlQkMMIggC/sX5NIOoCDacchHpuDg
	/rxV+J/YuAir63O3ItkXi+HWG+sZY3Slz1cxMv2gUdXHKKv3+qn6bg8ITlQWUc4eBRUCBE9
X-Received: by 2002:a05:6512:15a8:b0:5c3:a067:567e with SMTP id
 2adb3069b0e04-5c3b8592a65mr476230e87.5.1796822766864; Wed, 09 Dec 2026
 05:26:06 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net> <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
 <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
In-Reply-To: <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 14:25:54 +0100
X-Gm-Features: Aa3M54qo62-PU3xcNLhbC4QKlx-JHu3gjpbIxUw9k3ItzxdHLIBVXFyChBp3TDU
Message-ID: <CANiq72==1qVCFWhjBuNUp6jG5U2Z=M8ekL2XR5trO7h50hF0JA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>, Greg KH <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:21=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
> >
> > diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
> > index f0b9cb84e58e..126be49d9ecb 100644
> > --- a/rust/kernel/device_id.rs
> > +++ b/rust/kernel/device_id.rs
> > @@ -10,6 +10,8 @@
> >      mem::MaybeUninit, //
> >  };
> >
> > +use crate::const_eval::const_only;
> > +
> >  /// Marker trait to indicate a Rust device ID type represents a corres=
ponding C device ID type.
> >  ///
> >  /// This is meant to be implemented by buses/subsystems so that they c=
an use [`IdTable`] to
> > @@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static,=
 const N: usize> IdArray<T, U
> >      /// Creates a new instance of the array.
> >      ///
> >      /// The contents are derived from the given identifiers and contex=
t information.
> > +    #[const_only]
> >      pub const fn new(ids: [(T, &'static U); N]) -> Self {
> >          let mut raw_ids =3D [const { MaybeUninit::<T::RawType>::uninit=
() }; N];
> >
> > @@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, (),=
 N> {
> >      ///
> >      /// The contents are derived from the given identifiers and contex=
t information.
> >      /// If the device implements [`RawDeviceIdIndex`], consider using =
[`IdArray::new`] instead.
> > +    #[const_only]
> >      pub const fn new_without_index(ids: [T; N]) -> Self {
> >          // SAFETY: `T` is layout-wise compatible with `T::RawType`, so=
 is the array of them.
> >          let raw_ids: [MaybeUninit<T::RawType>; N] =3D unsafe { crate::=
mem::transmute(ids) };
>
> Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
> the diff chunk above? It is straightforward: it restricts the
> functions to not be called at runtime, i.e. they are only expected to
> be called from a const context.
>
> Or we could move the example to a separate patch, which may be clearer an=
yway.
>
> Thanks!

I didn't realize they were not Cc'd from the patch -- done now.

Cheers,
Miguel
