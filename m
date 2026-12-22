Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797979194;
	b=3j83dmGQwulri5qy22nYfqF0KusufeSBcIEtm0KdbF+IHgkm4wJ205EOZ32PIzGfhYmB
	 Y+lteSFmfro1M6fiD/02Lu43cmv28hpuyH0dmgb/1hjIfOT7DE/3yrCtsGp3ek9f/ACGa
	 gWtHsz7jLngmwetH+mINZGTbZ24/24/qrShWrJ2IIBjgrSruxCFLQLhmpURROgMHcZ7O1
	 Ck3RxDfINl+Jf00tEXhZZIIp1kvu46nllj68NgQNABUIzzkXorePE9Lp5giqGLpJ+4c3q
	 ZR3RNzwTUvbzk5r9cvNGK/xZgAM2w/NGSJLF3ezBDTVq1RJhEfPXv9PFv3/Fnpmm1Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
	b=ac2DykhG+F7RVODXW89bdAE0NoHRDgsYON+CwevZ3UK/h/9pOO8ByypEhj3Rli921w7u
	 zIbgr1F+pez2IVh2b7dn3ZbqQvHTs5SI8JYrnDf1jxbfC1ImAgKBo9dWVgYWq3laS5f0k
	 vCnkoItpEc74LFuW2HKIQ8i4YutU/jWU8t+kixE50Nmwkl8xotBSAoq1PZQplR48Vb0DC
	 wl0m6Ni1jxsZLOGljhfL0nXrhKqKpgmoH1y6jVC9EapxRvlwDeXlUE/D1s4Z1qH63LfHf
	 mDOLfDsBSNYnn/hvZMVIx8LYjtxByoVlGLwu7JM5QoZ0P31+Qo6Ny1JRABR4+dvIc3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UezzQS/V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D83E606A333
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 22:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D83E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UezzQS/V
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c344338b16so6179911fa.0
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 14:39:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797979192; cv=none;
        d=google.com; s=arc-20260327;
        b=VQqoYU59EX5J6m0v88olxLMF4+35cRwH3OMc9kHi2wTiS1qqMhePkkR49SOLmEv1yD
         madlEdtBLmy2Dfn2uehc5Q3NjYby3xnoIEfSUPoJd7PIns/EZNbT9ULPmWzsxHS3jzTs
         qdoYW/RcdrJsIoXa+NkUEjI/binHXAC8ZW2T1f61PToDC0v/mvfkHO5/wt3NYSXxI1Aq
         C+2HS1PgMOVodfZsYkBta7LOCJEQ/hk6Zv7dXPPrXeUMZKxiUg2ARDOv6UW55sN4ei2F
         F+E9PJrjqFtCOXSRwcR2iuquy2JdZpJdxiaL4yMa1ayqWe+T4iPWg7F5gPNwOMqn7rPi
         PffQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        fh=aD7UXaegCGMnxL1obX6z/dm+M9j2kyV/hiWmBmuJyAc=;
        b=EFqtiV88/13zohxE130HCvQWe/b2DFQI6D9ZJ/Nzy6v/J1j7K9CloXD0ouy9H+sugl
         d1Ec6goX2rM4DuzfW+NSNEah5b4p5wketg4rWXC3C88myl01g+64lLnX6MOa3rXjb269
         v9W3vWwM2Xq8MpUxp7YflpIPiq5zUCBzOzRcg3en60mDjPG9vrvbDcUkONtZHzsz4ob8
         0b+iDuJWXPsB7a4cJBcx/RsWXhJ5XPExq721nY41NCFVSLxo23ZmPcJWNDClKAe3wEwr
         uArEJIMPpMNmFxzcOizqwRpns4ZsPBnKyBkjshnK6K/BvNX3InrxKRZ/9VJjLQ+RxdW7
         QnRw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979192; x=1798583992; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        b=UezzQS/VGm7Pgz7axmEnJZufqrxrIfaN9KC2YRdEtFJBGYf+ZqJQAEI+8g0xP957Ly
         cOKsH3JBCQNQKHTvJXvdKNXkT0W+6orxzBA8YCebH1CXR4q0S6aV4dPyuP6MAaA8z9fn
         /3aFOdycgrHa/BkjeDRjOiLys5wgwbzNMGLrcZcmnc5cQh90VmkZsChWPLH9MBOKNNyx
         4Ptmkxy9aoBbGRCIeDkyqybdxNTF58hsSt7kqb/BLy5mOvsesP0RvrLEPLAXfF2Qcboc
         g30PI+QjbwrDNqpCKcXeVGF9x1gyF5ikesMWBLdXe3g5IDCNYqm9kjUcdKyNXefKSNqI
         Wvsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979192; x=1798583992;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        b=hdK4DylqWT9e5udRKUVMvb/FnG0Jrs0sPVj3FMKIaZv5oXzwNSGbATL5WwNc0+Dh7s
         WgD6ZJD4sn3TszlqcfFCQNy+SxF9adVQCQTSb2T+TZUIoDY/A86zSegAWSbT8Dx7PWZJ
         jzaTcBcn+mIM7MXvj+7qiCK1tWUyu/6Y+PaLG2BuUR6Y3/mgZdX9ZVLcZFSpo9+D+qDC
         1ku/+doaT57bVP6mIp52BrAlls2wFNgBZKFeXXWLUJj7TKuLFGu0KS+16+EIeRl0YAL3
         OzUqbTNx7N04ZeahndeljD79BWxhmK5WdcX8c2ud/ccVQzwVUTMNkeFQXcnqv9qkM+1W
         KenQ==
X-Forwarded-Encrypted: i=1; AL+hErEzlkxeogpeRy8zv1A+isXJh+8DTs5vw5tm8hL7/Fm/fMH190rsVHJUXWdwXO4jgCjjTqVaq8VddkUINQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEjmJQCq8VGQCRxju/UsQx72Ilrs7RxfaH79HPb5hKNlrJns/Yn
	2+ivA8Gzyc8kNSEynbXsG8ioPJHfOER7uWyv4mU7M47HvVKFwTIGa8mYHJDv7SoN2pZqDuHa3G6
	fLo56NOckY6JoYfV35HWwGbETq745gHo=
X-Gm-Gg: AZFdTZdPp8j/gEMmV+UpUZjJZksVvv+SzSBHyHrg78a35s1RZYHD+ZkIETUnvIexbqZ
	bcnTPZaBkNeTuk/uqMIroqlhrMVK0veFIocsy64rDAg4u8ioXXT4ubNOzKOsRdyj6+yaX4unmpm
	vJy+16gglBPsa6U+dCeKcgKjZAbyaO9I0b0B9G1ZJh2vH/qZAWdAZNbhotMX0Kzomc/3BFFETQb
	uAHvz9kIsaZKODcSeAjWHICnW9Nwqv7VzwjEL4px2H62pNm+Rdnr0mE6j66SbPoY0MErmWqMQYV
	gcSZAdJyYq1lPmEczTz182RagTlJQ0yHVJ7UFIz9TTuicCUssRXK7MTAcgMvPevtP8DaR5NROpq
	ilrhdIgf3M/9huTNx5l/dhiDe6GjCrOtS7HVFNE1jFZ00m4n/gc6OFAk+uWxfwlHYTUk4oqoDZd
	ZoVbySyjQ4TW2aKUPZ
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id
 38308e7fff4ca-3c1eff08f1bmr9599841fa.14.1797979191633; Tue, 22 Dec 2026
 14:39:51 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 17:39:40 -0500
X-Gm-Features: Aa3M54onyJPWMhpubpqBGXYqLCni85aZzcPGuTqDco5wG7xvZxX66a7WwZHSUTw
Message-ID: <CAESH5oeS0WSrahYDAOPRg_CQ9Y6mseUODpyPhG_izHPiOfFR1Q@mail.gmail.com>
Subject: [BUG] rust: device: renaming can invalidate Device::name() references
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: ttabi@nvidia.com, driver-core@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Device::name() assumes that the returned string remains valid for
the lifetime of the device. However, kobject_rename() replaces the
device name and frees the previous allocation.

On 7.1-rc4 (287afdc7671a), I reproduced a KASAN slab-use-after-free
by accessing the reference returned by Device::name() after
renaming a network interface using ip link, while holding a
reference to the device.

The issue remains present on 7.4 (c912c0c963de), where the only
in-tree caller I found is in drivers/gpu/nova-core/gsp.rs.

Would making Device::name() unsafe and adapting the Nova caller
be an appropriate fix? The safety requirement would be that the
device name remains valid and unchanged for the lifetime of the
returned reference. As far as I can tell, Nova operates on a PCI
device whose name does not change while the device is bound.

Best,
Georgios
