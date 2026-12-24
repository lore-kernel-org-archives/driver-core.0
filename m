Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798128373;
	b=hlX/Ebe5YbKHJp4VDsbstC7eC8w2yueR2QBxxfoJIN22WdaWbV5CstKC7Q08BKTsSbxK
	 au6naEcGmBkMpnkIxNG1Ofh/JDo0xNWWnnJZpj/iiFOBf0bovDMQPWqKnHttCu9BU6pbg
	 b/KLG4ce9Y/Wl30Qwie+uapIJy0CwTk6eMkjPs1qewe3XqQRc2MEI5/sSrDLSEGLuSRmY
	 /NduN0AGmVcsr3lyiBAIDs2htmm7b6hxfFr7LrQCLzcHnsPRnn5ZxI/T3/GN4WWQQof7T
	 jFv/freshgteAiK6F3lqxShVlcIzJ8kzM9WywIY9osYjQ6VcvdyPHw6iyAYQh7xAbHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128373;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwiFecEFpBxQEefY2eHxdE1xzrCbywsR5j74DSwlmnA=;
	b=JQh6n57iQdFdkke84Tt08hwOSxwq18sH6rItXfz6VfSzlp0GQxV2HKLqJsf0U9P7C1xH
	 QASQXtXbH8yuxoJ6zblG+xdkNvw0+f8gUiwrFQZmoLKtLe2QkftXwM+9ux9gnP0NC7Hpl
	 fI3kwlF/Yy9adejFeorxlKmeQXDG3vQqgbs8cztpbg0VcEGFzAj4SQ0kPuYkCHeLSAvwX
	 SQNG6zV3Qeb4rh8TdvziCVn2iR3gbYEU4gbKTEf3AWsbemFJMSkBlkEG8wO3v7dhLZI6C
	 5X4L63nEbiGOXSi5vB0fEs13nXmcQfzfGRJJ+q2RXROwnz0Z1bdxCKAAQrro8QAFRRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD4MPzxd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C896C606A33D;
	Thu, 24 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD4MPzxd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798128373;
	b=G2W67w0iVJfc1yM1TEt5J0T8AeoEFyNpSWNKmgIdS8JaOkUeFS6IuIBBtAQdv73Iv4qP
	 7cjMFtGe6QMduOtEvK0dqCbBSLydZEWvc/e00RfJl/mrx99RbMZwYWM6ZWns8RkMBGi7R
	 uiHShDQxlfsDQ8Jv2DIzSuz5QXkol0WRJJjX4D71v8hnOCZt/00Kp3//rrF4z/7S9M1qS
	 Fadc+RF8IsSM9go6EZK8XES9+LoV2Ul7CYr9/XIisgd9H6SZMJoxu4QKzZt1kx2Wy6QYV
	 IyaMeSbSlbiY/qgSf/RP+WrqdXgAmEmYnnteWthHpMu55wCX/Z32fIviG+RgWmr5i3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798128373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwiFecEFpBxQEefY2eHxdE1xzrCbywsR5j74DSwlmnA=;
	b=LslDMFyFpeu/GMMqH9t20VVl3HpbTPsDSzcs1KV1AzbWFQdGC4jqbA9klhksCQxohlxi
	 XW63HFCsSfszSpR3Aurqhl/1RIoHU15e2X5QllEZ77ivZj5Q+5nP3vNetYJx5ijG42yjE
	 W2q0rOzFFwRJKDvCcGTzC5mqvUQ/32cMlD1G6o4eukMlDVL93MXAn52Y8B1bjcVb7dGPX
	 PkwgTZy+LuBld+9WYPeH+ivcv8AvfgZwzsNAb5uiIs/GCrJr5IOjrZ8qEUU2fgOoVKcvr
	 twBIhzm2VHz1RhGrwMVbBiLAR6atcOl8jz6qGgc0Uyhj2DofmgNTfM08YK19XrKERmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 057851F000D9;
	Thu, 24 Dec 2026 16:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128373;
	bh=gwiFecEFpBxQEefY2eHxdE1xzrCbywsR5j74DSwlmnA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FD4MPzxdhMRih5ZCX9Grp5XbkY2AcMgZ+L9YH3jkMGtj6K2/Tarfnq4FN+r5R5Nqs
	 RBLq2NStZlfEgMP+oak3t2KSdWHSj2VXmnTomPPRgUK1Q20xX7y3NYQ6Nf/EDfWe9d
	 bE4MK7XcCUO+5z5qm6znWy5PucwH8uXgERPToAVXlY2/0LixK+w/OT80oVsQoVU6Ud
	 Ml+TmAjJNY5/fXYlLO+6AuNOgYMB4gYbffqph2/Xez/NpT872I+Oc+CcXd/ZgrW4Og
	 rCDlqESVAE0RFqvVB8v0q2pkQUP6zeBa2QjSZCtkTC5/9CA6Q3uUJJW5n6tLikNdgg
	 hc6FnaqQ8gYeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A2BE575EC;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 18:05:59 +0200
Subject: [PATCH v2 3/5] regmap: Drop the right registers when a raw write
 fails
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
Message-Id: <20261224-regmap-drop-failed-write-v2-3-aa7db536fabd@ahmedabdelfattah.dev>
References: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
In-Reply-To: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798128370; l=3622;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=R/0PW9m5RTbbRQ4CWVceFCVmW9/uQXLu33RKegt6Ues=;
 b=LxPMHHCelaZ3+pl6yxi9uN8F+v3ya3jaeOYzVmWBj4cIoMCu8kuCoMcge1K6KrCv7pAof2949
 OInFnnukvQRDAUadE9f6gsnjzfsbGPBDXgpYRyvWpjqCYT7RvP9xWDG
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

_regmap_raw_write_impl() updates the cache before it writes to the
device. If the write fails, it drops reg to reg + 1 from the cache, so
that the next read asks the device. This is the wrong range in three ways:

- The last argument of drop() is the last register to drop, so a failed
  write of register 2 drops register 3 as well. The cached value of
  register 3 was fine, and regcache_sync() no longer restores it.

- A raw write can cover many registers, but only the first two are
  dropped. The others keep values that the device never got.

- reg is a device address at this point: the page, reg_base and
  reg_shift have already been applied. With any of these the wrong
  registers are dropped, and the ones that failed keep the new values.

Remember the register before it is translated, and drop exactly the
registers that the failed write covered.

Fixes: 815806e39bf6 ("regmap: drop cache if the bus transfer error")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 drivers/base/regmap/regmap.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 74bf3b4df2bd..0f22e3ec24db 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -1696,10 +1696,33 @@ static unsigned int regmap_reg_addr(struct regmap *map, unsigned int reg)
 	return reg;
 }
 
+/*
+ * The cache is updated before the device.  If the device write fails we don't
+ * know what the registers hold, so forget the new values.
+ */
+static void regmap_drop_failed_write(struct regmap *map, unsigned int reg,
+				     size_t val_len, bool noinc)
+{
+	unsigned int last = reg;
+
+	if (map->cache_bypass || !map->format.parse_val)
+		return;
+
+	if (!noinc)
+		last += regmap_get_offset(map, val_len / map->format.val_bytes - 1);
+
+	/* regcache_drop_region() takes lock that we already have,
+	 * thus call map->cache_ops->drop() directly
+	 */
+	if (map->cache_ops && map->cache_ops->drop)
+		map->cache_ops->drop(map, reg, last);
+}
+
 static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 				  const void *val, size_t val_len, bool noinc)
 {
 	struct regmap_range_node *range;
+	unsigned int cache_reg;
 	unsigned long flags;
 	void *work_val;
 	void *buf;
@@ -1743,6 +1766,9 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 		}
 	}
 
+	/* reg becomes a device address below, the cache needs the original */
+	cache_reg = reg;
+
 	range = _regmap_range_lookup(map, reg);
 	if (range) {
 		int val_num = val_len / map->format.val_bytes;
@@ -1763,6 +1789,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 				return ret;
 
 			reg += win_residue;
+			cache_reg = reg;
 			val_num -= win_residue;
 			val += win_residue * map->format.val_bytes;
 			val_len -= win_residue * map->format.val_bytes;
@@ -1886,12 +1913,8 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 		ret = map->write(map->bus_context, buf, len);
 
 		kfree(buf);
-	} else if (ret != 0 && !map->cache_bypass && map->format.parse_val) {
-		/* regcache_drop_region() takes lock that we already have,
-		 * thus call map->cache_ops->drop() directly
-		 */
-		if (map->cache_ops && map->cache_ops->drop)
-			map->cache_ops->drop(map, reg, reg + 1);
+	} else if (ret != 0) {
+		regmap_drop_failed_write(map, cache_reg, val_len, noinc);
 	}
 
 	trace_regmap_hw_write_done(map, reg, val_len / map->format.val_bytes);

-- 
2.55.0


