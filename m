Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761720;
	b=bB52qiT1CsPoYb8SyONmcNDVXyY2BGsC31jRdGp2mXiBM2eaAGiDHsmd7ULA5/E+1ht3
	 8zU7qgjmtNMSCMd4bo41FckUIbc9Ddn4l313mVYegncXJ3grYwjH7heusawYdAwU4zIS/
	 FWpjjCxSHcy4MYMH8RKZO3NXYlvzHpc49An2ajqNHXWrwbgFrohhQSUYZw9uhbEC9QGES
	 gSH5vdYr1KLCaKr47/kf9c57e4GMxrnGdj11bdHK3HMnIN9Fk+9Q/aHmpM3iAjVwnwyVj
	 Yr8MrY7ACz4Dqyk9vrEfbloyzOH9OgA4EVVY1eAXdo6Pz1B3qSS72BCkxCPbOqsy/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
	b=pKt2uFfwR4VOpzHvkOvOdcQ12feY1bXGH0MkdayNoWTK0H55bPxj9HoCU+FSzNPMVkaw
	 E6DBE5BXMRrCQQEIUcBRoIF1OYg+upmC7c87uXRV5iLjpKDtsPcapozNm8L0PIsu6dhi/
	 2L0BhQyOX/Uq4LtGlNzE2XQd1WDdiSAUjq5/nx3Dbb0dDDthI5rxc4bh6eSU3LoLbRioQ
	 H/J+Qhzd0E+JTDQBTe7Z5tUqykqVH5NFFbSRr4YUQjTCfVQOL0qDdNTdwmonlh9MmHDT8
	 wx8Ih/wjFrzWnmN/5roZqsLF+1UOR8jdb7oXoPYimfmCFUIEfbwftCuVIHoE0v3TJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ortdmFgQ;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359CC606A32F
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ortdmFgQ
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59daa6f98so6252075ad.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761720; x=1798366520; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=ortdmFgQ3Xmph/xCUdD6KszCXXCsrFngwQA/5HTXG7/WVPZU6L5qwg17OLU16+TILR
         se0s3vJaDEu92tG7H7CDXIjHZMkofm5C737v9vmdm81JifhDlypEMUiCkMTRiFZxCMpP
         WtnLsOh35vXY+kNIYyv0lSMbAigtgg9r2KX0HVh5DlA79/H6mj/h80pUrcvIHrxQ9Ihm
         ZQPwXXuR5CcU1O1eJXP/Yv/NMEquXsoTtxYgPVgNwreV691GfwUYXwVWP7HTEMNrSL39
         gxHNbQxmAqG8O25pZnwNcoLHIAKXg4YuGpMF0pDFR2Z/yLXatCJUCdq/wE9X33zdW045
         +64Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761720; x=1798366520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=l16lFlCkIHmeuImBywaD7iF5rJrJ7ukg1GXDqJUcyv53dQ45oKQyCNzSHBOKRfzAip
         i3PRnA+sC1cVX4A5uq062PXsjCEWCV6JKrmTli29UxhlZ5hwhsbwEjeytF+tuLWUn0eY
         CHUYxXSFjScnX4jz2e3FKIp+MP8RkSx/uugvddJ56ijCZIqupfOCZAUFTnIejGkimGir
         dmkO26LlJPCcd753KFvPHmfZkUWc+ZYyjftmiiLe2BisME7SexEj5lo4/EexzZhkNCSn
         pe1w1ajzlee6WwkScUS0mJeKMuIJxYfbS/suYGtJqBLGyAy/NEgvmqATgV0rC0A3p53X
         z09Q==
X-Forwarded-Encrypted: i=1; AL+hErEWv4RZ9eIWXT9VB540CEsIFLytMg/+O4nvu186FaTqVR9jz+0JkSE+/JN4wjZnuvqflYMJ5MMToY/+Jg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXgpoRaUBJ2j6eGfAElcUDV/7cS2yJKvSOiZARLZpmXCRMPrfa
	3PhNzILGiZ1p/vX95CUq3qIkBWlN7NpAUv9OMtha6fnG/p+E1aWRXsfe
X-Gm-Gg: AZFdTZcMaSHEO+Qcf5oTOTIyyrbuBmx213wQ380h78WbGcnACQk//9NlIcfvM6Es6Vp
	yRxiEvpUiHGanK6BLbaOpYO4e7lBYApHtBFJ2VrUBwwHUNe8Y5VSJXM79RxlVnk4LecoM8b3vlM
	IBZEId7oPBjpsrkDqdkgtAgGqjPLima0HEshSOLckgVg00/LXS5WKSXweZaopAFmUNkdQPV94eP
	CdVMzf4u0s35IgDQbuMlzwuwnK9NADfnuzfM1ltHY5XXEJ7BaCQrZefOEUnEAEfeg/eev3eFyYN
	94UQyZeerMFIIouUbUt2FH8ItnKXsen3dlI0Sdq53fuvMhehOSBieT5FVzZc3jOutllmCXGTBsq
	UOvuoB9hLNhNpLJPz95B08T+4cf+8E1oGShkRLUa8jH7E2/p/yf583YypoyOrQVa0bQUcHVW9pk
	1VLyyPCZ5xl04GPqISo3kd9IhQBVkaxNCTE8d4y+3RjuReg8Dh9obTGHet9I+z2D/NrmUntfbgL
	D7LfHAB9yGCENmEbUNg6SMYOSyCeAqzbvg8kRSQxwldnTPXfs0Pd6WN4aK7QUsecglW7GTi5xKa
	SjSng+fhBAtsh9q21O+fXaZ7brlaCkos
X-Received: by 2002:a17:903:388e:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f6503f917fmr16086325ad.41.1797761719595;
        Sun, 20 Dec 2026 02:15:19 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:18 -0800 (PST)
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
Subject: [PATCH v4 7/9] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Sun, 20 Dec 2026 18:14:08 +0800
Message-ID: <20261220101410.70485-8-cyan2254650260@gmail.com>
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

reset_gpio_probe() hardcodes fwnode_reset_n_cells to 2, which triggers
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
__fwnode_reset_control_get() for GPIO controllers whose #gpio-cells is
not 2.

Read fwnode_reset_n_cells from the struct fwnode_reference_args passed
via platform_data, falling back to 2 if absent. Return 0 directly from
reset_gpio_fwnode_xlate(), since each reset-gpio controller exposes a
single reset line and its ops ignore the id argument. This also avoids
narrowing reset_spec->args[0] from u64 to int or indexing args[0] when
nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..34020b0f55 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

