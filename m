Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660941;
	b=xydECLaiwJvbtSMtWs1sjFCKcri0iJR+m0mEA2nTFNxU4hkkEQm2Bi5Xg387oFu7MLeN
	 jLnAIAzU+7GSWtm81MyiYKo5MnG8+8TJHmccON7hALhEopqCjFkmzVW0iFzDcGmk0/Xyn
	 pQuwuN3n31GZwlysVbUDjpZeYQhT/1G8ccC4sUXuVOQFSLBaS9Y9zvUbRYq4gzU4ty3Pl
	 IvJ8V6TrGWy8xDoc8if6dpAHLpX+xEHL9sRnO6JcU5v/DIzkyuIcr4L1k1xrMNG7Wfv/4
	 GPRN3Zc+Luav9U0UmYKisaEpcVbePwpweucByDnH2X7uqE1CGK8TYiYqdpgpa3KGuWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
	b=EaK4SWi/TCgodOSrBFeywRHV4b0xhKGotS59svHXwp4mg90fc88SzuE4KP13Pv8QuylX
	 bsTlm0hfZqDLVmqIjqfMvyAg61js4lmrOsts0P/w8xqBdDyzLLB3DZnSjQFw/ITeZSpqo
	 JhZIMH0b/pZiMnQJMj0Z8o1PYUqKYlEIf1upjqMGLfDnl/IcO3F0OZApXILNwzieGOsjj
	 CNbtVFBnvuOWIKQC4c7o5DlTA0Zmiuu70N3pLzo+0U96K1sjH8tt2usoIqoBSAMM9jx5a
	 MmcAhhXFxGOr47/yDCkiJ7PKt3JiZfvFEyc8zxijxdtovYaF4Ajvbzg3l12ol+PPo1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0pTGylr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25194606A333
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 16:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25194606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0pTGylr
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so13726441fa.2
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 08:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660939; cv=none;
        d=google.com; s=arc-20260327;
        b=HCS0s/b5IY12lUNmxCVdHr+Ub2XVe1kXUnCZRcyYG24hC1jkQPSuFugV07qArgUZgR
         jDCmR+MSbWUqJVCN25Q6S6+va9eLRRdF/4Z+hGs/2+8wiOu+ag8XN4M9ooKYBjbFRM3z
         JJoyyFadroNe4z2Q8/ieBkaZWuTTKRmbAcmVGe53bhLmJt7r5adibWkETKdtGwhH58hZ
         hXZLStoJhyDTPEouUmtIMR5jfhQb0Cgw7fHfKUc57HlcgUmETfUARt1VBGLC5iH4oIMG
         FBJ7lwX0t8lLzVpXllpt+3W0ZVdoy0D+fGrrUGcD0BvC3yz9kmoahJYts9uHXIfjxqCM
         rn/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        fh=1TFXh+CdhTP/jT4BKvqWAUz+KYPAJG2B3245P5WFhD0=;
        b=fDgG3VttNBUuCTBbnwWolJPc9qDGOna1Op/WcruZbu6d4bau8sq6JcCJXSLcqQvCRw
         l2ZhS1UAENXtut+XYLGD6T2wQxr/5DgH/eYLmNIm9SQRGzJ0prMbiDZwxs/SQQF5zSHc
         LcRqlEx3g1BoxwPVCr7Yz82s7u8BB6BgK1Vbc3UPQaNV/531AcNKF1FnAI1QeK9U/pOm
         SkBs6B8+IFPMqC9GVoD2fM1jq4i9t0RHkknj4IwyFhs/5XMdAQ6VG9sfdE0zyxgPJ50G
         AqCqd+TmkVh+P8NXujBZynz3FhzCtnIOncdTK1ai41QCcizCL9UxkMHCbmdiRLFOJny7
         Kuow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660939; x=1797265739; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=O0pTGylr2BOOVkvJlaUAzUw+20ijCMkOgQwtSnzRxgQvYyGJ+UtDYr6YEMD8w5u4Fg
         IIha2+l4zh7BMHSuECvYgjRI9+dGsTV6kHzCERjWIQKgpruqEn742smTfTd6dCvss8HC
         1u9d17LDhJGwGCSBFaFjhC0PlWdBECkcbuoC7A2azpE96W6rb4LwZr7Q/uG0+QEm+amR
         /b4Z/YoFV2dwUEuDpp9EaSE+CLBfW5CClSApvkQCbwpCs8T7KK5nEx5TS/GIerZhcnpV
         1X/gsnPRety8GAKNJcRvKd+EARGEeb4Z1CH4V/Znh6YTTqx9U/qlYkU4oprnON1TyDEn
         UMeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660939; x=1797265739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=BKV8Qylzz57oPqVnO79PaXv5kYERpsJuxs+N3amsmWVVOLi55CBsWFjk3ME+DB8QFz
         IK0SwA5zchn7/qwrVxqZCkgfgVwXpkKVfRCOd3GLXBCajmhXGAdTp9CP4Mv1z2Gc5BIH
         4ru7gvPpXl2M7lup1Y91qP4gg6n+Nhyxqpz8/UsFMt9vG4auSq5GelhpdVGCdkKAuEYE
         CNXdpe5LLlxMo7dWzR2Atd5gXAKNCPkWNcGrXO0pWIki0kZ6r+77aP+7KGSIYKErSiuh
         1CZo3kb+xc0w/6QoW+SM+zRP2XBCLW6BpOx4tDJ6bGB2wKvcGs0eXAeREECvBbo7e6+e
         htIw==
X-Forwarded-Encrypted: i=1; AL+hErHRQIX5Dy4IJnIi9+mYD/2f5hgK2+Vgxiq8Ao1JSiDyGxK+G0aDnOGGv7uJRjI3H198n0nA/UDuzvwQ8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqNMCkcEImlh1KOaiewykul0cvyH6czm4BpgTexMCXvnMUrJjF
	M02S0SB/LKX4+P7R/OE9Lnm6xv9jJbjwgDE5y57qGX5MY4fpl/QFvmfLzLBOomfPRyRH5t2GQY6
	e/bcfmwqTzCT8+BOKTogIDZtuRGsO9Xc=
X-Gm-Gg: AZFdTZd4yxmUMFnX098Wn+KHRjpMXIqv67DwY8jrrByXN00aesKkGRFbt1j7522gXZb
	5kPuuJ8UwFCTVvKRa68dwed+nzik4Z87BBHg1MDUfzB8z6D9gLLaLBP2WR4CkOWUIqg57OXH5s3
	FuVt+nltMo7/ACYvhzr31ycdW9UoaLHM9WEnSfR+ZzLJ/IxpDhZcPqTGr+aP/bI111CowQBOM1C
	CZzoNLvBIjptXW1r3smBAMJ/qsPTcjAZdNg09rMPOoxV7nBIwCZmSI6nB8Kld6bcl07UQs2TfEv
	qveaT9c5tLRWvQE2tTSuJjMVWmFZemjw6brSdkgePu/nSD/d5W7EqOx+m9QcEqxadN2Thq5uhl3
	aB+1+hVu+QgRwmNP2eDq4fgNZM6qQudQalUU=
X-Received: by 2002:a05:651c:a152:b0:3a8:380c:9fb6 with SMTP id
 38308e7fff4ca-3b0044f8906mr25296781fa.28.1796660939263; Mon, 07 Dec 2026
 08:28:59 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
 <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org> <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
 <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
In-Reply-To: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:28:47 +0700
X-Gm-Features: Aa3M54rk71W5JCA260aeQiQBd1oEeQKC9kEvUM7WWvgXlFOMagI6YqIiY_qth-s
Message-ID: <CAO26r3R2NtHBcc-m42XLvhxucXufDne=hd1mS_b8wNbh-=6+UQ@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 17:01, Joshua Crofts <crofts@kernel.org> wrote:
> >> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> >> Would be good for you to get Cc'd on Rust related stuff for IIO.
> >
> > Hi Joshua,
> >
> > That sounds interesting, and I am available to maintain the Rust IIO
> > abstractions and the AS5600 driver, though I am not sure where to add
> > them in MAINTAINERS.
> >
> > What do the other IIO maintainers think? Maybe they could give some
> > guidance on whether these entries should go under the existing IIO entry
> > or a separate [RUST] section, and whether I should list myself as M: or
> > R:.
>
> For the bindings and Rust drivers I'd do something like (only a suggestion):
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..9f4f09dff554 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12983,6 +12983,12 @@ S:     Maintained
>  F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
>  F:     drivers/iio/multiplexer/iio-mux.c
>
> +IIO RUST SUPPORT
> +M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> +S:     Maintained
> +F:     drivers/iio/*/*.rs
> +F:     rust/kernel/iio.rs
> +
>  IIO SCMI BASED DRIVER
>  M:     Jyoti Bhayana <jbhayana@google.com>
>  L:     linux-iio@vger.kernel.org
> @@ -13007,6 +13013,7 @@ F:      drivers/iio/
>  F:     drivers/staging/iio/
>  F:     include/dt-bindings/iio/
>  F:     include/linux/iio/
> +F:     rust/kernel/iio.rs
>  F:     tools/iio/
>
> Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!


Thank you for your trust.
It is an honor for me, and also a great responsibility.
I'll update MAINTAINERS in v9.

Cheers,
Coirul

> Kind regards,
> Joshua Crofts
