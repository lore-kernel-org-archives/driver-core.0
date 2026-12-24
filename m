Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798128373;
	b=CbH3ARUqE1ZKggaXzX0o1R+GKCYiLAn3snD+h5mgHY8XthCoydgCykxRvSo5Z54FjwLV
	 cASTwguICTZ91HmodnV1Us92uVnZpFCd3rNWngCyYrPfD91Nmrn3RKc0WyUDWOQZvk6/m
	 F4cydh+jmB6uNH+Yghn5TdoFw/fckLxuA4xiShnlspp4aKUiXFfoq7AxUybwroZOiZDKu
	 D/ZKryVGeBTV7hy5p9WlE6ihpco5vTvAF4gmKVxlS9WMwOotuj+9lKS8hQk272ffkYUX6
	 J5x3LfPew5m04lP9adx7aj7FiSuFoEMBnAnTaFiiz0++8ZahNS4zjBPYxGDNMI4+byA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128373;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UG8mp/4OMN9UrmonxdgAUQ1+uSz2hiCuSSuKB98HnOM=;
	b=kT7d74L6kRg3jkZmBzo7z/fJAWgRatnCMyxzOYZ3iY0d/ZEJYEQ05ak7q+8eb1g8Pznq
	 +qLhvOiNjKfI76xVRMAlg5hjsuK4he80LqJpTzEovfO8KdPN7bV0/IHRGXKEIxcz1xPUY
	 P9mqEFQj+xlhRIAc1KoVcPbE5Q25gkvENeJy7IigZD4TQNN4kZPNJSdxRe0Y2qdI4ZCEL
	 B9wFWG9OCAWYMvIQkVMxogf4xREQrjcWA+e1YQfeSrZ6iolxUKd0Z0WiIOPyKK46VV7sC
	 QqC3Bj683uVawSiC5vgqOlXGXFyuyWWFtHuGY0FTGnUP8mR4naNH7S5WXHdjMbqUZ6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6PSdloO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD22606A326;
	Thu, 24 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6PSdloO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798128373;
	b=M77Quv6QqsptZrXC1UQP3I68xGWWzjiDvUTKpN4vicNiGfG0uJoGB3zuChLp9uf4k+Ig
	 SZ32pq+LobS5u9NuoWYkPFT0t4IvWwudUTlqoqG1fZ+frwnUCijGfe9r2DSfERsYFww6y
	 WLyfa3eH2MmmARCF0XYyYwjGQvvuOXlJiGBUPsDwLys6LqaW3eO/ItO8Fsq9QYkIqdE5G
	 IDh+LSdsZxeO912aE83QeW69LEjclvuV70U/3ZtLGZJc8UejWwfwYQcFW+GAcF9KbylV6
	 31Rve2cFDhyhEeLF43Mqx/6G80UEwtdD//DMFQd+GJM4sL3gXVFDHOnh1NIFdVj8j3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798128373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UG8mp/4OMN9UrmonxdgAUQ1+uSz2hiCuSSuKB98HnOM=;
	b=IagE/dQ/R1SzoXHzcaIusPJr+N42mlGjl/v4vw/CE+EftbUGZCJ4VE+JJ7kF8xGJa9WC
	 b1cDifiukQ2eFXJrdmgIPheqYqogcnr5WtxHmnvIh8T1SDXbhZXhZHRroCwuMbU/0t5Dg
	 X/fdPgXa6oAMftjmq6mXRdlBV0InGeCNuHZUb6yYgbuE7ulRrpriN6Ss0OJtL8Vju0LJe
	 PQsY+XdZ9SmhJAdnJFrHnsRUW7tLilBFh3EIhUv8cZlfVNChFOaR7Rwl4mi+eXKqjNbXv
	 Vd5caDilMxo14xrUyMSygaUz7ua+rotTktyPCd1WY6sOJ+kYK1H6qPR1E7QMM/uxQIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C1F11F000DA;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128372;
	bh=UG8mp/4OMN9UrmonxdgAUQ1+uSz2hiCuSSuKB98HnOM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e6PSdloOsDF43o++fCfYnWEG/jTTosOrKho6MhfIxOwgV2P4DNXnvWhX3zGVJ/VRD
	 gaDe2xItr76yEWkN6dxou/6koVtGMZ172DjW77D2TddMxyIHNEW97gl16pbgHKEoQo
	 Xv0x4uEyKSj1eAiOCzdslJex3yLsfAqHmg0XPXSXtJ0xWak761f2jziKgQ1rA0QvEC
	 I3DyxNGFUYMpDoOyiut1zxR9nq637UCni907US+P2j6GjGYHK+pNlT40CWb6XFlCLV
	 fTvcpVPcfqTCGEUsl9Smiluz4Oj9vteEriWivpnr/NQdFP8DVUDGt/eUdvq1tcI6bQ
	 PWfstm1/p6/CQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0ACF5575B2;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 18:05:57 +0200
Subject: [PATCH v2 1/5] regmap: Use the map's allocation flags when writing
 registers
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
Message-Id: <20261224-regmap-drop-failed-write-v2-1-aa7db536fabd@ahmedabdelfattah.dev>
References: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
In-Reply-To: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798128370; l=2479;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=kNEGIYF9leLx1U9dszdds0C47zZUEjJRIrJomjAFMhk=;
 b=DASbwhbAsbx8XSdYs+BU2hYrizZiADeAtiWStrf6pesj6Kr3v44TPmZ6uaAmbq23mkC47nF96
 HqSIPGf7Q79CjOCViPow3MFgDbhS8MQ8PRpFKzcThXrFar5ThV9iZ5D
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Maps with fast_io use a spinlock, and map->alloc_flags is GFP_ATOMIC for
them. Three places that allocate with this lock held use GFP_KERNEL
instead:

- _regmap_raw_write_impl(), for the linearised buffer if the bus does not
  support gather writes,

- _regmap_raw_multi_reg_write(), for its buffer, and

- _regmap_multi_reg_write(), for the copy of the register sequence.

I did not find a driver that gets there with fast_io set. The KUnit test
added later in this series does, with a raw RAM regmap that refuses
gather writes:

  BUG: sleeping function called from invalid context at include/linux/sched/mm.h:322
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 1175, name: kunit_try_catch
  ...
   __kmalloc_noprof+0x2f3/0x630
   _regmap_raw_write_impl+0x11c9/0x1ed0
   _regmap_raw_write+0x127/0x360
   regmap_raw_write+0x158/0x2f0
   raw_write_error+0x3e9/0xa10

Use map->alloc_flags. The asynchronous path uses GFP_KERNEL too, but only
SPI implements it, and that is not a fast_io bus.

Fixes: b4a21fc275e9 ("regmap: Allocate buffers with GFP_ATOMIC when fast_io == true")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 drivers/base/regmap/regmap.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 7f816876f7d8..b6806187fa7f 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -1873,7 +1873,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 	/* If that didn't work fall back on linearising by hand. */
 	if (ret == -ENOTSUPP) {
 		len = map->format.reg_bytes + map->format.pad_bytes + val_len;
-		buf = kzalloc(len, GFP_KERNEL);
+		buf = kzalloc(len, map->alloc_flags);
 		if (!buf)
 			return -ENOMEM;
 
@@ -2478,7 +2478,7 @@ static int _regmap_raw_multi_reg_write(struct regmap *map,
 	if (!len)
 		return -EINVAL;
 
-	buf = kzalloc(len, GFP_KERNEL);
+	buf = kzalloc(len, map->alloc_flags);
 	if (!buf)
 		return -ENOMEM;
 
@@ -2669,7 +2669,8 @@ static int _regmap_multi_reg_write(struct regmap *map,
 		if (range || regs[i].delay_us) {
 			struct reg_sequence *base;
 
-			base = kmemdup_array(regs, num_regs, sizeof(*regs), GFP_KERNEL);
+			base = kmemdup_array(regs, num_regs, sizeof(*regs),
+					     map->alloc_flags);
 			if (!base)
 				return -ENOMEM;
 			ret = _regmap_range_multi_paged_reg_write(map, base,

-- 
2.55.0


