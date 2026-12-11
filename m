Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988984;
	b=LYJlm13eB0llnw1JLXa+I0J9ZjqbnYkdStdyEMAVxSeSsde0I84FMbLn5neUWRl3oLz/
	 oQo4z13vwwfeL2FHTT4i110dKz7hPIlzio9NIGFNn1nonYAwxDHRQaKV9xo0X37vehaGy
	 egtpQSzv+v6BjiSbJGGFGGUo9IBZZwTvXt5dtZGMSC6Ki6f3PmdkOPKyUFKa7j4CY49iC
	 YF4dPpNZiBe1hqQcqRUHkmQPigyiHkSPMQw9qOSvAxgtuh8TNgOUug472RecMUu3XYROc
	 sBxtstLDSgHoCeAOQfmr/MmIoGZQt4tPOEAtBDErpM3LSiVOXwtfUetjl+hw2pQdtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vhg5cOrIosM2jemY9PifdYFllpwfkFwtWqw/E4enNjk=;
	b=3yexn6u1lpNipFPItZmMVTVshqndKJutdq4Nhv4smp7egPvU/j0R1fGt7r5+V6ivp/yH
	 avJitrXcJ5kcz0UAKeb3VmqUDqAinfGI2+h94oaDNU5qThmFz5M8ZZBzlyOx/BTPU8wQ8
	 5yWhIPoJwMYkI6pm9IDfwJorSvs4Xzl4e28ia3NYXFxPFroAKcgvv+gxIB7cBQEQ/n6vR
	 85/0gYduwpAIYkUElsbG43SA3guMdhksReantdQbaoaoR0psMs1aAsncF4zAqeBgO1oHj
	 wVNUBBvPhonkU+4pv+v/9tTIN22fblpKKy1D3Au4KMvNlQQ1wo1XF0AJZm1/fECky+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m209ynOf;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA14606A31D
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 11:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m209ynOf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6109595e9.3
        for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 03:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988982; x=1797593782; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vhg5cOrIosM2jemY9PifdYFllpwfkFwtWqw/E4enNjk=;
        b=m209ynOf5TzgCINe3hmqXO/WI9f5KQqoIT/CVwc4mAtfB9TR4wt8Z6hipzy2JpKk2a
         9lgZSEUv2u0EOuXJRy6AuVtbCjnd8eMM+0nPuK4bqY9wY7wpMGyVjbG+UWZ05hcfIdop
         0n8cO2vEvMn1iU8uYFKJW/5j7o4tfymKX/0y/U069dLshfBAMqTifBPU03jyPU90rfXz
         t4JB/L3llumBrA676NUEne6rwVONpK3dxBgU0paeFlbYR0eMetR4XZqlYMgSNxXRLNZ0
         0E4iQisxbvpnspyx+xUjCBGD1+2U1eaCAiu5KfSkRdUM3npdcdehAwuX7oPFJgX9sxjt
         Jo2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988982; x=1797593782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vhg5cOrIosM2jemY9PifdYFllpwfkFwtWqw/E4enNjk=;
        b=aZplR5DCou4hPE63eh0unBDe19d4nMXy5ODJKsrnBCkCR3WRQLl8XikrTMbAtau2+b
         aoQqGc/vkR+d8ONAQc+uCZMvx0101POjSXOEm707GPrXeI0k+YAr3Z6TeMdh+uptq4I8
         EuIvvL4EhueHalDRR4QFIbH/ATCAEGThGnn93kMA4uuAIa8FGHoLVkZmzO/PMI7ZwiC7
         dpRGQ8u7AKf4ws4ozVqChH6lYN/nNTb8d68lRiNrdgTeMooUAR8PkClKoCgwjxTvEjMI
         IipQygyeKRqS95hpUYDW/DFjpy8YEvrqqRVPHLgCkVTsB+cx6/r8y2XeqQPEoYY13hxv
         SyUw==
X-Forwarded-Encrypted: i=1; AL+hErGIr/L7A5RjsX5sFdtJOpcZqw9IypFI6pHdbgr4la90qkhM90MdcNKpQuRScGY0njZdINh+Q3yvd9CEvg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Fo65FeZ1GQGgYT6jvLUymGMiPC9ao8Cafus6cicceVcslyrvT
	nSqAQ7NzMGZqWciK6m1Ypn+g9yyp0fAPT59zXf+FXGPlADCYsQB6Kn9r
X-Gm-Gg: AZFdTZcPNKfIe0ksV+Shopi4vJhT3Bt1yP06MDZRS9uOeFh0GOcQosI5XD6BEe1l8dz
	LIeyGYhCD3HIzqPiiFzwahg/lwomWgtOG2Vhj7i8jSY0teeY0xs3Fj5sobtHjrmgToA1FFMFYJU
	xX+EVujKxz9dp68GSSRug5b28y8y/1vckoWo2WE99uyaHwb0QlzMDzBmHb/VES4aJ3+S3bf29S+
	WpcobZNOgRFdtMtv4JZMPP+yjIT4jqy3nQWcF6VYlDd0piOGZWKPWQ0IlUwOFF7AedVV09TPbgc
	svQXhVPdr6XNvxntCBsvG9lj538qXnR4vRu88Bylvxbv90HdrdsI9OLm4PHTtQN/QjG3uutd2rP
	LHVKYPgUItLdBXHJTp07P6Wvs7yaySgA4xwVPZxgHvRS/GqQuUAiZ5/x15CEfRJoCYrRgs67GWf
	vrxbePmeYrkV3WQqfmGc5v1iconu3xPJpA4XqHC2+0mbPL+vTf6u+QLV31jVm7+Y9zzaA/9fZVX
	NI25RGUcfQct/tiL2as4BHhjvsgnm8iHiZsXR3xxxRs/6husn7uWK+Q+JaoshK8BEkUENbuFVrV
	aeKk7e+xFH+R2riAoTjXwS+4Z7mmWjx+brF76aAM6+5FoGsBM70=
X-Received: by 2002:a05:600c:8b48:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc279f8ae9mr39131775e9.10.1796988982065;
        Fri, 11 Dec 2026 03:36:22 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm45578685e9.2.2026.12.11.03.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:36:21 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] driver core: fw_devlink: Don't link a fwnode to itself
Date: Fri, 11 Dec 2026 12:36:19 +0100
Message-ID: <20261211113620.798597-1-angelo.compagnucci@gmail.com>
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

A node can list itself as a supplier. The GIC is the common case: its
"interrupts" property holds the maintenance interrupt, and its
interrupt parent is the GIC itself, often inherited from the root node.

fw_devlink then adds a fwnode link from the GIC to the GIC. The cycle
detection finds it, and every boot prints:

  /soc/interrupt-controller@16001000: Fixed dependency cycle(s) with /soc/interrupt-controller@16001000

This shows up on the SigmaStar SSD202D and on the Rockchip RV1106.

A device can't be its own supplier, so the link is useless. Before
commit 4a032827daa8 ("of: property: Simplify of_link_to_phandle()"),
of_link_to_phandle() refused it, because the consumer was seen as an
ancestor of the supplier.

Ignore such links in __fwnode_link_add(). This covers every firmware
type and also the consumers moved to a parent node.

Fixes: 4a032827daa8 ("of: property: Simplify of_link_to_phandle()")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/base/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 9ac1f18c6b2eb..b57606d9fa065 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -63,13 +63,17 @@ static struct workqueue_struct *device_link_wq;
  * after doing that.
  *
  * Attempts to create duplicate links between the same pair of fwnode handles
- * are ignored and there is no reference counting.
+ * are ignored and there is no reference counting. A link from a fwnode to
+ * itself is ignored too: a device can't be its own supplier.
  */
 static int __fwnode_link_add(struct fwnode_handle *con,
 			     struct fwnode_handle *sup, u8 flags)
 {
 	struct fwnode_link *link;
 
+	if (con == sup)
+		return 0;
+
 	list_for_each_entry(link, &sup->consumers, s_hook)
 		if (link->consumer == con) {
 			link->flags |= flags;

base-commit: 5d06c4fafb59def5ebb3bea6fb90d19a1840c9ca
-- 
2.53.0

