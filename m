Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795892787;
	b=qk7NMlMvL/pFQAupZU6aUO6CPZTv114AS96UO3PKlz9g56K5Iq47MrbAHLHKWcu0kFNL
	 e0JQn0LKryd/Kqi2/A4IVbrvu48v78uHBwEZVsW71d8mQpZt6zu2SWWyX4Q03U3ytjpp2
	 b/Tae7IRBOUePcrxvM/rf2VUS6jGx1Qb+gLcR5D4WJommotvn0iWQ1Tt+VtyCnGFsSjX9
	 sGjsImg/pXy9Xja+Vk/hjCuM1usSfYPOVyjENT/QVIPYr5dWu5DuvIybvpktarEizFPL8
	 dImcIA34vgWAb/R6PiG1iMbzmS+bkS27emRGOdrS/yD3UyTk4v1DzCuqqFE+UINcJzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892787;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5B30eRt4TrWfMxkEykZnzoaMPZ8pGeMQhfgD/je9Fbw=;
	b=HX9PPUM3lP6cagb6G8ZSryv5fkgFNZyNBpaQ2P8sjm4f8g8r9lHc17IKm9LObs/tNZKm
	 nNKhF5cD8vvxl5qM4++bI33HCOovUQPIOpFadLXP8t46LWoT329n7+xywtENJ/EB70iG/
	 3RQhRz9rwdrYVb6XAt3RjH3DXjLNgKeIvMJp1TpI5nBFJ83Nx1PHu0vIRnm9I88f9hNJZ
	 tGvB9Qn5Hnq6dz5eUjjbDm7mo1DXsEGumf0KXgIcmjarEFJntTD3HzM5PR4oRFQVcajoG
	 UrrSr5FlmXlcVKc/seRZJZofRAIJXivcpkZncWqTCslzwu6RualyG0OAirSduHwjBJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBNwv6+z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DD6606A31C;
	Sat, 28 Nov 2026 19:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBNwv6+z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795892787;
	b=GKiptmS32qqQSZS3appLY9dE6PU4/zrPyJP2I/0UHbdJM78H2C629Obou0yiBL4oo6bg
	 clGxw4vHGkR1DULzm9Jmmx2mK2XGM7griY3KnKvzctd0py9oQGUq2hRby4RWOAQgqM75Z
	 AdkBd+i+yG6jik8HJ8CiDGvGXCCvqzz9v5Q40zNRxfwanY/EtIR+1xZiSYMiRCMnn4UE2
	 jxThlVJ4B82STLFDG+kOjglO3FsNewfRujpALDzxwjER7xL0St7XhR9uQNslvgYhdExDL
	 C+SJASNCqqq84AVGkQNGVm2As8paXd/KDAUcOTGV13zP9bBCmcJoZ2BiyaHmXXlG2nA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795892787;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5B30eRt4TrWfMxkEykZnzoaMPZ8pGeMQhfgD/je9Fbw=;
	b=a+IBbi03WelGBltr9qQSpBf9MyHlESUuIdcP1fqA/iXOUktFkucpxYg7ptH5kk+z6JCA
	 rll09harTcG3kASAWE4+NdQNZSf2kPh4ye29JoDNUVEzA6xq4vnhEkzeNmq3TcTZZkKKu
	 C4DB0oH2cfT0alkJCIlsNTGyaBwuehH6GGkwZjWaARFzv+EBujGWmBeJaH5nE5mMbat/V
	 rRAZscjetaDzQE9uVyXen7hJEwYpaKCPsi7N9uO3PdXCmCAAGW5XsTg2oC0ey6o4L6cnR
	 aw1YLUxmegmSnc0cKjPi04S8K4B1V+iHED6jSiVh2Ovylb7N/L3iUoUp3boXUUv460g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D3291F00893;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892787;
	bh=5B30eRt4TrWfMxkEykZnzoaMPZ8pGeMQhfgD/je9Fbw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RBNwv6+zoTKKCxZ98ZnpPHCO9nvXgbS0Wia+tmhLiSDjgnw8hZ1k50wL9VITXyU9y
	 b/KtiMX4hwPYyqjLtJus7qGtFRddywgmLUv44IjLFwhtHVPUE3BuJR64H0DRgS0ceo
	 WZcAeZ2+5bSAxFmS0fNrlX7tO4Y6vJuJcpnP9nLW4ecNncVTCph2vUKYXGwN7NtuKd
	 +xE6O2/Nc5zQAbE7dhGdjvu5E8U3RAA+Ra+sO8AHYTINreYYfBtMcANgwcFczGozgE
	 xLCH33urnCLGnslbrHpWfy2PPPWzdoG5txe88cuJ/v3lR7xgowyDSd0wYe2fudjY+5
	 jx70EYon49hoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AFE04E1E1;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] mfd: syscon: Give each syscon its own lockdep class
Date: Sat, 28 Nov 2026 19:06:23 +0000
Message-Id: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WOyw6CMBBFf8V0bU1bpFRX/odxUdoBqkCxBSIh/
 LsFSXwtz+See2dEHpwBj46bETnojTe2DhBtN0gVss4BGx0YMcI4pTTGfvDK1ri06qahwZpGUZb
 GQrEUUJAaB5l5LIXny4t9l15BtXPLmnBw78JS+44VxrfWDcsbPZ2v6yIjv4s9xRRL0ElykITsU
 3HKK2nKnbIVmqt69qmzP50FXXBBYi65FORLn6bpCaP+AtoSAQAA
X-Change-ID: 20261115-syscon-lockdep-d133fb58c2be
To: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795892783; l=1735;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=cl55l6BlQAsqIoctvHm7U067i4K1Kn6CwQBaA/ujpbU=;
 b=YJAEuAskfeK/igBCqgZCgGezinvd+vqT1fL3VIz7edvNs7BPB0tK2J05vKyv7cwbwGIlhaRoo
 Ax/XMfFYjjdDnUfJ9m0aX7xzijUCGH3MKE8fczpzAode8DiXLtBCB1m
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

All syscon regmaps share one lockdep class, so on RK3588 lockdep reports
a false circular dependency and turns itself off. Patch 1 adds an
optional lockdep key to regmap_config, patch 2 gives each syscon one.

Patch 2 needs patch 1, so both could go through regmap with Lee's ack,
or through mfd with Mark's. Based on regmap for-next; patch 2 also
merges cleanly with for-mfd-next.

Tested on an Orange Pi 5 (RK3588S) with a 7.3 based kernel that has
out-of-tree DisplayPort patches, lockdep and KASAN on. Without the series
lockdep reports the cycle during boot. With it there is no report and
lockdep stays on.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v3:
- Move the fix into regmap: new regmap_config.lock_key; syscon passes a
  per-syscon key and drops its own lock (Lee).
- Drop the prerequisite, it is in for-mfd-next.
- Link to v2: https://patch.msgid.link/20261122-syscon-lockdep-v2-1-868056a6a808@gmail.com

Changes in v2:
- __acquires/__releases: name the argument, not a local (Sashiko).
- Link to v1: https://patch.msgid.link/20261120-syscon-lockdep-v1-1-aed779a004b8@gmail.com

---
Arun Iyengar (2):
      regmap: Add an optional lockdep class to struct regmap_config
      mfd: syscon: Give each syscon its own lockdep class

 drivers/base/regmap/regmap.c | 3 +++
 drivers/mfd/syscon.c         | 6 ++++++
 include/linux/regmap.h       | 3 +++
 3 files changed, 12 insertions(+)
---
base-commit: 222b61e9c570dac6c7a786d039e4c226624b426d
change-id: 20261115-syscon-lockdep-d133fb58c2be

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


