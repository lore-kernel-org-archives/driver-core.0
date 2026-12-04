Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373763;
	b=yMwWONJ+BmfA9zsKRzyv2m6HBXIFZtc1qSpb6fo6myEHzodXEu1YvaNi9+wItuHi98tr
	 FXpOBCnqIKkmiXLRDr1kx+P+jQDlVyqweRP1GJvKyj6u/otpBgyKNG77jyPMJQuaMo5hm
	 kNago5Hz3hY4x80IdS+h92ZUfz58CxiCHGHYWyBz7F0/SHD8+hSAytbgjMR82hAd4zk65
	 vj4b1pNFF/eFdDVMRVRhnmTvvaJA/XyRmYcl2/c0flc1sYIuKH7W52b4a0xE4yZbIoJ4C
	 Z5GIz+YpjV55nGs6xXbzz9h4yMAZ2hbbuvbSKDkgCr62dQf8aa34b1lTx14lJV3IfSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
	b=VGD8gX1igqcFcS+IPK3zGU/KH4c5PFUl3s/RTFmpUAufGE2WthSv0IR3G2pgMImd3Ld/
	 RdeaUE9dia2iQmtGNPgg3NWnxoC7mJV4aVWJbmfv7zJ30P43pmKwGW1SzfEYxTSPK3ryz
	 UxQQV0n9+LJVifeTqObkzp3v5aJadX9kGNiuKM9UE9CVcjVEOrMkIGJEXxlM6aP24pRJ9
	 13ebpN+uXhMN7A+YbEoShS2n58Ldo1O7dyieGG30pTJEXDVpOVG+zEdtIE8VWR+A9wMhO
	 sCB0VwDlXd7wh62nIPZ7Yyi++RTU9MDx8tz/jfhdIZkc/mQD9bIdspK9b3EJ7vjMg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KVbs+Oym;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B26606A693
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 08:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B26606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KVbs+Oym
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso3436845e9.0
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 00:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373761; x=1796978561; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=KVbs+Oym63YTrMt0NuodgLvpgXN2JbZDv3OpQ3OzwAQzgaZmyKkte6l+oVg29Tcw4Q
         RCQvCw5mnsPcz/uGELTiAovbvkTRjzl0YURcyFkK+WseWi3eP0lIePy72UpmPGuM858l
         r4rJOSbxJ9UFYF+mRPHXHufd4NpjS/MXvLrFDysIfSv/n0wrSHMPG4ENCdlYTldkKt/y
         MZ89ArX9nqM/Jng0wdgEy1lUlUmSrIyTszcdzw0Ctpz2zM3xQU5+/Li7Ou620fZH3oO8
         U/xkekVy8styooIr5qnIzQzZNpdyJfRMXhrbaYqL0GGnJPb8cGDNzitsa3/apcpO7jR7
         JL0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373761; x=1796978561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=EYb31lkKzxILUqxJOuPDwwKxwU2VrQUC2H/mqWVdx1FGCj3qHEnJaMiz6qnmNvAL+s
         YEhDnSelhQRZobz3Pm51BXysdhdY+o3a4C5Y2wyX4EO3OzGY+noQZcs7Co9CCyKm6DUr
         QKo3FpSS7K2w/PPAOOk1SOlCVWMhhn6Vv49/sA9W/z1P9rz3sGIVqCQMd1W2+djPPlHU
         Cu+IoxdCjs5WFNKNjctEGYECgn18OigeB9t6DKWcHaelveOo+7TRCPg1cJlbsiM2vPyo
         LIzuXhyfPN9PgzOod4qWO3oUhUhPwSHCeTHmbeVhZg4/B9oeLwJMu9TuznUKXWiyaIBM
         uWpA==
X-Forwarded-Encrypted: i=1; AL+hErF0IlYNsovCpyWY5SIOX2AWp3LBikViahHQ5F+uuN0BoeJm26YbZ8ohVhLOtOxlOEEgL7cNPfFSIreCVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8gBEoTAGFZkchW58VYo02HHtQSdNyNZPKwHYojsiAzyG3E9xlW
	mOINv+3q/ZAFCijFJ+tjRhrA+f8Atl+n1eZDf90xaZFY3DL9oUkLBn/58KhFf3nLWng=
X-Gm-Gg: AZFdTZddnLNQIs6919K5KbUMRz2gi15H22J8/p0nnOJX9u3EuW0wn8tnmRnksBf0QTs
	b4OZrTy5d9oAXzf1SNAh9EtzKwAyOTBLMLTlzwDcSiKbVRTLgQxU4Q4Y7BrjDjhTLdb0+vM7MvX
	A95OlilpQj71dnvre1ElvJ54msKYIK24JftZGflhPMoDvmkZmiPT8Qsrf1XWKE6k/mYc1iMGBrq
	tC6NyiVoL2w7a5fkF233AAqylZQaA3+gB50sYyhxG4aBrW8Ca2GyP0axWmgoogIbzugzGjBAWMV
	oOR67Yiuden0Pk0VETxBFXzkObpM6RIca6ej0aVvIDRGc8KHBGtSCowMiU3JmmYk/H4dHtgIm5w
	wztoLfhJyGLI+ASLjE/lJzo2nnkuVDqcM/fM+TC5s6YZtNJ+DHc7pGdXBHhxHF/kw2pnnu+hh6Y
	8gU0WT72gpv4mag6xqF5FvxnpiMvvbwuxOtHUROisS267zCg23zdPYw6dWs4qjiove0B8E3rclL
	blLLXqsDfTxtPI4kb2jaNPZaAexgIb2Bujs7HucUK3clkaf7TtmE+m0+L/oaNwljXVGpIFf82PR
	chEqtTFj5+6NxHdRtBoWCiGP0h2GKurh3Fx/INm8KKHaMhYEsOnzoVp7xaPPxb8FabSn7pXSyaj
	kzQd2bjF6NjWyO8m+elefGKkBh+TNdntrCKirrA==
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr21078045e9.34.1796373761495;
        Fri, 04 Dec 2026 00:42:41 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm149028095e9.6.2026.12.04.00.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:42:40 -0800 (PST)
Date: Fri, 4 Dec 2026 09:42:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Michael Kelley <mhklinux@outlook.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, Masami Hiramatsu <mhiramat@kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
Message-ID: <axJ84yCSVTs8rdqb@monoceros>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <f7b5c6319203d288a166e6f811c6ea07e12d5f4f.1795171088.git.u.kleine-koenig@baylibre.com>
 <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="j3pyhah672jtsd7r"
Content-Disposition: inline
In-Reply-To: <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>


--j3pyhah672jtsd7r
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 08:07:28PM +0000, Michael Kelley wrote:
> From: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> Sent: Friday, Nov=
ember 20, 2026 3:11 AM
> >=20
> > Driver overriding is useful only in a very limited set of situations
> > and then only with very few drivers that are designed to support that.
> >=20
> > Disallow matching via driver_override unless the driver explicitly
> > allows it or the safe guard is disabled using the
> > "allow_driver_override=3D1" kernel parameter.
>=20
> The "=3D1" syntax is no longer accurate.

Thanks, will be fixed in v2 that I'm preparing.

Best regards
Uwe

--j3pyhah672jtsd7r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSfP0ACgkQj4D7WH0S
/k41MAf7BqAhGgboMRAyMgs+w1NXdURsxNXGRWaVAFpvgUucqnS+l8ijNS7424PB
P/Hoh480z/pMwiTyBupw67XgULruuoVsUxorHzveciR+9g2zrzW6qHbaD2R1Q4mR
6M6OGqlnkCj+9m7rGjNgEe2vp+A/plMkNCdClAJuWjONk/SqkXWdebGle6KefLZ3
oJi/Ep/Qqn1EqiVtCoUTxyBMkM++Vj3NPiPvKupThXpc1VqA3yQVs7xGTXItIbi/
g4iq786rPsPyGEx32YNkykkmoCYsr0Zx8vYMri1ns1z5tKun0oq7uN0/FWY5Is38
2txI9n1jXgLLyXDU/nhMaFJuMr1nzw==
=fVI2
-----END PGP SIGNATURE-----

--j3pyhah672jtsd7r--
