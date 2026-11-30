Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070089;
	b=XSSWNpd/lBUyFzwRDo6wX6aycI+elVSHkoFYQcD/BhX0PVwMiLj289a5fyL6KAEuBYgi
	 7P88ZOoVRBq405iATEsuOGJoXB9bEkSessm3SX9DgeSgrvyFVpImMJKm2oOAYw/SvcNni
	 wxlLhtjYluZwlV7yCWIAnLkrt0zy+FkUrQcuG9+uK2rRJcgikImXXheWZJo/Kl3KKGp87
	 DDhEkE5dZ4kxaMKd9U5oqXdzrxkHvJxaFSwg0uWQnBEyKUyAYg6ZxlQW2UNzEBoGiW1zg
	 SSZnZZT/DGz7ulQmly8jr5uDhdNlrTyiR4+KU7QpqVVGd5nbm16utscQzAl1vtJSrMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBkh2R1uYVL+qcnfn/4KgJCG/BM7bllYA14Ck/lOuz4=;
	b=KgcKR5WrO2+Id9OnWGz65KjuNiXG6vswvQ1V5DXeYAl71wtp1OM0wNS6BpUIMU3HdGHN
	 riL/IVEH+gvNz3bndNqHylyjE8I0LqMYK9ISDqjvj9KNbAvM24XZXq8OSUsi3JdbIMF32
	 jC6kUo01U3OIWeVe9PIVGP9LxtNj08aFLB5HWwgzdwihdgjcHKG4RL089FcNrvhkUG8hS
	 YJu+2tXaZi7umhUQYtgY+tvXUwvecrbVbn/m86NsE6gD9CXdQLsPV/uUpWJKvy92KLHJq
	 mn3AhB5wlu6s12KiMNb6X6/zAdgeFWF5uxZYlOSfYWLLHbVJjpDo52Im82ORCbfFE6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3NUB1aJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B09606A31A;
	Mon, 30 Nov 2026 20:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3NUB1aJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070089;
	b=mwN4pwxaLJUojgxkuUaz8H/AYtzg4POzYcnNwxaIje4lTVvanVvHMFbH5IWG8YE/KTj4
	 3eSPu7YPXOpsp362JdQbOhf+lOj5C2ZpU6a7Nwz7IG9jLu5Z2Kzm0Neoc1Z1PppvUVD96
	 YH6kWKYJ6pIRbP+fv6+VgxLzCHWagH6iM0qqY/1P4sPRfSbphPv8x/CYVPfep2IIE0fZ3
	 DozRnSA/+xSYnxhstYq+TTqWziKJkp3vqfPR0oyxFID6Ln0O466s4PBDQJEWnjyEGkTzQ
	 DUA/fodcU+sPFt2RuFiii7r5G4BUk7kT0Vwl6WKfTCKRv5bccDYO+u5dwhrJbmVydnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070089;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBkh2R1uYVL+qcnfn/4KgJCG/BM7bllYA14Ck/lOuz4=;
	b=J27jt36sOmD87VrWVIy56Oj1sjWARYg/GH8whcpjSdvDPqeZWNwH2Z/e4d0YR74n4fn+
	 oUOYkGwDIad75UVV1M1Pp3WPSAkK8HI82WcGP26LNkqhVS+nY5YJAt3QfdAtret9UeQLv
	 UBgVwymTkYDD2YwFQOa9DY2BvxTi/tBcJvYLdEwJhyzcW7jpLk+KrXd3u92+4aJJ/0UiK
	 0Lk3eAjf/IwqaiPy/OvapzWpPbK5Nd1dliPn7NK3o46vYtgdstWp6Y+9u5q/Z63V4KohX
	 fV2aGM6XqZRC6zaUK/yi9V6tb2/slChn/abj1QyI5CUCt5YqqXv6oSTSErFBgJawEvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29A2A1F00897;
	Mon, 30 Nov 2026 20:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070089;
	bh=GBkh2R1uYVL+qcnfn/4KgJCG/BM7bllYA14Ck/lOuz4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S3NUB1aJlfnEt8o6lWMc46ccpwHxggHiS4909O4hXncLubrfNXnAc8y+mwxlsKN1A
	 Yl94lBePhEmMfVS/XD+B0jTZlfF5qmORfXoMnla3W3FpIpbLIgqBBrRtPG0ZcHzNb/
	 e4CSz/VvKnRDra12KD3kuCGEX9Zw0ATOhhQv5aJ1VvixQLe00NKpe0Ue7U0CIyX/kU
	 FweLykJ7HRzBM3nI5E32dPttU+GrGczRHY2ecrnNZe3ufv/rrnsUBfzEfqTdQmK+gn
	 l9zQkyZQhgiz8YILY4XuUP1HYlDRiL1NdNrvrqfdrmprKI70B3KxJotDvZRLlGX8+T
	 tr96npwCIEnqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B058C4E9CD;
	Mon, 30 Nov 2026 20:21:21 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 20:21:22 +0000
Subject: [PATCH 2/2] regmap: mmio: Free the context if regmap init fails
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
Message-Id: <20261130-regmap-devm-ctx-v1-2-cfabbeaadee8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070081; l=1946;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=2ks5NTL22DBm9SXl9sr8SKF21OinyVhmA3II7pqSs0U=;
 b=ejXe4X0xNrT4fOOLLG7qFAgMHoSMXYXkci/jQvxt9iXH59aymrrDzUuBdTGfV4rHononP8QQQ
 trE9O4bt8N8BYC3Beb6JenhK2823S6ib7uVJA2RhRKZpZHdCaoRHB6i
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The MMIO context is freed only by regmap_exit(), so it leaks, together
with its prepared clock, when __regmap_init() or __devm_regmap_init()
fails. Free it on that error.

The devm part needs the previous patch: without it a failed devres
add has already freed the context.

Fixes: 45f5ff8107a8 ("regmap: add MMIO bus support")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/base/regmap/regmap-mmio.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/base/regmap/regmap-mmio.c b/drivers/base/regmap/regmap-mmio.c
index 6adbc950877c..a7eeb9498cd2 100644
--- a/drivers/base/regmap/regmap-mmio.c
+++ b/drivers/base/regmap/regmap-mmio.c
@@ -559,13 +559,18 @@ struct regmap *__regmap_init_mmio_clk(struct device *dev, const char *clk_id,
 				      const char *lock_name)
 {
 	struct regmap_mmio_context *ctx;
+	struct regmap *map;
 
 	ctx = regmap_mmio_gen_context(dev, clk_id, regs, config);
 	if (IS_ERR(ctx))
 		return ERR_CAST(ctx);
 
-	return __regmap_init(dev, &regmap_mmio, ctx, config,
-			     lock_key, lock_name);
+	map = __regmap_init(dev, &regmap_mmio, ctx, config,
+			    lock_key, lock_name);
+	if (IS_ERR(map))
+		regmap_mmio_free_context(ctx);
+
+	return map;
 }
 EXPORT_SYMBOL_GPL(__regmap_init_mmio_clk);
 
@@ -577,13 +582,18 @@ struct regmap *__devm_regmap_init_mmio_clk(struct device *dev,
 					   const char *lock_name)
 {
 	struct regmap_mmio_context *ctx;
+	struct regmap *map;
 
 	ctx = regmap_mmio_gen_context(dev, clk_id, regs, config);
 	if (IS_ERR(ctx))
 		return ERR_CAST(ctx);
 
-	return __devm_regmap_init(dev, &regmap_mmio, ctx, config,
-				  lock_key, lock_name);
+	map = __devm_regmap_init(dev, &regmap_mmio, ctx, config,
+				 lock_key, lock_name);
+	if (IS_ERR(map))
+		regmap_mmio_free_context(ctx);
+
+	return map;
 }
 EXPORT_SYMBOL_GPL(__devm_regmap_init_mmio_clk);
 

-- 
2.55.0


