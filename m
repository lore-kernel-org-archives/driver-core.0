Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070093;
	b=5Kvnj41l0coDg9F5nrNK3X4Iskfet7kdl1cATg/plcRAFhiNMnMK8ARIstnAitGQwGFT
	 YgJr//p8qrgJhwaLD0j2devh69mg8Qcl8KbD/LgtLM71FHnbBUqatxr4uGgDIbnIET79c
	 ciWluakLSY7qvcaZmym/5l1HV8uvAqbg/prP+fOj+clFVBxQOwYHNabc02lADry4+0M9l
	 ujefTNFyDdyZcW9dlopjSue71QYT90liSx56YaxL/r1gMFYIqIfWU62VfwKxSRzt0WMPP
	 anodHicEZtXmgdCGi+E1BmUwhj/fLYZ+NGlECW9n43OSK8W2OfwM7A60nKTHf0SZ4JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VZC8xUsubn/eK7Ttn+LAhH43uPAjIrYy5hwjB6LPMao=;
	b=DTahqQkyW2kG48GaQXqWz3dqtN5FM4oTyfHZ0KAEpPGWNIadfllFhcasrWfvHw2zw/7d
	 gKaDSOs/QnXAyIt5gT7hW/ujoUUeIaZ7JbMvZiq6PlvDErPWbZnKPy9pLnPOCZ3ZS/QD3
	 kHSKqePF5PnAY71QY3eSGBIQuAfcZLxeMS1mE9DjmW7Xec7bvnk8Zd4gkCxrMb//0L0HV
	 jbbapR5aGX6ukQBZgwsMm9JdNHmUtK4+0eQgCDjQZoICa4fCSQUqsi44ZrRgLQtPbYAHC
	 7QJNKNVutl5C8FRBPePduEWMtCKZ6VXWqwEetqh680OoDDPPV+R614fYbuVXltL3G1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bryL8E+A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0750C606A320;
	Mon, 30 Nov 2026 20:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bryL8E+A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070092;
	b=Imhn6bU1vRyOCe8fYQU0+yO2M86tprxf2ue1JUQBGyB94z8P7JU2KtBZQszqh1QddZk0
	 uHqrqTpYjovE4i7QRt/yeqd0KKfEQmpC0b92dAZ3Sqxboepdqm6DC++/mZGccnfYPONRG
	 EhukGY8YCtPNO7Nq0G5fWRfHpAKvMcemNojVHL1H4TVcF+JpSy3ssj0sLWw6Yi7ZZZoCS
	 Xq/M8vyop/dNlxOEtxnkrjMadeBEL6umpGt+dfL04SuH9FRCnzE0qNewi1JggVerING6Q
	 M23DzYjut1FEeQdpG++bJYzqMzB3HAaqfY21Dyd71cyFfP1D/bCE+3b/AAgK7bXS2uQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VZC8xUsubn/eK7Ttn+LAhH43uPAjIrYy5hwjB6LPMao=;
	b=JxBj6J34EcZKtYYfXMglA5kJLfVzekOoSnBfir3v/ElvYeUCDh0h0pvW+5FlykvdAqu9
	 aCXULM1Cduj8n7DKGgFghy14AA/GEMYLtSkeF+v6ZeoXp4gIeIIKGbT8yr8HeuMdwSaDs
	 l5mvqZ5hx+KNO7K9ZP62tJM2Q9GGwapXLKFS3tr3DzyRpnWx6k2wuK1s6YJT5FSjv/0o6
	 tHl10kGF1q2ITxIZp+7Hxcjx7lECETgIh/eGNrDWYl1Gr12ot5s06wlKtPXf7IkzCC8Pf
	 dVOLqXWk3aSmAt9ij1cfMOG5CwJfrmVRoN2xbPzUwLJjCYsD4w/pafQb8zrViqc1x7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 079AC1F0089A;
	Mon, 30 Nov 2026 20:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070092;
	bh=VZC8xUsubn/eK7Ttn+LAhH43uPAjIrYy5hwjB6LPMao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bryL8E+AjU2idY5BrM8kr6uOngSSAnU3GOICAQQHcxMFpUXpng5DNE3G1EuGiRX5g
	 WpR5ujiJTZa0/eAXhUlcJOOdSvnas7HV4+GYbFi5JleTZS6QvOFH0h2mMfR5pjI9I+
	 rTHFFvKzv1udkRAajl7He0rwsNdG01kse0dwjgokEk7ddowRL8cOrUeAPL5tHZXzcN
	 CJtVkFg/IsZ5vmFWLR+Tn509YWcZVk/JhgUqP9nuzgnGU3vJBwTAaBVBEuzHWrQQsZ
	 ueJ6aNpDhTWTReO989QMUwMdTLh3cPMlilS3MUGc9CIUqzFPJDHlW+Ht3NcUvIRU1M
	 qTnirPcc60tVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DE654E9CA;
	Mon, 30 Nov 2026 20:21:21 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 20:21:21 +0000
Subject: [PATCH 1/2] regmap: Don't free the bus context when devm init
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
Message-Id: <20261130-regmap-devm-ctx-v1-1-cfabbeaadee8@gmail.com>
References: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
In-Reply-To: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
 Xu Yilun <yilun.xu@intel.com>, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070081; l=1775;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=O9k7AteiXyotmx4hkyuQ6mt4oU9HN6c9m4N6o6rT0uw=;
 b=SmqbHBJIoOTKiaPzVgm6bTTszhiCEy9pZlndcMnPolMoZLfuWD1sT6jCBfaf2DcxyC7ltZQ67
 9gEgm23x2nUAde5eiwaTBvXxqB7waaJZYaVMtSb56lODQr9Ww9P3gE0
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Since the devres is added after __regmap_init(), a failure to add it
runs regmap_exit(), which frees the bus context. Callers that free
their context when __devm_regmap_init() fails (spi-avmm, sch56xx) then
free it twice.

Allocate the devres before __regmap_init() again.

Fixes: b1ef855c6260 ("regmap: Simplify devres handling")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/base/regmap/regmap.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index 0ba82fcc55bf..b4e07f8d6e91 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -1212,9 +1212,9 @@ struct regmap *__regmap_init(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(__regmap_init);
 
-static void devm_regmap_release(void *regmap)
+static void devm_regmap_release(struct device *dev, void *res)
 {
-	regmap_exit(regmap);
+	regmap_exit(*(struct regmap **)res);
 }
 
 struct regmap *__devm_regmap_init(struct device *dev,
@@ -1224,17 +1224,21 @@ struct regmap *__devm_regmap_init(struct device *dev,
 				  struct lock_class_key *lock_key,
 				  const char *lock_name)
 {
-	struct regmap *regmap;
-	int ret;
+	struct regmap **ptr, *regmap;
+
+	ptr = devres_alloc(devm_regmap_release, sizeof(*ptr), GFP_KERNEL);
+	if (!ptr)
+		return ERR_PTR(-ENOMEM);
 
 	regmap = __regmap_init(dev, bus, bus_context, config,
 			       lock_key, lock_name);
-	if (IS_ERR(regmap))
+	if (IS_ERR(regmap)) {
+		devres_free(ptr);
 		return regmap;
+	}
 
-	ret = devm_add_action_or_reset(dev, devm_regmap_release, regmap);
-	if (ret)
-		return ERR_PTR(ret);
+	*ptr = regmap;
+	devres_add(dev, ptr);
 
 	return regmap;
 }

-- 
2.55.0


