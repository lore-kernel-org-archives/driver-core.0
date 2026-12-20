Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761679;
	b=2CyILl+TQkHtgM4QUZ5N1H6PjtVj3iKcPJbGTg0SDw+5LfzjbRUeKnj7Wy16EeAzyAwc
	 wPjSn2JqBDVBtHhMVvZUgkH2cHh3tGz6nb/oMcGV/KU1EDTpa+z7/UrOvJwxpPYS6ce1d
	 4W7u8FF9QeztO8/soKiTacsGHLx3kqjNkyoSd/51S9FUgDcoX3jNOeaWRVN47Z1m+YTmv
	 aTKCx/Vhjq+RUqBlE/6Yqrt6rFHDbUqrPmQex6czsgIwGBoauKO1q7a5xs2r0dmbmiqUT
	 fqTkTkNzB53dOgEh6xnh9NzvP+BI0qezmXAN2lJvRG138zplvUEUfbwJewU0KvF8Alg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qq9rJhj3fee3xw1mHB/KVXODb2+pIrG8n1ezSOG+5ZI=;
	b=1DYYuAAjWmTKgtZfGLSM6fQhjod5lac6YU91eSXHBsIad3LCESwLtnyqmi38oFQMzZej
	 CEx7XSgsAQzzLwjESv9Au7hCEspX9i3964mpjKwV1ygb0apQWDmfNwoLNHh+zQzXyRReq
	 qY9BAIb/4pVaTRWSnrAy2BPp5MH7SSe10xydSmZ+YN2Vk3WUYXaK5h3y6k8x0TD0ZUKUY
	 BTJw2+4tgJNBwdQNyG25eE62/4wh7w/LAENJxf6kbj3xk2qDtfpK/5YHb3J6HMOU4wbEh
	 WhvrmZrnOUs+8wLRBFJ5BNGfgUaOFT3EZkzXFhJZ+uoqRRTwF/ELzk4Ho0KvYdZbTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWqEb8j9;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27923606A31A
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27923606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWqEb8j9
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so14964205ad.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761679; x=1798366479; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qq9rJhj3fee3xw1mHB/KVXODb2+pIrG8n1ezSOG+5ZI=;
        b=YWqEb8j9ndSynzORKCRTxeiysxqmliOMlBRbetvy5iyB0x8v2oR36ijmJ78iFwyFF7
         AA/ik9AhVJ4EEnZb5+SSOz0F13qjGh1YttZMFqqm6xJbDy4TiXnCsP2tuPuWvIHpMN7S
         ER6UrzBFMpYoLHvgVgm+AclK5HCYT1UeQVfx2Xx0BsFxFhfGy6mGQSs4RNnz+cbbIvIx
         Sp4qIUg2Z3aqC2nhTSoMTwcc80vBUAhTXNLuP/CN/1pYfUlEZFqPovb9WOeqhOKh/y37
         gT6hdJEmzKelDDtCC5JEXt3t7i5S2OWZopvUongjyAbaHw+/Ld49KZ4N3KrTsS7w56gQ
         9hGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761679; x=1798366479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qq9rJhj3fee3xw1mHB/KVXODb2+pIrG8n1ezSOG+5ZI=;
        b=jaeqF51b7mcPN5FiCdDER1PfKv5ctuVBxCHaw4+I4wF26hwfm4QlcnDPErwAtrzoev
         /9kuecjjwh3Q7wmuAjl1pCTC57WSu2haeLxx6lMYxn6fTdfl94V+VM7CIR5tlBqmNH3G
         2Bj9hyf64aZmJ1HqUR1NTvgrb+AgGA4TkJi99UqAQfI4KqJ6I3rr3cTrG5zKrsrBrzIH
         hLt+zaBKsjdhVBrGuzo/PZ6Gc9yw8oZbXZTf+AemSKvT+aA3TPefzHPIjEDd+GNnn4yw
         Jy9uoZboObPRdetz2C/WP6nFwqeEHVsSVFdld00O5ADe95THk1cK3JzesVH+SCne+gri
         YG7w==
X-Forwarded-Encrypted: i=1; AL+hErHBMzK6kIlCGFgR3sK1NuXjoI6RQz7RUqRjlIT79TPSjBoKoCQa+SzB9DIulcsYgMWL1eVA3zrfG8xD3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFeWzmSVEmENzvZly1Y65y/syVDvRivAYpuTB0Xmirr7YxKGFkC
	OQR1+mLRcSo9Z3mR/KABR+KZY6vGbZPWjzrKPsl8AvykCPL8c/PNjvsE
X-Gm-Gg: AZFdTZez26pMsSzTOJa3oIJFlRj+N7aH1qa8b3pB4MdRBy7mh00YFg0F+1NZFOIK9HR
	63tk/sTUX6u7tvkKECuAocaE/KZyTWVLNQ6vEz5uB8tpNgQnFL3Z8lOXKUuSOTQR65b+0KNouqo
	SD7RBzvv+1L4AQXqrfizz0LTweimyNPmyq5ZE7Oc98kVfWA0VP9W7LgT1J6vSKwsVxJaJpB95PS
	DFRhZLUm1CVNajAtt0JLPx6Krlv4CWBW6cjC5YlWcV8C2Y8YqzeTT/fLMu2fuB3sbbjyQF1Fo5E
	qsM+lo1lhKS/J6JemEcKj9MLktPpickASoHs8EcR17E5KKCz2NrDsiz/J/vVwZifc+yI67xY8Bk
	o0gXrg9DgluTSUPZw0cVcPoXIVh8oFCis2aD/TnIL6QGYE6yIkRAs7DyJd4C7yYj8JJXy5myFhW
	+khdXwLO1fyDLP97bvy1dhEJN6NFbdRB+v46bUqriCUYOX8zYsgRALcVXbS2ZchhvPsb9U8BUGN
	PJjZnbvEZb9BaPmJdZzO2ecn0p/4vehWeNNNJnQYZdLCzsqcJHq5fO0FPj2Je6c3dW9rGhZjzE9
	e8tOOJwqkaRz+N6C2xXZbX5v7AG5w0jf
X-Received: by 2002:a17:902:d58d:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f58cb322b8mr31218845ad.7.1797761678362;
        Sun, 20 Dec 2026 02:14:38 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:38 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/9] gpiolib: add explicit bank ID to gpio_chip and gpio_device
Date: Sun, 20 Dec 2026 18:14:03 +0800
Message-ID: <20261220101410.70485-3-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

Multi-bank GPIO controllers that register multiple gpio_chips under a
single firmware node have no generic, bidirectional bank identifier on
struct gpio_chip or struct gpio_device. The existing
of_node_instance_match() callback is one-way and OF-only, so callers
holding a gpio_device cannot query its bank ID and gpiolib cannot look
up a specific bank by (fwnode, bank_id).

Add bank_id and has_bank_id fields to struct gpio_chip and struct
gpio_device along with gpiochip_set_bank_id(), export
gpio_device_get_bank_id(), and add internal
gpio_device_find_by_fwnode_and_bank().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib.c      | 59 +++++++++++++++++++++++++++++++++++++
 drivers/gpio/gpiolib.h      |  7 +++++
 include/linux/gpio/driver.h | 19 ++++++++++++
 3 files changed, 85 insertions(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index e41289ff19..8610bbae2c 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -307,6 +307,20 @@ int gpio_device_get_base(struct gpio_device *gdev)
 }
 EXPORT_SYMBOL_GPL(gpio_device_get_base);
 
+/**
+ * gpio_device_get_bank_id() - Get the bank ID of this GPIO device
+ * @gdev: GPIO device
+ *
+ * Returns:
+ * Non-negative bank ID if the driver registered this GPIO device with an
+ * explicit bank ID, or -ENOENT otherwise.
+ */
+int gpio_device_get_bank_id(struct gpio_device *gdev)
+{
+	return gdev->has_bank_id ? gdev->bank_id : -ENOENT;
+}
+EXPORT_SYMBOL_GPL(gpio_device_get_bank_id);
+
 /**
  * gpio_device_get_label() - Get the label of this GPIO device
  * @gdev: GPIO device
@@ -1199,6 +1213,9 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	int base = 0;
 	int ret;
 
+	if (gc->bank_id && !gc->has_bank_id)
+		return -EINVAL;
+
 	gdev = kzalloc_obj(*gdev);
 	if (!gdev)
 		return -ENOMEM;
@@ -1254,6 +1271,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	}
 
 	gdev->can_sleep = gc->can_sleep;
+	gdev->bank_id = gc->bank_id;
+	gdev->has_bank_id = gc->has_bank_id;
 	rwlock_init(&gdev->line_state_lock);
 	RAW_INIT_NOTIFIER_HEAD(&gdev->line_state_notifier);
 	BLOCKING_INIT_NOTIFIER_HEAD(&gdev->device_notifier);
@@ -1568,6 +1587,46 @@ struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnod
 }
 EXPORT_SYMBOL_GPL(gpio_device_find_by_fwnode);
 
+struct gpio_fwnode_bank_match {
+	const struct fwnode_handle *fwnode;
+	u16 bank_id;
+};
+
+static int gpio_chip_match_by_fwnode_and_bank(struct gpio_chip *gc,
+					      const void *data)
+{
+	const struct gpio_fwnode_bank_match *m = data;
+
+	if (!gc->gpiodev->has_bank_id || gc->gpiodev->bank_id != m->bank_id)
+		return 0;
+
+	return gpio_chip_match_by_fwnode(gc, m->fwnode);
+}
+
+/**
+ * gpio_device_find_by_fwnode_and_bank() - find a GPIO device by fwnode and
+ *                                         explicit bank ID
+ * @fwnode: Firmware node to look up
+ * @bank_id: Bank ID to match
+ *
+ * This function may sleep.
+ *
+ * Returns:
+ * Reference to the matching GPIO device or NULL. The returned reference must
+ * be released with gpio_device_put().
+ */
+struct gpio_device *
+gpio_device_find_by_fwnode_and_bank(const struct fwnode_handle *fwnode,
+				    u16 bank_id)
+{
+	struct gpio_fwnode_bank_match match = {
+		.fwnode = fwnode,
+		.bank_id = bank_id,
+	};
+
+	return gpio_device_find(&match, gpio_chip_match_by_fwnode_and_bank);
+}
+
 /**
  * gpio_device_get() - Increase the reference count of this GPIO device
  * @gdev: GPIO device to increase the refcount for
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index d5eb47e5c5..8e5f450676 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -44,6 +44,8 @@ struct fwnode_handle;
  * implying that they cannot be used from atomic context
  * @base: GPIO base in the DEPRECATED global Linux GPIO numberspace, assigned
  * at device creation time.
+ * @bank_id: bank identifier for multi-bank controllers sharing a firmware node
+ * @has_bank_id: true when @bank_id is valid
  * @label: a descriptive name for the GPIO device, such as the part number
  * or name of the IP component in a System on Chip.
  * @data: per-instance data assigned by the driver
@@ -75,7 +77,9 @@ struct gpio_device {
 	spinlock_t		desc_lock;
 	unsigned int		base;
 	u16			ngpio;
+	u16			bank_id;
 	bool			can_sleep;
+	bool			has_bank_id;
 	const char		*label;
 	void			*data;
 	struct list_head        list;
@@ -282,6 +286,9 @@ int gpiochip_add_hog(struct gpio_chip *gc, struct fwnode_handle *fwnode);
 int gpiochip_get_ngpios(struct gpio_chip *gc, struct device *dev);
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 const char *gpiod_get_label(struct gpio_desc *desc);
+struct gpio_device *
+gpio_device_find_by_fwnode_and_bank(const struct fwnode_handle *fwnode,
+				    u16 bank_id);
 
 /* With descriptor prefix */
 
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index caea551802..83b394144a 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -388,6 +388,10 @@ struct gpio_irq_chip {
  * @offset: when multiple gpio chips belong to the same device this
  *	can be used as offset within the device so friendly names can
  *	be properly assigned.
+ * @bank_id: bank identifier for controllers registering multiple gpio_chips
+ *	on a single firmware node; valid only when @has_bank_id is true.
+ *	Drivers should use gpiochip_set_bank_id() to set it.
+ * @has_bank_id: flag indicating whether @bank_id is valid.
  * @names: if set, must be an array of strings to use as alternative
  *      names for the GPIOs in this chip. Any entry in the array
  *      may be NULL if there is no alias for the GPIO, however the
@@ -462,8 +466,10 @@ struct gpio_chip {
 	int			base;
 	u16			ngpio;
 	u16			offset;
+	u16			bank_id;
 	const char		*const *names;
 	bool			can_sleep;
+	bool			has_bank_id;
 
 #ifdef CONFIG_GPIOLIB_IRQCHIP
 	/*
@@ -526,6 +532,12 @@ struct gpio_chip {
 #endif /* CONFIG_OF_GPIO */
 };
 
+static inline void gpiochip_set_bank_id(struct gpio_chip *gc, u16 bank_id)
+{
+	gc->bank_id = bank_id;
+	gc->has_bank_id = true;
+}
+
 char *gpiochip_dup_line_label(struct gpio_chip *gc, unsigned int offset);
 
 
@@ -832,6 +844,7 @@ struct gpio_device *gpiod_to_gpio_device(struct gpio_desc *desc);
 
 /* struct gpio_device getters */
 int gpio_device_get_base(struct gpio_device *gdev);
+int gpio_device_get_bank_id(struct gpio_device *gdev);
 const char *gpio_device_get_label(struct gpio_device *gdev);
 
 struct gpio_device *gpio_device_find_by_label(const char *label);
@@ -871,6 +884,12 @@ static inline int gpio_device_get_base(struct gpio_device *gdev)
 	return -ENODEV;
 }
 
+static inline int gpio_device_get_bank_id(struct gpio_device *gdev)
+{
+	WARN_ON(1);
+	return -ENODEV;
+}
+
 static inline const char *gpio_device_get_label(struct gpio_device *gdev)
 {
 	WARN_ON(1);
-- 
2.56.1

