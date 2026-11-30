Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034911;
	b=ETSMeSZDTKjNFkd2El9ZxibvNIrasxfYQNyb6MEoZSwqb8gMPES9awM+i3YOwOaAIH2G
	 fleWYpKqQSJwfGyvZcUOEhyKgTYb+kejcYDHVd2bQkFqK3qE5LqJDdV3yDiyUieY7ZHF9
	 b9fFhTAp4KRpqPStkgsveVzp5LEcGh1+0/WbHbb/veCD2TBQnuTuAva3jRu8J4BLO+5Ex
	 v/miJxvWsl1tvWjUnzx5n6NUnzmcujuBO1S6seaww529CG8b/H0caRQgFsswZfFI29d7z
	 4ird+O7bXDHDA5ahoDSdeWpGnBVhMFvJSNIAbeSYZ7xQaABAQm7pwqC6CcpuaSLtJQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
	b=ckjAtYlhCKRHpKrQ5SzYg50EP8XqPawcnD1WIe8of/K/Frya9TKrv0hHIaQEa4cxcqkU
	 ctBMXQBMuczAAak+MWe2DybYr6DNqmx8rzgWeeAquFcnurorc0vbI6kU26ltzmLy9ympm
	 pPoseoGrUUQLikpwqF/nLAFX6gQSLKEqkx2pbLCX7Gtg6ki/D0WcvThdYNJh5mIuaAaSr
	 EjFeNhXTSmMPHWlVJDI6fz+TbczbQ5N3TXkjzf6tTAwV/DvrNGPP4lLMLan8CISk+6Awf
	 aUBFFz53RJhDpM/yQVA1iow6ob48g7ivz5rz/V6wsAFeVc2CnJxM91NEqC7hT6yYNpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKNQYuKg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43EE606A327
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKNQYuKg
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c14b6ac47eso1116162e87.0
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 02:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034909; cv=none;
        d=google.com; s=arc-20260327;
        b=U3FpQfp2Ccz6uNMe/2ar5h7+pnAivu3cXOhc1plqesu7Y9dzqMZxaNIudAYhuSVn69
         Lr+vIJjBDw23kqpHKaj59CBxr4C8MSyw+WUA9PYgkHmMrQGb6mRGpQRrRovGaMD/dorV
         WaENDVHcuXUHN2amlx9QMuhgOnRI+pLqZsw7J2gXTeQFjeiL51KwAz/v/9Yp1pvIP45O
         K+gLWN8LDFXWVTeckEk3CpXLjVEYz2q2FuMGz6QXSeL5JRC4xavP1Watzm0ZTlwPfqct
         5AZ9EE7VzHzfJZiavqcoh5xWvQtiEdtLjTUWNvzkDFOkqAzVCdv0jtkZIBP9sAz5NVC8
         0vag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
        fh=iEAwmncujFfvN6ydOnln+v4W/Uvulrn0Qb29rAPWuHw=;
        b=oVlO9dSh4GOU8Hp/P8EaEnk6IzBkKzQTUzlAZ0oGS4SqfBKn8Se9HYpgMN52939G9s
         Ty+GjnkFhddE+XsimUcxUNIuclebIwFPbz5M/zYhb04s12swi9AvNBAv9KTPXB3q+I47
         VrUQHVP5kBOt2PXAT4jBqO+WvKYXavXauh8bl2+vbxml1U5GyilrdOj1qlTQGZ8WGo9f
         QvBrOG/v7htoqlS8SD9+4raioOfoAEHoDZ7e7mMEV6/biD+JklET3/T2ecrZuJyEeMq1
         eHOGenWURzWjCJ+9pCtSXzofrWetBhoLFZOFitySSEFKy9LZIAznOQoJA2sGcq8TNrOI
         r7pA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034909; x=1796639709; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
        b=zKNQYuKg36d5OOZrOZt3Z+wEN5gY7UWj87RyUCIjuLFk082zqsE+TtglAptcflgGfg
         fp35NqwjCQ0/es+ztNT4HRN1Y6WUuE+HujG02k6Fmytp59of5N2evvCIACu3bKTQuH6p
         YX8Iu0jL5dbmHc5qSmkqtG3ISmsl37kxrVNrh6uEI5aCRinIE1x3BD+heARezAgDmCvF
         YoWbf6HhsTh2iro36snOLu2amXQKuI2pp9umvwCxKnK/AuSRB5YBQ1llhE12ZfJD+ed3
         sIXFJdzIVbB5Y8LfP39iwqRPd49vXEBiECZ9IVvnQMIdMqLMU8Qu3wtYdTEXtgKeNBuu
         wXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034909; x=1796639709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7HpeDHMkoJdb2g00flPWE26Q07DzObdfm4OY5G7nbc=;
        b=V0hWvT1+kj3AqTEjQ5XgNipd71TppDOp8SQUE0yYbCDZwYOrXd52uKUZdnTgSeRqJ+
         tACciND7So6ilLsocZiV6c+blkS/4PQKqsRPSrp0QMfIrfEyPv2Z8nWC/sMEqFxyXq7R
         sBEE2hSO5+Rqj/7LH7fZCrllNWXCopy8STxJjpLnH/O4990VWEUJijpMO4sIlhAFkj+R
         7yXV9VuSdvN693S/mPwsCuqBghC7RT86pYHvshO6hLD4DrOM5g1wIePf9oHG59T7oNfn
         WOZJ6GiprAavdznPI1DINjn8ammqITT/5hoIZwLczxbc99XnlP9e0zVZHthFcjhrGOM7
         nNIA==
X-Forwarded-Encrypted: i=1; AL+hErHV6msiRP5bFodv+zj7qINNHI0yHqWjW8+NGk3ZDffodywuWjMtcSrMAUcTEHyeuE6RGMfMTfMpARcJgQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+rtTn+EIqEBvHrpWm9zS8MOfyFrwTjPpMZzhAQk+9ASUCkryV9
	7uWKiYiG6Z47UB7Rrk/hyVT5h/x+2q9vpF8TWAiMXZ6fFek0sI6N01cH9ra/tq96XE7Znhx3Tyy
	oLqTepJZaASdZ0+J1Kv5vf5hLy2fRHfo=
X-Gm-Gg: AZFdTZfg/JGATvrUuvIK42+DuhLoDOKCEGXkf4j8d9itQLyCG716dUCsEraxY/zMC3O
	EkJwZZVo/sa34Wqgul/JdM/6Io1b86QSOZ5FQ5ZNW7TslEuFsaiOu6ftQNux2bx6D9pk6On6bpQ
	HU2qeZn/VUm3do7hUiuuIMiRKhMue9eqTR5/+lk/vkQ5pH4HjNqlq06tIw0ydysjp9eupPzqLGB
	d6IvwgxdNFIvm4m843OyXrTqY0wkBFVlH19xqizfXi7e1ctFXNO4LwrTGo57g59c79LVUetRUOk
	rtBPB+3oAf6nIqMqNogBSuTYuSNFjX29MU/Be9+ArRMKmJGvAJ1c6Vq2yS1b2texiQqU9hZ1bO0
	NFcL2DEWw+puh3QkqBQOEUgPTxTAvhUL2nXpT/89Lt222r1z+1s6XKYfI9kjhe2i+DHcgtDN+ng
	HC+ihReRzvX5onUhQvOOUG6Ofi4SoN2Zdw61/ekL/hEy5K9KFXk00iyP2ulVCVWg/a8WQpEgg4F
	uqjmjmfk200ZkMlS9r+leBxsDCCHHqmq+HoLtKI7qH3U9QmEhJgSEPIAtY1U6CY/CqO0h/M
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id
 2adb3069b0e04-5c1bc7c5ee5mr9572518e87.5.1796034908601; Mon, 30 Nov 2026
 02:35:08 -0800 (PST)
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
In-Reply-To: <20261130081359.158313-1-michaelkongboming@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 11:34:56 +0100
X-Gm-Features: Aa3M54oo_-VzlRCoNL6Rq_OVjYmAy-TJZsDckXOMUQn7dNVCkTpt3vsQLXz_lI8
Message-ID: <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
To: Boming Kong <michaelkongboming@gmail.com>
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

On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@gmai=
l.com> wrote:
>
> I propose adding optional overlap checking to bitfield! and enabling
> it by default in register!, while keeping it disabled by default in
> bitfield!

Hmm... Why would we keep it disabled by default for `bitfield!`?

The commit says it is because it is the current behavior, but if the
check makes sense to have by default to avoid mistakes, then it can be
changed at the same time.

Alexandre said it is a feature, but how common is overlapping expected
to be? That is what should drive the decision, I would say.

> Overlapping fields were previously discussed and confirmed to be an
> intentional feature [1]. This proposal preserves that functionality
> while allowing accidental overlaps to be detected if user request for
> overlapping check.
>
> [1] https://lkml.iu.edu/hypermail/linux/kernel/2510.0/05029.html

Please use lore.kernel.org for mailing list archive links, and add
some context of this context to the commit(s) implementing it, ideally
including Link, e.g.

Link: https://lore.kernel.org/rust-for-linux/DDBW1JYMK8Y7.37R0EJR5VFEO4@nvi=
dia.com/

Thanks!

Cheers,
Miguel
