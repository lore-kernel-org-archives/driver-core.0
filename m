Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761712;
	b=aY/P4R4L/J+RI0pxm2P8EnF8q+NIFP9gLqHWQqzhA/koOHBdOkcFT31SCog4dMLvMCQI
	 oQ3ViU8tP05E+zDxApHMECiqYPOAspMaKXpNvAZjJNNxTGayrBMK8TDWAnaiV1ox4XlJD
	 AwAGzdtPrGwXzZGF/WY5xNwlDgGgE1AHEkFcY3SMcHMcX9/4UmnLQsXHmUCXxN2znjthw
	 Uc7rwwRuOxGRWC2bm+gOTYX6OARrWQml+4LXJKpiC/UnLi9CSz/2BDJe0R9IUnPiv9+/K
	 Pux/pUIqSXFIjWmvRFj0FIWqdv3Ev/lDVTI8fg5Cw+GdGWyp0k7wKAREGqGH2dGKAGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
	b=joLb0+YnxQGDx9U43+tq26uxpqA2PHFlz//I3v1p99eTQpvdMhNqf7ldlm2z3L9HKll/
	 2FCEA2G1t5pREHFLxV0IP/dAjcXolEaEqaHPcE6R58Pvk0+2SxeatFYGE0OnJFs9b+WF5
	 TW3N3ABkF1Z4pgoIIawRBhUMZnTmjqIJwc1TMdJPxmQxGynzprtKUUHjZInnaQgpxbHuv
	 UuR/yuDQkVlF4O97/sbSFmh79/d8TLaOX2b1rpLhmr0rgX3QY0LTHDOk5xAbKEMeMDLKr
	 nc/3qtcpP5FNl4GIIDuCrK64SAN830MF3j/AjMR3IMItq8Qhrmx7L/HlVJT5Wn5yATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5uGfpjB;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C699A606A333
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C699A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5uGfpjB
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so15130305ad.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761711; x=1798366511; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
        b=n5uGfpjBfWwRgUrGIiMw8axA9FXnhlTTCTaFXci093eM6jisiDwXQLAJ3maL0cB5tq
         x0ncFwyKpcGcrWD+apl81gSEgWgHqKdxHyvlGf0HNONxvP4AWSaZIToY2fY9L/5mGUrm
         gdidkYewiltdEbDij4GGTair6CUUqvNOuy9GdqifXq4dLqb/vHW+p4tLgynEvShmoFlB
         70visE1gUd40W+0QWYe7PPaK95bwiCMULIWMAhV9qpVlyGLbdu5iBRIM49TVrbZ6au5J
         nVL0dCprJ2rhUTTe/YNvf62RXj9tDbQFmk9ua8HAJZtmJD2rFC74wOKmavsX66+SWC0L
         WmOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761711; x=1798366511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
        b=Qd0ZyXYy+80GWRqD6tQeMyoro7fIc3oxmt/Q6WO7SQfGfoIVjXL5sseNsxTJnrN5xl
         w5NX9oRwfw3wqYmqZhFoePpk5QsUl7cZQKKFPmbhbnQmSpU+jbBxkOGYnlh4GtsJ8zrP
         mVw6eCfeR6m9Gd6TTBpIkmjUcORxM24w8FaHCwOJgU/S6uiT9wMPrXF/2N8oLOZtiRwf
         D5CtsQSmpjoU50qaAilBMcx+NyZ741lMZSnQjEvYffJyfYMG2wwc1v/FC9WXa71262H8
         VBx/ODGg6BupW0bKDa4D0H3FSlxGeJ+kfZSz/Kinui3kJ4u6g77hHBRG5RX6lqv5Pc+4
         u+iw==
X-Forwarded-Encrypted: i=1; AL+hErE83tI9pDGQYVPosxf/eGS0vW3cyTj2l0VWRknjj1yNIzeh+jhY05+r5rq6JOynbBvNbDatxddyQlr3Zg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF5doUBaoxWdZcagb+sIEtcO6EwegyfOdUPmngRRFbr9UztoBRv
	FHG1nyYwZzCy3ali0bjTZm8Kv5o4QSbBcUuzFMjyQHzYU44YflBasvRf
X-Gm-Gg: AZFdTZcECYKHpBNd+im0xBzS8HtxeDJxFDJXnHRnAAgMEIjAIsx4D8SAy2bAY+gyZ+n
	JKuY0SFWGhnuTkrrL6zKVfX/UwdKv5WJtjjZXSBHLdBoRELQJIX7Z9hvP6ucWLooJzLTmoqOCb6
	SIld4duUqueNobFuvCIHTI4ItQ+Qxj+rp5rxZA292kAWkt/tr0f/dSenmYbDNmSUk6ZDMx1H1+b
	lZGeLphjtL4bp6vbCES15KKnDEtjCkm2AM0q4g8INH0tONNMWSqQOLU4V4URCtzK3tWJlTfNK26
	l8+CiB0FZjARI/bKFhHpF5WHn68+lPcm6/d64hNosLZAwmAX4JAJ0GiYkvKpvpD5UlCG4o8z1mf
	xUdtPuq8H13wtNfdfyo1Mbua4B6XQna4RCcKHY2gZvKUMJBWr1pDa7/lMyUbDnAM99LkVHPFiZs
	bb6+XCV00KFeXMPujEtUFCpQltu7VV+qqaxAFXQAe1KEwPzT8+R/9jyXLrVXbTmdwc8YOGcoWpv
	ttED2WgV25QCc+kDvsroUozvZKdbDbLrKLRz7FLJI73UC1FYAe7Q0ifSxWNyEnlpKhIpKI+3fdZ
	jdfBXMAdwqAT1NTxB2/YQ2jsWgnaWPOP
X-Received: by 2002:a17:902:db04:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f58cfdb429mr30932265ad.66.1797761711110;
        Sun, 20 Dec 2026 02:15:11 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:10 -0800 (PST)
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
Subject: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against translated entry offset
Date: Sun, 20 Dec 2026 18:14:07 +0800
Message-ID: <20261220101410.70485-7-cyan2254650260@gmail.com>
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

gpiochip_setup_shared() translates entry->offset via gc->of_xlate() when
an OF GPIO chip is registered.

gpio_shared_dev_is_reset_gpio() parses the consumer's devicetree
reset-gpios specifier and compares ref_args.args[0] with
aux_args.args[0] from the reset-gpio software node. When reset-gpio
stores the of_xlate()-translated hardware offset (or a 3-cell bank
reference) in its software node, this comparison mismatches on
controllers with custom of_xlate() callbacks such as tegra186-gpio or
multi-bank controllers, and gpio_shared_get_proxy() hits WARN_ON(1) and
returns -ENOENT.

Check ref->is_reset_gpio, resolve the reset-gpio software node via
gpio_device_find_by_reference(), verify that the resolved gpio_device
matches consumer->parent and entry->fwnode, and compare the resolved
offset against entry->offset under entry->lock.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-shared.c | 74 +++++++++--------------------------
 1 file changed, 19 insertions(+), 55 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 8736045ef5..8c7562a3df 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -386,14 +386,16 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 					  struct gpio_shared_ref *ref)
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
-	struct fwnode_reference_args ref_args, aux_args;
+	struct fwnode_reference_args aux_args;
 	struct device *parent = consumer->parent;
-	struct gpio_shared_ref *real_ref;
+	unsigned int offset;
 	bool match;
-	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
+	if (!ref->is_reset_gpio)
+		return false;
+
 	/* The reset-gpio device must have a parent AND a firmware node. */
 	if (!parent || !reset_fwnode)
 		return false;
@@ -405,62 +407,24 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 	if (!device_match_fwnode(parent, entry->fwnode))
 		return false;
 
-	/*
-	 * Now we need to find the actual pin we want to assign to this
-	 * reset-gpio device. To that end: iterate over the list of references
-	 * of this entry and see if there's one, whose reset-gpios property's
-	 * arguments match the ones from this consumer's node.
-	 */
-	list_for_each_entry(real_ref, &entry->refs, list) {
-		if (real_ref == ref)
-			continue;
-
-		guard(mutex)(&real_ref->lock);
-
-		if (!real_ref->fwnode)
-			continue;
-
-		/*
-		 * The device associated with the shared reference's firmware
-		 * node is the consumer of the reset control exposed by the
-		 * reset-gpio device. It must have a "reset-gpios" property
-		 * that's referencing the entry's firmware node.
-		 *
-		 * The reference args must agree between the real consumer and
-		 * the auxiliary reset-gpio device.
-		 */
-		ret = fwnode_property_get_reference_args(real_ref->fwnode,
-							 "reset-gpios",
-							 NULL, 2, 0, &ref_args);
-		if (ret)
-			continue;
-
-		ret = fwnode_property_get_reference_args(reset_fwnode, "reset-gpios",
-							 NULL, 2, 0, &aux_args);
-		if (ret) {
-			fwnode_handle_put(ref_args.fwnode);
-			continue;
-		}
-
-		match = ((ref_args.fwnode == entry->fwnode) &&
-			 (aux_args.fwnode == entry->fwnode) &&
-			 (ref_args.args[0] == aux_args.args[0]));
+	struct gpio_device *gdev __free(gpio_device_put) =
+		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
+					      &aux_args, &offset, NULL);
+	if (IS_ERR(gdev))
+		return false;
 
-		fwnode_handle_put(ref_args.fwnode);
-		fwnode_handle_put(aux_args.fwnode);
+	scoped_guard(mutex, &entry->lock)
+		match = (gpio_device_to_device(gdev) == parent) &&
+			(aux_args.fwnode == entry->fwnode) &&
+			(offset == entry->offset);
 
-		if (!match)
-			continue;
+	fwnode_handle_put(aux_args.fwnode);
 
-		/*
-		 * Reuse the fwnode of the real device, next time we'll use it
-		 * in the normal path.
-		 */
-		ref->fwnode = fwnode_handle_get(reset_fwnode);
-		return true;
-	}
+	if (!match)
+		return false;
 
-	return false;
+	ref->fwnode = fwnode_handle_get(reset_fwnode);
+	return true;
 }
 #else
 static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
-- 
2.56.1

