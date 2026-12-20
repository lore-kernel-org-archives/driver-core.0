Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761729;
	b=JR8f/+cZhgbyjLutkrX/95cv4JOz7Fe615ljkjgP6uqx3UBl6KhJR6arx1HpsiICNocc
	 RvvgY6fjw5GwtLyBTnEQ+diseO9QfSuXbaQ9qWcF2FZEn1o8JbtIDV/ZoEpAB7GFA4CHg
	 svOUpk3FcmCzwV9Bt0UT1Z62wSoMWk78gu7SVo+UBpYikKYhB/6CLShKdEiQalRPiBGla
	 Mj9TM9XberQGiPuzQon11y1VzySxN43/3PIimu1pyoidKlEgVdOBDqnQZGPLQ2XtUBba5
	 yot0KEw/AdJwQ2IyleEzTff9yej3vax/RAZaobyLbwhqzw7H7CZvYHhonFz94ynX4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nPqV1lTTKhLZwKQsLFbcrAXxfSRC3hfFxIBO4TH9Pms=;
	b=Oh8r/0crtkfxiNH7wK3mCvZI41rSc2+6aoMaQB4GgpvZaotX6GhNJsIbXEV1aeQUGiuF
	 ZZ9S1yhUPA4aPAU3d79pZfVEkzOj6mExbpAPB8qVTfhZ9rs3lrC79gG7tPUwvXJ1KUmzj
	 PKgDR+Cfa3kV+vTjcSo48ZU7zUs3/EOtTpNbdqFs8ymea8GWJlyl0oOtQ4jADUzOsc5BU
	 QDdFGuxKXhrrWZoP0gARpukwnNr+FT3Rzos0MltmQW0k4nlzhQNMHkYSJQeT1uOkfORF8
	 JDIH5n2kRTxPJInCJLz48jj6wJGiNh1aTBnfSKzAQxGRQElQjvv546sgcX3SPOoiLfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PjezXd/Q";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96A6606A325
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjezXd/Q
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f45440bab6so10235135ad.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761728; x=1798366528; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nPqV1lTTKhLZwKQsLFbcrAXxfSRC3hfFxIBO4TH9Pms=;
        b=PjezXd/QgLZ407lR76kVDUwHn5vm7DfAjNIF5sMuaBubyKPvSdpXSqOtwUtEmUV2BK
         FN/yuqw/nkuhESxJhnchrTsz4F+ni11vvYIdkWE1bneNQP7LNtH30AglVPdowS0hnHi2
         /o/qCJCLgdE4P7N/mllj0zFr33BZMVZYEiZSEcP7Zr2RkLA5hIzisM0qyO5cezkdj6VH
         50YRUmnpREZgfkUXgSK8j/cCblrRzLN/128++FfFbGrgQOdTYb6JP+rk6CGe00/HVyfe
         r4nuTGjXIv9PggubJtInsFPhYTtYONL+WDc5RAB+tey1IrDK3CM6fBoOn06evnOBVZ3D
         hTOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761728; x=1798366528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nPqV1lTTKhLZwKQsLFbcrAXxfSRC3hfFxIBO4TH9Pms=;
        b=zV0cYGZoanOGYw1WUH2hK2CN4rLBIgmHwo3zjdyS+Svjr+sJC+v+ZXEhtL2+EmpAC2
         /mIwp4gIoHk/qG8LQViSxRZnRz1/hMGC5zgwQUmeXzehcHpKNzMuO1FLjUhZaZqhE96Z
         Ys+qRH28I550B5HbOLL7HJvA39RRDuV2un9NZMXhHzRdcN1eswi9d4ijTrcd0FLSf4ah
         9A6z5J4dwEz1INCNWrl7i/e0W9D3Xt/KakiJMNDxfPMgkxyAIPmSU9lRenGh4/vWgSrQ
         pExyCwr6OOSdfu2VSEwwN66Ywwzp1TNPzd264pbvj74t2mMHqmCvlRg+5ICMqKPZbU4c
         MkDQ==
X-Forwarded-Encrypted: i=1; AL+hErHMb86ZVs4+kU6SZtkXBLzRCyBth2R2H6uhdnSnjU/MIkHtXuFt2IhgtAgLBZh/Qp+D56W+UPofKH3kzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUZotvjCt6hmLTzryATz6iEo14DOgkdHWFy14R9jbC7ZAu/6fN
	9mcHsXxU3NDp1/PfYjUGE4l/L9BaPdoLO3UI864jBBY6BpMORekh0mZd
X-Gm-Gg: AZFdTZcHpbzckIYvBkRjY0Tqhs66TaVHlz9AyBaLQt78qbyLqH4pABcFf60ksgjf4vb
	yl7FU6qrMe3zFTyQ0EL/z0tIeKs9EM+8h9RihIvd8uPZ0O2z+T4+NQqQlhcScNkH/8xZURnY7J2
	tXnLV70E9Kt8cyqRGnmFr36zWFvhh2F14fDGATmmeTlBts+Rm1WcS7UQyVFPIgqD1VRaumY8fde
	FJ6l7P/J+KDs6CKIOSe/SKigIfKfWjEY1kaG6+MXa+8yPANpEvMhmW0C2YXLkWiHk4CCZokFxK2
	UDeI3MtSU2lTsOarCkvreyo0fxYtm92TTnGDTz6G6z9IVuyRNMRx6h9xwQjnzUGTQ1AJLKOqflQ
	8LZqXWUN4vTDkgaC7dcCvEByINXFEIRVZkaPCTXgJGbeHFyEBn6EkxHmmQSw1Za32WpbJn+DKR+
	3mdsL4PyIcFK7degMuqy0Bew5lXZ8Fr6lyyV5aXyhGPEE3ZpfBk5YRY0ArJGHjZjPSGC8k4I0si
	e7LtApaeqa897PqG2PloTWf7m7khExBP4sTuU+LctVYwKWiSynoQ0NQMX2ft5kJJ5k4FDBespws
	tuh27kpxO7nv449Y/uiAxKsZCvI4rsZL
X-Received: by 2002:a17:903:950:b0:2f7:16ab:1272 with SMTP id d9443c01a7336-2f716ab138fmr10051585ad.27.1797761727841;
        Sun, 20 Dec 2026 02:15:27 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:27 -0800 (PST)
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
Subject: [PATCH v4 8/9] reset: core: use gpio_device_find_by_reference() for reset-gpios
Date: Sun, 20 Dec 2026 18:14:09 +0800
Message-ID: <20261220101410.70485-9-cyan2254650260@gmail.com>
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

__fwnode_reset_control_get() parses the "reset-gpios" property via
fwnode_property_get_reference_args() and __reset_add_reset_gpio_device()
passes args->args[0] directly as the hardware GPIO offset and checks
args->args[1] <= GPIO_ACTIVE_LOW.

This fails on GPIO controllers with a custom of_xlate() callback such as
tegra186-gpio, where devicetree pin specifiers are encoded as port/pin
coordinates rather than raw hardware offsets. It also rejects
devicetree bindings whose #gpio-cells is not 2 and cannot translate OF
flags such as open-drain or transitory.

Use gpio_device_find_by_reference() in __reset_add_reset_gpio_device()
to parse "reset-gpios", resolve the target gpio_device, and translate
the firmware arguments into a chip-relative hardware offset and Linux
enum gpio_lookup_flags bitmask. When gpio_device_get_bank_id() returns a
non-negative bank ID, encode a 3-cell (bank, offset, flags) software
node reference so reset-gpio resolves the exact bank on multi-bank
controllers sharing one fwnode; otherwise encode the standard 2-cell
reference.

This removes the #gpio-cells == 2 check for devicetree providers and the
manual flag check in reset core. Software-node GPIO references support
2-cell and 3-cell forms.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 75 +++++++++++++++++---------------------------
 1 file changed, 28 insertions(+), 47 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 38e189d04d..fab1fc854f 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -14,8 +14,6 @@
 #include <linux/export.h>
 #include <linux/fwnode.h>
 #include <linux/gpio/driver.h>
-#include <linux/gpio/machine.h>
-#include <linux/gpio/property.h>
 #include <linux/idr.h>
 #include <linux/kernel.h>
 #include <linux/kref.h>
@@ -1006,26 +1004,19 @@ static bool fwnode_reference_args_equal(const struct fwnode_reference_args *left
 }
 
 /*
- * @np: OF-node associated with the consumer
- * @args: Reference to the GPIO provider with all the args like GPIO number
+ * @fwnode: Firmware node associated with the consumer
+ * @args: Output for the parsed GPIO provider reference arguments
  */
 static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
-					 const struct fwnode_reference_args *args)
+					 struct fwnode_reference_args *args)
 {
 	struct property_entry properties[3] = { };
-	unsigned int offset, flags, lflags;
+	struct software_node_ref_args gpio_ref;
 	struct reset_gpio_lookup *rgpio_dev;
+	unsigned long lflags;
 	struct device *parent;
-	int ret, prop = 0;
-
-	/*
-	 * Currently only #gpio-cells=2 is supported with the meaning of:
-	 * args[0]: GPIO number
-	 * args[1]: GPIO flags
-	 * TODO: Handle other cases.
-	 */
-	if (args->nargs != 2)
-		return -ENOENT;
+	unsigned int offset;
+	int ret, bank_id, prop = 0;
 
 	/*
 	 * Registering reset-gpio device might cause immediate
@@ -1034,27 +1025,13 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	 */
 	lockdep_assert_not_held(&reset_list_mutex);
 
-	offset = args->args[0];
-	flags = args->args[1];
-
-	/*
-	 * Later we map GPIO flags between OF and Linux, however not all
-	 * constants from include/dt-bindings/gpio/gpio.h and
-	 * include/linux/gpio/machine.h match each other.
-	 *
-	 * FIXME: Find a better way of translating OF flags to GPIO lookup
-	 * flags.
-	 */
-	if (flags > GPIO_ACTIVE_LOW) {
-		pr_err("reset-gpio code does not support GPIO flags %u for GPIO %u\n",
-		       flags, offset);
-		return -EINVAL;
-	}
-
 	struct gpio_device *gdev __free(gpio_device_put) =
-			gpio_device_find_by_fwnode(args->fwnode);
-	if (!gdev)
-		return -EPROBE_DEFER;
+		gpio_device_find_by_reference(fwnode, "reset-gpios", args,
+					      &offset, &lflags);
+	if (IS_ERR(gdev))
+		return PTR_ERR(gdev);
+
+	struct fwnode_handle *provider __free(fwnode_handle) = args->fwnode;
 
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
@@ -1065,14 +1042,22 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 			 * and stop here.
 			 */
 			reset_gpio_add_devlink(fwnode, rgpio_dev);
+			args->fwnode = no_free_ptr(provider);
 			return 0;
 		}
 	}
 
-	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
 	parent = gpio_device_to_device(gdev);
+	bank_id = gpio_device_get_bank_id(gdev);
+	if (bank_id >= 0)
+		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, bank_id,
+						   offset, lflags);
+	else
+		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, offset,
+						   lflags);
+
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
-	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
+	properties[prop++] = PROPERTY_ENTRY_REF("reset-gpios", &gpio_ref);
 
 	/* Not freed on success, because it is persisent subsystem data. */
 	rgpio_dev = kzalloc_obj(*rgpio_dev);
@@ -1099,6 +1084,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 
 	reset_gpio_add_devlink(fwnode, rgpio_dev);
 	list_add(&rgpio_dev->list, &reset_gpio_lookup_list);
+	args->fwnode = no_free_ptr(provider);
 
 	return 0;
 
@@ -1171,18 +1157,13 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		 * There can be only one reset-gpio for regular devices, so
 		 * don't bother with the "reset-gpios" phandle index.
 		 */
-		ret = fwnode_property_get_reference_args(fwnode, "reset-gpios",
-							 "#gpio-cells", 0, 0, &args);
+		ret = __reset_add_reset_gpio_device(fwnode, &args);
+		if (ret == -ENOENT && optional)
+			return NULL;
 		if (ret)
-			return optional ? NULL : ERR_PTR(ret);
+			return ERR_PTR(ret);
 
 		gpio_fallback = true;
-
-		ret = __reset_add_reset_gpio_device(fwnode, &args);
-		if (ret) {
-			fwnode_handle_put(args.fwnode);
-			return ERR_PTR(ret);
-		}
 	}
 
 	guard(mutex)(&reset_list_mutex);
-- 
2.56.1

