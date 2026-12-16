Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455798;
	b=NBZI/qO+RQ/QZtKanuqnvJtERRZA0f2xw0JZKKz++1YccfM2E2ookxVYqm33wQBGB621
	 fZSKr5SZJsW9qdhINE76YOkZgJVHrl+01I40lh3kFR4+GU3fK5GT0X/eLUMOCRj8w/nSu
	 eJP7B0wKV7M6jAuziiXqpmFsG9BEKD8Y1XwsDDvGofKUc1aH+9wloDDYrL2ZWx8sAsDsC
	 wQQR+g3aVrUGc08dIxCkexjt1NSdfCe5ojVn23JDlnqK2eSoqKuTtCOU74H2yrQzGurZy
	 lFUH44/9yBBU8Fsj+Di83YBf0hg1iq/cI6iIgLI3D8b/OoY2/w/t0TedulDje1Co/ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
	b=Bn1+vpNqnjN1Yap6d7vZArewY3VdafQbJa0azePIu2yk3tj7Uq+zBhNSY+TURHANvPP3
	 jrp+FOgvJcRG47VBTn7zh/jMz+TOZV//dPGps5OSwZi2+X5Ejuh3g0ytn7k9HhkDA1m35
	 0+QVe5BC9JsTXHEGlS7U0+lkxinCyG4kH3/MNMkbOnVVbbAMT5ru9dXSCDNRXfDZ0Zuga
	 8jyUV2DIUOZDncX14U8AwGKTQEY44FuoJBBIFHMBvlxJyCgxvZlKX/qm30YIbDPaXRRiq
	 X5jnFKL8zbEdsPSvtWog+JiijJniBnc+EzvDBftay/wxdD4OGBLG/y0HBFSveSFfP5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HL2yJJ8Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4EE606A31D
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E4EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HL2yJJ8Q
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so263551e87.3
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 13:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455797; cv=none;
        d=google.com; s=arc-20260327;
        b=iuTIC/X8oF63rE6N3QBqJU1qNWSUyDFXfBY5fz2zgPMXrgCPYHtm9CI0BA+24EqRf8
         RT5+RF+4D0bCoESB+iBO1jtrqIEu4kbzVorttpbufFauizfOTioPIlN2ts1fk6hWDQW8
         dckopj+/qkqXOHnmWyurxKItRl4PaeGHRvJHt47sMg3Brb2i4eD21/Zu0mTy09A+MSYl
         2w9W8M8/pzDXteZJAhToeAJg67sgAboT7a/acccpmCUiRK0FUsSoTjnz1SeRmJnJnEJx
         lFlwcB1DuY2AlM67gECOEcik6Zvtqi5XZ9bqn/fq1gG9fDP80BPCUnUqxOXVopkW/cte
         +WGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        fh=/OGQFtOOzQbSTnBeW8cKXadTGYdOM8QnxMYra6IBX10=;
        b=LoQV14T/kO5Wk3xKSqkTqHhVjuutOo1nRxL7sQ69P3oVwRQlR+8qOkgxRgFpYRO5bU
         yM16X66wGwwJt4CZW1H4yUsFi2mAVYeeuq9zV5ew0Pnu4P9bJRLSBfBwh0X5eFT8lz8X
         b1evzLRPUZux5EIInSMll6J3DA3tW04rfr/MqETBMGT/g/ZYM71NTAtkQe3CqLpNolle
         +8Yiu01MiJybYyv+NFOQnBkojuEVrxd0I9o0CgyFwq88K9PipD6tPx0tpN5ymlL8HJC6
         s+IFbB5Ussifz3dQpBOIATkyKJy6gXseaQGs6zWQODkbUye0DqoQCAKa35P6LNrTHBAp
         UbOw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455797; x=1798060597; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=HL2yJJ8QOehtozVELSp3RTWWwgfzFTLgyHQdJYbTBfn+lpBD25O1GfAN4bk7tRD/dI
         H51aVsGgnkz9PbfRs2Iuvhj2aVRpz2gLhf0sX1xhHZG12v0ME7UIllLGfSI6IHKvZeHV
         VPpHhvMHlPYtDtCuQXeSPa4YzlzWXBFFnCGulKq13UufL0pI26zkWUV9v9DqqEU/th3Q
         dGMoM+CD4AVXVEcy7MLaWtH3o8bieHPMljNl3eCuU5aXwyW2OTfmLquaUkwIxp/qNOD+
         U70P1hL7VpgzrjFCHvkAMzw823JBm7/fuGPuq9n6ekfxexPHqMLJ6t+IBcLgqr5XqPcZ
         kLNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455797; x=1798060597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=RN4rPZqBS0Xq8WE8seBPF7lqJv/w8srO+uHrPLDn7xZMqKIVGU1pS2bSxmVRyj0iYi
         ToofEwCkX9redL8VVC+/2IPiTdhxwb3Maglxba6OVQR106/a4UHdilkcnmmACR2mDam9
         j4EZ9oSzb32aLA2cl87lJVHu5b4vTCh3BfzqWgGyKKYcsWJFlllFl6vjTSnqIMe4IPsg
         oH96jTDNlZ96PYuwnfA0utxCzstn0eRBouPTQPuBVafHrywn6cz3Ibrf/QdDnHDRxued
         cu8eWpMPs4vQ7eQttd7Qd1l3n5MEjJzonbdYREzReXhWPEdNHGRCXFuZmdTBUQx7oXTf
         r3Qg==
X-Forwarded-Encrypted: i=1; AL+hErHkpfxXE6DSDmL9RBW7osQojeaNrGzd8dKg8L8Qw+9KyJmHRDdxVU3jSga5i/jEr+WqyWuyZRwLC1nSCQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/vvTnaMnv9jxWw5L2eXZY8+Wg/FXcfeHXC/omtcH/WaPk5URw
	/T8f/3INpL+PuWLnU7EdVhGwugxVVB+Py5GqrJL5yXHopKiLJq87IIg9/fAloF+xtVboWBqO42f
	FN/cF0U/+WWQmAEAHMWmHICwMYen6LZ0=
X-Gm-Gg: AZFdTZdN4z2g5AAR0I3CLxe5Pl4emndytiIr9zR2UVCXVjkerP58UMdCupIQd4dK1kT
	oyY18lRBOkfL7yjcdB5fvbYLIY1rjIs4WXooDRDO2xtBMOxA71BaPHeNFZU1Wrni6YOqgXUQ6uT
	z4jXSDvEFa85yRs8s7FYRElLRMTm8es6Dx2lGqSZNdjW+c3C24xo1S2lZ2cYcMxnme1ydLahehU
	wrVbEbQSmybUtBAoMVOB5w5FvvLO+S16nnUzD0PvVCpb7eHnIiN2ithHXqJ/RQ8Cz9AQy9I7cAk
	OG9skfpZNik3k22CC/nOHTt9VAgMNL76V87DgZr0xz5Q8QtkXQ7Y52EtCBpEHnUmkX8tgi7NTfW
	IlQIukspPF3z8uU40FwKc9KG6YsR5ktMQ7u3TGHxCyXuvwIfnoOvETsS8AXwyJnul5mRDmVfodx
	t+jZRG6ZV24V6s2DzmIKiitEGwQJjHRs95BLW+dACi/Stx3a36q6SXW3mTWGyD2ybc7kDMkssCB
	t+vNu8ncndrHJLmg9t5pO/EW+FWkW/qRvL2QOkW3so7ch/wgYQExWXsUh9HwtAb5EaABPQXg9zv
	HUcnrZF3fdtQ2mmgoxUUF0wDuZiH5VHgv6mS2SY=
X-Received: by 2002:a05:6512:3e12:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c54bce314fmr1131847e87.2.1797455796399; Wed, 16 Dec 2026
 13:16:36 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 22:16:25 +0100
X-Gm-Features: Aa3M54pCCyeCmmltWjZKkWg09LYS1Vl1zB3PxcbBjyAC8fMncnG54NASgfUBde8
Message-ID: <CANiq72kgBExcPkzZKTmuBFsUWVUpSzpsOsUmer6HmqaOuuvctA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.

Sounds fine -- if no one shouts, I will eventually pick it up.

Thanks!

Cheers,
Miguel
