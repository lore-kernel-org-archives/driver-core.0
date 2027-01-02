Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850194;
	b=h/hkAMaG2k+a2zTefuk5LODk/4WhpCqMeF0ZaNjkbArZaw/MjEG7TeNBQJJ1BZrYpV0t
	 O13VmljkI/c4vaevU96g9pJah2DNhHrtAeAaFr+MuGuoluAYN5SOpH4GcFBc4txyX6Thi
	 cUJhs/9EG1onBhUDcnswS5/BFWDMQqwAdIISVHhgpco57SyrZxrg1VJY8YfAH98qGgcgz
	 xIucFXZdrlAA8fHLVrHQkm/EUaZuxwgTfGZJdT9QS8gUFo1POZB6XwkQD/OAM5ZXkIWbF
	 mRVXig0jGDuei4CEiQQ6xCBiTH8/4eyAZT26VNbWoyrO50oRW2ANbl7GqCtWkCr8CoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Maqxia6jMcJQ3tNIF7E+TnegFL7z7C9RGH4MF8jY4k=;
	b=5hO/pDsZlddmbgtHQM1c6LWfFijKjYvKA+sd49sZnSAZRp5qWGaqdBdzj5OYlj0Az2x3
	 9MSQTI3qvyKph23h4G1HBpf70EuTNHXf04s+A+ZorXOT0B6AxZXVjdM65i9uds6EDszsB
	 TQ9k5R79tEE3MLx1pWl/VwAcmPlmqWYvHyKozeaQpADtsqJejyO6e5Hj4tPcNAghgFn14
	 EJdY2MgQ1F8rK74U6Q0cjuxg9zqy8FUIKoG4RdFi0QBr8Key8a5ha1PKvTcN6W+23GQ7l
	 3kOSPKSmBuZVEoLTQbJ8Y6ovFj/e4OtQ6tB/jcHsgBrYda+pPh6Y3ulpF0RxSbsMyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7hrbU2I;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A46606A31F
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 00:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7hrbU2I
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598f0c533fso1255524166b.0
        for <driver-core@lists.linux.dev>; Fri, 01 Jan 2027 16:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798850191; x=1799454991; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Maqxia6jMcJQ3tNIF7E+TnegFL7z7C9RGH4MF8jY4k=;
        b=w7hrbU2ImJVTlfLpA8umT6yVqITAeF9Zw1q8ga8keyAux/GzNoORaffrOvvZ2VBwao
         qXpwH3anHImSQCV+RStVc3O5Ol/DKKZGJml2mIsomBaxHiogKbJCbhDoSu2c4nfjrTJU
         UuLSgvgKZBKn5zNk/BnxRpsgw4D44OaKzYG/+mHrYDSO5lx97AX+sz8JKurVBUNoE+3S
         tOra7SFHwmEgZOa+LSgwgXbUICVzHyB4j52I2k8Ke7vLcDGwtGKH7Ydv1OEaZPmH2Bdw
         S+jIxKaNRWGGdQH2nkuGQI1HCln6mDk7gHkzSsvaymMpOtsu2q9MSNHjHt7c/NkNUFaY
         i2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798850191; x=1799454991;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Maqxia6jMcJQ3tNIF7E+TnegFL7z7C9RGH4MF8jY4k=;
        b=l7hVtTT1YQklxUfAuSWqk0AbQFvRD5rgZG6Ef0c6Qp9/Rf0t6Mv4sFRzd2JYXq9J8k
         Ayc3TJsc7+EjQWj9PX8VdrLgyB9CfuyK5QupzV/Xp3pCX8s4WOfgBxYSE1r51zn0l7bK
         OT4YufTpSdhK+KMnXWH40gGJ3L/IvwtCJhKfbWJzgYZ3Q7Gs+dByo2frE9Yx8NZ7hS5b
         1MrkFD53KtVKzxEanw0wmRBLlpOeeCTRFxAX0b+pC7PR1yBALgyiZlC1FltWU+tdb5rN
         JhFd3gvQ78uY7VbUoE1ZfQ+EZFjT0tsrNeXn9TGljvafkUijXqZ4LC8g6vFdoXc00jr9
         JE6Q==
X-Forwarded-Encrypted: i=1; AL+hErGG0Sq3I1jLDrcSxKAM5kRJLxaUAOzdtLopbz7TMco98I7zWDN0fvuwiZhtScvTEBF4s6nWQpKPXSTNlA==@lists.linux.dev
X-Gm-Message-State: AB4q+uElQNS2J3g3iqPguXxIbZ7WW/NzJGYFYqlQaKLkdU9NdmF5a9S1
	Fx2U0w0vJ9h6NL5dshZkJDm9hfDT9YCzeLqtWnVbcdk583mbrfFzND6+
X-Gm-Gg: AZFdTZfQ8zxpKwiSIosRzEZWCtJPZ824F8LqQXQe7csgWG4/x+wR9SmMIB+gkSiT0fD
	OrhANow2VCfrnkLpXc0AM7PjRE1Lpm0D4vXfVFwPj3rStQBJ+pGOdDfUaK3VHYy+TkCrB2BNc7g
	gyZc9BwlnYBeTLRdfasHb0p/9skfHfDCbhUIfapYzO/dyagpQclPoOBtv9H5oBbMD8NVFQ+O7mC
	NZXsOJoK1xOfVjktfLzAd4GobNPtK7+ebHkRGu5CkkbCkwNfvcfHWcDmV8tKwFHM4PVGN7WpKdJ
	nzqS3YSGUsNOmrE/xrLL0w1Dw2qTr2okC14dsgovb4BNfrT93F7sBM9DC/XoEhvA7TQuh7Q0l79
	CBEGI+wecMDTtazuBtCF872oyGlAHS0EDTefa+ccvh9HkdOdyipSV/dRponKfkenyMsAdmATmkt
	ntBJx9mRfeWYiPI8/a+ooVVQ2lJyfYArtnOmZ5ILmNlklPuUtG0unS36XypZ3b9TIgzrqvE/jF5
	v0uko3B1iEdvQJuph3Ty6y67+vmOvfrLfa1Yssxy1VoffWVQ5UD7VRo9feMnrSpHG9kf0P3hWkf
	RZt28dn2wAXrz/QoGgAwQB3+i1/ZaQfPAIo9e1X5ZAYbglmx9wtMIEI5dpZu0EpzE6F6soHdxT5
	UAB8S/ZM0VT+ytw==
X-Received: by 2002:a17:907:3f0a:b0:c59:97a2:fbb with SMTP id a640c23a62f3a-c59ea7fe0f2mr1872550566b.8.1798850191313;
        Fri, 01 Jan 2027 16:36:31 -0800 (PST)
Received: from Mac.localdomain (536d3368.bb.online.no. [83.109.51.104])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm1257540466b.10.2027.01.01.16.36.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 16:36:29 -0800 (PST)
From: =?UTF-8?q?Moritz=20Andr=C3=A9=20Myrseth?= <moritzmyrz@gmail.com>
To: broonie@kernel.org
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Moritz=20Andr=C3=A9=20Myrseth?= <moritzmyrz@gmail.com>
Subject: [PATCH] regcache: maple: Drop unused debugfs.h include
Date: Sat,  2 Jan 2027 01:36:26 +0100
Message-ID: <20270102003626.17204-1-moritzmyrz@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maple tree register cache does not use any debugfs interfaces, so
there is no need to include <linux/debugfs.h>. Remove it.

Build tested on arm64 and x86_64 with W=1, and on arm64 with
CONFIG_DEBUG_FS disabled. The generated code is unchanged.

Signed-off-by: Moritz André Myrseth <moritzmyrz@gmail.com>
---
 drivers/base/regmap/regcache-maple.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/base/regmap/regcache-maple.c b/drivers/base/regmap/regcache-maple.c
index 34123a19b..067640fd6 100644
--- a/drivers/base/regmap/regcache-maple.c
+++ b/drivers/base/regmap/regcache-maple.c
@@ -6,7 +6,6 @@
 //
 // Author: Mark Brown <broonie@kernel.org>
 
-#include <linux/debugfs.h>
 #include <linux/device.h>
 #include <linux/maple_tree.h>
 #include <linux/slab.h>
-- 
2.54.0 (Apple Git-157)

