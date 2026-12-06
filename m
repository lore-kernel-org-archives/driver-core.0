Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559155;
	b=0C5LPMfNx5YJYskTVFMSGwrq1m+xQbHae5uA/ZaZAr+0n6OfV4Xrr/dZiB3mdR0GB6XX
	 eLd8thMd36F5v7LDYXjDjcfE4zppw1HtAkLz0XuXORK6gZZ0Q9ForvAKRPJN3qZY+iV1M
	 pC7K6he6sOZz1HDm+TMdtshSp1n9uVmCpy1Oz33oKb+okrq5kz6ZHXtvT9j/zS4XO1aJG
	 wOhKfzH0jCi/8VPtUoWcxYd4z27IfSvLDQEhF2Pvf0O4kuSuG/RWz87tx+4Dfhy90K7bT
	 CDX6ZOksfOMs/v0iogMAmE7vzm9BS+9jIP9+D+/k8jd/coLcuiGmE6zjqPctTzCza7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
	b=x+wkRthdxkM8dGDKC8JRo1lYFP1Hya/SZRBz6LK7uW3FDaBMmS75nZ7U6VLVOz2jr9GF
	 83qASneOY570xNR8EDSXkgZbcrs9LmnysqNtIi3GBOy6nG98W/H4v7pYeWHMuJtm21G3Q
	 d8Kg3H1GIuqJHghxcLRvGF3rpmbgGMJuNIR1hjca4H6+xbbBjIGilthZZUnPBrjT92a1e
	 T12cUmQH+uXCU/sfDlwrGoeHMjBfgOL504CSJdmozpmaoe0cMXtHAOSijBzPx1hwZVvcr
	 +51EofKKlThjGQxqQABOgbB82zQEpdlMSjA/u+Bseay8ulBFCBYgYZOioO29UrnS+1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDwicYiR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BD7606A31F
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 12:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDwicYiR
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b00e7fa033so11521231fa.2
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 04:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559153; cv=none;
        d=google.com; s=arc-20260327;
        b=Kt63bMCtQbZXD5poyU+55rWhxBOJvRuB11SrxykQmQ5pQ8noEfwY9NPiVPuRe/Bex4
         1GO5LTmMHrx5w5ywof6HnKwqoW/f9gja0heP4A/a+7ieHKylxP56uvogd3J5iDfQ2MJP
         7MYhmauxJrkjYsFovdbGepMkfoPK9xhTDcbNSXHk3twsLgsTWE0ncguj1ouVLc99514o
         MUES1SfAgpZXlO5iY0xLxEaw9Zea2YkhadjzAfzkwdUzghPDJ4gz3uDafVfQ+etR8qAZ
         sxr48V6z27dhzH1/987sAVdBrBf3tz3vnS0QTZEjhl8Efo7mGBErqQiI+Ox0yt/2aAxV
         EGmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        fh=vxNYZ+3eqbp1MuvmSiqDLas+nrcdUCAEjQo1pJzUreE=;
        b=Tj+EyB34yz0ze16extv5ULEWdwrU/27qHRxGwsgx8gAmF0e7I6ZTRFPZmw16bDJKGk
         AjeR8S3jFvxf3BmzbLVusu31n6bqBKipTIiNaitIVlCqAjqM7ValKCZ2zH8XLAegC3VA
         buluoIgrU+aJBV3Okw3BTsIWXUD5hP31uBsEjrrzYArNSo+J0LwXP5EJVf1h7s1NwabW
         6laJuRY9qu/Scf3Iko7bcM4iQo+q3XTBnSHYMted9sg0g3yVaeZ1RPhcQtu5vAE5F6VT
         e+RCmEYCXtJVWYRJCXbDL6yt3hdG2V/F1WCKwFLbGmaCET0dGA/SWMsrrzltwfJb0ez5
         vcXA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559153; x=1797163953; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=KDwicYiRUdSQi0B4BGijebtF7zbX7fvIUPC2gxStKnCjzrvTKFI5CB9Ii1oqan5tzO
         tXXdPyLc4ATVpjOatFvAiLgWbQwvKxqwxfSGWg6ksQCjwgRjZmqmva6QnXIEpoI2pX0Y
         5k8ZEEXCLoH8dL1DqDAZpRCzj3tLYRXs/pACS9rU2B/5N7GHMUDDomF+gTh8sMTTkvh4
         RsqQk26y7ZU32zG/yDUUQLWmBpIaryBrMS2E270jmSx/o8Rk197wRxpsik6WukSkrtI3
         cWl97jesXYTdU/LVhiWIVsmxIvnAHBEPEGsUsT6wF5ASsiYN2CWwnkdP6opUxeifcFVT
         u0JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559153; x=1797163953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=LPEysY/YCXaNbi4+00AyupIB+o5Z45idBhtTp8j8hTPI0mKRf/7yGr/+Rc5zJcCpDV
         IQBH+E68PLmDYJM8qrJsnBK4gVEDgrLJf9MTLR5YL1jUFyw5F+O6yDfI/M/33mlONDjB
         4qehSMCBAHBI7g234VxrOpP3zH5Bazb7wGzg7+cPa9nfzgn48OQH1vATvJf9T1Mt0/Hg
         TqjlyuY1gmvXySwpmB1DQ7ae0Np86bWpy3Pi5DZH6mr2yDhpw2Owa0V669CypnFnHXis
         O9WHyJW8OlRONdlvyDBf5HYXaDRmMDoedjYBba2AtLSr20VAYbMI0dI7P4lrWgfQpgkI
         88iA==
X-Forwarded-Encrypted: i=1; AL+hErHp2X64B+pEx1SVNoxddZ3omFioyub97KoB9/3J3o3Smxzy50bqtTNoMNaOE2T54IcJ4C6YdsM7E0lMjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFM9GEtUHsmIqvUa2rZ74MyNf1Z/OW9904vcd5DRKyGYvVd/uYJ
	ATIyDJeY5cUQay7FsIJPxLtEAF1J6tx49k3GYtEZkNUZmVoVTocogzXU63d8UXA3LBt0EGvbjxQ
	ddTNDsNoJEhOn9Sc5U/VoYC0y41egPHw=
X-Gm-Gg: AZFdTZf+ZLw5xekrQiTMa+S5Cx+D6VNbVhn64wbIBA4O2poLLD7tTCUcOg8uqi8RdrF
	SodlP9zB/D+8eG9ctseggZIC4/Izanmz8kR/sfjCKcvCnEGeNRuerjdiWyfKy56nYBw5592pOqj
	Q+jhnuyAIIZxOIti9ZQ+juEiuP+r5nIPy4jTJADnL//cfmZoG769CU/5MAEoAHNA7MlUSkbm2Wr
	chCX3tQtdtcdN09XxwBXVg5PzeU3C3hvvbA5VOfWNUqAZYKJGe6RdfKVLB9tottQGfKDwboMxXR
	eADJMy6yipmlZsuqQpwqs5tFLxgLPssjF8buI8ePvvQ7q8UBQURBMnIs0OVDmVCywriQOiHZll/
	GlSUYmVvun3SwXKVirDJMyFmCKMr+Z4vkbRMorucVwJSjnQXIST6EskfM
X-Received: by 2002:a05:6512:110c:b0:5c1:4f6f:564c with SMTP id
 2adb3069b0e04-5c3861ae785mr1676968e87.39.1796559152965; Sun, 06 Dec 2026
 04:12:32 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com> <axE-k8qzXfr0lCP8@ashevche-desk.local>
In-Reply-To: <axE-k8qzXfr0lCP8@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:12:21 +0000
X-Gm-Features: Aa3M54rJsQ8skXgr4LHUUnchxyA_Bh6cSZVY2e2ZUE02-vwUixWFZ045rV2EMio
Message-ID: <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:04, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> I was asking last round (and sorry if I don't remember the answer) if we can
> use val_bits == 0 in this case like other custom cases use?

val_bits == 0 would work for the writes, but the users I found that
leave it at 0 (ad4130, ad4170-4, phy-cadence-sierra) have no cache,
while nau8360 uses a maple cache. With val_bits == 0, cache_word_size
and val_bytes become 0: the debugfs registers file prints the values
with a width of 2 * val_bytes, so they would disappear from the dump,
and regcache_get_val()/regcache_set_val() BUG() on a word size of 0.
nau8360 does not reach those today since it has no raw bus, but it
seems fragile, so I would prefer to keep val_bits = 32, the size of the
widest register.

Best regards,
Raffaele
