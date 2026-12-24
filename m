Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798128374;
	b=IQgvzZThCrZpBoCKFi9el8c29aWAF/+dNj3kvJLw3l2kxL8BX+tQO5+B05bKAEQguUWb
	 9ypAGnfWumlg8gz0SK/jPL+Hplpq6kmBWEqpcUYDdUqeMqXE6y14hkgh7Ku/DeNQ9iFOi
	 ueby2FegU27DVOhZ6SlUJC4/ij9QeSzTovU/9zwToqCr4w32WwgfnxL+FKEDCzPu/H1pc
	 Y2foGLrN6a7Z994qIqWnYKXwVsv0IfAjSTzjFvZc22ndlXjiY8Ln6YL28RJ0tPWrn5mqK
	 7tVbIsnmjGwoxzHddzykLJhVi2Vv5dPnOX2Qt6Xg5QCYC3EyqUy1PQ7WALyvi++6FpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128374;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=squy36y0a4/Yb9CfCvgKoqj0rPJJkF8WUbwy4TD/HvA=;
	b=yOFLDp4pZOTjNBs9Ii28XukfQwwXRu77+12FgkPqx4H411LkkA72gvK97ixLe12oCKBo
	 vGMb3PNfF/jg7Mqn/QqoTOcK+LxCrfceapDglUfDf5OQplrB5bOCSwplE8cSXNY+gvZvw
	 kJ5S8ddZBYjfBnERJV4l/EW6FUq7I/B+ffTskM1Y6HhYtgHyoY6ZeBf/ITJOT+PbLnTVW
	 zXGfq8F7RLlN7nFfVBf0PVH7bRuhGB3dw6Qsd5pJ6V5whgbVnzOLjdpAgpxSO2d89Zqhf
	 WwGJmhQ01QofvUnKKSZhczusazFmkvlCIn9rztL/zVZ503ylmHEtwlZNlfwAD8a655g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtuFWwqX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33349606A687;
	Thu, 24 Dec 2026 16:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtuFWwqX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798128374;
	b=YWwvwKViw7ieiOsf4BLNuIxs99Yl6k7+fJLWPk34N6rufv4gWEw3iisiddm6BxsV4vL6
	 vbl7KJyZBAgprNFXolH9EXkZE4YPrDyoyolo1L/orJlvxCv9JoE2uyR5L/iYASKc2FSyx
	 EUPqUPlJqtA3UYSMec3cCraGP78dhk/64OD21Ove8MbDsA2OSuAuE5AM/8d7fMQCcPvsL
	 xZnMy0CpVBwn1RkP6tacsv06PLeKqOsVfSP2Z9WzbxXORzXwCJgub91a2KPOFblIfznp/
	 so5PaedniO531Q5IySdA17lCCwohR9XBUmNolroGF10W3tLOS2c1o5RS8bhE0X6HSAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798128374;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=squy36y0a4/Yb9CfCvgKoqj0rPJJkF8WUbwy4TD/HvA=;
	b=YlvWTVIi8tO+uomgdk25VFy6bSEnZFdk8KMStQEbK7hm1SIChvGAgmuhojRO1KykEESX
	 RP2Sv5IpR5FIaOzE0mlLACKmKxdRTgAIVauCjVN6aK3Z7fNHimpjD8T1pSzWSBBdnjKSd
	 OX6S62byptvQrKp1nTYVvBvMf2IFhvDbK1TTFd13TkIjNfPqkkjEgIhWLwWEFZCWNIoIt
	 JPtSulLHazWdvoxckvn0buJ2nDhmTXpGFfIerhjrW2IJXrgTVjUmUfrFyKTgH0+6ZBPnB
	 qdcxqonJzap0yczm1fK0Nwl8LwcR7DD+wjxFaB5YYBj96uRvIvsDRPVmvs4EKAddmDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 491AF1F008B4;
	Thu, 24 Dec 2026 16:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128373;
	bh=squy36y0a4/Yb9CfCvgKoqj0rPJJkF8WUbwy4TD/HvA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HtuFWwqX/9Jj/VGLWojCzQ3BVyVgWQuH4IrLraFlpvj0jMzvh0enAPRlVGzElUr8w
	 nW7jKQmHujhypBg+mIcwynJ9DW0p768hdsmpyJCpQBNHrD+foBXX4YW7fSI3l+u2Si
	 4dzKs/a/YsFb0Al/bhUvFKK0GOuvM3tQj2eG9w0r5QEWV7HoOQCrrjsiyCHA9zPONp
	 uVy+/jv+adCOyE+xR5+i/Rt7nK6PKwgVdRHKPOC9haq9x3V9W4IkcDYk5v4sUbZDiU
	 Zx/pDj+FefTWs3yh2CpV9Fxfhj39galxMcrC5IPeOwZZmpNi3V18KhB55xmUHDzinz
	 Omes+z8VCprPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CAEDE575EF;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 18:06:00 +0200
Subject: [PATCH v2 4/5] regmap: Drop failed raw writes from the cache on
 all error paths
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
Message-Id: <20261224-regmap-drop-failed-write-v2-4-aa7db536fabd@ahmedabdelfattah.dev>
References: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
In-Reply-To: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798128370; l=3633;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=kRDSA50UljjO5E/9YiUiGNgkvZ/dKzxbxthNv0UyJUI=;
 b=6y5E41WRYjFQ+5c7HgVQhEMowgFUSxvaV2mU0ysIuOkNKpRAp5T7KOreeoPVesz/24PUCePXK
 jrw8mQJH4ZtBd38IWXt5xjJbx76zLXv2MErDhZ4medq270VQ4FXHUvH
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

The cache is only corrected if the first attempt to write to the device
fails. It keeps the new values, which the device never got, if

- the bus does not support gather writes and the write of the linearised
  buffer fails. This is the normal path for block writes on I2C adapters
  without I2C_FUNC_NOSTART,

- the buffer for that write cannot be allocated,

- an asynchronous write cannot be scheduled,

- the page of a windowed register cannot be selected, or

- a write is split at a page boundary and one part fails. The parts
  after it are not sent at all.

regmap_read() then returns these values, and regmap_update_bits() can
skip a write because the cache says that the bits are already set.

Use a common exit that drops all registers that were not written. Parts
of a split write that did reach the device stay in the cache.

Asynchronous writes that are scheduled but fail later still keep the new
values, regmap_async_complete_cb() does not know the registers.

Fixes: 815806e39bf6 ("regmap: drop cache if the bus transfer error")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 drivers/base/regmap/regmap.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 0f22e3ec24db..9e6aaeb7813a 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -1786,7 +1786,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 						     win_residue *
 						     map->format.val_bytes, noinc);
 			if (ret != 0)
-				return ret;
+				goto drop;
 
 			reg += win_residue;
 			cache_reg = reg;
@@ -1801,7 +1801,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 
 		ret = _regmap_select_page(map, &reg, range, noinc ? 1 : val_num);
 		if (ret != 0)
-			return ret;
+			goto drop;
 	}
 
 	reg = regmap_reg_addr(map, reg);
@@ -1835,14 +1835,17 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 
 		if (!async) {
 			async = map->bus->async_alloc();
-			if (!async)
-				return -ENOMEM;
+			if (!async) {
+				ret = -ENOMEM;
+				goto drop;
+			}
 
 			async->work_buf = kzalloc(map->format.buf_size,
 						  GFP_KERNEL | GFP_DMA);
 			if (!async->work_buf) {
 				kfree(async);
-				return -ENOMEM;
+				ret = -ENOMEM;
+				goto drop;
 			}
 		}
 
@@ -1878,7 +1881,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 			spin_unlock_irqrestore(&map->async_lock, flags);
 		}
 
-		return ret;
+		goto drop;
 	}
 
 	trace_regmap_hw_write_start(map, reg, val_len / map->format.val_bytes);
@@ -1904,8 +1907,10 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 	if (ret == -ENOTSUPP) {
 		len = map->format.reg_bytes + map->format.pad_bytes + val_len;
 		buf = kzalloc(len, map->alloc_flags);
-		if (!buf)
-			return -ENOMEM;
+		if (!buf) {
+			ret = -ENOMEM;
+			goto drop;
+		}
 
 		memcpy(buf, map->work_buf, map->format.reg_bytes);
 		memcpy(buf + map->format.reg_bytes + map->format.pad_bytes,
@@ -1913,12 +1918,14 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 		ret = map->write(map->bus_context, buf, len);
 
 		kfree(buf);
-	} else if (ret != 0) {
-		regmap_drop_failed_write(map, cache_reg, val_len, noinc);
 	}
 
 	trace_regmap_hw_write_done(map, reg, val_len / map->format.val_bytes);
 
+drop:
+	if (ret != 0)
+		regmap_drop_failed_write(map, cache_reg, val_len, noinc);
+
 	return ret;
 }
 

-- 
2.55.0


