Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873847;
	b=Ztnlu5jgbMoeEWgeNf99/MSI808wm8GhsxfpwBknkcLD1V6awoS/w8pLlEd8Sx+Msz6f
	 0us4OoZCPM5eaR+aNih6NeWl/zaMnZiS18qqksn2qe0PB+mGtySUXZGWQ029k3Hmvx/bc
	 oJL0duVb/RARoA3BZC84G8CxaPrt3QBADn3BHDgVRPOxCcfcMSrMlVDL5YcwOUWXbrLw/
	 W7zltI/SMhvYjtx4lVVgK/uP721fkuLWY4b6PohF0FisCwpap6i/gMzVxapiyp+g86FJE
	 EnQvTuXHb8lQ6edwH0H14PetdDXRTOeKHr+GM5J+KxNcakPU5C23ZoWdqnbOeDRoCnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
	b=zEtlpGassyA0WITqNBpCS70/vhKxbd76DtQsZGG8WYpQZ9E8pQ9NSHRo6S8/mhE26+YZ
	 3JTUR4TAiB+0zyKxDUZ4tiV8fGDiCcX85pkQdscNmEayYxyxr7IeS4EnEIp7pdjVsq1kh
	 suvCBkINnSJ0/n2a1yX4ALMnQj9oR2qo9rhiBX6NGFIxVeiAhDVx8Oas3abheC5dgITrC
	 SFU+6L7q03/CKi0PgmZn2TumY5BK3OiGVmRNIOUdB9t0q1WcK7qdRTWPw8qDqEiYXdXOS
	 MucvBMgPiBnrH5pvQnXJba/V51iUGNulof8Fa5XrBcWwznF7gISE24VfnY3nzHfigMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td9keBSl;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079B260C046F
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 17:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079B260C046F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td9keBSl
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2037342a12.0
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 09:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873845; x=1798478645; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=Td9keBSlX9Z6+rJLl+JDec1A/SpFMhQJqfFvOkKzwoAQyHOXVfc/9UYyZhPAF3xgS/
         h+uJe8FKNj9Eg+xDy3rHrsRwYlcMC61QbyoX4hPZ58g1qrbNHYdOxwX6YtAHUr6BKwzQ
         ik+I8oUJqh7qyYCKUM8QuwV7MSI0yiq6S4tjZp/iX985k+bghJdVRHEmVxLyu+P55NWb
         uiCYHY4x1yeVJqyn+Ur0z8fMPHCZOWm//QGeBFBYw+24jV5PJHdbDPYQ+JTu+UEXSDLR
         XPA8oWc++S3nIol9cCDt2cM2kgd0RggjdMrY5P6wxEzJqC2RJrhpaJ4X9/21PJrEWrfp
         Cqug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873845; x=1798478645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=Jnr4oY+XwjMKHDcIhgFIgjke7lKTXWyEdoE6M3j2BzOjvsVQccNiHpoDWh4bJ+hPWQ
         a/rUiwcnNSpdmORVXjNLc04nLb252d0PUA+dGExbcVyzmI6tl2tXnJGc7tnyz6m5GZ4Z
         gZCTX+bSJhbDNp78V6maCRF1VOiQEpfeoVCb/BMK+gH3WqPI0ms+DbSFGviLV8cxmW+n
         xfDRhW5GElD7x2K+Z23WN/EIBK6xCHejNpxFM347ic3wpT2e1k3+UZFWN+l3ZFd3H+kN
         U9+DodTW8vbfX32b0zQNXYO1v/p0j0yEBuME5RV+TFIp17VTB0rosQ2PLU5nPStz7aif
         yQog==
X-Forwarded-Encrypted: i=1; AL+hErFONGASiM4j0TxGC9espHbJVi3pTZkjkXvJxeYicfm5Efc62N/iyPvfNXy9zkPNkivnl6Mc8oi+yB+s/A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxoLyZAaVSwBZLR5QwcBjp1BSPMIbmmj0hHmjhHTjd/AWI41Uu
	Qt/iLYihnlnl4lhppZLR8nJ3iPmi0+ZOaXXfMcH3ZzI78Kysj0iUoT2e
X-Gm-Gg: AZFdTZd0J5hGSkv3ELeffqNNBHL2pT/grOEAlPeerzuBac2GlioeEdp163HyCqQyRtJ
	nl9pcjI+lhgsdEOxt/sf5c7uPTInYQpv9gqlCgutIZyqvIP2Uonwwg2Y+2HVy7tPV/hM1IQ0jhu
	MVZpRJodaYY9OTntjBIdzaEUycDVCta44xVW4/+/+2QRDBEA8JHdnZ9bC6s+/UdsDJH3aE013nC
	1Qa2yQG973kWmhX0x3ZEhrFB4bwOPY+ngd8iXSoywCgl7+Bw6Rt+wc4RfnZZ8DlI9JuohlaMU52
	NmxqlOgJXKIY7wBnVYsM4HCNdlyNQu6Gsjy8kr9V3HNGfUmBFyluK2UFR8ADcaELVKWD5dgD5Z5
	n8eZnFdYCcZBfhF7qPm+VFtPNBzIAzZ5IYZmKaMPbr+Y0slw5eAl2eacpY348cR4FNWlcENBs19
	TmO6Ppg2R/3AirKDZHeo5EEos5QLlM9n92yu/BeREGrpApIC8+SQX0p2yUeVAOFpAWH2CZvL/yV
	4s51/IHCkJqsyPlwq/WjqQa8fvyHU9aaiGd6oQCTtFxLoj5zieAkVbmruQ74+noR46f8+lgWSWz
	MrnOLKpvUi6XHgjZHjGQP0VdPHOzckV34JlIQvmRGZSDuVuEkQgJRM394VC6b2wZ2wp1UHZPjEA
	yicOXvJZ4HbiidV0=
X-Received: by 2002:a05:6a20:3d0d:b0:423:25d:dc3e with SMTP id adf61e73a8af0-42cb808086dmr7529092637.71.1797873845213;
        Mon, 21 Dec 2026 09:24:05 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.23.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:04 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 0/4] iio: position: add Rust driver for ams AS5600
Date: Tue, 22 Dec 2026 00:23:53 +0700
Message-ID: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
position sensor. It also adds fallible I/O, SMBus access, and the IIO
abstractions needed by the driver. The driver exposes raw angle and scale
through IIO sysfs.

The internal I2C register interface remains an interim approach while Rust
regmap abstractions are unavailable. Following the RFC v7 discussion [1],
the long-term plan is to migrate drivers like this to regmap to avoid
duplication, using this internal interface only until Rust regmap support
lands. Feedback from I2C and Rust maintainers on this approach is still
welcome.

Thanks to Andy Shevchenko for the v8 review feedback, Joshua Crofts for
the MAINTAINERS suggestion, Igor Korotin for reviewing Patch 2, and
Markus Probst and Bruce Robertson for testing Patches 1 and 2.

[1] https://lore.kernel.org/all/20261128235858.39e8e5f6@jic23-hlaptop/

---

Previous version:

  v8: https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/

Changes since RFC v8:

- Patch 1/4: Add Tested-by: tags from Markus Probst and Bruce Robertson.
- Patch 2/4: Add Reviewed-by: from Igor Korotin and Tested-by: tags from
  Markus Probst and Bruce Robertson.
- Patch 3/4: Gate `pub mod iio;` on `#[cfg(CONFIG_IIO)]` to support
  modular IIO builds, drop the redundant `<linux/iio/types.h>` include
  from `bindings_helper.h`, and add `rust/helpers/iio.c` wrapping
  `iio_priv()` under `IS_ENABLED(CONFIG_IIO)` instead of accessing
  `priv_` directly.
- Patch 3/4: Add `IIO RUST SUPPORT` and update `IIO SUBSYSTEM AND
  DRIVERS` in MAINTAINERS, make `IIO_VAL_*` constants private, derive
  traits on `IioVal`, and document its fractional value ranges.
- Patch 4/4: Drop `IIO=y` from Kconfig, align the driver descriptions,
  derive the angle mask and scale from sensor resolution and nano-scale
  PI, use `pin_init::zeroed()`, and add `drivers/iio/*/*.rs` to
  MAINTAINERS.
- All patches: Drop unreferred Link: tags from commit messages.

Testing:

Clippy and debug builds (`CONFIG_RUST_DEBUG_ASSERTIONS`) passed without
warnings on ARMv7 (`IIO=m`, `AS5600=m`).

Runtime testing was performed on a BeagleBone Black with an AS5600 on
i2c-2 at 0x36:
- Raw angle (including magnet rotation) and scale reads via sysfs, and
  ENODATA when the magnet-detected bit is clear.
- I2C bus disconnect returning -EREMOTEIO and recovering on
  reconnect, plus clean module removal while in bus error state.
- 10 concurrent readers, 20 unbind/rebind cycles with concurrent reads,
  50 rapid unbind/rebind cycles, and 50 module load/unload cycles.
- Module removal during active reads and with an open sysfs file
  descriptor, and writes to read-only angle/scale attributes rejected.
- KFENCE, UBSAN, lockdep, and kmemleak reported no issues (KASAN was
  disabled because 32-bit ARM selects `HAVE_RUST` only when `!KASAN`).

Muchamad Coirul Anwar (4):
  rust: io: add FallibleIoCapable
  i2c: rust: implement SMBus access via IoBackend
  rust: add minimal IIO subsystem abstractions
  iio: position: add Rust driver for ams AS5600

 MAINTAINERS                     |   9 +
 drivers/iio/position/Kconfig    |  11 +
 drivers/iio/position/Makefile   |   1 +
 drivers/iio/position/as5600.rs  | 201 ++++++++++++
 include/linux/iio/iio.h         |   6 +-
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/iio.c              |  12 +
 rust/kernel/bits.rs             |  29 ++
 rust/kernel/i2c.rs              | 243 ++++++++++++++-
 rust/kernel/iio.rs              | 522 ++++++++++++++++++++++++++++++++
 rust/kernel/io.rs               |  62 ++--
 rust/kernel/lib.rs              |   2 +
 13 files changed, 1080 insertions(+), 20 deletions(-)
 create mode 100644 drivers/iio/position/as5600.rs
 create mode 100644 rust/helpers/iio.c
 create mode 100644 rust/kernel/iio.rs


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

