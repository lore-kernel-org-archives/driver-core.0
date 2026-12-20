Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761696;
	b=Upkv3x0yMwFaEFr1Gbbusq8otdhsf0Wxlc3uEXMhd5zFhx4/cQk6hDUd2VI5dGkC9Skk
	 BERiOeajnRShqM0s3ecJrT14N65wDVh6Mb6CQh3ZilQ+xDV40aPhTvyfjIwqpkKGJHbxc
	 tc1yMlj+gdOgCSCSBIgHVHrOWO56r2gngw267lY/DokRLLcXMl3enCy3OPm9/Ryq2ndIN
	 MxLD+VDGammD8O4rXzJx8n034NQqze/QHHH4i18m5uoDqLtlF2kvKtbV7ZTY0bBFPCt3O
	 OnTdKkQebvtDVBJxiFANB9eAtGFegPcK48X7EfbZcHptMbtt6uh+iSNSob/71BoqUjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bcv2U+pQGpLRvYvT0RQPH4akSZf7+kuylTqD1v/JGx8=;
	b=aPIWpR/CMXIEYaK1EHZpFAAlkyD77QR9NLdTfo9jgr22WU4MNFJtYoSGdRAqbsFiggal
	 uR4G9C4pjQUYjzkG+7j/SWqgEEpFeJLg2r2SkR+k0tnnrRUu2VWyYEud7x74R8s9F+xEs
	 a4NEzk1TmQjnL1/SeJCJlZUPrAY6sn3213yrRADnbMWTj319ddCMEGt66eeYNKOnQcc5Q
	 9rSUno+BMOYKK/0vUn/WOSl5z15lxfhARci5w260X8XxH73xzIn2j70yJdOvSW7QdHtGp
	 zwiVjIceS06wLT3n71SQJwikxKex9nYRyhlqg9R0p3XH8woCtV3bxY8E3sfEEY9btXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqNsEyIr;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DA5606A32F
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DA5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqNsEyIr
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so10984195ad.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761695; x=1798366495; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bcv2U+pQGpLRvYvT0RQPH4akSZf7+kuylTqD1v/JGx8=;
        b=bqNsEyIrS6MpIOh+hXtsjhQu4V7+rC8KH6VqFl0hVLH6OU57I2KVjcWN5ptL9Mpa+k
         LBJWUF2OAtAdgithBg0SIMq08/VwrbfaVOIWxN4J+Mz+Ea7K8k+nc0Re8WtSL+6UdPSc
         tnqQHI5h4+z4zAXtzIWIQjuX+0Va7GjGeViAkhQWSj6mLYdBH09Rw7ismeybN+aLYxN5
         L0Yrgdt7zjxK/ayPRXsSasBqFLyFdlxaM+bNfv/Bz2xut/HhJDFgTcB4l9apj/NWpWUD
         VIkVuKqmhLdGFHISZE9QAxdm4AKTGPVHrWwyple3dTMfr/1pXWNNVPgxlgVInvC5QGtv
         jOtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761695; x=1798366495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bcv2U+pQGpLRvYvT0RQPH4akSZf7+kuylTqD1v/JGx8=;
        b=HbmTqv3GYiDMbpdo2NsVIsN/SkCN3u8U1auHnfLCJ2o1D+AioC9ehq7YYXN4PEEDw5
         U0S5NNGGfd9fvCxd++8WV4Wj0HfLg467Dt1pyWzx8fPuNSq22SevBDmNUI96vIr/eS7d
         Vf75QF05NRJJB8+ILY8EuAgiWoHoiiqZIp77Shb73468k6nrQgy2GGnswmM2kp2y3VIz
         XnFIZ4VSkl2uwkgGA0G3EDHBwY6ICkwrUAdwGwn6xd/ps8oS1Vqr/A6XOdXGQQ5vHPdj
         IoCKgMm0iFnktcgeyfO9lHLIaLGZ+bJKEIu44AxAap9PJlUm1coc1hq2wooNz/+Z2LQx
         iFhw==
X-Forwarded-Encrypted: i=1; AL+hErESKLcBIl5vET7LDENN50V9X5JUQqXuceL85T1pl4T/OeUcRwX+oMmjfMm9rJstQpQGnOraqJjl73/aug==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/Ei/sSEUD9nJzN1SCHGIgCg2XX9Q0ai8zP5eHpLE0PxpwAuCE
	IMWDLiWIXxjw5ukEjEKabfU3r9oxO3yx+whs3zM3cE9Tezg9ZKaFRK4a
X-Gm-Gg: AZFdTZf2u8eax253XNBUegYkGo95Nb+qCblJKxp5TyOIKgLE1joQOpSrkp+idkR3zyV
	PMULRIjMaJMeKY8KZYDLkCUpfCEsc+NgTID5vMX7bH03IgbW/uHHoraSWGcawz8Ix25xEWqMMWB
	I2MWoASJYN4MZbysAx9iZYJE9B5sXaSVqWy2HWuL/9tGi+rupWZ5XVDfKIAMUp339t/3yhmJS9I
	6Fj3SkGodIz0Hmv1lIYyR7ChOGmKbal+F/CcxrKGMpXwz8m0eaRQKpBxtycPAUSEOzexOUcysFi
	th6gpR/MqfRE4vY13YCHvcj6DGrHXSXCSpfnTBsI6lQA7+fYzpEiO0awjXubs1yVNITPd1WeuIe
	s3NTk3Aa3uZTz72sJB9GrymuQ9MFCE2hTsb//jlM1uOL3eRtqY/r3q7ot0bGX1dcohajMqfj+Gy
	LxANcAQ46OQgvDTrR8fapJ2ULjLlbyl1Bc35vOVV1KTFE1T1u3ZaBwkfgYP6JWTOix6cPVLpcHG
	E3M30OliO2jqP5gpNqSPn0uKmQlnn0P2zt1DD8zUGihHt1j7ZvrCwGMqsNpgN1hUBPHNY27GC2q
	OnwvtLbKkPSqwsvzZzip5gVbOHb68qlc
X-Received: by 2002:a17:903:3d05:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f58ccac9f2mr32463615ad.29.1797761695039;
        Sun, 20 Dec 2026 02:14:55 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:54 -0800 (PST)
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
Subject: [PATCH v4 4/9] gpiolib: swnode: support 3-cell bank references
Date: Sun, 20 Dec 2026 18:14:05 +0800
Message-ID: <20261220101410.70485-5-cyan2254650260@gmail.com>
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

Software-node GPIO lookups currently assume 2-cell (offset, flags)
references and look up the provider solely by fwnode, which always
matches the first registered bank on multi-bank controllers sharing one
fwnode.

Add PROPERTY_ENTRY_GPIO_BANK() for 3-cell (bank, offset, flags)
references. Update swnode_gpio_get_reference() to invoke the fwnode's
get_reference_args operation directly with nargs = 0 so software nodes
return their stored argument count without prematurely falling back to
fwnode->secondary.

In swnode_get_gpio_device(), check swnode_gpio_undefined before
validating args->nargs (preserving 0-arg undefined references), then
resolve 2-cell references via gpio_device_find_by_fwnode() and 3-cell
references via gpio_device_find_by_fwnode_and_bank().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-swnode.c | 53 ++++++++++++++++++++++++++---------
 include/linux/gpio/property.h |  3 ++
 2 files changed, 42 insertions(+), 14 deletions(-)

diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
index 304994c5c7..dc49bf54bf 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -10,8 +10,10 @@
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/export.h>
+#include <linux/fwnode.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/limits.h>
 #include <linux/printk.h>
 #include <linux/property.h>
 #include <linux/string.h>
@@ -23,14 +25,14 @@
 #include "gpiolib.h"
 #include "gpiolib-swnode.h"
 
-static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
+static struct gpio_device *
+swnode_get_gpio_device(const struct fwnode_reference_args *args,
+		       u64 *offset, u64 *flags)
 {
 	const struct software_node *gdev_node;
+	struct gpio_device *gdev;
 
-	gdev_node = to_software_node(fwnode);
-	if (!gdev_node)
-		goto fwnode_lookup;
-
+	gdev_node = to_software_node(args->fwnode);
 	/*
 	 * Check for a special node that identifies undefined GPIOs, this is
 	 * primarily used as a key for internal chip selects in SPI bindings.
@@ -39,8 +41,25 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
 	    gdev_node == &swnode_gpio_undefined)
 		return ERR_PTR(-ENOENT);
 
-fwnode_lookup:
-	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
+	switch (args->nargs) {
+	case 2:
+		gdev = gpio_device_find_by_fwnode(args->fwnode);
+		*offset = args->args[0];
+		*flags = args->args[1];
+		break;
+	case 3:
+		if (args->args[0] > U16_MAX)
+			return ERR_PTR(-EINVAL);
+		gdev = gpio_device_find_by_fwnode_and_bank(args->fwnode,
+							   args->args[0]);
+		*offset = args->args[1];
+		*flags = args->args[2];
+		break;
+	default:
+		return ERR_PTR(-EINVAL);
+	}
+
+	return gdev ?: ERR_PTR(-EPROBE_DEFER);
 }
 
 static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
@@ -48,19 +67,22 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
 				     struct fwnode_reference_args *args)
 {
 	/*
-	 * We expect all swnode-described GPIOs have GPIO number and
-	 * polarity arguments, hence nargs is set to 2.
+	 * Pass 0 so software_node_get_reference_args() returns the stored
+	 * argument count (2 cells for offset/flags or 3 cells for
+	 * bank/offset/flags) without falling back to fwnode->secondary.
 	 */
-	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
+	return fwnode_call_int_op(fwnode, get_reference_args, propname,
+				  NULL, 0, idx, args);
 }
 
 struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags)
 {
+	struct fwnode_reference_args args = { };
 	const struct software_node *swnode;
-	struct fwnode_reference_args args;
 	struct gpio_desc *desc;
+	u64 offset, lflags;
 	char propname[32]; /* 32 is max size of property name */
 	int ret = 0;
 
@@ -88,13 +110,16 @@ struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 	}
 
 	struct gpio_device *gdev __free(gpio_device_put) =
-					swnode_get_gpio_device(args.fwnode);
+				swnode_get_gpio_device(&args, &offset, &lflags);
 	fwnode_handle_put(args.fwnode);
 	if (IS_ERR(gdev))
 		return ERR_CAST(gdev);
 
-	desc = gpio_device_get_desc(gdev, args.args[0]);
-	*flags = args.args[1]; /* We expect native GPIO flags */
+	if (offset >= gdev->ngpio)
+		return ERR_PTR(-EINVAL);
+
+	desc = gpio_device_get_desc(gdev, offset);
+	*flags = lflags; /* We expect native GPIO flags */
 
 	pr_debug("%s: parsed '%s' property of node '%pfwP[%d]' - status (%d)\n",
 		 __func__, propname, fwnode, idx, PTR_ERR_OR_ZERO(desc));
diff --git a/include/linux/gpio/property.h b/include/linux/gpio/property.h
index 0d22093080..54068be5aa 100644
--- a/include/linux/gpio/property.h
+++ b/include/linux/gpio/property.h
@@ -9,6 +9,9 @@ struct software_node;
 #define PROPERTY_ENTRY_GPIO(_name_, _chip_node_, _idx_, _flags_) \
 	PROPERTY_ENTRY_REF(_name_, _chip_node_, _idx_, _flags_)
 
+#define PROPERTY_ENTRY_GPIO_BANK(_name_, _chip_node_, _bank_, _idx_, _flags_) \
+	PROPERTY_ENTRY_REF(_name_, _chip_node_, _bank_, _idx_, _flags_)
+
 extern const struct software_node swnode_gpio_undefined;
 
 #endif /* __LINUX_GPIO_PROPERTY_H */
-- 
2.56.1

