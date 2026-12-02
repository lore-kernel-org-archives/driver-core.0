Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227983;
	b=DXK4PMNen3M6VR1uLyhesHbPpkjgl+MkPPWoX0BsU6CSSewxzA35ejSLdd98VLZpRxvn
	 tOaJDlLSd41BFvGQIX6W0wcymcY8FBl9KO4P2VxfPE9ACVlSl3M5wfzhGoqHIiNkkRNtT
	 1AQUYdM+GB1XwrjBcYu3MEiRqf8YQybrc8TKi52XLDdwPESgtlRFglzeqEM2xZivlke6+
	 dSHSdFUQezNMngj0unC6a8SCpIhq+u3LHUFZrf1EbjH7T+DWa79Aw6wvYcsCCJ+Yu2mTF
	 D6nthxmbDRzNdCK3OgniH+VI/ardgVpcETmCEUFS+D7Xst64pkNLPhq28x8y8jpVJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227983;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yFGWXaip6GZuWy+kGjqWDcStKzv6O0/UtW1EEXAkXCw=;
	b=XKI03MmksTFs+TmGbia1bt6n5ItbcsD9D3cVDxuyw3gcl/gLx5eV6cme4H7QpySI/Lt1
	 thTh2Yx+9fjVPBDqY2U0mHuJdr+J+FxT7C8YE8AxN7zPudys+4AuwU+zic0Cs2q/+mnKv
	 dkkv4tz//HJrLt3V9fKZLdjKEQ45fllXZHS6QIeLKh4wDss1hvO5GnGDaO/Ao9qxWG5Kt
	 zaMVT1579SzsYRwwL4TtC589bQes8rbuCFu6VCkPpvoeLM2Tbv99OySWywxxqB6UE+h31
	 GZx54nyh6tHKhG4knKE6zV6oivEcujfdfVo6kZggBO2LnUsj1V00d2r2zED79CsS17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFtxf70+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52450606A31A;
	Wed,  2 Dec 2026 16:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFtxf70+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E191F00893;
	Wed,  2 Dec 2026 16:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227983;
	bh=yFGWXaip6GZuWy+kGjqWDcStKzv6O0/UtW1EEXAkXCw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NFtxf70+1u9YVsHosXVRazrszZYN29Z/5nzu52HrCL+KGPR5OvNG5yZUuV/yft47v
	 xhnflUb5U/SSBMH5NsapWIiY12b13/zVaRyDNVpsRZjuYq4OMDG8X+5IakEii/+755
	 VEO14COXJ1h8JVa0e46wElpCIsix/7snyiaNvmsgdUbQUnhngxtCB2EBMR3pMg8aVh
	 wv26U2AQLJ9bNCfBJ+0w/i4RV8FwhRd1ca83GP8g7h4pSTws0cbWjBHgSDVU10up2e
	 LsbFiDAjK1YUbwtfc8qP5dpj6tfsronFQlLbNeEgEi+yS293e9dkgkyq6W541N6d+I
	 V/8aUj9N/gHrg==
From: Mark Brown <broonie@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
 Xu Yilun <yilun.xu@intel.com>
In-Reply-To: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
References: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
Subject: Re: [PATCH 0/2] regmap: Fix bus context frees on init failure
Message-Id: <179621933584.5852.2487652292778452534.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:48:55 +0000
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pj/gR0R1E7/CY2rHYNlS3li4SZd/mwrxggVe4IVUSUY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFnLs6Lcwrd+21nL5Ewe39gr0pVqstGAVdJy+6pNkRa
 N+s0WHQUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIlc38XIsOD6HU+RE04XVEw2
 b0vYUmo8V1yFs9XuG3+4/bVta5x7zzH8FZ5b6ljR1zynXnYfj+Esdm+Gkn0Fjl21Rc99OncsUEz
 iAQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 20:21:20 +0000, Arun Iyengar wrote:
> regmap: Fix bus context frees on init failure
> 
> Since b1ef855c6260, a failing __devm_regmap_init() can free the bus
> context, so spi-avmm and sch56xx free it twice. Patch 1 restores the
> old behaviour. Patch 2 fixes the mmio context leak on init failure.
> 
> Tested with failslab on an Orange Pi 5 (devm mmio regmap): kmemleak
> finds the mmio leak, and with patch 2 alone KASAN reports the double
> free. With both patches, no reports. spi-avmm and sch56xx were not run.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git for-7.5

Thanks!

[1/2] regmap: Don't free the bus context when devm init fails
      https://git.kernel.org/broonie/regmap/c/e648012fd321
[2/2] regmap: mmio: Free the context if regmap init fails
      https://git.kernel.org/broonie/regmap/c/a0ca2536454a

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

