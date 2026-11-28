Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908330;
	b=SothJSWhDxRJAQX59rbqZQdUs2tgto+EJEu6N5fZ2/DOtBIV5sVGLY7wtQeQzhBc5WMC
	 XrQmcWtmqrMxZaql3PYV+APMSUtU7x8nNWrYWMBfh1Mw2OPklGypwzDO2zNtcPMbEpG9I
	 xBbH7Og7R43F0vCicH4utbeP8qLpslpQNsYCuAJu5BjWwaufu2xCrS68g3F+ZfPtlRaWg
	 Nvl3Xhu0tN4Mp+NQdQG6XMJfWWl5iae7uh9+IWHYENXQP9jfEOs3J5UAMTdjtfSQl3op7
	 zWyKwGZl8nHLHEdEhaomArslAZkGwX+lZwOGhDo66tfld7P5c9sqr9jtkDdN3UMosCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
	b=xir6wOz34YYfnkDYtjY48wVH/zZ6bd4mnOvBKhh+tg6t6lRXwHmIyRWhSrBsgqy/Pvbl
	 pCayUNoFapSXUvPJzq48X+RPn0dysx0bqchLCsG/9IYwPDrh2nc7DCJDAM7uUTLgBGuXf
	 osUeuwPCI/X/8pFuJ7uVh+7YzguexU6hFP1DIQ9/rXwMjA9+2pL1At3omTQS+fB++UMCi
	 BGlTRrsGqJ5ZifuoO3F6F0RZZBfDzcZK5FnlGK5d3rOfRSXxOgHifTW3IMJP4ozIY+AG8
	 vhtobovUlT/8S6Zr/mKPwFtbW9QbojheU6YTl/aKsbxc/fyhBdVrFfrVPOvPeQbIQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zy0lEsZd;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606D6606A326
	for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 23:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606D6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zy0lEsZd
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-14394530ec6so3591182c88.1
        for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 15:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908329; x=1796513129; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=Zy0lEsZdLDZudCGi5B4ztk0fIqlR+wsMnFtxZQ//kuFQB8FO/C0xOuPvGY9MvQnKAV
         KGBzJ5XutaRzo3N7PvZDHgli+IofMHrEuN1QKBXdPqweesI7vet5ivdLWWn2Nql4n36k
         bYkW0fuD7W/j/HY3kHzKzz+CSUUQjukzP5cGkLOd266SnhyZ89z7z/U1WrpR7NZoSDIy
         1Trl/Dbkb3n7KVEOokD5+z8niOIFAOHGSTDlGQEv2if941jLi8xtpFGaSfqbWj8Hr4tX
         4i/DZ/H6zpIxPurkZ6kCoMIdKvOcgpEtQbJloP9wdRobGBVp65l8WmJ9h119q/TpjDYp
         wBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908329; x=1796513129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=bKFtMoGs35UHFSr4xZpjeG74LEBCxvyAFxxntXJ75h8yF0sNwMBRgjMV7DVYIhFGt0
         aA8NT+zmMJ3Jl1QnMui/MAgYoZCf6pgoTn31wU033YxLjVIYuX0tncpUOuJVb+mIepjU
         qiqNdVJ4/y8kixPFOyhn7lz/e+Y3pnRW6gimw5UV4zyJ/hgNCs7IJN6usbTtTWOD1H+x
         0ugkzxDXKOTX5pvrpkkK+QfonaJ2lx5z6pHs9VdxXLG7wHc0NpYdPs/EgrAfVNmHmaN3
         k1xG+NL/Ad27hFAr1lVPFn/gkSlzr9HXMln+1OFLeHFjL8+ivZkCyQ4dMcuPtAlK/FQl
         z5SQ==
X-Forwarded-Encrypted: i=1; AL+hErGHYUZl2htU1XlJU8Ci9dBChBylmkxTrNVBfuXleuqZVodNu6z0MjFXSxksY1NVuh2uGVCTk2NkpVwJBA==@lists.linux.dev
X-Gm-Message-State: APuU4Z82ORfe3ptIxRgZv5ONkV9vx+zjQPSJrBXuEH52OqbN2K6G4ULB
	c7pQ9x/9H4tRvxTyxhvuG6jWXjhc1rp+wnVQHf+qyJq1/9PdKmBOOC79
X-Gm-Gg: AZFdTZf2sLtgE8BGo2SwlZhRTKyYovN0f/rrKYh7PeJHYdVbMXrcwiQSgzINTh3Jz//
	47gcA6c0ib5J4i6rjzY6507XxzGX1r9GhQWMpHYodAezdNAGduAWURWAkqQNmAoCd+zCNR9jUKj
	MWVt+N0IxoST1FZqhsKU2Tlzbw4zqlWuG6/Pnj818xcZeQrIFr0/vZ/DO82mFmFplc/iYezlLYs
	TQqVN28F5vOaAoJpL8Uviu15JIk9O4nizsaMa+V9FHoQ3+PhW16dGKT/07Rq9w3NvwsxOJ6kAYN
	qs2EQuj6yDP44NwwFed2CD9nEyk37ZJOtf5MNtVVyAyNzFWVAa/oK6ivm7T1Au0lBgrO3rPCmqa
	Sb6h+w4ZEz8jBKZJRg+4lIPoeTHj8McSKUfARQjTtGbP5prvBZgnLs+tcwhL27Ox9P4jD/vV5o+
	PU+L7j9ECf9UZWZZa+CfXaZsRz+VDdssDjmXoOY1SXy7UGC21iDRD7ZvrNPBiovTCLlVLuY89gU
	HlI1dVPpUiQRczRZM16nloa/3NYv1qwN9+F97mxc6WdcdJPMvxENFp/t5ehqyi8tAlXa5GgbsoZ
	dCATtw3jxZmQ2RFN/9eFEUnf6N1orNeAy9aW/Dhxt3YDM/bKFUhS4+eSCGWSC7v6
X-Received: by 2002:a05:7023:b18:b0:168:3243:c937 with SMTP id a92af1059eb24-1b5568bcb9amr34237563c88.16.1795908329304;
        Sat, 28 Nov 2026 15:25:29 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm77413157c88.6.2026.11.28.15.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:25:28 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
Date: Sun, 29 Nov 2026 08:25:09 +0900
Message-Id: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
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

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is bound, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Dmitry suggested doing this in the driver core instead of in each
driver [1].

- It fixes rebinding of the platform and SPI drivers in [1], for
  example rtc-snvs and snvs_pwrkey, which I tested.
- Only wake IRQs set while a driver is bound are cleared. The PCI
  WAKE# IRQ, set in pci_device_add(), is kept.
- I checked all 64 callers of the wake IRQ setters. None sets a wake
  IRQ on another device that has its own driver.
- Wakeup sources from device_init_wakeup() are not changed. Drivers
  that check its return value, like rtc-atcrtc100, still need
  devm_device_init_wakeup() to bind again.

I'm holding v2 of [1] until this is decided.

[1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp

I used an AI assistant (Claude) to find this and write the change.

 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..06ebe7ee8 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map = NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceea..e8b7611ec 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DRIVER_BOUND		BIT(4)
 
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
 
 #ifdef CONFIG_PM_SLEEP
 
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
 
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0fa5..6280c007c 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, struct wake_irq *wirq)
 		return -EEXIST;
 	}
 
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |= WAKE_IRQ_DRIVER_BOUND;
+
 	dev->power.wakeirq = wirq;
 	device_wakeup_attach_irq(dev, wirq);
 
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
 
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bound
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq = dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device *dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
 
-	wirq->status = WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |= WAKE_IRQ_DEDICATED_ALLOCATED | flag;
 
 	return err;
 
-- 
2.43.0

