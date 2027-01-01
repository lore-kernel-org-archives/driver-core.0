Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823544;
	b=KQF7jDNetWfdhPs4KCyJ7mLN6tHdU1RliXRtfJXk/2xpDvWEs9rQtqdD4BZQa6oNOduS
	 khzhzd5XapGNb3paYJKcVfeY1PeGQ08o+jPiJGgGeB7Glu6aROyJEDNuLXEx0H1h2jPpw
	 i8X335Eru6asgG0jlskb7d9ggNqTEMuU5mwEfAwBiX8KFxtyA1SYnmxuJ82xbyRHme+Eo
	 zdVNoMv/oR42H0+Wkdp48ydb2u5uKaLuzQ94NY+RGJ2r5cpoja8VIogLG9OLU+pxWMx6Y
	 qp5rNxYr1BKLkmVAY8KU48Vbgzws5Uvnn/7Q/5aXJsd9V3PlDAMsDwgYrgCQ+ciC/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4mx5p3D9/TMwYTRLzNNhQX4nYRHmrSBz5soA03ldfeY=;
	b=cWtS42Tm1mCfmI9w6AX0hO131DqD/qrnBrPjBhWr0y+Kl4E1W+AalUVBfwH+9mFLEWpk
	 zM8WCTP+88XdAf6Bi+2fnXARDCG/1EJ+SMP5EDHkcgXv2WpVT0K1cucqCSlWY4voh5IGl
	 G0C84K7eMDIfythrNSeiolZDQJ9Vcg0Bo/YMer5G7gr196FjKleZJbKRBJDGnmJn2HAY1
	 dkvkskX7x9jCo7ptO6skAoHwFRIHkknkevKzYcdRJlTdIq80OmPAZ9Z9VyuUTFrPJ7Lb8
	 jtLMziqyTLzubAMJ+OYzkNUZhEOOxxTbFqcvJhsgiN5K0L56qVbHSXa50avfzYAYbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6vwaYNi;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6BC606A31F
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 17:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6vwaYNi
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4785967b3a.0
        for <driver-core@lists.linux.dev>; Fri, 01 Jan 2027 09:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823543; x=1799428343; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mx5p3D9/TMwYTRLzNNhQX4nYRHmrSBz5soA03ldfeY=;
        b=d6vwaYNiDNttnA+OzlyuVi/4YhyBFqZFMzDR0DNwgSSf9OdUTi3/yAB/kFtNYPHnUh
         A8Ggec9+ChVOjvJ+OZGuvHApbx+8N/UPJB05HBl/9VssynzDWeBw5twJhYWBwhGXMIb9
         bsFxNmv2LKKvdSgI54ZO4VeFF3SHYnP3in10CAO1UdiNOLCMe+P1+eqJsCl/cdolhUcX
         0k/cigVo6Hy/1YiV/jE/8uu6gvPJKBifTdze8PYN43BOgQR/VGjYM8rOjdjH/gP2hEEC
         1UK1AVrHbEEXTAHZi6APuudxTl+cy4W+T4h2mu8/HcsQu56SiQWmKb8Xgy1+4cpQaSjN
         +jUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823543; x=1799428343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mx5p3D9/TMwYTRLzNNhQX4nYRHmrSBz5soA03ldfeY=;
        b=kXyVHQ6kT5DMjPLxEPO8t/liUkcAa5gtUpfB5xi3z4x/X4mdTXyGAW8qfbfyTdP26L
         SJDb/v0sEGex8fKGhgNJYaA05FUC1fkQbtTkZEvzUmDGlagzfK2/JDOL7sDyJB64XBCS
         Zao2kYMwDk3+z7xs/UXLlGeWspNllXZgZ5akxhYfk1ObxAeEf96uWNC6sX2what7RuTw
         cgN7iHp2zKV+fgwJoMGM8uiHOTw+SNGpmS3kGQwSozywaUOZIJfZJ6JhCW+LPUXIkLk0
         MWLx3z7tFdB2WudxPs64pnhTiV2khR2zPryVUSeX956MfTTFgiSxv7eOOL4RGzQ0s03z
         NRvA==
X-Forwarded-Encrypted: i=1; AL+hErE+USSMO+5Y7xxPYBt6pZ/MrMEXfk59EHLHdsopKz0X0UezVTUFL8irhuLG2iCzlUvRzMotjHCXzysmcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFVxDmK87TaSe2zIxYQzuPZltAE3Nd0rPwe0BUG10wfqI+IMecs
	9zM1w8FCBwSLfZv+1NYaF/z7oGGW2LfCp2yI7sA5v8Bwrgpl9DK8FmGEOAhSbqDN
X-Gm-Gg: AZFdTZcAnPieO/g3+6mQ2zxAPjM/qTs1K8Jx77rLLEOyhedX71YQX4z8kwA/L1VbWL0
	lmyRtis0XvaUfnFXlU996iebpqUsneOR7eQ5ApGgtIupOHiQqm/prsvi5R6aTFbo/2GQURA/sv7
	Xt/D6cQjjYJk9Mmf3f7Cx8t6P7k7QN6P/wBrbCD1ZdPeGSgcUR2Wl/eua4NZYuwCePuxHBdN+r7
	rrNuNyaGWHKRlquzru+s0AZdKTJahFqlXdILnFYFjxJ2Y4dKeOH7k1QZsNjEoUwW12YrTa39p8c
	uBsKX5xXtgNNACIUgYNwQ/g7qfrfeTynLhITFu03Zb3ECV7dUpY0l+QnrwAmzzqymNj6+XAI25Z
	AcUWt5OM/shZmaxyCPtRaSJaM0ROsW4ZK8kAPOOuf6vKr00BREbcQ+pVM4W11hz6ACUbZWW6eXR
	0vLW5oZEYl9bjLK6urDEIwW9FckyBGOyNxMxd5wYdC2hGT5+hVajUQGsi1jbAqKRrgAFpquK2wN
	jl010YJKGtXKcNqzTwWxcV2oBXim89udtjf3XQSI/S3JFvqhFhHkXugQOrhc0WQE0Hrq97MoJPP
	jIkd5ThZWum+Q5XoQZv3yQMYiQDBB4K3ob3QPCtEJs2T+klG6XaB3lFuwfIJ
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr20118689b3a.25.1798823543128;
        Fri, 01 Jan 2027 09:12:23 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm28705190b3a.12.2027.01.01.09.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:22 -0800 (PST)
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
Subject: [PATCH v4 0/2] driver core: bind an already claimed device with drivers_autoprobe 0
Date: Fri,  1 Jan 2027 17:12:05 +0000
Message-ID: <20270101171207.1082417-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When drivers_autoprobe of a bus is 0, an interface claimed before it was
registered is never bound, and disconnecting it dereferences a NULL
pointer. syzbot hit this with cdc_ncm and an emulated device.

Patch 1 turns the bool argument of __device_attach() into flags, with no
functional change. Patch 2 fixes the bug.

Changes in v4 (Greg KH):
 - Split the flags conversion from the fix.
 - The flags argument is u32.

v3: https://lore.kernel.org/r/20261220083029.57763-1-vineet789thakran@gmail.com
v2: https://lore.kernel.org/r/20261219174243.288845-1-vineet789thakran@gmail.com
v1: https://lore.kernel.org/r/20261219171711.234455-1-vineet789thakran@gmail.com

Testing, QEMU arm64, KASAN, lockdep, next-20261211, dummy_hcd with a
software emulated MBIM device, no real hardware:
 - syzbot case, base: null-ptr-deref in klist_put() on disconnect, 3 of 3
   runs.
 - syzbot case, patch 1 only: same crash, as expected.
 - syzbot case, both patches: both interfaces bound, clean disconnect,
   3 of 3 runs.
 - both patches, drivers_autoprobe left at 1: both interfaces bound, clean.
 - both patches, drivers_autoprobe 0 before the device is connected:
   nothing bound, clean.
 - manual bind racing with device_initial_probe() on a platform device
   with drivers_autoprobe 0 (window widened by a test-only delay): one
   probe call with both patches (3 of 3) and on base.

Not covered: KCSAN, buses other than USB and platform, real hardware.

Vineet Thakran (2):
  driver core: pass flags to __device_attach() instead of a bool
  driver core: bind an already claimed device even if drivers_autoprobe
    is 0

 drivers/base/dd.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

