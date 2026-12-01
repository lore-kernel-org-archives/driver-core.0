Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130208;
	b=2vLrg1+1FZFRR+SkUr7vz+tfvvB3h93OwO74Ai6dCGZFOEyvLEF0x+1NN9hJeCtRTYSY
	 wX59Nk4eJmDs2DO6XCtzK5XFIuZ21ZFYrvGqoPfpOmViPHNxBT0657hErk0Golm1Afd52
	 ak5ujl2jFyHuVAWf+KzL1Zj4cYZ/DHonvN461MKV5FRFiAWMCRxEjpvHyLEFcCcgCperC
	 1L9Dg9Im+KVVRJHMcRTTvEypLgMVkx/FR2GfnDXrIXm1qktLRY0z0waJ+hfjXEpjpHjpg
	 NV1NBuXKOGHWJ2CwwprkLsWx7+hKIL0rC5T4/MCqY0RJmonZJAsZakhU+GBo981Rx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XcvNwtTt8O8bc5PiC+R/K3PgbY+pWtEqtmvQxKh0P88=;
	b=lXI/xNdoxLrWZtEEXy/IYpK/3DZuycw609CgNLmweWCezobSkXbvOMNpA0zhZCnYXpjb
	 cXA1p4FGlqrs4EzUQkvnbeQp9vkkzTvF2w8NcdKOG706RGFSZAKOPfXTmc4nc5GydUg2G
	 dEbOE3bTIxgvkVeCsesSW0IY7kYXICACSx74rATkF65k0Ziqn0cLIAboN1iKkvJmthtRE
	 O2GKKsMde7nutpKBy9XWX4aUZ+D1DWey+GW3MCfJZz3MQ2FhFgUS1s6L8fjUkwBa8KBiY
	 BIZu216cBpG8jkr7S42SRIRHdxpM7/Jyu6uQNr+aY4tMre7pvBiiUyBbM6vVVzjCTeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6DIVMR7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB6E606A31A;
	Tue,  1 Dec 2026 13:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6DIVMR7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C7B1F00893;
	Tue,  1 Dec 2026 13:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130208;
	bh=XcvNwtTt8O8bc5PiC+R/K3PgbY+pWtEqtmvQxKh0P88=;
	h=From:To:Cc:Subject:Date;
	b=V6DIVMR77si9IYwlfhhjUpLFMl0zBajHjZumhS9yqAQSvGRZxM7SlQAe0l4Mn3TFt
	 +Lone1CDrbsUUOD45uCyVtYYAkHTUT6NGEK8sb3UmLlU81bmV6GNdOUMddGNli/dIq
	 DExBm+cgf+v36btWnMlNSRXqFZ65wuFTuVsXuEQkLGMkaemUKcjb75X0rTQHUd93Ha
	 FCBCuIJIeVdau7GzRP5S6aJBhaZj9pDyvua0HCmA4QE4UmDxDjGHAEbfeGp5RNIAeS
	 Y54UU59jbqkmUBKyO4qKSlXUgEQRGqAoLeBMgpJhPPrabhvK/DMwUn8S8v3hIepIVi
	 AaZR2gGQWnTiQ==
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	tzungbi@kernel.org
Subject: [PATCH v16 0/4] drivers/base: Introduce revocable
Date: Tue,  1 Dec 2026 21:02:59 +0800
Message-ID: <20261201130303.14530-1-tzungbi@kernel.org>
X-Mailer: git-send-email 2.53.0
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

This series introduces the "revocable" mechanism, a synchronization
primitive designed to prevent Use-After-Free errors.

- Patch 1 introduces the revocable which is an implementation of ideas
  from the talk [1][2].

- Patch 2 adds KUnit test cases.

- Patch 3 transitions the UAF prevention logic within the GPIO core
  (gpiolib) to use the "revocable" mechanism.

  The existing code aims to prevent UAF issues when the underlying GPIO
  chip is removed.  The patch replaces that custom logic with the
  generic "revocable" API, which is designed to handle such lifecycle
  dependencies.  There should be no changes in behavior.

- Patch 4 transitions the reset controller framework to use the
  "revocable" mechanism.

Since v9, there are two ways to manage the resource provider handle.
- Embedded allocation: patch 3 is the user.
- Dynamic allocation: patch 4 is the user.

[1] https://lpc.events/event/17/contributions/1627/
[2] https://lpc.events/event/19/contributions/2262/
---
v16:
- Rebase onto next-20261130.

v15: https://lore.kernel.org/all/20261102161710.24076-1-tzungbi@kernel.org
- Rebase onto v7.4-rc1.
- Fix resource and kthread cleanup on error paths in KUnit tests.
- Rename revocable struct members in GPIO and reset subsystems.
- Separate patch 4 (KUnit tests for reset controller) out.

v14: https://lore.kernel.org/all/20261011121246.162759-1-tzungbi@kernel.org
- Rebase onto next-20261009.
- See changelogs in [PATCH v14 1/5] and [PATCH v14 2/5] for revocable
  API and KUnit test updates.
- Add patches 4 and 5 for the reset controller framework.

v13: https://lore.kernel.org/all/20260912123529.7951-1-tzungbi@kernel.org
- Rebase onto next-20260911.

v12: https://lore.kernel.org/all/20260908134223.13638-1-tzungbi@kernel.org
- Rebase onto next-20260907.
- Drop patch 4 and 5.

v11: https://lore.kernel.org/all/20260513091043.6766-1-tzungbi@kernel.org
- Rebase onto v7.1-rc3.
- Squash patches 4 to 7 into patch 3.  A single patch for GPIO.

v10: https://lore.kernel.org/all/20260508105448.31799-1-tzungbi@kernel.org
- Unify handling of embedded and dynamic allocation.

v9: https://lore.kernel.org/all/20260427135841.96266-1-tzungbi@kernel.org
- Rebase onto v7.1-rc1.
- Remove the selftests patch as it makes less sense to test revocable
  APIs via kselftests.
- Merge patches 7 to 11 from
  https://lore.kernel.org/all/20260213092958.864411-1-tzungbi@kernel.org
  into the series.
- Merge patch from
  https://lore.kernel.org/all/20250923075302.591026-5-tzungbi@kernel.org
- Merge patch from
  https://lore.kernel.org/all/20250912081718.3827390-6-tzungbi@kernel.org

v8: https://lore.kernel.org/all/20260213092307.858908-1-tzungbi@kernel.org
- Rework on the revocable APIs.  See changelog in [PATCH v8 1/3] for details.

v7: https://lore.kernel.org/all/20260116080235.350305-1-tzungbi@kernel.org
- Rebase onto next-20260115.

v6: https://lore.kernel.org/all/20251106152330.11733-1-tzungbi@kernel.org
- Rebase onto next-20251106.
- Separate revocable core and use cases.

v5: https://lore.kernel.org/all/20251016054204.1523139-1-tzungbi@kernel.org
- Rebase onto next-20251015.
- Add more context about the PoC.
- Support multiple revocable providers in the PoC.

v4: https://lore.kernel.org/all/20250923075302.591026-1-tzungbi@kernel.org
- Rebase onto next-20250922.
- Remove the 5th patch from v3.
- Add fops replacement PoC in 5th - 7th patches.

v3: https://lore.kernel.org/all/20250912081718.3827390-1-tzungbi@kernel.org
- Rebase onto https://lore.kernel.org/all/20250828083601.856083-1-tzungbi@kernel.org
  and next-20250912.
- The 4th patch changed accordingly.

v2: https://lore.kernel.org/all/20250820081645.847919-1-tzungbi@kernel.org
- Rename "ref_proxy" -> "revocable".
- Add test cases in Kunit and selftest.

v1: https://lore.kernel.org/all/20250814091020.1302888-1-tzungbi@kernel.org

Tzung-Bi Shih (4):
  revocable: Revocable resource management
  revocable: Add KUnit test cases
  gpio: Leverage revocable for accessing struct gpio_chip
  reset: Leverage revocable for accessing struct reset_controller_dev

 .../driver-api/driver-model/index.rst         |   1 +
 .../driver-api/driver-model/revocable.rst     | 440 +++++++++++++
 MAINTAINERS                                   |  11 +
 drivers/base/Makefile                         |   2 +-
 drivers/base/revocable.c                      | 305 +++++++++
 drivers/base/test/Kconfig                     |   5 +
 drivers/base/test/Makefile                    |   2 +
 drivers/base/test/revocable-test.c            | 607 ++++++++++++++++++
 drivers/gpio/gpiolib-cdev.c                   |  70 +-
 drivers/gpio/gpiolib-sysfs.c                  |  32 +-
 drivers/gpio/gpiolib.c                        | 268 ++++----
 drivers/gpio/gpiolib.h                        |  29 +-
 drivers/reset/core.c                          | 119 ++--
 include/linux/reset-controller.h              |   3 +
 include/linux/revocable.h                     | 220 +++++++
 15 files changed, 1789 insertions(+), 325 deletions(-)
 create mode 100644 Documentation/driver-api/driver-model/revocable.rst
 create mode 100644 drivers/base/revocable.c
 create mode 100644 drivers/base/test/revocable-test.c
 create mode 100644 include/linux/revocable.h

-- 
2.53.0

