Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829160;
	b=pkSqfFFs+r5WSGDDatgkyCJiNEVJjrXbq2fdk3x6ah/bDDCWCzAy1W0QskuIu2HpYsCu
	 xcIHZU1gqc4JX7tVJHpP12+L3oN+jzjwfgTybfdIy5Ey/+VALg8cSF36GDTXdsZrDx8//
	 1lwiSTHMPwHvLf3qmdtbFCIJG2OmAe+pKF+7JcTwmrBopHG1U3V4iFMV2lnC2F8+fBl6D
	 u7u9zAM93czFTis1yQoFB6APXvJPG3HOZ+HX+PJsNz9yDc6yODhwHGUGg7oVeJFxJelim
	 nypYc2DkGWchzYu8h4q1+BmYKyvnHJF5HDTrSyyJTAFvPk/fEQPk+E0xFeZn7M73tCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
	b=0PxQpgeZDoagblomUOH0XcC3PylZ+SzGfywjqL/7BF+/Okwhb9DX070eLb66iPbB5Qcp
	 ph7f/zb/VfzmfMRTHGHEDr2CNpdibK482WfAYf32asRsz0pXvL7Z6LQzUI08l2WlOZE3S
	 SDSywjmQ5sE3Rw6VVhD8OVAU4qKxz/vMMtP9HEAkFlE4rgzmkzZ2apedtP96zfp0nf9VS
	 zdWRUjLNaV2PbKslm/D1J5/XkAKYTS8bq3/3EMVwcdST143LJy+r7IpvgHWeAiADQ06Jw
	 0d9Hp+rjQ5kPK75+zFQuGy1pucm4ZWA+YEyjw0hYlWbB/hfYtabSrlKj0GGBIa1+hJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPNt+oFD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C25606A31A
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 04:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPNt+oFD
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8ed09eaa3so9122167b3.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 20:59:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829158; cv=none;
        d=google.com; s=arc-20260327;
        b=FIBw5LRLmcEaZWyZd/ntqCQz6e6b5tVdQAGJT3da8oBQX4caES6fDiN/QmxNgTNIaF
         3FBBQeCocz+t1tUXv7FwxYR5da+CSDfCN6HpRi6CNEQojzl06a5WbR4ypFv6P9qyalcw
         1q6V8KAmp+YmhhgFePMiS1K+wsGLIgx3yazpEWw4FdhWQ0OL/SbvSy3yRnjpyTEW8dRh
         jiPoNGDFmtHz5jBlEVp06BLpCC1APe3LWXiL3PUB1C/NCduf0eHzAJjGxhjWtjHV2Vva
         3TBlyEOd4r8JpLqe0wWMZbVZFukbXCPPJDIWlogrpDF1zcA9Xkn+9YPcD/q7YShy5ibE
         iUxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        fh=KsJPtNRqo2EZrgC5H0art/WrQWU3dKfzgfDgBrwadok=;
        b=ph1ynghJ2okm/Pi4RpljuHenGd7NKzMobYpoZJMy8FCRiSAwwqkgQorx0uEtPQEC2Y
         8GO1px1cV9yMlkrPy+efwlkAYxVn6fwW8DREAetLBvJLOxccj9vgCulnDXKyvpPL61gP
         LkzZrEiPICOOPilr8Cp8Ullg7/fHMUF1BeQL58R/p2mxfsOk9y8Grr1S1jAdfDblegvi
         sOKoSiGpHYhws9cn8tM8YQWl+FYZhSUYQerNp+SiwN4gRjBRptAu2Fx8+VxTVoKeH2tT
         2yNecKGaj/6xCak3qbP+zR4LWgh3JwRxLRXIOXlU3dy7JRhbjhiNCUz5nmfmTaF2dArk
         OVkA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829158; x=1798433958; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=gPNt+oFDWFEWGqusosIvg+4Q7WDNwKymhwWmOfGRgcAXhfmwwJUTXImwivQTyfpNbC
         pWVtWAua4v1629mPi71ClROTRzLvx9FbEyMHg/mRaqmooIgJ6QPJkuOwFMY5q3bvpF1Y
         FLNSTeurrsKsvMsNRFleP3RecmIMqwXPn9PqqFEBFCSmqcytXCpVOZ7M/r2823hMEsLM
         uM4VDiC/bpQeDgyB9Rh245W++Z2V3rZF2g0Hl6JJvdhw9nG2FBBAZeNv/XNB0ss4gopX
         ogPdiEXKhSpVTYw20sCi1mnra2oKqqOM7WsN7mR9t77mjiQ5tPV+luPK6JC6aTuWKRWi
         Hm2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829158; x=1798433958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMtixPnXufhOz38xy7ZheyWWmkRTAKpQR9cM+iqRE9o=;
        b=2ZeKdjSHV3BkEerF8egTm3ilUmv/F8uHok+XlCezXbrcXGZgwLTbuicMMD4HBH6mSS
         +RNJ3EPuCWnGJDllLQraaNHzNFZHJ9YzMdEXJz/S73ow7aLKjB1Qatfa+NrndjFZpz/b
         dG+mhFs87ISI1TlXqbtW7LKR2CefWd4ujXQEcvnKAgg2beGcXouWzJp8mY4X768Ir6mC
         LK1FleT5HklL3/mp4iHM0To2cWm3tuuXrQzwAXaUPSUqWWrebzEAbVsvF7/mriWXJlzc
         rzmn2sm+QPxF0MO58Y6sPB81CJmHqFWD4Nu8rVEHldaVk/ObCg6fDiPRbCkigDPecKw/
         BD4Q==
X-Forwarded-Encrypted: i=1; AL+hErHiItk/pgNHwQJ6m9ozr2B0lTcGcqXe4MeakJ0r40P5h9B+YgL3AlUwt/3kZYXtGf2qJ4uRcsdf6y8sWw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHReALgCfDWJWq8A3Rnpr14M4TetkOvecP0kl69Y6Bkwrq72qA5
	673ZNTzb8txyY61eC/u6OuYtj7pppzku4a3STM/4fqM4/Hc4UESlpp1x6/P171T3Wy/G8KMMpXW
	/YNhXMDaxjatr5cx87zuuWMt5Xmh+WIg=
X-Gm-Gg: AZFdTZf3Lz08qob6rYXMksgyVCVnkexrN8uh5AtCkI0wLTIThmwvKwqiPBFq8rQ2un1
	pFugovTtHwaN6XJywPc1jK1RhVDyVGM9pavB5S7x+5ZKbuvi8WupVaCXr41cH/Ke4wFTuT7u4PR
	k6PJsJVVF9DGb1SYFV4hurpK2l4Tgoay5fyssNk9/4WzGXP5wWQc2l0uxceeMJDXAkqqI5rOCa1
	/NwSmj98OaGnOMdgA0Rg+4asBgQGf9Rhx01+sAio7s/tbOHiZD8GHiGxffiPp8G7GXtUcPPNQit
	ohdxS2ta1OgWTph+GEgrPCRrb7ACh+qMSj9pB9mJcA/N3qy3WV6X5dtCpDWNV4B/p6J+rsvEP0U
	x6E/5k1t2/CdG2WTiwEyZ36cMfEaUXlNBZxizBUrrTVahR/G9R+1eMIMLoInN
X-Received: by 2002:a05:690c:60c6:b0:8b3:5969:f27a with SMTP id
 00721157ae682-8b8e4aef41emr17064707b3.6.1797829158140; Sun, 20 Dec 2026
 20:59:18 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com> <20261220004301.57285-1-brucer42@gmail.com>
In-Reply-To: <20261220004301.57285-1-brucer42@gmail.com>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 21 Dec 2026 11:59:07 +0700
X-Gm-Features: Aa3M54pat1V8ozx91cfTAUxA-qNnprmhBXU9oBrfAJnvV4yA-ElFQw0MOnKaZtc
Message-ID: <CAO26r3S=P9BD2B_-EaiYmWT5gio+7RNw30zV9s2EngAgUNhHkQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
To: Bruce Robertson <brucer42@gmail.com>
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

On Sun, 20 Dec 2026 at 07:43, Bruce Robertson <brucer42@gmail.com> wrote:
> So the write side works for a second driver.
>
> The driver also needs the new Sync impl for I2cClient<Bound>: it
> keeps a &I2cClient<Bound> in its driver data for the property
> callbacks, and with that impl removed the build fails with E0277,
> since Data must be Send.

...

> For patches 1/4 and 2/4:
>
> Tested-by: Bruce Robertson <brucer42@gmail.com>

Thanks Bruce for testing this with the SMB347 driver, confirming
the write path and the `Sync` impl for `I2cClient<Bound>`. I'll
include your Tested-by tag on Patches 1 and 2 in v9.

Thanks,
Coirul
