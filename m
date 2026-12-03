Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297049;
	b=1fAgy00b3L1dh+tiugJb+oo2vkg3ZvQDsYhqMoErPYSnKdGzWNs8OgjSUIbpY74sfOq7
	 rS3j/hJHvtPBCZaPdk4572FPz8XK+vB/xOPlZLQIPYcuXV4Vr/MkcisOXMAe0cjxznoSs
	 Dky382FoNSh4GN0EhcH3glWvi8rnleo3osDk9Ky4eb0YwsCcTeBZIpcnlG/h/+tj15R6G
	 ultUIWCkk1z34iSnxMYt0dqp5gGxLf3wvyfsRNsXm+72Wp04PVbMR1oPY5I4n0tfUGjP1
	 3/KRLmRZaopW+KFKB5FnuAn1ouq52vQ+cDo+w+IAOjuaFPxWPkGO9q5vqp1VOtdzh2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
	b=JMX7NcsznEl3WHfifRf53yEF31z6l52INxa9m4/+42JqvfAAb7cHH93Giie/Lut/3rm/
	 pq2zF7WOfFk8ChjZPUw1fBnomuFvK5uJE6jVKsIbh74XdPJZZzw2ThXS1ROVH8DNJy3n5
	 FJ0Tddwzg/E6ECyntP77FcHSOnCOgzdn7wUwo0i5J3sIF6Zq41pFMJFEtHNnPQhrIdHaI
	 b1j+dRG3TXIFsF9xDfo1AjDIZr8n7DhZFBeLKpb17tf2ySHzFjuG4yf/SrK7+lPwjqhEh
	 ksZDnnjnSAIfUur7iiIi/MOznGBlTo4CV+31B4NutJ0F6q2w+xy/l+XIaWCrXR7Sxvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NEoFK2i/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01AA606A336
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01AA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEoFK2i/
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1224090e87.2
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297047; cv=none;
        d=google.com; s=arc-20260327;
        b=d1YDVQEqn8Dcimyiw8M+j2DNle1HnVPVuiyOsOqKI0cklvxQ4u2Q1SG+nNrUlSQws3
         AteBImR/X2Zu5cUuQge/yEBCdNmvJLhTT2StKJfo3J0nt7ftSqYl3azopGdmrqO5Po52
         rnGOf6oW/EqsZu3p9lJSWlJ5xHkwPTnoJtSiaqXo3ESSexeQjNiNncW3b35WkmYQwGYf
         5OOIipEGabC+hagPuplRVH6KOYxdEvCL/jajY1vJro4bZZ91LNaS1XdCC3EBs6qhatVq
         +zBdspIXlim7P6y93eWP/buRJ6Y6KrFq/RZEUCJvilb4wfL/XvptJVaNqD9H1Nwwka15
         +HAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        fh=7GWCbMtozL95b2XMXtlNsYfifwz1/xKXTsKIh5b4JMA=;
        b=lsoRfM1t3QfmlErHeZY3tyspYMh0gVbxFqOP2HPmKekDOGS+AqUVfV0jz+JH1g66FZ
         7v+RSRYHzoN0iFGPYN5BlPUET3GI06v1XxprmZFEpWU2CQCuIuJrgozEPdeMIydd3Ny6
         RBBAIPgBC3k5YIFZ4c19XVae7P5X01bTQ+CuLQSEpo5guZzOSh//XfoBCnyvAnNVMLJ7
         lin3ITXYqz336WK/Blj5myLriLwl0buibvtcRbgzvqtJog/DuUaAqB4EqFALsOiHU5+S
         EiionYd/Cj8C6wzpp/rhd7jFzbd4A4wEtBoA39g9hXdFxvVfW7ks1LWysx6hZoMW4yjk
         Wxmg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297047; x=1796901847; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=NEoFK2i/3uWiiowmqtKY5QGc+aBiKr1JsBvbEXWuMImoh0oVgUkniQUA13mF4Ym0Zo
         hji92Og64gSb3p1Lwsh71nXEK6LfX/90lmiyaeuJJRxlard+JNLmWVAPahuQxa0Njv6d
         gEsQjRknOYHVt9hCBA2bb7TDYAULXWDzYGPJwJfTA/datNZoclUo+vtXsGwBJkBKEyOg
         T+hmPYj0AHye14izwBOSbDuGAYNPDEfd+wCITWVs9q710v31o3W9aiW0tTU1UTdg9FuV
         yYMs+GOOJYgLVbZgHz1VkWCSl9+XSWKs3jl0Vep6gjpIZnPTbIYGMVUU27szSWlOHJ6G
         wQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297047; x=1796901847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=hYBfellxruL6qfGkng8VV8GgWRSIN8J5rVcMl8skwEZ09vnd/bdB7k6E8M/vKFR8I/
         n7XCTdcVgqjMxVC4l2I1C6bzDqE9YpSAg3VlHjuSLudx6b2VTkOz09nyj5UbMtxYjtPw
         0lYqvvpGpBef7Su1TXjbG+DXRx2uaW7HuiA+lRCdDJRp8t2J4kV5fGn3H1tNxvlPCmOF
         ozHN17O8TYNW6xCUozLEYHVMdDe7t6z9d3X1SRX4v7Tz2O8EgY4nn4vE8RU/ztJyR0aZ
         7JuLQXBaL/yCyiQ1ySlfCIUH7YwSQ6bCVuo8eNlOzepFhO//HcrCLuNBLhS2+Qlbij2f
         QryQ==
X-Forwarded-Encrypted: i=1; AL+hErEj2NJcwzOkSdPCLu1HY1kySoc9PFgs2hANxLeIemPQmZBrAJoU8Df8ZA1g2gISM2MGXVFFvEANCqMUvA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Na7jTxYYorrHA+4LpS5twbyVvcezKtmYIhHMdRRElOLtD/JOs
	HNHaoEobmkHTyTPCFEOuq++tDlIrWJmcRrXBclqddml1imalYnSn1T93/lY6/fp2m/Vt9gOgEIg
	nkarUL+pPGdEVJYuy8GtlJgZ9fcN2CNU=
X-Gm-Gg: AZFdTZcWxT8DnJV8uNi1adqFYR6nt11aZ9dlVocuPC9YPQjUmI/WItCaY1NorvH1yMg
	88B4Pon9XAGmBvsndFgBJdTtBqjRblGrKliHz6Lk0TjuYIIL+YOuHnYR8y3RfpjNxzWbbx/hHBA
	18nWaOg3a2mFoacmreIQ64PL+0Fj8L5hPCAnuhM0E/xQ9HTtAZn1GF2xKvekT0KS8A+MVeaIHQr
	oUGz5pXmcva/F/ggRCbcp1jLdfCl0EM5TCPgD/O9fJz5NZXumKm2cNy4KQBrjUGHfOOZDAZgqs2
	lVOaktCsduUYGC0I++3UQFfhu4+5VQgl0Q6WFTO7N1We8hsMT8NckKIRCY3/kz9ORDvM6eTYMGQ
	jnTUxQcaFKOsh907X/PCePdtmoMygq9Rm8tmEjJxFErJSO+E+8uwILxWYBxsEENqw5Sv+KUlMvx
	58wz+G/XKBFxM6Sob5TCjzAJqsL+i1k3W+juoL7l2ocmcWhEEwSPrGFYvPQalvjPIMvmH+4/XBQ
	8lOPTEhw+Vzrgoru7Sc7Ciw4lbBUJlkzBQHJsMoUmPVpwgrzSxdxGRhJtpTiDAQ7R/ORjn6sw==
X-Received: by 2002:a05:6512:250c:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c37b1af107mr703602e87.3.1796297047114; Thu, 03 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
In-Reply-To: <axFJKXaMzzkLcdXv@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:23:55 +0100
X-Gm-Features: Aa3M54qvXiut7KmvrQmEoFXbX0IADGcWzS4EEiBUqOTbXw523i83RP9xQ8i9-jU
Message-ID: <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:49=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's impl=
ied
> that it was Suggested. Moreover, since the mentioned person is in Cc list
> they have to give a tag to confirm that.

I guess it is for the Suggested-by, which means the tags should be
swapped, but having the Link for the Suggested-by is fine and we
routinely do that. It is good to know where the suggestion came from
and to understand if it matches what was actually suggested. And, in
this one in particular, Danilo wrote some nice context and code there.

Also, Suggested-by is allowed to be added without the person giving it
explicitly (but, of course, one needs to be careful to get it right).

Cheers,
Miguel
