Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761664;
	b=YtFathQqyKrHH5L3BaIUhrGsCNY+AzUZ0Kc4/Ho9utHOQ1CfwwocmRQaCc18TWj/2yq8
	 VVToNEN9i7VfpRmMLH/KeFHQbezd67wKdOsjiXeutfuTapN+IyDcSG+eB3zh/e4HeXCiw
	 bBGCPdLRQAiaMvdjF9Fl4p2IXYgKd9AOSn/Tz7Rd7ddYQV2Z7zviY1gTe4Cp8oUYpqokd
	 EGguthRby0Tnjh+mhzqadPAZ8VlDf47IV4SLmB8TSJb3ey5tjewQG2jyI0UlK1bulKuS4
	 W5K4U4DJem29rLeVv4Kf82iJBJnVUEYN+VqQNshK69TCB6LRZp+w9YpvJ96tMhFfeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V9j2FGj85cLtvHmtINDhaPU9g+99qiBUnWEgvkHTOwY=;
	b=nsWbwl02j1xdC+0T3SCEg7iZUTqQATDFBehUJf6C5l1eBig3sGNU8MuzNLa1Nk87aYIB
	 wdgXMD7L49T8mGr9NsfVaLNTzKINMs3iItkTMLf5TDQOy//pbXVxquQCt/Q+rqEidoGtA
	 IsppnGatnFH8q/aEYjuD2f3LgBsRm35ZGMM95AZhog3JbYInB/EMDfCVdX1dEWwRn6ANC
	 u1bbarFazio/P7Ukp724I8rF93EvzSmQZ18LdhbuvSDRbF6ZJ47Oxzb+vTUU3Qs1v9iKd
	 m5hISE0xlFwJ00arcinqdNsmVmNarFfBqi/HNeVPL4izcimDlqZ3EoE7Tsu8ZlC8l2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YV0KWaOy;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2043B606A31A
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2043B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YV0KWaOy
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso11784725ad.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761662; x=1798366462; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9j2FGj85cLtvHmtINDhaPU9g+99qiBUnWEgvkHTOwY=;
        b=YV0KWaOykV55+kxfHUM1Ko5iT3Uati+NgRymKbk5M80VZv0+rKGhH2Kw3sMy9CeL5W
         OJcrvfTjKychve5ptwHhoeoBofCz8pFwqnRVRP/YozNzTOZqarYaHnGO5nR/ktTu+DLA
         9CFZtMsogqIe5+Wi4tDILws8Tv4/y6kr3IXNu48RnSDHYt3pgZak6RGNZZo2+Dvlycj3
         jwruFIT75L+hU7Dncyl6Rh2XrcYrvgTBbUD10vb2AKTxeK38JSuNxr1iWdUC+NKWiGzx
         nIPx8GUBRpHhwXs6hyDLMuFY1ztUOHr6U6sanD5FChluokt8d4FvF64ouicCacjz9mbk
         3t6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761662; x=1798366462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9j2FGj85cLtvHmtINDhaPU9g+99qiBUnWEgvkHTOwY=;
        b=ah09NBSpEWqe0SrDs1mH1EKG0IVqUJAKrXvvyksTcIacXSc8Qb7j4FEjyEewYiLl6X
         2s4yQBuGDVHELlOGcaUYma8XvSmslOh+zoHneQjBuv93YIbEmuoamxd5pk/5vU3/08w5
         JDhqGI1Q+hjbp5fe0h0DlqT22YaN3Ox20nK1kOHPp4nAkCrFeJUjWD66dPMEUm+EROtB
         0Z6rJlJ7GiZbNJiITBTqAdWnnfsgtgdrJA9bxp4kfxOW+zsBUizdF2p0U3RVJNoTtmhj
         tJ/1A+LSWmDX19Bp6cs76OPk7xs5rBusM8boq8Ou1MGHop05IFQ9yrx/qmRcgmrq7/+n
         rUcw==
X-Forwarded-Encrypted: i=1; AL+hErHuqAHuEBCpSO3IbMhXBJgO0jk55TLc162E8N5WhJhAPdLDkLNRp+26wLyF0REAcfPGmMyOpe8Lvt8UHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHYqKqTwGTqE0qPSoXVE9g4/ztHHb/9oASoqx/RE2daIbJqTNS5
	o6Xk7x9nYyiHD3QsQZccMqwJtLT8vi4/6ysfP/Ka8pTCXfn4a3HJWBC+
X-Gm-Gg: AZFdTZddWHfaZiK9g/lgPu8efKxz6ZE8pMX1ktgl4dCVAYhlxhtxRNvjAz7yYq91d2/
	pjzJ15+Qzr0eQcI1cssVPuKRMjzHRd956hs+Dsm0Gj2X9iQpGNjSw84zR6Y17EJwHaOpXZkOu11
	2v7dsZJdA+hOW0vGGkI5L/AeiS6mkYPR2kdU6IJDIJHM9PgCPoMIVtBtIlpFvcWETC5JdP7h+7g
	SamQCT4OnUD+McKXVwYgObc8QK5+cr7eD4ED5iIYoGy3CDEkF6lDJOQFYnz+p0kMGgbM0rrenDy
	3tweQQp32XgNWTBeNtNAi5EAgdYNC7U/f3I89uMecwaML5Mrdb43UvM5/Zr3sut7dx2OSLvwDZw
	EGcByQya5OysqDgLNlfs7XWwfnp7BUejNpaBZ1zWFcX45YvYNKoWNOJL4xeq1q1q79EalcYuVBx
	wT7p53rIFt8XkLN9yFO/a9zwn/ptx/2lRCX+4gzRMQPAJ57KY34ZOgLD/gdfhYxSh+222X9PC/p
	opr4ztJEvwOg3UgXL5xNAsdqvQGHX/50XLS3tNkW0yKh9cv9QJBcoOQaMOxksQ5gDvl4VUfAlDH
	yhiQH8J/7SYikkZdbPSKnttoq82jc+HQTIMjEGmcLW4LNsoI8BChlA==
X-Received: by 2002:a17:903:1b67:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f58cfc4944mr31672685ad.60.1797761662211;
        Sun, 20 Dec 2026 02:14:22 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:21 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via gpiolib
Date: Sun, 20 Dec 2026 18:14:01 +0800
Message-ID: <20261220101410.70485-1-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series moves fwnode GPIO reference parsing and translation for
reset-gpios into gpiolib and adds explicit bank ID support for
multi-bank controllers sharing a single firmware node:

- Patch 1 updates software_node_get_reference_args() to return the
  stored ref->nargs when nargs_prop is NULL and nargs is 0, with a
  KUnit check in property-entry-test.c.
- Patch 2 adds bank_id and has_bank_id to struct gpio_chip and struct
  gpio_device, exports gpio_device_get_bank_id(), and adds internal
  gpio_device_find_by_fwnode_and_bank().
- Patch 3 sets the bank ID in multi-bank controllers sharing one
  fwnode, uses it directly in of_gpio_threecell_xlate(),
  of_gpiochip_add_pin_range(), of_gpiochip_add(), and
  gpiochip_irq_select(), and removes of_node_instance_match.
- Patch 4 adds PROPERTY_ENTRY_GPIO_BANK() and teaches gpiolib-swnode
  to parse 2-cell and 3-cell references while preserving 0-arg
  swnode_gpio_undefined references.
- Patch 5 adds gpio_device_find_by_reference() for OF and software
  nodes.
- Patch 6 updates gpio_shared_dev_is_reset_gpio() to resolve the
  reset-gpio software node via gpio_device_find_by_reference() and
  match the resolved gpio_device and offset against entry->offset.
- Patch 7 makes reset-gpio read fwnode_reset_n_cells from
  platform_data and return 0 from reset_gpio_fwnode_xlate().
- Patch 8 converts __reset_add_reset_gpio_device() to use
  gpio_device_find_by_reference() and encode a 3-cell software-node
  reference when gpio_device_get_bank_id() returns a bank ID.
- Patch 9 adds KUnit tests in drivers/gpio/gpiolib-kunit.c covering
  3-cell bank lookup, multi-bank deferral, and
  gpio_device_find_by_reference().

Changes since v3:
- Rebased onto gpio/for-next (7744d7b5ca3e).
- Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
  gpio_device plus 3-cell software-node references as suggested by
  Dmitry Torokhov (Patches 1 to 4).
- Avoided premature fwnode->secondary fallback in
  swnode_gpio_get_reference() by invoking fwnode_call_int_op()
  directly, and guarded of_gpio_flags_quirks() with if (lflags) in
  of_gpio_device_find_by_reference().
- Updated gpio_shared_dev_is_reset_gpio() to use
  gpio_device_find_by_reference() so both 2-cell and 3-cell reset-gpio
  software nodes are handled.
- Expanded KUnit tests for 3-cell bank references, deferral on
  unregistered banks, primary deferral with secondary fwnode, and
  invalid nargs.

Changes since v2:
- Replaced gpio_device_find_by_fwnode_args() with
  gpio_device_find_by_reference(fwnode, propname, args, offset,
  lflags).
- Reused of_find_gpio_device_by_xlate() and of_xlate_offset_flags()
  in gpiolib-of.c.
- Simplified reset_gpio_fwnode_xlate() to return 0 directly.
- Added KUnit tests.

Changes since v1:
- Moved specifier translation from drivers/reset/core.c into gpiolib.
- Added support for non-2-cell devicetree GPIO bindings, multi-bank
  single-fwnode controllers, and OF flag conversion.
- Updated gpiolib-shared reset-gpio matching to use entry->offset.
- Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.

Verified with KUnit (drivers/gpio/.kunitconfig with
CONFIG_DRIVER_PE_KUNIT_TEST=y: 30 passed, 1 skipped due to
CONFIG_OF=n) and W=1 -Werror builds for arm64 with COMPILE_TEST,
x86_64 with CONFIG_OF=n, and x86_64 with CONFIG_GPIOLIB=n.

Pufan Jin (9):
  software node: return stored argument count when nargs is 0
  gpiolib: add explicit bank ID to gpio_chip and gpio_device
  gpio: use explicit bank ID in multi-bank controllers
  gpiolib: swnode: support 3-cell bank references
  gpiolib: add gpio_device_find_by_reference()
  gpiolib: shared: match reset-gpio against translated entry offset
  reset: gpio: derive fwnode_reset_n_cells from platform data
  reset: core: use gpio_device_find_by_reference() for reset-gpios
  gpiolib: kunit: add tests for bank references and
    gpio_device_find_by_reference()

 drivers/base/swnode.c                   |   2 +
 drivers/base/test/property-entry-test.c |   9 +
 drivers/gpio/gpio-brcmstb.c             |   1 +
 drivers/gpio/gpio-lpc32xx.c             |   1 +
 drivers/gpio/gpio-mt7621.c              |   1 +
 drivers/gpio/gpio-spacemit-k1.c         |  13 +-
 drivers/gpio/gpiolib-kunit.c            | 476 ++++++++++++++++++++++++
 drivers/gpio/gpiolib-of.c               |  99 ++++-
 drivers/gpio/gpiolib-of.h               |  20 +-
 drivers/gpio/gpiolib-shared.c           |  74 +---
 drivers/gpio/gpiolib-swnode.c           |  95 ++++-
 drivers/gpio/gpiolib-swnode.h           |   8 +
 drivers/gpio/gpiolib.c                  | 133 ++++++-
 drivers/gpio/gpiolib.h                  |   7 +
 drivers/reset/core.c                    |  75 ++--
 drivers/reset/reset-gpio.c              |   6 +-
 include/linux/gpio/driver.h             |  44 ++-
 include/linux/gpio/property.h           |   3 +
 18 files changed, 898 insertions(+), 169 deletions(-)


base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
-- 
2.56.1

