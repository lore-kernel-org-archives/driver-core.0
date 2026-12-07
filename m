Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660428;
	b=J1lf3mL3/TCVeFQaXwLnIHtVQDH763ZHmRwl1MQ6wpvB0terMknlCHzrmkCRxjA2YWWO
	 UZtjQUb1PTBSxyBpNlOpgIm9bfD0rihoEUWQizK6klv0xDxT67uqYkjQmnIl6dfrbmVKE
	 o3UHdnBhpQlP3lQzvkX9624zM7KAofZg10C4vTeYOmC4IibGGIDJPWIG1h/YIPT8FzT2T
	 pjDGYFdaR+yo6yMf2qvK6tzp8OkWrB/KRc6LUzGYxgAWfBnpD5fhYyV0KCvbCK4pMGjj9
	 bNL3D59LoeHC0ZNP73K3g+PUl+GwB7zk0PR5gksShuTTgUz3g3/trufqf5/7g1Jg+8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
	b=TcF49Hm2c8BmqNWZ+S6rHgqKuf1uPfbhH58dQQ5fsrRmka63fIFUAzFMxuc1LPu1cm/n
	 AQGBvjiDSuV0oE3Gp6uC0Iazg9nZ5GyYPolncuPlbJ+TCWxH7EPIGq/qAoMVZ2EooJ0xW
	 3f8F2IpGsdMYR9XJvN6F8sEfCmqXl88B/uI1Y3+pinIzzt/purUqbsfVLceWYHlZ7qyVo
	 dIXJyVypz+k8UcbkXT1Mzu3niXU2iuEeFUkDWFcbkCOIXl7lN8sY072y/vZl3cncF2ByR
	 KHud7ni2z4+nTrBCXNO52WELUhdmcZUix0CthXU82JxDuZ4RJwNdeFw4+sChg5TF96A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Le4c4MkM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A98606A322
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 16:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Le4c4MkM
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so29777831fa.1
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 08:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660427; cv=none;
        d=google.com; s=arc-20260327;
        b=mTZcYOm9HoKo5nTz0sa+2DpQsdoVs5mbjb/aajx2GcIlchRevh0d3lgEsEv7gTZ0Cz
         bI3oX1fKr3QH57FfufgNl+QO0MPt5SIKM43DfoRSyJWF+gyb2H3yxDIvP5B2dvzpXY/j
         LVjhSHc4htU5UcbUy9BeBFXmx70GksZOgun2qIrPISRtKeOpgUNG+nEAPzfgtnnwtMKu
         6+YOXfKn22h5xglxuDZkvUje321qLQdi7WkcXJvPZWjVABtbYTMsMK4RvRfGzbIpVQ8S
         /c4fWonH5EDRGtkuYCfmBSLnovD2y6/puzB9vln91aCA25SAlVD8pQljdGBT0hKqtS7e
         9c8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        fh=JSbbCG7S8FVg04qiU5y2/dJQAOMinCs7GRAS8lb9xtE=;
        b=e4zwwNSrxUsrNXrEpcQmxkxAyABuVIJ+RcLYcevIZgK9hcg+lPTyIY7LAbCJDAhegG
         RlBBRzEDxz8kTLE81f+cECdN99++5ESzg3D9jGYQyIdquPeUB2gGCOyvetBoJhFs5PJA
         /0yD3okFrAeAi8fSZmwbqOxxx/LMLmChQ2JFKTXTiF/+aTgZ3z2F1u4c83F2Yu/9oJuq
         KRAy+LArnR0ABdfXcSVKiZXKyPeKj7niMSfvnajok5HnE05Oe7nowbjhtCaN+Y8CLZGl
         GKX9NxTyAGPQsHLTN+LUKvibS5yXbKgRQhCGtgWTElCF0H9avx8DdUKHDSB4Ts6lNNoI
         tpIg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660427; x=1797265227; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=Le4c4MkMO1l0hvVeeImega0ehzNGtRuBQtpKhxw/GpTX9BbfSD3XkTkmLmM90mGgcu
         +yXfOlkdFvCHCRoq4SFt+wsdmKBIIKBxh0IdAIq/ikGVlXnIPvN246ZJ5fMgYxPT2D6K
         4hUhXS3u3T15MkTNk1QPJEMFRjRYlyi0gzfoWYO+y1ulJ3Mx0iDsVbITbuPCnnDKMsbo
         L+hibBwMkKYWy5sFjKikVGpL6Jx9ixgumYXbQqYl3cwfsYzfc5+VOxdEnOsXLA2qI6Ro
         /oYm1HD9pllPk3IDGFFWwjgE0u2yy4wPITPaArHRseTB8JlFLmpIPjkTHNpnWIzy+fDa
         Yi3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660427; x=1797265227;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=Aiyjak+AKZlkenrpOebSvXZgY9D30WebzvK88kc3zxxv42wGnHqntD3iHGSuhXiKpQ
         tUCsTHfUSK/nkI7VCK0Ns6iLSO50o8sbtUNsFoTeVT1c8qK06mnsV6YKVw6tICYAmzWC
         XsQzLzLORPXzzfGiCc09qgaFvvdyaDrPz0+UfFgM5u1oxF3T40cDQewpxJmo+Xvf0HiM
         pRTjvCce4jrRqmQjKi+jq+pCzjEYku/BwHdQCPo7yF6FeGwI6EXghVZkoMxA3EsBiqb1
         bYdM67sn9FFVt3N1UvxQ40I8aI/JUEw9zUhzYEqINjfSOmXXXWv6i0vYJ1atMJmT9qht
         AI9Q==
X-Forwarded-Encrypted: i=1; AL+hErF7FZMQrDiMIxYRbdKQl7dSdZ+Ix9WIvsXQhgqHthae5j5z1t2yg9wV0hnZFn34qeupiU+umFpnY/YHAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZGO4SmD4oIGZI22OalZGZlYkDeTEU7vOXjwmFFRKUtBE9xQff
	I95topvhIxeuKcRxpnt5OOY1AnY0pmVCK9zfKZz9/n7VgRQBcCJZYc2uNX+WKwFTWDSRPp3fpy4
	Xngxj2j/FH9pxrFbV/jOZTLlD78nlofo=
X-Gm-Gg: AZFdTZeif3zVooqQtMcY0tc0p6zBUmc3S3S0vDs8ie28MEVdpgUHyUB8svtDIZv6HCB
	A3eDS6IuTRw49YtAPHuogoh5fh8BjSDsc3TmjYEVRbn1+6IcUt9o9Xvj5BS7gQshGsoyoKdEE4q
	8YCewtnSbyEvScTweoXMoP1KOj9o6DRvMG6folFmqLWvsc8fSTaYkhkk8rINfXNdgHUcCNleHaZ
	MUiueJlA/sxBnX5RkDd/L7JTBKdZeJMNzV2vGM8hfxjFM/G0JTzhdDFUwi+y1SoMjyOT5mwHsAL
	4Zqo4TSHun1Iw7qEtsZGFzYxdOW5PLUUYiPBvivvmTsGhVE4eHbcr4DOThKeAnlw0z8sDdljxKJ
	Zz9BVRwjnUwYH71NTSMfNnmYhWpt2I8IALcQ=
X-Received: by 2002:a05:651c:1994:b0:3ae:6302:e232 with SMTP id
 38308e7fff4ca-3b004046949mr23904111fa.1.1796660426626; Mon, 07 Dec 2026
 08:20:26 -0800 (PST)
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
 <20261201165508.39336-4-muchamadcoirulanwar@gmail.com> <axFKLYzOloxb9FOO@ashevche-desk.local>
In-Reply-To: <axFKLYzOloxb9FOO@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:20:14 +0700
X-Gm-Features: Aa3M54p8GlABBGYsQCcylFNNlt_iEkZ7YFapNg3lBzYboS218gUzpiVh_c4hlCI
Message-ID: <CAO26r3T4n2gEB0o3du4rpD8f=PXQOhU=SQmXEGgMeTRPA_C6uw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 3/4] rust: add minimal IIO subsystem abstractions
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 17:53, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > --- a/rust/bindings/bindings_helper.h
> > +++ b/rust/bindings/bindings_helper.h
> > @@ -64,6 +64,8 @@
> >  #include <linux/fwctl.h>
> >  #include <linux/fs.h>
> >  #include <linux/i2c.h>
>
> > +#include <linux/iio/iio.h>
>
> > +#include <linux/iio/types.h>
>
> No need, this is separated header, but it's rarely needed standalone. iio.h
> guarantees that it will provide necessary types.


Ack, I'll drop <linux/iio/types.h> from bindings_helper.h in v9.

> >  #include <linux/interrupt.h>
> >  #include <linux/io-pgtable.h>
> >  #include <linux/ioport.h>
>
> I would like somebody to revisit this rather cumbersome list of headers here
> and try to balance them for not including implied ones (yes, this is more
> a guesswork, but feel free to Cc Joshua Crofts and me on the discussion mail
> you can start with this matter).

Noted. Revisiting this carefully would take separate time, as telling
guaranteed contracts apart from accidental includes looks tricky.


> With Best Regards,
> Andy Shevchenko
>

Thanks,
Coirul
