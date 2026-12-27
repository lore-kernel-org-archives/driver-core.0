Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=a1BNuVmSSSGt1JSZtB754+i84YfvA1kL8u3HL0rXmoghddQsBVT3KwGxOu4ccGL4H71W
	 U6cWLg8i32BzXEmmx7V5R/BaDNMj0XR+6LRgIe/RV75XJWasN2qYvipF2fGvOm4wNZdUJ
	 wzKxHy2zoGplxGXz0zW0kAiFeScAfgIeEg71iX1NobFdBUbIruhRGZKPGKm0Xs3dgvuYI
	 Ewv0hGMjf1ipLLndMaJtMF/4SdcFTxejgST6s4UuhL0Sc+A4E7nRVs01dQ4H/6t8lrw5z
	 5M2auaYBu0xqjk6Ya8LMuvJUzzXsCOVOmEgdTZ1igX2fW7DmcX5ChuXVFiELwO3vuLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=IDbNiC5DV1tVYUg0ez2D5EPIvhC7pvm2+uTjXVy/NItgPos/KVH17LwBjoJtN11fYTVo
	 DopjrSw9L36zVjNvEez/08UtptRurayyAeFwJyqM3DlTUh+5KBfxD1vTiJgdiu1lhBrzC
	 NkKlaI6na0tVTpQEpfyhbqQV0B5Af+1I/dRRFbOjR5mtoTGKWyF92H1CjWraeOZIF0EuS
	 8Pi91sPFBzfmuCQOoIsO9wk1IOk64TJbc6VZK3LtNW4kX6MwvLo3r0WjCr55fzQ7C/sJm
	 gPI6vo4n9glFS0vKf89mw8vT0s32W4acISk27FuPGWIRexOqo4gjbTGWEk8QEZjPEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3882A606A32C
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3882A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pBk6jTx0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso43312105e9.3
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 15:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=pBk6jTx08oy5TDtUtRn87q6b5gncU8a7FpqWog+3N2hPM18jqeUsNTu5MuWONdkySY
         Cm96r4ft7FJ5VH4r17568YTm0FfL71wDtMgx3Z6iIN9Xfg9ExTDNcUf9PW1HyGUhhLCT
         vMyGXm+mwVC747ZHQImksdXPCC0cNCf9+MplkG4MyIJdRXDRxqoLjXwr/cg+5YZu3m0+
         mWxmRC+ZTpOqG0/yMSof4KQ/F3Ovo3UQxs44fRt1GV5/lR2PweItg4iNuDEy1BK0U7Ru
         gL+uDTIgb1LtHHi6A5PkuD+FnfQ5RcsJWhVWctCv3Dj6lR4HQq8Zte6GZapuP6Q5BlcV
         +faA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414133; x=1799018933;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=LawJ/tvLTSeEI1ELXigZAMsPRf3IboPxXexLAXkPmychekpG7vEICbKC9so0MQGd3p
         MS732o0HXckKj9FeVuEY8Q4lmTCO91VPt6gwx7sh2bgMjw13J90rOESocguPT5vUanzM
         HVQfSMzA/XJvTNBSh/GgH7Juxjks9zKQPKaZ4V/nuMxh3qk/c3BeSn4O8/oeBOHyAQjX
         ZKYLMuEV3ykpeWyiuCmC7SVjR46QN2hdkk6QAQQyg4JKEdge/2ksDbLYDqcGxcxzMsYW
         hG8afgkeLxnRZPrktFsD9y1SpXx7SArsRQSyWvlUID5Q+y/3cS/z22YsXIOmbv5SNN+L
         ISmw==
X-Forwarded-Encrypted: i=1; AL+hErGoa7+0CC3yKQtRseuouxHMziJBuHlR4hA3Am5ecBxPYSA4e8Jerfu+foABRZZZiAyz4cdPeG5cNrtUbg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGoHlseuWlNMVfFckwNz20IY29OdQ5ldEwPtxz1vEphESudCLp3
	enUdoqLH4pi3eA872AgHHSXcn8Xp1+wZUZsVN8/iyQvmHyaSgl4f6pTQsOU9MmX2EQ0=
X-Gm-Gg: AZFdTZd0jqKkNrWm1ryPzRXNDbraaq1B1cvkE7ESdCa07xB5i1o5v8EwdFBea0ZAAsL
	teMTdoNO07KVlyppuPdOvGdapPvPq1hnLsl4PNWJkoX0x1KtZEwNraD4Mya8+Z0P4YeVpE0A7m6
	B/jmlKBDe7dN9TYnxURHdEccg0r0bAZpLtMguzko+Vqtg37lKniqxiscycpVnTawL60SyywPI9k
	GfmKdtJw6cWuVpoe2LEg4Y36jqIyRjtITX4xK353+hjZ00i/s5XYWZCLLMrd376iOIJusifmqCT
	ZhWqE1dDUtEKZ0IAgzIRRKHDIAT4PUbgmvZUY1symfbCX6ehLvdFwcClCwI5zOxcUlyHtwudBKo
	Zxjvp1Lze2969uYIirM9J1xHnfJKbAUKA3mPA8uln+AOngS7KCCOMz0atygqeD8feIA9TqAxWy7
	h6YyCtJbdYsTzOdeMm5fujRu+H3WYA6JuJ873no3dUyntdmb9DT088RU/8ZUUnRMh0b3KH4HEbt
	Ua/qHKUnRC1vKaDM4zfZPw/Q671DNuuHJQzK02ov8V557f0NxUkz3fmZApP8Nrl2IJHXF7w1Y3U
	qTzV2QkVW4uNZiVP+MTgAksYU7V+dyiP1Q/1Ib5J2T9oDioh8kvSk19r
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
