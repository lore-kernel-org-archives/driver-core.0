Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761704;
	b=0sK2bKVRXhMPaNcR97M94I19LhF+GAlIu4GxmTwfgFwp6TNM2L4/ckp2Pj/9x8vCMHEd
	 y5gfKaKbtYG0dM/+vh3xf9on+XFQl2syVeBACWr3vtdcCkoQXfxdFHkhi8cHpUehgUN+X
	 6T+kHEzLmWY+dc3/rQcdyvdifS7GRHhAz08jUr1AaHUSYTbeytW/hoUUWK9lyupJGQgNl
	 dT2ymXBBU4W+tiJx76DUOyRZAeWynHyKhZwyJ0wkdFFFewBHfdQpeExvGSYCHNMey8o73
	 P8nrzYaSfTRr1QJBE80oGWHy2Ni3xo91yTLqX3mqE7+ZVJGwcQGQZpxR1RMHBtELkew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rrySHu11H6YEuiAj6ylT672J3NtEQBxm+WSnyNGDd/E=;
	b=xcBxt165sy+JHd/G8/LtpKG/gLSOme+a2DtbQnJpanJWbGy9gnpVXVEI+iFxsEWuPCUa
	 QClIOV1k2JOU0zdOB473YQS41Qe+DCTF+EZnX863GEzHEYZHq/t2Fg55IyQ3olhhpgYXk
	 uzkpeY1Uq9yfZbn9UrlzkrbmZ0KfmahTeuNLx5a8SLeUp0A2tS3OYR0329blsuvXoMCSX
	 B2+0SDjW5VV4yeDmz3l4M+oejNjZKz3FBZipak9M7rGGXk2Z3sgSQArI7vTVhi6bIqAOK
	 tH946qMs0wJBDqN8G4qv1vljc4gtCDReW9fe0DapsdjNVHIV2DUSO/1UDV0pFgaAsKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTLKczEL;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8497606A337
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8497606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTLKczEL
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59d7671deso6699285ad.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761703; x=1798366503; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrySHu11H6YEuiAj6ylT672J3NtEQBxm+WSnyNGDd/E=;
        b=kTLKczELV+uXVRNqmDrfhIMRcYUhM+ItGsgh+gFADXyKurMulFqyqHE878wdUkvtdk
         N6SnAbBNoVV0R2Jf/plVuzMaP+NCLrTYA072yfGrs/m6sD5LJp+vEj1bP2QGcRcPm9sK
         UILLRP3f2e1oXoiabtiMFiCXBaV8D1Y5lbpHU6ojgTKgVpVn5JMY5Ye7KdVEKBSZupxN
         05Ec9wPKhk8an3PSm0yafefO3XG+KapW+U3r7jfOxgJ06TZjPuyqbv/vhJ+7wIiatfw2
         ipSOI2+4/KWtx+t1aHVNioGV8PxFfPtTRN8XELDCQOLg6Pcj1SoGdID0XiJF/39YSuXV
         YI+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761703; x=1798366503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rrySHu11H6YEuiAj6ylT672J3NtEQBxm+WSnyNGDd/E=;
        b=yuEKIPHtmfoArLNIueYCeiF6SV8ywdc5HXBszwJbM0WPjf8QGEILn9JI7a0aKJ8Cbw
         +zp4xKTbwJxm9sy70e8jJnnr47MJwh6DndJVTUOCkGSwA3PlhJi3VSEX3UujAuVpXgOp
         YY9US9orL/2cMk2i0t5fDeK9Mmaows2gJg0NDSNGIOyDYyajomP2vGn/agj8vrIe5qDL
         GXFOGCyMkAtFgimk2TJt+NFA9qNgs/7zJ+3kln8Rmg9GS+94Ts3wA34nlqcXtVRIch+T
         H4HYJepSFslKRfRbK9tD2GcW9o1369+FmRZS58PSgpJCKEu5OaJdLYcUIEpfd3Tyznh5
         NH3A==
X-Forwarded-Encrypted: i=1; AL+hErGJxoQkmNTLNLi+MK1Mb+Ni2ycN6/+7MU9FhMvFmytY1sGO7LtGcWD+XiiCdYX0ZFNSPGlBj6zBwggN9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/jxWK+RrJJDpZhQd41FSh2jfj7aTytpqeXRUz5XZ8+vRtE0Kr
	go5252v41nd95d/zea+r28GHf+H8GZzcqcP6GPC4uBx3rbdTqTLIUoUd
X-Gm-Gg: AZFdTZfqADOIUEzOM9YIAnisD3KPZJ+PhioceSXHnALzGMeyhz058y0hlnHWJ2uc2ww
	h7O1thxbACIWP4H3PFz1y1X5bjiFqx0a73KhYEPOMZQRSvbqeYxOEl3Up+CEYq3OjFRXWu73VQv
	y3i3JaieBxFXeJ+SnO+ewxG340F1R1hqNYZu0aBi+j1ER+Y2ym8EbDzBckrBwWCJphq5FriyXav
	x5lefkyJl+Zgga9psqkXTpcyASdAeXiAsZHki6p8lnuA0wYxG3x2hMKlH5TPxipg01meTRUC320
	a636SlB3v11bKSSo7IKYeXOiq88EoLhGKs7Nn50tRCkEk3qOmAiWZM/zKfWQpmN5KLbxQjiXiiv
	+p/UMBSrx/Ccgml9DF55hwNR74KNQS07cEowTDoe5pNVN4azK3dVXQGqQCV2KC9ZSsmO1BOgGWD
	njVMaqqoaJdaibHSvxqCyThGcEce3ruaq/CXuudUQeggz7S1AxpqAN/Oevnho9BpXihmLp1obpf
	e6Vg673bdBU/2nT/Mz7P+fc/As4xARNB55fi5Bv7bMeL/7OAq29xE37OB6FvSPGgCkCaPajvckO
	do5pZ8per1aYxXWpWsR2syBFI+ewiDhXo4Nd+OqOBSL4VILLmPco4Q==
X-Received: by 2002:a17:902:cf4c:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f58cfcc01cmr32799125ad.16.1797761703159;
        Sun, 20 Dec 2026 02:15:03 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:02 -0800 (PST)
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
Subject: [PATCH v4 5/9] gpiolib: add gpio_device_find_by_reference()
Date: Sun, 20 Dec 2026 18:14:06 +0800
Message-ID: <20261220101410.70485-6-cyan2254650260@gmail.com>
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

Consumers outside gpiolib such as the reset subsystem parse firmware
GPIO reference properties and need the target gpio_device, chip-relative
hardware offset, and Linux lookup flags. Doing this outside gpiolib
cannot run a controller's of_xlate() callback or apply OF flag quirks
and translation.

Add gpio_device_find_by_reference(), which parses the first GPIO
reference in a named property on a consumer fwnode, falls back to
fwnode->secondary on -ENOENT, resolves the target gpio_device, and
translates the firmware arguments into a chip-relative hardware offset
and Linux enum gpio_lookup_flags bitmask.

Dispatch on the consumer fwnode type:
- For OF nodes, parse the property with of_parse_phandle_with_args_map(),
  match the gpio_device with of_find_gpio_device_by_xlate(), translate
  the specifier via of_xlate() under gdev->srcu, and apply
  of_gpio_flags_quirks() and of_convert_gpio_flags() when lflags is
  requested.
- For software nodes, read the reference via swnode_gpio_get_reference(),
  resolve the target gpio_device (supporting 2-cell and 3-cell bank
  references) via swnode_get_gpio_device(), validate the offset against
  gdev->ngpio, and return the native lookup flags.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-of.c     | 79 +++++++++++++++++++++++++++++++++--
 drivers/gpio/gpiolib-of.h     | 14 +++++++
 drivers/gpio/gpiolib-swnode.c | 42 +++++++++++++++++++
 drivers/gpio/gpiolib-swnode.h |  8 ++++
 drivers/gpio/gpiolib.c        | 66 +++++++++++++++++++++++++++++
 include/linux/gpio/driver.h   | 15 +++++++
 6 files changed, 220 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index 979397d2a4..da92013ecf 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -134,16 +134,35 @@ of_find_gpio_device_by_xlate(const struct of_phandle_args *gpiospec)
 	return gpio_device_find(gpiospec, of_gpiochip_match_node_and_xlate);
 }
 
-static struct gpio_desc *of_xlate_and_get_gpiod_flags(struct gpio_chip *chip,
-						      struct of_phandle_args *gpiospec,
-						      enum of_gpio_flags *flags)
+static int of_xlate_offset_flags(struct gpio_chip *chip,
+				 struct of_phandle_args *gpiospec,
+				 enum of_gpio_flags *flags)
 {
 	int ret;
 
 	if (chip->of_gpio_n_cells != gpiospec->args_count)
-		return ERR_PTR(-EINVAL);
+		return -EINVAL;
+
+	if (!chip->of_xlate)
+		return -EINVAL;
 
 	ret = chip->of_xlate(chip, gpiospec, flags);
+	if (ret < 0)
+		return ret;
+
+	if (ret >= chip->ngpio)
+		return -EINVAL;
+
+	return ret;
+}
+
+static struct gpio_desc *of_xlate_and_get_gpiod_flags(struct gpio_chip *chip,
+						      struct of_phandle_args *gpiospec,
+						      enum of_gpio_flags *flags)
+{
+	int ret;
+
+	ret = of_xlate_offset_flags(chip, gpiospec, flags);
 	if (ret < 0)
 		return ERR_PTR(ret);
 
@@ -772,6 +791,58 @@ int of_gpiochip_get_lflags(struct gpio_chip *chip,
 	return 0;
 }
 
+struct gpio_device *
+of_gpio_device_find_by_reference(const struct device_node *np,
+				 const char *propname,
+				 struct fwnode_reference_args *args,
+				 unsigned int *offset, unsigned long *lflags)
+{
+	enum of_gpio_flags of_flags = 0;
+	struct of_phandle_args gpiospec;
+	struct gpio_chip *gc;
+	int ret, i;
+
+	ret = of_parse_phandle_with_args_map(np, propname, "gpio", 0, &gpiospec);
+	if (ret)
+		return ERR_PTR(ret);
+
+	struct device_node *chip_np __free(device_node) = gpiospec.np;
+
+	if (args && (unsigned int)gpiospec.args_count > NR_FWNODE_REFERENCE_ARGS)
+		return ERR_PTR(-EINVAL);
+
+	struct gpio_device *gdev __free(gpio_device_put) =
+		of_find_gpio_device_by_xlate(&gpiospec);
+	if (!gdev)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	scoped_guard(srcu, &gdev->srcu) {
+		gc = srcu_dereference(gdev->chip, &gdev->srcu);
+		if (!gc)
+			return ERR_PTR(-ENODEV);
+
+		ret = of_xlate_offset_flags(gc, &gpiospec, &of_flags);
+		if (ret < 0)
+			return ERR_PTR(ret);
+	}
+
+	if (offset)
+		*offset = ret;
+	if (lflags) {
+		of_gpio_flags_quirks(np, propname, &of_flags, 0);
+		*lflags = of_convert_gpio_flags(of_flags);
+	}
+	if (args) {
+		args->fwnode = of_fwnode_handle(no_free_ptr(chip_np));
+		args->nargs = gpiospec.args_count;
+		for (i = 0; i < NR_FWNODE_REFERENCE_ARGS; i++)
+			args->args[i] = i < gpiospec.args_count ?
+					gpiospec.args[i] : 0;
+	}
+
+	return no_free_ptr(gdev);
+}
+
 #ifdef CONFIG_OF_DYNAMIC
 /**
  * of_gpiochip_remove_hog - Remove all hogs in a hog device node
diff --git a/drivers/gpio/gpiolib-of.h b/drivers/gpio/gpiolib-of.h
index 461b91a53a..4dc5962e4f 100644
--- a/drivers/gpio/gpiolib-of.h
+++ b/drivers/gpio/gpiolib-of.h
@@ -27,6 +27,11 @@ int of_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
 int of_gpiochip_get_lflags(struct gpio_chip *chip,
 			   struct fwnode_reference_args *gpiospec,
 			   unsigned long *lflags);
+struct gpio_device *
+of_gpio_device_find_by_reference(const struct device_node *np,
+				 const char *propname,
+				 struct fwnode_reference_args *args,
+				 unsigned int *offset, unsigned long *lflags);
 #else
 static inline struct gpio_desc *of_find_gpio(struct device_node *np,
 					     const char *con_id,
@@ -48,6 +53,15 @@ static inline int of_gpiochip_get_lflags(struct gpio_chip *chip,
 {
 	return -ENOENT;
 }
+
+static inline struct gpio_device *
+of_gpio_device_find_by_reference(const struct device_node *np,
+				 const char *propname,
+				 struct fwnode_reference_args *args,
+				 unsigned int *offset, unsigned long *lflags)
+{
+	return ERR_PTR(-ENOENT);
+}
 #endif /* CONFIG_OF_GPIO */
 
 extern struct notifier_block gpio_of_notifier;
diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
index dc49bf54bf..f2593494ac 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -160,6 +160,48 @@ int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id)
 	return -ENOENT;
 }
 
+struct gpio_device *
+swnode_gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+				     const char *propname,
+				     struct fwnode_reference_args *args,
+				     unsigned int *offset,
+				     unsigned long *lflags)
+{
+	struct fwnode_reference_args ref_args = { };
+	u64 hwnum, flags;
+	int ret;
+
+	if (!is_software_node(fwnode))
+		return ERR_PTR(-EINVAL);
+
+	ret = swnode_gpio_get_reference(fwnode, propname, 0, &ref_args);
+	if (ret == -ENOTCONN)
+		return ERR_PTR(-EPROBE_DEFER);
+	if (ret)
+		return ERR_PTR(ret);
+
+	struct fwnode_handle *provider __free(fwnode_handle) = ref_args.fwnode;
+
+	struct gpio_device *gdev __free(gpio_device_put) =
+		swnode_get_gpio_device(&ref_args, &hwnum, &flags);
+	if (IS_ERR(gdev))
+		return ERR_CAST(gdev);
+
+	if (hwnum >= gdev->ngpio)
+		return ERR_PTR(-EINVAL);
+
+	if (offset)
+		*offset = hwnum;
+	if (lflags)
+		*lflags = flags;
+	if (args) {
+		*args = ref_args;
+		args->fwnode = no_free_ptr(provider);
+	}
+
+	return no_free_ptr(gdev);
+}
+
 #if IS_ENABLED(CONFIG_GPIO_SWNODE_UNDEFINED)
 /*
  * A special node that identifies undefined GPIOs, this is primarily used as
diff --git a/drivers/gpio/gpiolib-swnode.h b/drivers/gpio/gpiolib-swnode.h
index af849e56f6..08c18e58a5 100644
--- a/drivers/gpio/gpiolib-swnode.h
+++ b/drivers/gpio/gpiolib-swnode.h
@@ -4,11 +4,19 @@
 #define GPIOLIB_SWNODE_H
 
 struct fwnode_handle;
+struct fwnode_reference_args;
 struct gpio_desc;
+struct gpio_device;
 
 struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags);
 int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
+struct gpio_device *
+swnode_gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+				     const char *propname,
+				     struct fwnode_reference_args *args,
+				     unsigned int *offset,
+				     unsigned long *lflags);
 
 #endif /* GPIOLIB_SWNODE_H */
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index f679e406d7..638a302208 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1627,6 +1627,72 @@ gpio_device_find_by_fwnode_and_bank(const struct fwnode_handle *fwnode,
 	return gpio_device_find(&match, gpio_chip_match_by_fwnode_and_bank);
 }
 
+static struct gpio_device *
+gpio_device_find_by_fwnode_reference(const struct fwnode_handle *fwnode,
+				     const char *propname,
+				     struct fwnode_reference_args *args,
+				     unsigned int *offset,
+				     unsigned long *lflags)
+{
+	if (is_of_node(fwnode))
+		return of_gpio_device_find_by_reference(to_of_node(fwnode),
+							propname, args,
+							offset, lflags);
+
+	if (is_software_node(fwnode))
+		return swnode_gpio_device_find_by_reference(fwnode, propname,
+							    args, offset,
+							    lflags);
+
+	return ERR_PTR(-ENOENT);
+}
+
+/**
+ * gpio_device_find_by_reference() - find a GPIO device and translate a
+ *                                   fwnode GPIO reference property
+ * @fwnode: Firmware node holding the GPIO reference property
+ * @propname: Name of the reference property
+ * @args: Optional output for the parsed reference arguments
+ * @offset: Optional output for the chip-relative GPIO hardware offset
+ * @lflags: Optional output for the Linux enum gpio_lookup_flags bitmask
+ *
+ * Parses the first GPIO reference in @propname on @fwnode, falling back to
+ * @fwnode->secondary when @propname is not present on @fwnode, resolves the
+ * target GPIO device, and translates the firmware arguments into a
+ * chip-relative hardware offset and Linux lookup flags.
+ *
+ * This function may sleep and must not be called from atomic context.
+ *
+ * Returns:
+ * Reference to the GPIO device on success, or an ERR_PTR() encoded error code
+ * such as -ENOENT when @propname is missing, -EPROBE_DEFER when no matching
+ * GPIO controller device is registered yet, or -EINVAL on invalid arguments.
+ * On success, the caller must release the returned GPIO device with
+ * gpio_device_put(), and if @args is non-NULL, release @args->fwnode with
+ * fwnode_handle_put().
+ */
+struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags)
+{
+	struct gpio_device *gdev;
+
+	if (IS_ERR_OR_NULL(fwnode) || !propname)
+		return ERR_PTR(-EINVAL);
+
+	gdev = gpio_device_find_by_fwnode_reference(fwnode, propname, args,
+						    offset, lflags);
+	if (PTR_ERR(gdev) == -ENOENT && !IS_ERR_OR_NULL(fwnode->secondary))
+		gdev = gpio_device_find_by_fwnode_reference(fwnode->secondary,
+							    propname, args,
+							    offset, lflags);
+
+	return gdev;
+}
+EXPORT_SYMBOL_GPL(gpio_device_find_by_reference);
+
 /**
  * gpio_device_get() - Increase the reference count of this GPIO device
  * @gdev: GPIO device to increase the refcount for
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index deeed209a4..341d6497e3 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -839,6 +839,11 @@ const char *gpio_device_get_label(struct gpio_device *gdev);
 
 struct gpio_device *gpio_device_find_by_label(const char *label);
 struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode_handle *fwnode);
+struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags);
 
 #else /* CONFIG_GPIOLIB */
 
@@ -897,6 +902,16 @@ static inline struct gpio_device *gpio_device_find_by_fwnode(const struct fwnode
 	WARN_ON(1);
 	return NULL;
 }
+
+static inline struct gpio_device *
+gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
+			      const char *propname,
+			      struct fwnode_reference_args *args,
+			      unsigned int *offset, unsigned long *lflags)
+{
+	WARN_ON(1);
+	return ERR_PTR(-ENODEV);
+}
 #endif /* CONFIG_GPIOLIB */
 
 static inline bool fwnode_is_gpiochip(const struct fwnode_handle *fwnode)
-- 
2.56.1

