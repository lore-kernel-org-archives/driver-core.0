Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823548;
	b=Xfm4yUNLoPwcoiOChTbAcwdyH+oX3kfShMSB8RTL0b8MExSC6m3NG8Hen9yEtIH6t2QQ
	 bL8ZEax3orlK0vnmsbwLqJGElTKdSd1tIHELGZ0fYILqPynm8QoVSVz8ydGksDZ9dw66+
	 LYWlbQ1KpxYua9kmZMVYODPFcqsZdlkFkYaY/sw0/boODNgUlOx8R9vB7ppoh/WVvoiKs
	 izQ2HeYfiIAOJKc19pXdVrfKa0KigB99YOwWc46vmvOeG6R8/qjpeZcqmWIF932Bx32Um
	 EsmvBYpRtO3tMIoQCSDCm7bv4KjR4LUdgQDRPbSr1HefjCcFdQiX+S2uUYeSi1tE6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YeYfX2jPGtxrlU7mtuLxtuzHwQ/0ODPehx2TydNFdY=;
	b=MdE4iFFjNGulp/y7oPc31gpjXZSVfBmvbVWMs2eOkbsJneH2mv5TGI+6ALAyHglzVBvs
	 DR2ABlPne3u+zDFpSd6gqMQkLYqcZlQ6/DyweT97TT/F2wC9ljPxPZhLyLTMpVvgyahvB
	 gE4z+osuSogEX+OuRgutUU1CSJHi0U5le9OQ2dtexRs43ofZB5pn3b0JKzyP77Ci02ddg
	 2VZcpcVaMTufeho8iIVxyA1oFQjxPSyyapaM/054PeUSoaJtLd56aZWRam7t1L/Uoyg/C
	 9sK2sW/P3Tt3aC6wGzuDQ2vpjesMdN+gqkb42olL0mQWxs3XLQPvTAUylXC2RHuUKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVfPRiKp;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15C6606A683
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 17:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15C6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVfPRiKp
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f22cb83019so4107431b3a.0
        for <driver-core@lists.linux.dev>; Fri, 01 Jan 2027 09:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823547; x=1799428347; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YeYfX2jPGtxrlU7mtuLxtuzHwQ/0ODPehx2TydNFdY=;
        b=uVfPRiKp/sNsZYF/nEbhHn7DiZsETA2gx2lPnLk9YWraCE0r55sKsdeCrIwmLmlW/+
         2UdoGeAOXA7x1eePj94HpIb9XtojmtCeqeieFTBtNkiHakIhmXVbCXbkXseRHX9p6LCn
         VBLXc/l1pUr4Vm2XPa5J92hhUHPmHPi3CgboqRp4ijrP77Ez+uuT2FHCvacAyymBfm7P
         Igjw82yA9SPgPK3P/PedM8SJqIVjMbSQP0MEvMXuoRHRzsiLQZdhIGvjHPfQNfDRWRkq
         g/RzxK84RXiN31E3E9TB4H+sK2fEgd49LWSK/ExH052qmVk/PKLvuwfJy6XdSPQ0JbUb
         h8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823547; x=1799428347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YeYfX2jPGtxrlU7mtuLxtuzHwQ/0ODPehx2TydNFdY=;
        b=zhJx5/GRFUsyS0uxIYQoJSdWIoxDAX9pIlFyTVJS90ZO3c7wbwWJ5oBbv+rleBd7WU
         J5XtWmlGRV4utuKNqEgDBt2sXJCuGWb40V0iJKLpOc7UjiJ66mz3+ThE97JgiShQRF+Y
         lZO+8YDdAgZpMvXCvj2UZrOyaEebCvC/yRc3QCeeBDBTxhnGO325gDVh90MH07kWdQ0F
         xp34wUJnRV8DDGc2lC8D1n6eBgb20odijb9YMjsbewxhOEMhCnNboHeYdh6M1yaQsnlN
         f3KHDZYKwz3e50p5uWol+CspBOCa0vOql2vhN5GN8AFCMrOmZGOThQXyyvb2ai0e4OAH
         6XXw==
X-Forwarded-Encrypted: i=1; AL+hErGwDciY6mw3BtxOr9QMOZTrTaJ22yJpK1dOIOtuIqbkTC6Uup9yEO0fbYDfkYqUiC1My7r6eL/DYV1e+Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uF2ZzMrPkHZHrFdebgV3Mi7h16W76B3EG76e64r2eQCVUbyN5/u
	w9azJs4U3rKwIggr9Kja+FHxL8BckmNAqw8j6q7meaAkNLSlKueNySF5
X-Gm-Gg: AZFdTZfIY741WnqNkH2lfiawqoFhhI6dpIGEQdeFOtv7bB9JOUDPeoNiTJCUcGUJuEa
	9qtBxQEQaicEbqbE8yvOJgQPyRcyvbV4gyA+lN+IJ1Pz9l/m5mmh3nRPyR4mx8uUjGNCzwIdwhm
	P6HVaHIb76Ad4hzf5TL6cqsXNxZUiDabDa1TtJAXSmcT39mO3TBSAb3OVGT5hhZ4H9Eq2JAcErx
	CgL3mXuYHlquh8vQucFaTsIo3fLNMBc6jiBU1CxDwdqucXZbobQ0mALl02FCyLR7gw8m3FQH1bU
	VzW0+HMWOPg5YA6oF4b1wQv185UmNgbOhLWvU+5Z2j7YWpVCOyhkxThen42vouR8D0wmHSNuULI
	ASNQuuu4vJ1GNPVPS+OC9q3h2CaUSdVCHHXyr3u+mD/SG70Y2F3E6HL5cM3a7lLECIOEYyQDHgd
	7+3H+7kaOc3zMRMNQ5fgN2MjfP+clGDJoSUaQFmfu5OLLaz+MKLsbcpTfkcJ43TqymzJb+YH2sh
	8iL0VceP11DKklJYGtgOObBNAwa63wj/7z+pmiYkGPfQzI6jvm7rvhRgFBht91scocgEYLCQZ5Y
	GP/Q9efeQnrxQT7nEznxBoAdVwo82KGMgcr6PidEURgPB8ZouRtWsqeZBQwE
X-Received: by 2002:a05:6a00:2d04:b0:8e1:8b:5138 with SMTP id d2e1a72fcca58-8f274c64eb4mr25664220b3a.13.1798823547044;
        Fri, 01 Jan 2027 09:12:27 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm28705190b3a.12.2027.01.01.09.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	sst@poczta.fm,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: [PATCH v4 1/2] driver core: pass flags to __device_attach() instead of a bool
Date: Fri,  1 Jan 2027 17:12:06 +0000
Message-ID: <20270101171207.1082417-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101171207.1082417-1-vineet789thakran@gmail.com>
References: <20270101171207.1082417-1-vineet789thakran@gmail.com>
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

__device_attach() takes a bool to say whether asynchronous probing is
allowed. Another condition is about to be added, and a second bool would
make the callers hard to read.

Replace the bool with a u32 flags argument and a DEVICE_ATTACH_ASYNC
flag. No functional change.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/base/dd.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 06ebe7ee8b8f3..435b30f117a51 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1099,7 +1099,9 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 	put_device(dev);
 }
 
-static int __device_attach(struct device *dev, bool allow_async)
+#define DEVICE_ATTACH_ASYNC		BIT(0)
+
+static int __device_attach(struct device *dev, u32 flags)
 {
 	int ret = 0;
 	bool async = false;
@@ -1122,7 +1124,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 	} else {
 		struct device_attach_data data = {
 			.dev = dev,
-			.check_async = allow_async,
+			.check_async = flags & DEVICE_ATTACH_ASYNC,
 			.want_async = false,
 		};
 
@@ -1131,7 +1133,7 @@ static int __device_attach(struct device *dev, bool allow_async)
 
 		ret = bus_for_each_drv(dev->bus, NULL, &data,
 					__device_attach_driver);
-		if (!ret && allow_async && data.have_async) {
+		if (!ret && (flags & DEVICE_ATTACH_ASYNC) && data.have_async) {
 			/*
 			 * If we could not find appropriate driver
 			 * synchronously and we are allowed to do
@@ -1175,7 +1177,7 @@ static int __device_attach(struct device *dev, bool allow_async)
  */
 int device_attach(struct device *dev)
 {
-	return __device_attach(dev, false);
+	return __device_attach(dev, 0);
 }
 EXPORT_SYMBOL_GPL(device_attach);
 
@@ -1188,9 +1190,9 @@ void device_initial_probe(struct device *dev)
 		return;
 
 	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, true);
+		ret = __device_attach(dev, DEVICE_ATTACH_ASYNC);
 		if (ret == 2)
-			__device_attach(dev, false);
+			__device_attach(dev, 0);
 	}
 
 	subsys_put(sp);
-- 
2.43.0

