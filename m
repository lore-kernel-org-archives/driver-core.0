Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795892797;
	b=mSry5fV/qxOVmpM29hmhr06BVNcqCOVKuvvHx0OeqiI7OxPNRREcJ0GJg0ZCBJ6m1X9N
	 PoKCEYjwfKflQ7IhBSEkJ0tcSzLLYc+3+zjWTUbbNvqsm850skV5OzpzxNn2mmaCYpxML
	 aYnSseJPV7nhjWTyP27eWWQn8xeAWkLj+u7ySHtdEpXNtUL2eWlJabFu5iRNMXGVM/wtU
	 GHSj9DdO7duShRMMUtZmk+GVygmBN9LbiIwiEO7e12tujGDMyicuEl3JhwRVb0DWwzWKC
	 FgEscmJdNW/TAxNJ6OTYwI+qwxY2d7NF6v3z9JW+YqWSaQb1YTLFypBwI8Lwhf7hA8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892797;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nJV+D/6ZD/ZfIA1IsOtZ4pV5fbIGRSVYUtyJwTJ69w0=;
	b=Wy12ICxbfGHsP0gB8qR1XZhfPIabnBZV3j+h7Z38Y8khZiuyIEgmJdakVf4+4b72MbLp
	 ic4aX5hVpy3MsrVqjVrFU+tFhpT4gMjP67TAucasCT3VEN6jbRPtnxMrgTodjbgOgHccV
	 UyPl+5nzN9KmNyhEOdHMmHQeFxqO9XHE00GtKy4kfTfUBIYRuzSJqpC0VhjsFc0HlPQNK
	 Wze+uMqfjBMg1sZJ8UN96F3FUwLgF3lQcss1alM1vPhsGjWyq+cQFXUf/Zu6jSDNTiIDb
	 JoJLS+wQQXBXRzcUyqYKsz+Cg1wV69rOIgQwcJQuGEUdhXgN+mK99HsLTLDj3YIb/vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfYbsfpB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9C4606A31C;
	Sat, 28 Nov 2026 19:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfYbsfpB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795892797;
	b=tej10pYztNB+2D4LfPjBefK6dqd6OhlN0VCE2VXdymLfphZ9BmrR5riDF6jJaktAHI1A
	 BunOQz3+xrYMFZFE5ljh9oSXI5Rf/cVD2GGy8/+9Yg69RbJ8Fc/q0R7HDwHGZetA2eT+U
	 Vo3APBYDMfEBaZt82CjdovXnm92MDDYpbLHHCYxS7KJFxa+8LC9dGC+ATL0MzQV8LkViE
	 AXCUiSn9qwV9BZThXN7WfeRP7owwiYB43EF8VLiWslOtG7T4cEBbmDDmbhxiEQ+O1cCq3
	 ifjSWB9G16KDrQxIJHM3PO+58ZGkrqrkHTXJr9Gw6ZHhS9M6OqOkoExBjrLYs8GrZeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795892797;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nJV+D/6ZD/ZfIA1IsOtZ4pV5fbIGRSVYUtyJwTJ69w0=;
	b=SGgIEEdjLfyTQOlu/ShXw1I2p2SUfLRhrqWiRwNGEkHP5PB1nLdsYwns+Ndi6aly+VMt
	 /CKEuAIovRU8LhPJaqkg3lMPkBpGp6vaKj3MEmGlMce0b75De/g66zZABUutGYTgdC+jr
	 iLAcqbUNcaBII43djJoq7oNRS4mPNgPuuLprr9gUFSE+Mndx7Cv0pK9pR9uGAEtrXE9Ws
	 QbFy03DgniqUW3nVUC4ayp8wiVAxacV7afSeHrkxRheT0t0PgaYBqj4cjv3wPM9Zn/DYq
	 qhi+2dRHa+sShxQOwIzadAfHjquFHKhN1hEZ7plwF/pObIRI/NxAQpHUjs539GEnxrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C81661F000C1;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892797;
	bh=nJV+D/6ZD/ZfIA1IsOtZ4pV5fbIGRSVYUtyJwTJ69w0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CfYbsfpBGUJwncFqQSl4UfEv8PlgwZGWmzyPF+avUGrg+nAAvqDpEg948shjXzhmN
	 XGvLJZ4Lk9zZ2fNmrehj7q5gAP6m/U4kF5uukesICTGO4ffErdtTn2kb5bomB/lQCI
	 vDv2Gog4zKSJA0jMr4MS32OJIbeCnjju/3igmN3L2rmumyz5rSFM2RvDL5bmc0fUUl
	 58EJnF3YS2ZCTIAsr1gvI8WBL6v6MiRFMKA/Csp1rALNAhOZgQOHDXz+HfO4xoxZEE
	 aeEbHLMlWQAycLvoLEY+AQkRXMd9mijR3nOWpJmudEWymdD6FLJNwkWAV5yGJfcoId
	 l/k7V8332yaQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 525074E1FE;
	Sat, 28 Nov 2026 19:06:24 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 19:06:25 +0000
Subject: [PATCH v3 2/2] mfd: syscon: Give each syscon its own lockdep class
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
Message-Id: <20261128-syscon-lockdep-v3-2-2c786aa075bf@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795892783; l=1703;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=4Y01s69EO98KcWO0AfLuI9kE6XE0+tI0DEtJ/8wbdT0=;
 b=gbSHqCRf4fotORvFM2+1n9sWFsOIvq6qJCGRH9Z9rAnUCxVyVZiPP3fdl5+pW6pfJEUM+ax64
 MxQ/Xiz5DPmDwEUlHb8fLV245WvlV0svOdhILBV89N0DmiS4exfw5nJ
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

All syscon regmaps share the lockdep class of the regmap_init_mmio() call
site. On RK3588 the VO1 GRF calls clk_enable() under its regmap lock, while
the CRU's GRF gates take the SYS GRF regmap lock under enable_lock. Lockdep
reports a circular dependency and turns itself off.

Give each syscon its own class.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/mfd/syscon.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mfd/syscon.c b/drivers/mfd/syscon.c
index 21a7fcdd2737..e0d5558b3382 100644
--- a/drivers/mfd/syscon.c
+++ b/drivers/mfd/syscon.c
@@ -13,6 +13,7 @@
 #include <linux/err.h>
 #include <linux/hwspinlock.h>
 #include <linux/list.h>
+#include <linux/lockdep.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
@@ -29,6 +30,7 @@ struct syscon {
 	struct regmap *regmap;
 	struct reset_control *reset;
 	struct list_head list;
+	struct lock_class_key lock_key;
 };
 
 static const struct regmap_config syscon_regmap_config = {
@@ -62,6 +64,9 @@ static struct syscon *of_syscon_register(struct device_node *np, bool check_res)
 	if (!base)
 		return ERR_PTR(-ENOMEM);
 
+	lockdep_register_key(&syscon->lock_key);
+	syscon_config.lock_key = &syscon->lock_key;
+
 	/* Parse the device's DT node for an endianness specification */
 	if (of_property_read_bool(np, "big-endian"))
 		syscon_config.val_format_endian = REGMAP_ENDIAN_BIG;
@@ -162,6 +167,7 @@ static struct syscon *of_syscon_register(struct device_node *np, bool check_res)
 	regmap_exit(regmap);
 err_regmap:
 	iounmap(base);
+	lockdep_unregister_key(&syscon->lock_key);
 	return ERR_PTR(ret);
 }
 

-- 
2.55.0


