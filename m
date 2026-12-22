Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948651;
	b=m2Yuied5brqLucEydhARRDMdvUB5p+3g2u+Sr+9kgiYZ7is9K4jwJOgWKLMsReuEc/Wg
	 D3k0wtVIW4gNP8EL5vUvGmXoIMYhZxm7Rnhh4Bdqd+79gq5qb9eqfq7/udBoKTncxUYsI
	 h67Hydu1cbFNuvH2e9Spldrjz59jshyuQyRTQ6FwpbbrfhjJIcHVU8exIXGBggeeLuYV2
	 DevionL4eEUeWmO8UZ4RZVAqiu8UGcBL4OJwlzXj5IMazM2mPokQg3E4uaahF9Kklst7+
	 OMotfY48Pfh3MdCF5sZlY1Pb1y/c02cddxf+0CZnhYcuQzlF9jxBWrD9/zuDHIvPwCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S8weRUwJpEjoOqk5uKPSM0wmtj4Mk4qG3tCFl6Sjk1c=;
	b=HJRq25QLLqlblfPIhVGOAlSsnFW47WREbH7mhKRsA4egwQ8bHOzi/23kZ5E+WqZ1CDYo
	 XFdgoXyN1nomJdvNq5FOC2UguEMI8EW/YbLcay51f8OjosEO6wrurFqPAPoYnMd//5sAb
	 0a3b4w3eMnm4Nbp3VlcT1/2wXh56ciVE3iIkXE1apcJyxNtHAVSO1x/q+E2O3Z9djGKxe
	 CwRNcMkB+sqpHhUs3v1uAyff/XNzTBQLbbxbm/b+k7jr/EymLuUhENlBlXOK+eICpjL8U
	 maEzKic/RYzxGK5IRcT1UuJnGKPv7HBcQiaf+a9SIW2ydcgy2dQyQ5UDakWgRjJ1mlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoZDDEwb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E6B606A338;
	Tue, 22 Dec 2026 14:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoZDDEwb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797948651;
	b=joM3Xidaav5Meko3po/pthzkGqb7NKkrCpF4SXTqWs72eGzes/OESXpbgfZ8HWQf9F6H
	 cX2iRKyYJXuNa880efuCgi39OTs8hU5Gm8YOhCTgyPc66ZuNOkup67amomUzBxNWkQPOD
	 3z2XwQbMPPBy1JLWZq8Y7+AY77snMqPafU06mg3VqxyeGkzbomESydIqjgayBhWbRgF1D
	 fss4djhIt66cZN2DI4JtUoQUQgNSns2uj1iKa19agq9poyuoKu1LA1o1EL4YxeJeoznPC
	 dG2gh+U6WQQxLFBRm3rbplt3DBnjaYCQfsRPenrx9EMsOEzDyIWB1JnBedhi1aPJlnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S8weRUwJpEjoOqk5uKPSM0wmtj4Mk4qG3tCFl6Sjk1c=;
	b=guVvb7gXulblDwXokfL7+wklcBCoCf+9VVW1xrkAeDQ5VkU9T5y8gGA2n5HNqmQSsHwn
	 lWVRyBJLJKb+zAkboyQLkGO+T++7/AJwHp1SQgL2gGjauVEiNDTBychmCHMptG0H+QwSq
	 3EjZurhwF9wLz/VIhS28U7Mpr0uWtE1zJwUivhoE5aTdFNb0Upf3Wxp+TYV/bCLl4KsyZ
	 ghEevHS9SoIoDRpIq538RyBZJfQPJy/DmOkaHR0Wmeyezl0Fjf3g9L1tei7A+Dx8mQUdL
	 kSg4kxzL/vxN2jihuvekCTUQqbd4QvIU4Vup6tyTF5ZnLbhdBQvAePdRVLwdcCRYJCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6997F1F000DB;
	Tue, 22 Dec 2026 14:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948651;
	bh=S8weRUwJpEjoOqk5uKPSM0wmtj4Mk4qG3tCFl6Sjk1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hoZDDEwb2HUkxG2Zz2fkgVAugkcJm+H+aAtFHbh211QVR2NfbxUtT32qEodSzZq6q
	 6yhNuYG1aUp4/ffYhEqJLwhCqutMh9M1mn/Z+Kdq+wZwBpFf6C3DG6PvWlGP31INJe
	 fH8sVhohI8FbzDVeXdVkv7Sr8OuHpHaf+GIO0bCD+E+uWGVCy2nBcwmLEopPfW2G8H
	 q83PNG8eJ+1nPfaimS9sDRWjxq2DFLfEAHH/Zu80mStX0VJC3ZMXFiTj8nMQT+A1PR
	 ZuxVTtnJ9IYBmfrgaK4fhgrkcpVl5lZjWBL5FGZPyiXkLIinMGTOLxFSmipWBgINGy
	 BzCGbkKSW8+oA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBB0956832;
	Tue, 22 Dec 2026 14:10:49 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Tue, 22 Dec 2026 16:10:41 +0200
Subject: [PATCH 1/3] regmap: Drop the right registers when a raw write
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
Message-Id: <20261222-regmap-drop-failed-write-v1-1-7a0782c6d469@ahmedabdelfattah.dev>
References: <20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev>
In-Reply-To: <20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797948649; l=3622;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=PbMybrWt6CqvM+xqasTp/PHtts9MfvGSaxWaONceCPc=;
 b=tGJm2u6IMn39Ft9t8ugmQ5Jt0nHZVh9slO9QmPWUzKTxZmiPBxCrNNUgyPb1E8IyXIZwxPZtb
 eXjsHxAG2DgCm/C4a8dYTEdLwllCutxhZjhITBQbEoMvuyp1zk4MSwV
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
index 7f816876f7d8..ead1e9bba8ea 100644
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
@@ -1760,6 +1786,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 				return ret;
 
 			reg += win_residue;
+			cache_reg = reg;
 			val_num -= win_residue;
 			val += win_residue * map->format.val_bytes;
 			val_len -= win_residue * map->format.val_bytes;
@@ -1883,12 +1910,8 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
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


