Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515995;
	b=3FqV6Y51hdf9R21eb2OPmOHtGLbFQCNz9AwPOpd/elylwoosgt8/5rsS9evEuCBFqydl
	 d8jcqF0d5CIy425obWj6UVys/6pyS6k0YehFqHP3hbNQ0gM9l96200yiyorifgnfSRoA+
	 ZnaZwytEMgp57c2cRdjnGm2Nh2PDkYcM6Vu8ImEKARTwTdEAn6BEhP/8wCkHIhaQxgvOs
	 iwMp0f2/ISgTlVh874IExUjVdEmTAEsw1cYnlsh+F6qf8ftppOa21Y6X/qALVemEMQ3LN
	 PMckWN9T5Xz9RUFyLJHsWn4XY8O9iOH0Sk66NBRi8RUR9KZgEcVzCI/xbIjKqeihBbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
	b=zvFqoehdqRpsy7EFnKwfLMIYrwi9YmZHcpZ1kl30eDjR3ve63yTpULkG271U8V5c8GE7
	 L6BnCOkIr0hqWHF0rqwpB/Ise2gjYdiAVrbUP0jBL4lizHAo74MZFDBmmNpl7+WxjONFv
	 R6ZB0+hx+VPZKy9WFccGpzI+uBSJvQLYssjMv6UFgQBf8UOmWiuJZcyv2HfxEAgzHzgqI
	 WFWuqi2EOdCASUKZs8YDOjkx1TTn/shrI0N5YCFbL+4Evjc7jsGzAKAXgE7b/6G4mWZ7M
	 u8ERmbhZGCsiBHUvRjXPUrkhEViGlDD3zm5SEYGLzRnlSBMrur+mEqv8VDysa9y0Szw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra+opi8t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A9B606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 13:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A9B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra+opi8t
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55e785b41fso121836666b.2
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 05:59:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515993; cv=none;
        d=google.com; s=arc-20260327;
        b=M9xQtQ1AETYNJ3JossRPbfFcZVFszGnc2zyNf/oiVlFCIx0nEZKExrcWN6P4kgjtaf
         QBK996Uy2UTPO1ddijgD3KBomQdqjbPXz137HQ7dk7RwvSwv4re3IiuI8VBfn1lbvjKN
         5WD4oVaT4L9x02d33kwNcDqLvMIKiqikqFDTWPaCQvCRqnOJ9aFgW9i1RJLp+GsrqFcW
         Z58HVGJwOBNz0Yg8YVfypVEbXCdkqjvIs4U/IPge/lLH7JSujhF8xFT3U5+Zytmy4WkT
         os3xZver9bTPXAltatwe9dujq528yfOkb65rDm0L4b40krQ+wZVBfJll8WDZN8jJpGuU
         U1pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        fh=+bJhN4T/4rtCf1CbhOsiFILLp/4j6BrJz53kLB8Z4OY=;
        b=L7a7w1v3mgOXb4JEmvKqy9WNcRV6rTSyUVMp2WNhCW+VADl6g4aSiVLydB8xSjWqeY
         Z7m1w855d+37iomkL1ebgF2VjBI+UvlWSc1R3BEFrKtkqtj0IFR5ZD5tO6ce+s/09RhD
         bBscfPsfb9aTwlEpU44mauDtUVYxRu41clZtoKoRqcriau1oCBTAhObZzB0IwwJJ7L5r
         cb1WD4l0E/EfFuzML7fBmHIwT1PJ4l/L5hLsPbwCZNQqJcsHS5FoTElAjE/0rcDbMyrn
         M4D7TpuDjvyyT9XOcwbDNiV34nR7P8UjfAxItaAYQVqeT0Kw5inw3Co5Q7F1ubC3/b/b
         FsHg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515993; x=1798120793; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=Ra+opi8tumGqLVjAcboibTc1+NsWsATEMYIl1ac+K2CyRNUiYnQ6g6HVHSyrJj8+sy
         ZnGRWEniH5PO7+c5twG6Wm+kSADeanpKFic+wkj1t+Tgy/83RMNB45+NTSfqELKK0M9S
         nwp0NRSbS7nmdKPXjMP3pqo6cvMTtIHBwKGfBrsBSr8olfWhxqsz2Gk3EWrm1RrrNc4H
         OxUQicvwbblZqKL3ZO14+mUOLmkjWQIYemI+Oy07dv6T96gQYaoQp9xYBgSGkKZ4kMCl
         FaJLsryGvUtdAEobPj4rJYXGgz3gNjG+KCxS6icqu7SIIwcSxd2b2gubI0vnkKgut9H7
         mT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515993; x=1798120793;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=shvHQNktWfIvcK2YrhoA1qkXQe/qq7AqmDoBTgXrW5gdnTeFxyouRO1NKAG+tuMl03
         4jZtVm/QN82XLkLtzpQIg/4/LlWXURdZLyYUOwb8wGDv83Ie+TV+ig85i4P0X3snqdgS
         f5wvbGBQ6ZrWPexBv3TBT/diRnk+wKo/TsWOHCrTTuZYHJ4kfz7J+6GTfygo6ABwEuFk
         clakP0EYGf78klQ5h0ntqJwiOXwRgvhzRB4gyS1zMSMNjT+kD/rsmU2lLgQeuN2rtbPf
         epOumMPYZB9d2mPj+1jw9hNXtsthGVnPuKZlVxgyK1ryatyfz1uhiM5kyeCPtWg+hbcT
         MxHQ==
X-Forwarded-Encrypted: i=1; AL+hErECb703kXgwSc7i/oUOb15KdlHJbKHl0Ww486u8HUVGG2i28MUGwbGk0sMYpat/EKMP3QKFOZ+SzLPkJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3NtDOr8qK8pfy5zBpyIMu2zhnLT/9N/Hd7Tufy5y6sbrG/b+u
	XK1dBEUcDkvfJ/ps9/Sh282DvzPfOtDt2DGirkegEUrMmTUNq7lOx3Hios4j6H37ahouunYVeSR
	2N85M8PKoHzixcBVQGeqoVJb4D8C3e7Q=
X-Gm-Gg: AZFdTZe7msbWwzzRfPlEbZJVztzngZG8p56HSYEu1O2Ib3+OR+jL7FxieoHY4TY/8Ky
	oc5xsulEyys+DGSMaqv+quvxsAWCrULerC5n2RDq6CM0wzDp+cfd5fAiR0/oTSli6l+xo6wx/bs
	Osdqj7vFHFjkQ57Cir5qqqJUae1ulFNZXWne9VwZN2kK5DsHGVhK/TSXnFh0XDGEHWydbwdC7/y
	kMH+lzuibMf2OUPgwPWUB6Tg3QzKd0A6mFoZQBL289HqxLCOg2sZKRZr8HQRE+YSwvf3BB2Ra+v
	xLjpzqYqMYR6ILayAIsMSg9kfENHrH1cD6OrKpmKJozpMpvmyZE6UIlNh12nsNMdNSDtmJ+jLQk
	q6rS4yyl7EIidjmCrFgTL1ZwFVH88PeWtxqXOA0l2lNLgDYwqTM4/o0HW0nnAS51xFFlUirA5Yo
	0f7ZI=
X-Received: by 2002:a17:906:c14a:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c56a35a28aemr144243466b.12.1797515993343; Thu, 17 Dec 2026
 05:59:53 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:59:52 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
 <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org> <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
 <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:59:52 -0600
X-Gm-Features: Aa3M54rOz1TXaIrAap3vHF28f98h_KHzRTJyBVKdWdurVp1cVyTvEk2d_xBNSds
Message-ID: <CAMkDn1k+QuJqfoym+ySSrx3NzbVSOE_1WZh2RGQEv6XAFrqBYQ@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> I've attached a patch that should resolve this issue, can you please test it?
> If all goes well I'll send it to the sound subsystem.

Installed on master, it fixed the issue. Thanks.
