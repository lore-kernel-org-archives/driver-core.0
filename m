Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373874;
	b=AZgStUYdXvRuABnpxPbfrXQa2ynXiufCrhUY6HAfL07l1WiUg85MULTd6cuG+Wcus3Iv
	 wULKW4z42BBjNe+SZgLpKvQ4avwZ7pmpC67mZ9yjhPApB4JwJstJoNLAzp1qY8UOLx1qI
	 bY/cg01cym7gfKAM1z+FUneMJPDruwyVBNsSCYiCD1wSR3F1DyfK8p6RX8VOLDR94GvCX
	 kGc17I4NoeexnWMV9nRwKCahACnx4wxpHH9zUCjP6LhklRWkE8ES0s43dyiWLcWuJTEHd
	 9Vz+kP08FOQFUnyGU3EtyyeMdPdpQT9IxKJIIjqOlcCM4dpk4U7JpRVb7lMkiMWKQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G6NGg5Qy5Gg6lk36vCGoD6wJS2mG0kZby0cBjCftpME=;
	b=4s42cRLK/ncNJ6pGZxdEJHF4sQ7hKkDf9uXxwQVy0RU6imBJUJzvcttO2dbZRRU/x6Qn
	 JUdeAL8KR3civNO+wbMYRxu3c+UlnA8QYf5rUZn3pxHWM8Rcbm1ApDDrnMDO2uo16YN03
	 ZNjK8VWa4YCMlmIHNtAeYPssoSMQpJ+UBtkMdy9+S0gvX+fUgqh1atDu9ov4xB4bKVhL1
	 Q14sX3Ijp3kw9YLa/iHGQMSQIZsUdoE9r8cMUvLMPXXKEG9D77CUEnXy2w4QlLjn5jv4M
	 P9z170WCHf6iAru1waSPX8p2miyg5/rGnaa/W6WD+vXPRkBpcQIWM9E42QUo/JufODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="OSeU8/lL";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDA6606A681
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 08:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDA6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OSeU8/lL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo441490f8f.0
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 00:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373871; x=1796978671; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G6NGg5Qy5Gg6lk36vCGoD6wJS2mG0kZby0cBjCftpME=;
        b=OSeU8/lLnfcGnf4tSILKnLHnRZBspco2HPqBoDHN+xOnPVhYVIJoJXDRdz0czNuNvE
         B3JttjLxAA6/FP/4wBqRBUCFAcSA2Ae7gON58AanT6d7IOqGYy/Oi5KjqYRXDZ0cw5hi
         OFE43TIqX/7SJjpEKkT1vuUFa9PLlh7q1J9nfElpA9SeanwNc3MuXNO7BTk+ARlnXs5U
         XO1y8uoNUq+K4j6wQDTpv9qWXtbBQtkEfOT8h4HOzYEz0wByh0ndm6sF9ZuBZblSsp85
         jWdlxutXHoh587TVio+ia+4UeLWM7bQEeliFqdZelpba0Q1G5Qubz40qdvSczKRA8hGa
         5b9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373871; x=1796978671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6NGg5Qy5Gg6lk36vCGoD6wJS2mG0kZby0cBjCftpME=;
        b=fXeFv0uxpyW7z0oF/x+GMJbr1++5qGv5Sv5tjhE319kc83j+Bc4M+Ws+5dp3Lk5b5j
         zBbzHAUF7jzbTwI0wTlFw18lxyFpFVns34HCB+Cuxs48r/bUSEVhwpDG8BHqAWA6nKC3
         QJ05L7yzJRQWMr3D48SQJZbM0Lrpc0/SDp3wcfNr0MMgh5Hq4TeIPbAQLWanZSPGaxV4
         Xg/3kl7C9/TbT79lWuOeYu9afxnBlJmSUkyz4j7wY7amzerTI2nFtRKrmqezAA7DnDiQ
         MzejrGeibD6dMBe8R9qVkifXYGELW2kGdYV1wMV4co0K8Bh9QYE8n5bjiS4oe6PokROB
         UQQg==
X-Forwarded-Encrypted: i=1; AL+hErEpk84w96j79SxXTtazDug7s5T9XkMXK67IfI8sy7IEnnCXlapkKbkXlrBc/7Ja/ugrQW+wftCnLFtDYA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+hmG86YhZhNf5VUm95TSelEGFSmK076Up6yZM5QwWlEWXy3Nff
	r4AD8IE5wTVK+G5eyFV80rpNE9gFm8EuEfVyAfZ+InZsuUfWyQm0wzN3s+Ky9zZBMxs=
X-Gm-Gg: AZFdTZf1afmLFREvMvdzG7QS0WQ1Kd4aCDnJB6aVvmgbLd3eo87sYN+1R2nLK17yh5j
	SRr/2bg4xOl0qSyLWYB9fqlgTFbYQnrjRGI+J1A14cQKntkRYQ7J1ZraTI+unlMuT4Hi7Dzal8F
	Q7jdx6MdWKb/CRnH2hxDwX/OM/TCF1eNXHiQhUcmBYK/Z1e+A75AB/vuvO5lnr5mLBqIPRN0nL7
	tMrpda6aOCU1KsIvhQRZYT/NqXcZMhlH9YkpwWuzf/p+wHBqEUiBeIJT2mIdEJlOQ6MNpMnAqSG
	vZOPTlEEhNj3BkqV1LTik54Bk1P0smHoQyH57TAmJ1vUmaB8wyUJSI12X+UYUEYxk6mOxWhwtWf
	FX4jzAApPRAu6ADNTNnjrm5UuG9tjsxg14//liZa/txEMVTQRi+4XrXBaEIvE58T0L1oTqEEo4q
	9vjs90eun4Wcji8veLwwtHnlMnmCLLHAqVHpvr/oHZDFZqyBpwx3eMuxC7YOzy3MYmfWybzKXDZ
	VkYxMLq6bd0GzCzJEKrUiFihPCXr9V8eiCARm0UviNGxLp58LqD82gvxNyPo4GJqJZ/2EQd7Feg
	81p748OWj8lQWs+FHY0BzFgb7hly1TNhIQblCmP+qct/6lbIrNFXw/vCCJHjp1SsPpL726uCIWj
	JYEqlMZoTl1wghtE=
X-Received: by 2002:a05:6000:27ce:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4d1e2bfc5cbmr1868490f8f.3.1796373871290;
        Fri, 04 Dec 2026 00:44:31 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174fe6fc7sm4295352f8f.57.2026.12.04.00.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:44:30 -0800 (PST)
Date: Fri, 4 Dec 2026 09:44:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-doc@vger.kernel.org, driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
Message-ID: <axJ9BQQnDju68qws@monoceros>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <f7b5c6319203d288a166e6f811c6ea07e12d5f4f.1795171088.git.u.kleine-koenig@baylibre.com>
 <20261120185909.GB1133597@ziepe.ca>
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
	protocol="application/pgp-signature"; boundary="yfam34rbw4elygdb"
Content-Disposition: inline
In-Reply-To: <20261120185909.GB1133597@ziepe.ca>


--yfam34rbw4elygdb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 02:59:09PM -0400, Jason Gunthorpe wrote:
> On Fri, Nov 20, 2026 at 12:11:02PM +0100, Uwe Kleine-K=F6nig wrote:
>=20
> > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Document=
ation/admin-guide/kernel-parameters.txt
> > index 8228c9acc530..ed505e362b1d 100644
> > --- a/Documentation/admin-guide/kernel-parameters.txt
> > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > @@ -424,6 +424,12 @@ Kernel parameters
> >  			do not want to use tracing_snapshot_alloc() as it needs
> >  			to be done where GFP_KERNEL allocations are allowed.
> > =20
> > +	allow_driver_override
> > +			Allow matching drivers without
> > +			.support_driver_override =3D true to devices using
> > +			driver_override. This is a dangerous operation in
> > +			general allowing root to oops the kernel.
> > +
>=20
> I feel like this is more appropriate as a lockdown level than a kernel
> command line?

Not sure what a lockdown level is, but I think a kernel parameter is
appropriate as a shortliving workaround for a driver that lacks the
required flag to be allowed to use driver_override without a taint. So
I'm keeping that mechanism.

Best regards
Uwe

--yfam34rbw4elygdb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSfWsACgkQj4D7WH0S
/k6NCgf8Cpz7JOR35137PD8kJ8ARREuHcuaCxU7n9tSDngKRcjCCGP5MftDwCyWK
t1MyWwiNTXTdhh4kykkaucZT8pUjV+h3SmJC6tnFCDOnw5Vdhi6QDAcfYYzDijNZ
OLEs/Np2gA7j/keH9mXK9hxDGc6ofkNEntbhcrBuUyHf07c8NhR9dwhG53sQomKy
3PaZWa5wkFOgk0nad2h/sCEk+FRuB2Ol87gIZ240ayhDN1KhE2L4PDEJ5Lf2iizt
IBhskyD15aXLBWA00VfP9w9Muxcj2y41NmkatRD6kDbVhrQUbc/AbaGFscnrqp/C
hNt+YQmVYi2LrpJYRfnfQD/iy8pZ+w==
=Y/k5
-----END PGP SIGNATURE-----

--yfam34rbw4elygdb--
