Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795892790;
	b=Txppwv4bd552XNrZZLqWzJJNPQo2Vi0lLCnvhtkPljTd7WLC5OesAYWWG6GVgPl5IiSZ
	 JxhB6e3s7l7u9hnRsV9fWRN6dXJG6uoB46pOEaKj1q2XrAxyLdPo48Z1by3E9bcscQbMl
	 KF/P8/75q215m4WjnkC3J5idwx54Biu12FQO1OtQ3lJ9soNRrYXbXiyNzEZItVCET698u
	 iXo4FypUXzvjyoDosaD8sqH3mCAIglVNqgu2uKUUxb03/pOdXpTnfKq0jJm9W7koIpGfG
	 n2fDYll6LkTp+x0cIiAqCKRQ1YAt208trpGqgJXujINObZc/LqF9gmGkZnTCm6MLrlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R6k9Oo9oWKMF46EX0MmicIeEhBeVOXJuUOg/2tODRKc=;
	b=mNkNIa0vfUE9FbRFdz8BkU2rMggph7MQgDYW1BL4gjNub617kbxhP1mtmBKKzrkRxwjf
	 NVbOEZxvW9iRnf1z7nQYFbK5Z5+0sc0Ak5NwBCoI4QZU7vZSH1vZ7+aMjLAAGeCopEenT
	 fMxcZSjygkWimVnVe1Yw3C7aOpzfZSh7Uug5xR5ZD51UVPn7xFweWP9Rss/zQq54AfQpJ
	 zqLX9Vt+D7pRYXDzIod8Jg4V6awE/1nmp+PYGr0kd17h9bSTnD8W50mIysuTVhQ1wLshr
	 0bYH/8klGzGy12p+A55dV35tBvJhmNewMLXEXex2X9gmcXw3vZoNQLleyaZzKbn+vBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwRE+3mj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEC5606A31C;
	Sat, 28 Nov 2026 19:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwRE+3mj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795892790;
	b=bUyV1rQswH6fcrgNfYWoKYPNtSGvV691uYqpthEJuzVFjpsceP5I0vrdxGmG7fLxmVfp
	 8x6KarWj++49as7/4SGsf8nTC/Ektw53LzzeKv3+1Rnm2alhqsM02+l8vtA1qF2f6mt7z
	 TBaIJapdYCtKHbJ3GGe7m/LQwo9S5E/IKaXhZ20i6OEl2P4RCPf4SAll0W+J6HjDhAdYF
	 pGOoocWN2m8dTWuxB2h5Kpm7KJozbKJpyWA6mbJf153oHze1W91SHmvLNOzp7YiITBH9G
	 7WFdntsw9EqfMU1Vq9EyfSWeLoKrfw9TVIiE07GIFgkhc/tEzz1HDh5bAI08GhRd3jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795892790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R6k9Oo9oWKMF46EX0MmicIeEhBeVOXJuUOg/2tODRKc=;
	b=C8VjQhaWufH+ne6OzuSAxKYfFbkeWs/IiAzJBfNeciNz29oImjS5yOmihbqlzl1wFkS7
	 UL0+kfITQyohbRhowFcRxvNi4uJzSCPhhdPGYv6twwEAeM4g6wHq2fazB1N73lo0fwyA0
	 GtlqMjUv9hHMNw7pp4UtcFX2q8/S9PMp7EplDZYiCImGFBLU3V3WnRboPMouHPZc/c43D
	 C33GMkfYGhSSaluiAgR+Z05Achd8lzmf5f66qaXwe0TSAnu7E1XNnjTfxqRlb/08R8vsv
	 MVyj88kHDiGJbmnkbzalRbIn2yfzMx7vu29+/PvJz4NRiUeLPDLrYZkbCuzEFjjkmhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A67FF1F00897;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892790;
	bh=R6k9Oo9oWKMF46EX0MmicIeEhBeVOXJuUOg/2tODRKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VwRE+3mjfkIwpl0SHwrC9eZDaYvZPq8Amq4yJCXexCutd37zaOQAUXJDWvZdtHsY/
	 ajQNq+y9jEnb8CLE2TFxnosz/mKPfcYtTXujtYdu+rALYgAuv3MC39AQjLNLrkD6JL
	 nOcB0+BEGbEdPsdGMX2afn8Fo1xR39+Z1bp6MXzKX9Qn6HojOnM+9wHerQqwpbrfkU
	 6FDK3C/su/AOFhERnExnxzIe+Om8xHFZ/GAt2E1BQ4bZt8Tbuh17ra2seGczjH3Dsw
	 lXGk4DKk2gA+Xrk6dcf09UbwqLAsLA1+B7IHUTcSEF4AW7skicI4K/A1WhB2oiMkBt
	 EnhNFcSnpCrlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 300D64E1FB;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 19:06:24 +0000
Subject: [PATCH v3 1/2] regmap: Add an optional lockdep class to struct
 regmap_config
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
Message-Id: <20261128-syscon-lockdep-v3-1-2c786aa075bf@gmail.com>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
In-Reply-To: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
To: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795892783; l=1932;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=spEnYeciCqrdi37P22zTgrk/i7Jyr3pb9K5mnnJSejo=;
 b=9oKYqfu9iLWUnc5mN/Z9W8YHBYw+ifC4GItAkT/lzwz6DbgKQj3QdbcXVI+HfbzyN/XwuBayA
 oM/jEMpN7I1Au9MAYe3Poa0OOSAe2Ax6/xWCFnms61p4Mr+Hl/dJ/3X
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The lockdep class of regmap's own lock is per regmap_init_*() call site.
Maps made at one call site, such as all syscons, share it, so lockdep
mixes up their unrelated lock chains.

Let the caller give each map its own class with config->lock_key.

Suggested-by: Lee Jones <lee@kernel.org>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/base/regmap/regmap.c | 3 +++
 include/linux/regmap.h       | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 0ba82fcc55bf..3534d27909a0 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -720,6 +720,9 @@ static int regmap_set_lock(struct regmap *map, const struct regmap_config *confi
 		return 0;
 	}
 
+	if (config->lock_key)
+		lock_key = config->lock_key;
+
 	if (fast_io) {
 		if (config->use_raw_spinlock) {
 			raw_spin_lock_init(&map->raw_spinlock);
diff --git a/include/linux/regmap.h b/include/linux/regmap.h
index 6194948ff9ed..872de9b3dcd5 100644
--- a/include/linux/regmap.h
+++ b/include/linux/regmap.h
@@ -347,6 +347,8 @@ typedef void (*regmap_unlock)(void *);
  * @lock_arg:	  This field is passed as the only argument of lock/unlock
  *		  functions (ignored in case regular lock/unlock functions
  *		  are not overridden).
+ * @lock_key:	  Optional lockdep class for regmap's own lock, instead of
+ *		  one per call site. Must stay registered while the map exists.
  * @max_register: Optional, specifies the maximum valid register address.
  * @max_register_is_0: Optional, specifies that zero value in @max_register
  *                     should be taken into account. This is a workaround to
@@ -445,6 +447,7 @@ struct regmap_config {
 	regmap_lock lock;
 	regmap_unlock unlock;
 	void *lock_arg;
+	struct lock_class_key *lock_key;
 
 	unsigned int max_register;
 	bool max_register_is_0;

-- 
2.55.0


