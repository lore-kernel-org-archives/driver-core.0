Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761671;
	b=d2+xxbSidW9qA95OhUdgPeahj3KcSTQRYr9vbYZQzP1KJ2eQVDT/gU+GEG8n8HYEAqDE
	 DmRpZn/SgnmV5oQUTSt/upE+9CVB4RGdmUACaMPYv+b1F3i2lHi+n6TxwbcWtxdfMi/C/
	 4/D/A7uONS6ltZqwT0de2ee/5Lv76/Z0MlYms9iCaDE86BluAiR15zHRyV6sJtCoIpu3A
	 H3CwwJ2N4ZNL9QFK0ET/BiUZB/zhN7OF8tHmUNuXICZxMZGH0FBKHIlj7gdOXAR7VhefC
	 B/wx/0Nr8YFozGta5o+J/aaS8QQs+jM+U/Eg/IGBM4RJ2K0hoKzUOUBwjjirpKbiWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
	b=kkmxaUfbJ7FAdxSBFTUW4tCRyEN8QjnwK070HgvalG2LExLwFPC6t9JQBr6owxuwX3eO
	 f+t+P+x7zNrSZfmJGMdWL9QHfnoUTR3M0LweOLqLgT6rxg+LJPOTcadpWlR/XhRmPNQOI
	 89E8rojqssSBpBARe0JPCp9ly/JwkdlflwRbplAEj+4jEbQ6FgUeqnP7P8C/IIN1gwBgC
	 9CCuzIewwFoI0fm8uXQCKWLHyJtmT7PJgO3MHkyXVuWpUyJzcBC816ABSPpqn//7Gv6Kc
	 uec3lXrcCr1qhXpncJt38WQmjiFmHDdIlLgapLhXFIyaWt6Ev3icmfT2HGiTJi2UMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkAueXjG;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14973606A325
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 10:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14973606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkAueXjG
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so14963815ad.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 02:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761670; x=1798366470; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
        b=VkAueXjGWcA7xGGeS1ZI+N/eszJNpBUE80vwQ6YgTmoDQn0GHVoyzX257krIKnFffg
         UOmFG4ZaG5D872eG38h3pXVTVnEY+DGOFx1P2sJlVvvwu3FZSesWfNqa/9pQa/wxJbTv
         IGL8E9b/f94k/xXutmEwCSavHCEb7dJLJ67hNzLc1i+Wotr8/6uNi4BoNbtJyo9Lrj9N
         1eRn1jrwY2FDy6S0NgIQ5UJiyDC4DxMBlnC7WQsH0edfpoOCxdxYuDu6avVqI2UDxUMP
         DTARZqmhyyyqsGn1OGbpS8CioQDGtYGIloLnw+DDvpXaT2gIrqDZLbZTNKSMwlH1Qjwo
         Wh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761670; x=1798366470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mr3SkIpWP/jEvOxouk39XKsIoZByM9onGAT+lGGT8ug=;
        b=n4ny3dPfrAd7JQJfEtCbwSsMtYKWWuYoTgh8GqPTxr+HhwnV7lSPmnqpVGTe21m1ny
         xt+GLH6sSSLdou+LmvZm1oMfUxngob4ITjnjNSB0zideEg2nWaUiPQhd7xbkcRrnka/K
         XdLs60c4aAokudmMYZxsbv6pUqvCVsBQTlPVCVwgXgLTgb0aAw8erodf+r+3kqLV/Wch
         Yj8ciGiFreyDRKV2dm9aypx9F0XznnH68c5zdq+NhI4wCQmja5D7y2uo271UMo/YVj3V
         AtLGRr6KMtQuVYGIHZMK6fMrKbdEDhlxwFXWhaeqaSOappZutI0+Uk0SUF9zTvCzLhsm
         HMEA==
X-Forwarded-Encrypted: i=1; AL+hErFHqS33cQYWiwSMj64cRg71lgEt+S24Hujjlap7BNePvYOUsVN9YFyrs9KA9npQRfknLRGkAABX/u7w8Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uF2Ii/HYCM0a/vBqkbFaSIf0+vKnDpE+4Ov2YZNPXobIKCpBLJG
	aLsvj6FS4+qqPVHGTX5j+g9HE4Zf1e67hkz+s0gQLf0UmXKQ8u9CvhTu
X-Gm-Gg: AZFdTZdtfBITppfT4q9vuTg3RFb+PMb7qe2vfv7ug36joWmVRhkfAS257sEqOUPzuUN
	VcPb+A/n3h9n0FFQmvspabZJPwKvyJFFckEgkB18UiURLFMC/LsF87APNCOPoFJIdxzMnXqxSoq
	z7TQwHhX8i+HFDzFhbocFLn4vn3cZxy6QwclygA5Ywf2WfLkAHNyv4HLtARx7BjsafAfkS6zX0v
	iyaMPGgfnjltypl1IGzZOzGdqqegFuiJqta4IXKVeH6el2lK89nMGy+4ZysLQnCZQNhAx2XGKeL
	eQwzU7cvv6/TIwFk7x+kTkaCu5lH7U0UWE3lJbBD/wSuN46fcyhmCriCYUCXt+RmB1/4DtDxFSP
	6t6ka8erwbAbSZg+9+MIkqop9UM3zMU6D3q7RkREgAffNyUw/afA+jjRcsluoivfRjiy5NGpaAf
	I2o5GWnYDKWFKax5lby0RRl6V81FGP97bW0wdBj8uZ/v+mlukcyshzvDXFdA0bnMBck2keXGLXE
	6AEvMp1Uk8cHmQy9nKJ4u7zm3S3c+tcohjH3tWAwWVCIgezyMYHPa75luynv7pjwAANDfv1kKby
	anj1tbTQMorHe2pxLSShIVlV3OmRJDiC
X-Received: by 2002:a17:902:fc47:b0:2f5:a1ce:67fd with SMTP id d9443c01a7336-2f5a1ce684bmr18314725ad.30.1797761670238;
        Sun, 20 Dec 2026 02:14:30 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:29 -0800 (PST)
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
Subject: [PATCH v4 1/9] software node: return stored argument count when nargs is 0
Date: Sun, 20 Dec 2026 18:14:02 +0800
Message-ID: <20261220101410.70485-2-cyan2254650260@gmail.com>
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

struct software_node_ref_args stores the argument count in ref->nargs,
but software_node_get_reference_args() ignores ref->nargs and always
uses the caller-supplied nargs when nargs_prop is NULL.

This prevents callers such as gpiolib-swnode from distinguishing
references with different argument counts, such as 2-cell (offset,
flags) and 3-cell (bank, offset, flags) GPIO references, without
querying a provider property like "#gpio-cells".

When nargs_prop is NULL and nargs is 0, use ref->nargs in
software_node_get_reference_args(). Existing callers passing a non-zero
nargs or referencing zero-argument entries keep their current behavior.
Add a KUnit check in property-entry-test.c.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/base/swnode.c                   | 2 ++
 drivers/base/test/property-entry-test.c | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index cf495e67f0..99281e2d34 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_handle *fwnode,
 			return error;
 
 		nargs = nargs_prop_val;
+	} else if (!nargs) {
+		nargs = ref->nargs;
 	}
 
 	if (nargs > NR_FWNODE_REFERENCE_ARGS)
diff --git a/drivers/base/test/property-entry-test.c b/drivers/base/test/property-entry-test.c
index 89cdfc2f84..fcf01a4fb3 100644
--- a/drivers/base/test/property-entry-test.c
+++ b/drivers/base/test/property-entry-test.c
@@ -451,6 +451,15 @@ static void pe_test_reference(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ref.nargs, 1U);
 	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
 
+	/* passing nargs = 0 returns the stored argument count */
+	error = fwnode_property_get_reference_args(node, "ref-2", NULL,
+						   0, 0, &ref);
+	KUNIT_ASSERT_EQ(test, error, 0);
+	KUNIT_EXPECT_PTR_EQ(test, to_software_node(ref.fwnode), &node2);
+	KUNIT_EXPECT_EQ(test, ref.nargs, 2U);
+	KUNIT_EXPECT_EQ(test, ref.args[0], 1LLU);
+	KUNIT_EXPECT_EQ(test, ref.args[1], 2LLU);
+
 	/* asking for more args, padded with zero data */
 	error = fwnode_property_get_reference_args(node, "ref-2", NULL,
 						   3, 0, &ref);
-- 
2.56.1

