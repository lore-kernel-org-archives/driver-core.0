Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798043309;
	b=45mODDJedRd9vSpO3jehJArbAxBjrn2eBL45r9qAuiXTHKOgU26+UGp9OXRQTTtHU3J3
	 Vf+ibjOjqnncJNQNl/G3U650Fhw+xLjKqnfG1v6fAc4CH9CT8S5cZaaSIpvJINjxz7ksc
	 kubnL7Q4DL/6xbuE9F1jURtXAJMzUga//yA/H9Z+ALJMB8eC7NRZtdywgCnXPY19ox1Cj
	 xelhIumkPOdchqf/2LDF26gOYFZ8FL+d/YyvP84lJZh4aa4W4Cjed69pW92ik5jHZBS1V
	 LvBf8WVkOsuXZ1P1ojDYumRQ8lsl+EcE2eABQQcUdVj/iMBwcOoD6J6f3Pjc2h9tcTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
	b=bfx5RSuTf8N+mVYcnaEFK+xVB2G5WqK1MZzgi1VT3zmBbsdqdTfPOd4QGJSvuqe2rMmR
	 y6AXh36bkvQWzkyRAtEvEOXVXSCsUrkEq6kls9aeqz2MCCCKBkLfarzwL/BOYLNU5RX/i
	 V4bnHcbUI6fvzOIOS8lzpOC9ONj+DOIvEjoCFeriMYJI9WFSL4kAANqp9Mipq03Be6exi
	 a1ZT+uEXO9x5xlIkKeIdefGAQrXv2yZ43DgmM+avyTKfjCsu+BMjvsuUaNRoUXV9HQg1S
	 O6oqxOYFMTMNNND7/T4b3G0owzLXbuzKHpbslCrdXeE5cBT+f20x1diOvG1GPFvi9eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AZ/1+8eh";
	arc=fail smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D156E606A31F
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 16:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D156E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZ/1+8eh
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so16234261fa.2
        for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 08:28:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798043307; cv=none;
        d=google.com; s=arc-20260327;
        b=fFxVIpgZ/NXDEGuSUfxxsSIVn/452yp2AO9I16CNBteqSjCzBi/RMHVLC5M1hBklWS
         0nTaF/+qj3+UM3+kqBDILZTQVaInHgFgfL/hTEKBlPKH7iEAa+sS3h9sM1mIgV54vla+
         xoalLWibsrQIURGRam44b+L9Dg6LfkGQjzn+Nm/UVazRJ60PdlP2ZEUqbhTL4qPNXvlP
         zzoz/XcNkQKLPSRSXg4E+BDnnzOtZGBgezyUbi1oQ/gCjCOk6wOfVr3tFpi84pJAYLAW
         oPaK6Wh3dvsmA0y70knflnSeBF/o3RDubiAoFnqlzhoip+xyMIASjFMCzeU5vZiDPY6d
         b2Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
        fh=ia8Ktc7Nbs2Tuoy2t5wgjvFpe8udfAZ5xFd3gUp1150=;
        b=lDoFrId1N1DdNKy7+d8ttbJWet7LL64TUq5jOXy1G4b+/x7pCLu7LKY1L5Lo5x+gWn
         ZOjt3Z9n2zJ1F5XorGZG2ZJXCKzrkJeQ3mgBOq77Kj0Hf4xoM+Da+qRASWNmLnNFMINs
         w8IN5H9ghFlynjIfeEYb5EEEwfiOUnODkeWXi5jJhrqVhO9LOBxAhmIgGxnD2jIqZnyo
         Qmfh6vB/Lhs/3tZmjGiJP9fXwrhS/UOKjhfphvstDuUaBADHdQqlfkt4AzeGFjH1hOwT
         882LAgx0Ugdz5Vq2kTdmsDqWhNr3FvCLizQ0jrjgM2XkPNv65kqr3DiArUBPHVMe882L
         ywRQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043307; x=1798648107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
        b=AZ/1+8ehLONeUv5Ezb6JdS3Izjv9LoCHN4vBbnXd4BvOhYGr8RC1SEhNEI+L3gYeNl
         BWT7hk7EAnGku4qtbOphJAsDSMoAgWIJeFI7BahglnoDPnnc+OqEwaDxncA9SIDI7e7a
         9Hf4nX7pphGZZlZ1EKiPD5ZfvrcHd67+RtR+7U6Y1q0YH/9oCv4pKCeKzzXLC1kBVasy
         d9jWuloehGqm5+2kcX3HxdP0YxYD27B+AM5sv2LN6n8ZmXrkOBC1ZGHAFXzUy4WMbdnd
         RVzSqfGMn0blL2zR9K4F4tm4T6+cVsc5WSRQVnkK6Ml8qLAyiePy2DkzYQZb25SUcQNn
         RUfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043307; x=1798648107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OagLymZNZwRBQrxtpmolnCUTIT+0kWUeSKz+mf5Fpg=;
        b=rmrChTGyg5rkKtmlZzcY+Q9A2N2QWhGa4HkdlychhmdYZsof4WJm4NV0V9f6sh+Bj5
         A0gkW9pkWy0nX3i4RRkM7n+3rTnQCIUlLR14/IkD+dt00bU+9Aq0nI5Z6RpN1p001Y2B
         tjbCXLH5kIuWzkraJwbNDmsCv0D/mNuiBvK4hVWrWagNGgsNRtCZO0XkNeaMJPURF45+
         K39QQ4qKZDzZZr++N1JmJoMkaWCVYmSDSIAGNqQv8EkIGTPEYvozfq0Q2UNV8ffI64ZD
         6o4bveVKMz3vSmeVb6jRwbzJ3kNRC3uMaQsxQO+ccwW5HFYAMFiJxzuwkNXXLORHHLQ8
         6vLw==
X-Forwarded-Encrypted: i=1; AL+hErHYQK1M4c5+kSMBzGFuNu3oioeCqdmAyGYHWtrwWy/p1GABKA3JwuBNNbHX19BgS2ijpJKAjQRLP60cqA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3ZagPY2W1R8bbhA2kdX5qrPqvC4WdgDN5lLTgB62RXo5E2rN2
	gwEye+HqRQ+a73qk2L/2huFWtdZZOzTpem57B1LDOxavAU7Zw59aNCAR1i+rLE1cfb1R2l8Wp3/
	PsNMeqKydQCvdX0m16rX/ZsTEYXxievw=
X-Gm-Gg: AZFdTZdHE3kYhBKISaVnJmq/si1MplfyR1bKbFOd/golI/t8U5e7k4Jf26CDOpnwPTI
	CMmib9C03lCbWX0dBTei9Cv0hq32op0FTIva8G1IHnHmeeyRRy1nuLt0JFNyTU+hyqbYMi4HekT
	2pnAIoPgrWnKIX9qsD3uaCKPRLAl9cCYEbTariIazqB2TX1ssBPHM8WaLRYqDsiRZPs8f7zrAUZ
	xpTMUwTDlfCZeuG/k1qIliFXbyH+Znlgox5q7PvG1qyyJbNQSHaxv0qnOzs88I0pz+buFri3T0a
	BSCOmNV+kH5l/KbQkF9Rpf84/npVGv+jmpGna9tuDJpoTAqpsEFp/gWCTUESN8ydSYs9r3ViWIH
	zLGbyhQ3OoQsoKsWVDdp0MBhcYSReRyHPkib8RH3iE5sk0gw/eTUwkqsoSYJY28kjwIIOtVUpSX
	mqhmyYL9H3MTl7Vv6w
X-Received: by 2002:a2e:bcc8:0:b0:3c3:bebd:895e with SMTP id
 38308e7fff4ca-3c3bebd94c6mr6838091fa.27.1798043306654; Wed, 23 Dec 2026
 08:28:26 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222204515.1711593-1-georgeandrout13@gmail.com> <DNS3S6HXOLH4.SK20OF4SPSN2@nvidia.com>
In-Reply-To: <DNS3S6HXOLH4.SK20OF4SPSN2@nvidia.com>
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Wed, 23 Dec 2026 11:28:15 -0500
X-Gm-Features: Aa3M54p0JM1YKnG2ujaL4eDISC4w1fOhTtx8BqZhw8PJjIUhXYcOBhccTUAY13o
Message-ID: <CAESH5ocMWm5Vmnt7S4SNXhtFkyztMXgwtDhOsMjDE0BS37nzNw@mail.gmail.com>
Subject: Re: [PATCH v2] rust: io: restrict resource request flags
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
	tmgross@umich.edu, tamird@kernel.org, work@onurozkan.dev, 
	driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:15=E2=80=AFAM Alexandre Courbot <acourbot@nvidia.=
com> wrote:
>
> On Wed Dec 23, 2026 at 5:44 AM JST, Georgios Androutsopoulos wrote:
> > Resource::request_region() passes arbitrary resource flags to
> > __request_region(). This allows safe Rust code to incorrectly mark
> > non-RAM resources as System RAM.
> >
> > Consequently, memremap() can return an invalid direct-map address.
> >
> > Introduce a dedicated RequestFlags type using impl_flags! that only
> > allows IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE. This prevents
> > callers from overriding the resource type at compile time.
> >
> > Update ExclusiveIoMem::ioremap() to request the region without
> > additional flags, since the resource type is inherited from the
> > parent.
> >
> > Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
> > Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> > Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
>
> That's nice, and actually I think we can use this as a base to further
> split `Flags` into its constituents. I might submit a few patches on top
> of this one.

There are two related issues I have reported but haven't had time to
address yet:

- dma::Attrs::not() can reintroduce DMA_ATTR_NO_KERNEL_MAPPING [1].
- alloc::Flags::not() can produce invalid GFP flag combinations [2].

> One nit below.
>
> > diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
> > index 29771355cfce..eddb6ad2c80c 100644
> > --- a/rust/kernel/io/resource.rs
> > +++ b/rust/kernel/io/resource.rs
> > @@ -98,12 +98,14 @@ impl Resource {
> >      /// Exclusive access will be given and the region will be marked a=
s busy.
> >      /// Further calls to [`Self::request_region`] will return [`None`]=
 if
> >      /// the region, or a part of it, is already in use.
> > +    ///
> > +    /// The resource type is inherited from the parent.
> >      pub fn request_region(
> >          &self,
> >          start: PhysAddr,
> >          size: ResourceSize,
> >          name: CString,
> > -        flags: Flags,
> > +        flags: RequestFlags,
> >      ) -> Option<Region> {
> >          // SAFETY:
> >          // - Safe as per the invariant of `Resource`.
> > @@ -176,6 +178,22 @@ unsafe impl Send for Resource {}
> >  // to which are safe to be used from any thread.
> >  unsafe impl Sync for Resource {}
> >
> > +crate::impl_flags!(
> > +    /// Flags for requesting a resource region.
> > +    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
> > +    pub struct RequestFlags(u32);
> > +
> > +    /// Modifiers for requesting a resource region.
> > +    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
> > +    pub enum RequestFlag {
> > +        /// Resource is software muxed.
> > +        Muxed =3D bindings::IORESOURCE_MUXED,
> > +
> > +        /// Resource is exclusive.
>
> Let's copy the C comment verbatim ("Userland may not map this
> resource"), because the comment for `request_region` says "Exclusive
> access will be given" so this is quite ambiguous.

I'll update the comment in v3.

[1] https://lore.kernel.org/rust-for-linux/CAESH5odB_YXo5wsY5b94=3DnXVyUk6R=
4xtSSaN-_xpZauMTPPs2g@mail.gmail.com/
[2] https://github.com/Rust-for-Linux/linux/issues/1253

Best,
Georgios
