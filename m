Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059889;
	b=DQAZiDkDU/MTz7/LuJMlTPjjF86bzogtrp9IYhJFzGYzhp1jw38myaeCCKzbbRWoVlx9
	 cn3AP29c1XDbPB7kQMLS9pp9Mjviql8dPWbUAP6q1wTsGqrkfMCggW7yqg2ejDGkXE+Jl
	 P6wB3VJXNS94LeOL3uNExiCDwW5tmMIDOFaBT5Ql1XLH2DGiR1Dn6xc4E44bObfHSNi15
	 KVe1tHR11DJTgKbBOEqErqB6JED3dV06dNeEuRqMnofsTiY0GSc5Yn0HO7fgP5YgYQql/
	 uYjB3066gxQHk/JpZyhBBlUopIf3xKpLG/OItsDKJ8t4CPASref+62Af0i6yH7ZK1HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
	b=nyKplU+5Hca7ELL7GtaYHqAb0tABOuvWXTn0GO8x4lhLAbM+RXHoe/XNrd/x8jnX6//A
	 pT3X2Huzy+c3+6b9VT3wGyAb/Oriki+aXfDJKQDOVmJm6WuzaG1zjMkNM3860wDd9Pp4N
	 XgUsj+GrYlVBAOqZedP5rfG476+xFmrGak12dTCBq9pho3A/E4UHDkx3hnuhD8Qi+SdBI
	 0SDxWcT0BbEyMOmBfXbo1a2vGKMJ8b8jBSUadUsd2Ek0ALJI1PhJHf3LFdkMjw3UROLaE
	 6I4DqeHbASTIp5jnWAjADNOYboccmjyVHIKMTHgWBo/h0jAMIYfcnnpe4QYcFSFzluw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1H8K7vc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1FD606A325
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1H8K7vc
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1435367a12.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 09:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059888; cv=none;
        d=google.com; s=arc-20260327;
        b=AzUpIAQde1PV+x9gFts9gN11O4N2BFFyaiXaS1EciQzTifCqLqs8vz4Yn6wUbT1Vv+
         hYxXxmm73XF1iho/przi6srQZAVlaGMsddXU92vkA0nR/qwU5PuVoZi8ZIHn4tWnuZ6r
         F2QjPPxW6kOeuGOSZmNrdw3XEalvOFAY9WknexAFoSmqu/Hv9zgSiLrsn4+7/FY2baAC
         HgUDrPgdaz0i6VeIdYefZ2tVuUJG3uAjLYKCo7IlKxbz2luFDLjcldZgL/rkJ+u/mB8g
         BON1QNi/XYOqaNKy1gA7BELIL6pOPRNF7lDt28cOTQwxUG/X7glm0Izzuz+o8JNQj4Sw
         WWCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
        fh=aU74WAAKly4t2kPagL93aZgGSJ8UEzON0hLDPkg64Cs=;
        b=roFdIdzScouh20VZoCLLOkQR6+IwLMyR5wNu4uEmec/XbqNZ9nBDuSub6Y/S/ByeSH
         AeDRfQ9Nv9GWkyG52b4nEBIjohljZhoWGtZOjuyfQpEst6KksKFYc28+iV2mGNBl055P
         HdNu8awclmq56uwhj31AIfJcKCTzHMZ+TQ6WvmLETvIQG8Uvn73zgysuZWfHTUmUBWgh
         UQTiktq9UpfDm2aThB1xgKuAIKUmoq7IYxivKHksqJloQBSq73tyaCAwjix1QXJ1bsSA
         Usc2uQmQBRsjXaX1i3EeYMYEt7NRnlWpUAmKQn8WklfpvayP9Yq91X7MlY2n4bndQsrQ
         /6Iw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059888; x=1796664688; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
        b=J1H8K7vcDuRwKAvHVDej83cqKtQ2/DE9bWZSg8QkLSjV+/UexG9AtgEJI4fNVR6qVL
         xbVg0EBx48E4dfHsj0UKIuE2YwFkqGrFrtsPbxNicrtYWRb6R8wO5K6Sv5EqbayaHbwE
         lEitzCU37kLyyuttPRpjZj/5JqPB1tZbQ+EFr8XYWFrJ5dN2Y5simjkuyZcfQWS6ptvh
         n/OMl7bfhJMaail89Kl+J5vfO787UCBOKqIItnoDuNEUclLk/UJqJa7P1m1nixiwXmA3
         Lz8e23Yy/TU/u2VvGjirrABzyVbt2pLiwjSZG2T3agOBPJEFGz9acuf8fQz6naZUucfQ
         XmgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059888; x=1796664688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BcRVMOisJAxv3bIhi4sP+Zd7F0lxSv3pGE6fdEUv7FQ=;
        b=OCAxyopHbMy0+vnr39xD/8dPBoohCUkpI6Fz2pH85KHvWQ70Wdj+jT0whX7AX+ioSI
         Dh0fDXAg3w4gpI85dYydHEwJge8KzvPDUDSho3oK/Dtk1bDmj7biNR453IEHx7/eWqkr
         9lvPYThg5R9UuMGwbKU2HdTM1eLn4I8+PRX+c5/nxDR8RPTi1CCznCItO2FdC+LGWrR2
         0ESlI2k2aq/TNhFqdo25Mz6ZqJvXZhy9cVC1rkmVAmuQcvpsJQ6GRVn2qKRgyb9h6WCQ
         Qc4wd+RIfLOLzTY15SLYDl5ppJdD8p86yrm1VGmJwdapLW9jJT1ZpDSWXJE1aRdX5Hdm
         jAeg==
X-Forwarded-Encrypted: i=1; AL+hErEmg0Xb+r/r+JDo3GCSnQDRczq23ycocp95V/fMwJcsXZEPjwmeeAKLyobV+QDt5j3e5Kd1TvR4R7RRqQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Vlyyd9JHhO3FMz/q2Q9w1UUcUplYFF/BFN5XDnGfp6CwC+dbS
	IDf2/zwUvON5aEOkMH8xBY2l46wdYn4cmagE6uwW2mwRTgriQmK5JEXu7tqEbeNR+pGTytNuvSX
	91+1Go0ht92QpqcmjZR35cI44EdUjeB0=
X-Gm-Gg: AZFdTZfxgP80wHd4xwRgO/90gfiEYiquEB6XVyoyR87P9A09iUZTjoNBqFVxHjNRdE+
	us8mjBP3Srv3l1BZo6viw4rnmwrNJAzEbWQF5+CzyNB3kBUmiTuCFf9f/YjTGe1JBnETlmeFZe8
	OISKwSsbvEnxZSNNKkdMOOYXbswrp9/LbXBbyrQpL9+Dx+L0UEJ2LTCU+k5dYAtrp9X7nyCY09p
	7jTcVb0oFG4aq3AtrbDlqESLKUYanvb4BNEwBvZrvm1y6Zv8BB8HEi/w+zNTOG+CW0N9rAciuNj
	K0Ig6r3KiYA7rfSgriyTEn6DcjwEVTKtLEtsOqJ9UE+qF5vhndweK6k+dsYfZvywJPnfHBQoq3U
	4c1tDXusIq4T7hwHP+3MIqTLID5Y/2prwODlDtJHBqlbUjj5wmE6howYAfWjtWO/gLHRp
X-Received: by 2002:a17:90b:288e:b0:3ac:7556:8eda with SMTP id
 98e67ed59e1d1-3b41c9cf219mr31037397a91.26.1796059888106; Mon, 30 Nov 2026
 09:31:28 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130081359.158313-1-michaelkongboming@gmail.com> <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
In-Reply-To: <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Mon, 30 Nov 2026 12:31:16 -0500
X-Gm-Features: Aa3M54q84WF9NS9K67t0BMyaxPegv6_6wvYP5C9JX_Sau77m6T7TnbERgKqz-P4
Message-ID: <CAPmuOwD=Rnp763aKKbY+pgt-FVLpGCS3eFt6wLtWy8PqdZKhyQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: rust-for-linux@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>, 
	Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, the list rejected my previous reply as html.
Sorry for the duplicate.)
> Hmm... Why would we keep it disabled by default for `bitfield!`?
>
> Alexandre said it is a feature, but how common is overlapping expected
> to be? That is what should drive the decision, I would say.

Hi Miguel,

Thanks for having a look.

I checked by temporarily enabling the check for all `bitfield!` and
`register!` uses and builds the tree with the Rust drivers and samples
enabled. The only place with intentionally overlapping fields is in
drivers/gpu/nova-core/mm/pagetable/ver2.rs, where:

// Page Directory Entry (PDE) for MMU v2 - 64-bit entry at levels 0-2.
...
53:8    table_frame_sys =3D> Pfn;
/// Table frame number for video memory.
32:8    table_frame_vid =3D> Pfn;

I also found a kunit test in rust/kernel/bitfield.rs called
test_overlapping_fields() which explicitly tests overlapping fields. I
assume it's the intended default behavior, so I kept the check off by
default to stay consistent with it. But I agree the check should be on
by default, since the majority of bitfield definition don't use
overlapping fields. I will do this in v2, and opt out the `Pde`
definition in ver2.rs and the corresponding KUnit test.

> Please use lore.kernel.org for mailing list archive links, and add
> some context of this context to the commit(s) implementing it, ideally
> including Link, e.g.
>
> Link: https://lore.kernel.org/rust-for-linux/DDBW1JYMK8Y7.37R0EJR5VFEO4@n=
vidia.com/

Will do, thanks.

On Mon, Nov 30, 2026 at 5:35=E2=80=AFAM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@gm=
ail.com> wrote:
> >
> > I propose adding optional overlap checking to bitfield! and enabling
> > it by default in register!, while keeping it disabled by default in
> > bitfield!
>
> Hmm... Why would we keep it disabled by default for `bitfield!`?
>
> The commit says it is because it is the current behavior, but if the
> check makes sense to have by default to avoid mistakes, then it can be
> changed at the same time.
>
> Alexandre said it is a feature, but how common is overlapping expected
> to be? That is what should drive the decision, I would say.
>
> > Overlapping fields were previously discussed and confirmed to be an
> > intentional feature [1]. This proposal preserves that functionality
> > while allowing accidental overlaps to be detected if user request for
> > overlapping check.
> >
> > [1] https://lkml.iu.edu/hypermail/linux/kernel/2510.0/05029.html
>
> Please use lore.kernel.org for mailing list archive links, and add
> some context of this context to the commit(s) implementing it, ideally
> including Link, e.g.
>
> Link: https://lore.kernel.org/rust-for-linux/DDBW1JYMK8Y7.37R0EJR5VFEO4@n=
vidia.com/
>
> Thanks!
>
> Cheers,
> Miguel
