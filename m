Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608246;
	b=g+vQLVOq6c+XyJ0gy4TYvoeyn8CgGeePnOfqICvVkmakameezkY8xa1LYKv1oHqZT8fD
	 7MLEdwmYqqX3ky1Ij0PiM02cc5Hjsqs5yMMgQNxHewt/Hoed9MMDcUvPBBOPLPFvuTG6f
	 oQQhjRoP1rIRjje9pd0SshHGtMCmNll7cEE2rnqzOnZ37ufWterayvIK2Ey2HooDBoXtI
	 W/WlqFwcW8DvkjxiQNhx2YpKLHFGT0zu/zuRHBlKMLMe4NwKFkNCQKg0o4wtwiIJ/wg6q
	 087zOPIWTWDGKhiIBIyIhX8zRSrAWUbVvfnCOz9PbewS4cXohXPn6rhmYaHi6g4G9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608246;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=QQHLq512/vY4HsN8SquE4b26nT9GQ5EOn6yV9KHOoLuOYfZQ5YcwC0WLqqF1hoIrOZE3
	 mE5PKNfNPB1doJJ6bmyA+tndhc0LkflrgwAsDVhfG+C75+YxuzFIOR48oQ76OOnMU1XbE
	 u9K1w/LfNADPlCF9YeXajYcgYdMrdNulzfRhNPY+8ac9OCz+tsEDydu70QLh1yFUZLitG
	 L78LRfEcQMYdo7oOaJLV34/CPuD+ZMJ6lGUL1htMKc8JDZmkbyh5xGHlFGNhT7/mcbK4e
	 HWrS6yxd8e7WtZyWS4uBq5uvyt6JQN9l8Kjss9f/T74cV2O4BHEKxT67S7FszWL0Piw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6E8606A326
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 01:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6E8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LVXx3qOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
	b=LVXx3qOzDARACrfn2omyuPKjzNtZxNtTHKzuis2Wa6eUsNiL5d6W3Dh0lG19z/VCi+GU3X
	FqXIvPqHks+6zM0kg8mDPjmRyQYJRxyDui1inOdQJG+lVZjPcEU5pL/FBPF6YHSulivJS8
	edzwgLSaLb3ejuhMOgdV/8rOxcpTWsc=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-G-ZLTz3gNdScIPx_PHCh1g-1; Mon, 7 Dec 2026 01:50:42 +0000
X-MC-Unique: G-ZLTz3gNdScIPx_PHCh1g-1
X-Mimecast-MFC-AGG-ID: G-ZLTz3gNdScIPx_PHCh1g_1796608242
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so273241085a.3
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608242; x=1797213042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EE9g35WdkHKDWrClE529saz0tLcYrahLxoXujpS5Ero=;
        b=wNCqAS6Q8z0G0vA6JetQh1FVpmX3+lSIQzYgMWKhBqJuSRiJIkhZw7IeQzM4fWuKkF
         z1EoHGHfzjbWhmsJ2FN/Sdd9L8wXuJT/oh04pNjgl4QIlHv09xfLzWp4h9tlQar+Zoba
         sHy9rnRXnqXdvjxmBFkXy/pzUNBUcQyKknB7Aj6DhxLEblHvpd7HD6AeTX+ER5eaM6eA
         74zfzX6IU7TgWYaFfBw3xEHqAEHrzTJ4eQmh7igT+zp0pT5JAGmkg+JJaoCOkdSeTkTO
         fR/bkG7/3PGGlkcCuVA5IuIGSyzIUfS6SEf9uVnzPGYr1c0OKGHKUHuFOpvRdAH43CgA
         0XcA==
X-Forwarded-Encrypted: i=1; AL+hErE+67G4EIer87GZ5V8d5Xp7a5HhU2LOS2Q/ydX1xwtT9ro4gaGhKHYLJzsauwX/caK+sIlj/uzKPW4Z/A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/tbFHKKCOPi4c3tKq603YOxRETdksCEfie8suQ8BqnYfaGyV6H
	RwWkKO2nEW8zzl4bUWy9C7I1H1mbmLSu/C1tQ7IDiWAiwLbz4sHV9PjYiiKJ7oUh5oErlfXwFvl
	M9B9MhXWlSyLKurSc/NBius8kAucZHsMtTQIO58ZUvQHRP5deRG1zEqNLaRJCdNXN
X-Gm-Gg: AZFdTZcoG/blFHb/hpWH02or4BCHWnMItAyJG2CyAcr/RXLAf99Hh1UEhQ1G70R+V6u
	ZbbHHzjl+Xqx+eQM9O5aFMJZuq3YA8e3tGegeCWyFed3bv80jiu2lOX0sMEXBz0DTn+kb8N3c3Q
	zLOeSX/26dy5rSLdwFfib4LIeVLcvsQDvK+7jJvBPxhcIgZAME1GF+gp4d2LHxevxwxgtZVqFEs
	LjFGSKY5YZVFKUWZxaTvoprf3Z3YmiaWvc14m6E3Lt8eLFZ9TC98YQG/oiP7/IdSlmLLzHJFynn
	uZ07JP7sk2n3LT0K5zfzCkmcptwjz+mrrEzQtobWin2Kfw9MfJLSmZ9RNp0UH+u+bSf+trU1tub
	89qUjLcEsubxU+JZw31VwRSwvCjf8ij5gPVelwv7kPRXROAWs6cqIMCqQzuKDqkMaEpzsE8KACG
	bQIYs9JxRon9663KjNlF00zATriIzgLrbegN5aFzyzn9xib6GkYNRgfg1x
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386384785a.20.1796608242012;
        Sun, 06 Dec 2026 17:50:42 -0800 (PST)
X-Received: by 2002:a05:620a:448a:b0:94a:a94:44f7 with SMTP id af79cd13be357-94a827926c2mr1386381985a.20.1796608241497;
        Sun, 06 Dec 2026 17:50:41 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:40 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:37 -0500
Subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=3428; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=xrWBZXfoyjbD1oK5y04fQonlH6Uh78aUN4QC68b3dhk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5+vZAXJN/51VezWWLvCb+QAzHal+59snQ/wNSvx
 Phze7loRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNJYWZk2NBcse4sX2mayqoj
 FRtihQ2k70tIel6w22Wrs3dr8oGaSEaGza/TVu/aycj0guPouwOv9Y3fOnGuFyy4FLgp6TUTl7s
 cBwA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JAWrP9TmhVGCCDKBN3Cswn6HBjhytmhsKNlod5WSi5Q_1796608242
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
 include/linux/device.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d4a0..3d35becbc076 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -11,12 +11,14 @@
 #include <linux/acpi.h>
 #include <linux/blkdev.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/cpufreq.h>
 #include <linux/device.h>
 #include <linux/dma-map-ops.h> /* for dma_default_coherent */
 #include <linux/err.h>
 #include <linux/fwnode.h>
 #include <linux/init.h>
+#include <linux/interconnect-provider.h>
 #include <linux/kdev_t.h>
 #include <linux/kstrtox.h>
 #include <linux/module.h>
@@ -25,6 +27,7 @@
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
@@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(device_initialize);
 
+/**
+ * dev_shared_sync_state - shared sync_state callback for multi-resource devices
+ * @dev: device whose consumers have all probed
+ *
+ * A single device node can be a provider for several kinds of resources at
+ * once (clocks, interconnects, power domains, ...), but the driver core only
+ * allows a single sync_state callback per device.  Rather than have each
+ * framework install its own (mutually exclusive) callback, the clk, icc and
+ * genpd subsystems all install this one shared callback via
+ * dev_set_drv_sync_state().  Because they install the same function pointer,
+ * there is no collision, and every relevant framework gets a chance to run its
+ * sync_state handling once all consumers of @dev have probed.
+ */
+void dev_shared_sync_state(struct device *dev)
+{
+#if IS_ENABLED(CONFIG_COMMON_CLK)
+	clk_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_INTERCONNECT)
+	icc_sync_state(dev);
+#endif
+#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
+	genpd_sync_state(dev);
+#endif
+}
+EXPORT_SYMBOL_GPL(dev_shared_sync_state);
+
 struct kobject *virtual_device_parent(void)
 {
 	static struct kobject *virtual_dir = NULL;
diff --git a/include/linux/device.h b/include/linux/device.h
index 429e39f647cf..6303c99763ba 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct device *dev,
 	return 0;
 }
 
+void dev_shared_sync_state(struct device *dev);
+
 static inline void dev_set_removable(struct device *dev,
 				     enum device_removable removable)
 {

-- 
2.56.1

