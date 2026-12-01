Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110198;
	b=iCo4hRIzkNzbz//UAfbwewBEJ8J1LtSVD2LcUy85p3Cc9YBLvf1+h+TSEZpcwxgxrg2m
	 whuWwY/yViGWQJdPOoJZiOFLUkOWFKeZWfeEKCWQJqWM5xFh8NwqfIny0/3OztEAdTtvP
	 uYrG3pTuNcIIUrA4aNwdP3zJsuK2W4qsuImqpJeb8fio5lSFb2z5kCbd9PUzxUxMndPZ+
	 IeIUrSfd5s2y8tgv3BjB/jyxnitqgMah90ZQEWg9f9GM+9OdL4oT0vi7W+grnrXPnxI7R
	 vSvUs4U1AdMvqNrMkAToOCrVN956a15BliWxLZqct+Gom1E1KHEYM+nKgQiijRxcmow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
	b=e8A/XxytAisnXulJq6soN5R8/iWL4ZDwFpMHQblGIrfmPpmFaWJnSzd2cS1tGxYLZOak
	 PYXms6ta4rEj8T+EA2YVxKtE4Yy2kan1/Y4GnXaJVA7UR3T7cAbi9nk9SffVW61yeSo1L
	 w7s0iLR/U61P2elYuvu2hHbIXaw5D2rkQCoAZPBDpLhJK1J0HdrNOLEMD8fisTboKJEkp
	 d9UCGVNXC2I2m9zKoUIGp//byyLdZENmILj6NDYasyVPOIhz/wg0CuTuX8POcaK7fkGCW
	 9ph5JRiksGXDw7mkLfZI2jgy0tcjTRUYYdGJQyY3fJg1k+JazG+579DHdsDcZ8eygKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/kuP7mo";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A148F606A691
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 07:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A148F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/kuP7mo
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdec7d572bdso305013a12.0
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 23:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110194; x=1796714994; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
        b=R/kuP7moqCSLAepFSoM6w5OMGsX9w6Qvzu6ES9KlfwxsXWxh8nSKG91drR8O7IkKG+
         f8OE6NCaZBEc8gK5x5sXvzEVVPduMugLiUL+vk/JAcMChrk1PORG5XAy8x3Y+Qq3/kxa
         v7RfKIC/K2jEiC3dUl+IyErQ4y+i0r46XlvBYPfGTrDDvymWrPNBc+hcLmobzmfGQ57E
         I+Xd/lxKzC1a32nj0DmpCcnBSPVRryAgaMuSAWnLN7IIECwz82KrkoawLZHA7p0B+Gkd
         5c0dBJkBahdrM7DSaJG6xs1g7JCQYg3dmw4yQgBZv12fHczOXNueZmwsUPNErcXKxDkW
         29uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110194; x=1796714994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2kckUWA1mwNK0q6ktC+1BzSfly+AgF5c2jnOKJ1DRds=;
        b=E742dABGB1UvZlSeOQ8ee2BqKKE4xzRopunWRCpBEfomxc5xJvJ5kPEEYBPEUneHZc
         PanaxAR9qdw/Fl5zjRrUAr6i1xaUtNjyn9JaEE6TwVoR+ip9UGqoQYu9QeaDL1ZxWMT3
         ZCKXTsKSAfmqoUOfrDTazrR6NhH/S0Ho5kZK/UJCa1qCYzT5X+aceIPDEDtJzShcL6Im
         2BfoecDLqCi4cX5XOa22YQG6FD/wZupDUrqY+mA+0C7f77Q1mXQ6MHMjPjdyuK2gnXxM
         Q+Wry46fhmRThSXcSJSDOh0LbaaBo2stJpK+V2qAecNXmGWYDumkLnmy1VuMWXIHEhCI
         5wag==
X-Forwarded-Encrypted: i=1; AL+hErGmD1E6PyaWg91Flz+JMqEercx2gQSWcrK3+6ypqnrTFDzPbYb/3kShRXESJFxPF0dakIxPe1mPMKx+pw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9EolIAabsnPh7ULO+GuHfHGn8TW0pP/O/hGKKQL0cmgmMjoOz1
	ROIBR+4KCM6qRu+ipmRLp1aMoHhtXKHTMoszu4iAIkCiku80pdsbtgsz
X-Gm-Gg: AZFdTZd5XjsSFl4lxKDVAFLkN+dhA1n5VXj3OnUq3JaFOt0sgqhYYbiS7qE85Zg6xs9
	gF2IcfuCdxqXVgBKFZw3uzTiNH+6x/qClY1OLhWPYNwo5B19GgMq/f1VYjF9z75PM+emeXhyR2o
	O7uZFJNwnrhgGhnQjUAaic66+9aWOY0W0PENoqgTklcVwPzzOgSEqahKD7uWQ6pS4+Deb41qSNS
	RSOdBXVRQ3HgRJdf6mYvJIB7HZ/R9/mLUQ/No3OPbbBN81xgbrpST9zLgelb4QLvbnqq70WIlhE
	qGbyruhPIG7dqDJbUw6Jibky40p4+3jvhZuSLq8xWhDaXfmh+dJacqdn/jQP5Q7gUlcz2/ApRGg
	zeXmEqqV4S0fH1FbTKUJI3dtxfzKOwvawgd1v3ZdgI/CZLaPnFfCeL/4wlKkeiLRteG06L+NZwM
	mYDC8UdG8C1mZrvZssLBDUoh3KobVKcmuaZXniZvFpAmb912llpuj96SFeQlPU7M6fl5V3Ze81L
	3NDO8uvHWUKFsQAWp6tNIQU4voFmqDOYoPEP8Z/AYbgjoO9EJWj18zyHphn7fF4rSI3Lxck1/Cf
	lKf5rX2kb0plnnmvwTgXMd3z7yzQiUZm21y22iPIWdbC
X-Received: by 2002:a05:6a20:cd58:b0:3fc:7f4f:ba46 with SMTP id adf61e73a8af0-4014ae7675fmr38906692637.2.1796110193810;
        Mon, 30 Nov 2026 23:29:53 -0800 (PST)
Received: from gmail.com ([1.202.120.172])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm15947291b3a.25.2026.11.30.23.29.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:29:53 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: rafael@kernel.org
Cc: pavel@ucw.cz,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PM: core: Do not wait for a device's own completion
Date: Tue,  1 Dec 2026 15:29:44 +0800
Message-Id: <20261201072944.73205-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

device_pm_wait_for_dev() waits on the completion of @dev when the
subordinate has async suspend enabled.  That completion is signaled only
after the PM callback of @dev returns, and dpm_resume() reinitializes it
when the phase starts, so passing the same device twice waits for a
callback that is still running:

  resume of D                      device_pm_wait_for_dev(D, D)
  ----------                       -----------------------------
  device_resume(D)
    device_lock(D)
    resume callback
                                     dpm_wait(D, async = true)
                                       wait_for_completion(
                                         &D->power.completion)
    /* returns only here */
    device_unlock(D)
    complete_all(&D->power.completion)

The wait has no timeout and device_resume() holds D->mutex across the
callback, so the resume never finishes and D stays locked for the rest
of the transition.

ehci_platform is the only caller in the tree that can build this pair.
ehci_platform_resume() takes the companion of its controller from the
device tree and passes it to device_pm_wait_for_dev() together with the
controller.  A "companion" phandle that points back at its own node
makes both arguments the same device: of_parse_phandle() returns the
node and of_find_device_by_node() returns the platform device that is
being resumed.

Return without waiting when both arguments are the same device.  A
device cannot depend on a completion that is signaled only after the
callback it is running returns, so there is nothing to wait for.  The
other two callers, in usb/core, always pass two different devices.

If two EHCI controllers name each other as companions, their resume
callbacks can still wait for each other's completion because the device
pointers differ.  One option for ehci-platform would be to skip the
wait when the companion is another EHCI controller that points back to
the first.  This would preserve the existing resume ordering between
EHCI and OHCI companions.

Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/base/power/main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e4f3..16506c1fac8b 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -2401,9 +2401,15 @@ EXPORT_SYMBOL_GPL(__suspend_report_result);
  * device_pm_wait_for_dev - Wait for suspend/resume of a device to complete.
  * @subordinate: Device that needs to wait for @dev.
  * @dev: Device to wait for.
+ *
+ * A device that resolves to itself is not waited for: its completion is
+ * only signaled after the PM callback that is running right now returns.
  */
 int device_pm_wait_for_dev(struct device *subordinate, struct device *dev)
 {
+	if (subordinate == dev)
+		return async_error;
+
 	dpm_wait(dev, subordinate->power.async_suspend);
 	return async_error;
 }
-- 
2.34.1

