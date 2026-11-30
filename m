Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074470;
	b=Ro97FB2XCf+hTgdjNoI81OSmDYXpBzjBHOgYkqzxb6EWijqHhXkvLDkyG5EBSeNprOBF
	 PeEZtPLw3jLjEz1A6EHY0MNPAigUNpMnb4ZOVFbcRh6MMggkVQI4r6J5V0X1SGEtn0nnN
	 nWvQje3il4P/ERejKUyALgYKaDddWMPfhzluXnvTvxj38l2mA/7mp4X/kjQ5FSEBQrg2A
	 1uCbat8zJOk+1iMvrRfqbU6nrQkN0FomB61Yg0AfVWkm5zOLTAm6bn+bAS3PgeBexumL5
	 4Pj8rzUcvE23DUWm0oR9EB8MIEBUJfr7FgBRb1A5PmiY0TPEEC22XgHDR9pjmHCgEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074470;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rl2cslRrfvvQ6DGVSAEqYCtwDI7ogo70Q1VPLlmLr4o=;
	b=vuHlvr6z0GGQTwfWyNdmgvgkpYdQYTQ4cW3P5sJzg/HQ8cHLq+Sa2gY9ZPZut12/FNdO
	 N+NEBukt1h+2jirNXJXNRFenTUzpiMZLyI4THCS2c5Q60ngc9LHYZqOPCKDSrVL0PvFw5
	 WBR63J6EHRnom78KpjFJ4cvc+gxTsA88uATzTiuxe23cWY2yvw8g5BavQFQAR3ocp7m/X
	 0+DmnO7iN1hCv8g48/MzlAvwvd/iUrMJNv8NJGB9shYnyUkmrjZZ1zx99NqoFn2/vXh3B
	 AHBQUGM25ixmNblNTMigxOCM7r0ZSAA3i/twnjRt03Q03Vx+W+K95MeiOdae/GAJS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GX/325nO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD711606A335
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX/325nO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809D01F00A21
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074470;
	bh=rl2cslRrfvvQ6DGVSAEqYCtwDI7ogo70Q1VPLlmLr4o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GX/325nONiHDxHhEjLYRuKKinZ/XtbHT7iuGlEaeyyv/DgMzSF/7pZiMrS1Hnc6bV
	 yBWXXnZrsciqr02jndp9AYKLyzqfLHuAvdv7Y2KXT2/GLt/3cn0EAuFeqsrloHvA21
	 3caqe78f86CWLZLtcbGAMThYDInnnKtJbgw39LPZ70+V5s/uuTglMW/FYk1rcTn4IK
	 zb/bgr3QjK9Ur4RTg3I680FdtuXyv9kkj8AhT8AQiuCbGpVEjNOWWlv/tEbhoKGc+f
	 whKUq4AwglrzRNYzACfGy4lfcxAFrWzXqvfhvcfM5FGxFNSZZgadsxAUdXrxd2E8/T
	 z9hQypk7Cxq0w==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14f7768acso8960049e87.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 13:34:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFa0W8n5OsR42JYoAH2nL9D9wtZfr3wvc3ReVUK13W1nVmf2JxZWCzNp9b4f2TGyoHI3B2fgD7q3HsqsQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/HGyWpKZdGonpaz4SU2mIxKwibBsxmP0pf3RjVPGqY56SOHopK
	+3KQxqCzvJ5ZE9B0S1ZHUuyanUy8EHpEQMJnFCIiqBbTLI4f7cWVtqwtcwZzaoS1s261zYtHoyx
	ua5mn3bhHFOiAMlBuN4ESY4zDtCNyBHo=
X-Received: by 2002:a05:6512:b96:b0:5c3:1984:3a33 with SMTP id
 2adb3069b0e04-5c341a355d5mr3762807e87.12.1796074469234; Mon, 30 Nov 2026
 13:34:29 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com>
In-Reply-To: <20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:34:16 +0100
X-Gmail-Original-Message-ID: <CAD++jL=__D-DUhmNOq0kotJYfG=hCdTnNCq3KsQrAAXaW6AZeg@mail.gmail.com>
X-Gm-Features: Aa3M54qu56E-ukpX87NuGYlKfuzpN3YoIQ2i9F92qgdthqJNfyeVa2E8BZchmpU
Message-ID: <CAD++jL=__D-DUhmNOq0kotJYfG=hCdTnNCq3KsQrAAXaW6AZeg@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] gpio: make gpiolib-shared more fwnode-centric
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniel Scally <djrscally@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Kees Cook <kees@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-acpi@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 1:46=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Currently the code in gpiolib-shared.c only supports OF nodes and uses a
> lot of OF-specific APIs. This series attempts to make the code more
> generic, ahead of extending support for sharing GPIOs to other types of
> firmware nodes, by defining two new fwnode operations, implementing them
> for OF nodes and using them in GPIOLIB in order to limit the OF-specific
> API usage to only a few places guarded by ifdefs.
>
> The new fwnode APIs are:
> a) property_get_names() - this closes the gap between OF nodes and
>    fwnodes: OF nodes allow users to iterate over all properties while
>    fwnodes don't advertise all properties in any way at the moment
> b) count_references() - there's currently no way of counting references
>    in an fwnode reliably: using fwnode_property_get_reference_args()
>    does not work for empty references (e.g.: phandle =3D <0>, <&foo 1 2>;=
)
>
> The first patch adds a CLASS() for string arrays. The following 6 define
> and implement new fwnode operations. The final patch generalizes the code
> in gpiolib-shared.c.
>
> Merging strategy: patches 1-8 should go through the driver core tree and
> be provided on an immutable branch to me so that I can pull it and queue
> the final 2 patches via the GPIO tree.
>
> This series depends on the series from Alejandro Colomar adding
> strprefix() as indicated in the b4 tracking.

Overall I like it but don't have time to do an in-depth review because
of the AI patch storm weather, but from a quick view all this
looks good, so FWIW:
Acked-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
