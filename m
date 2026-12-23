Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014369;
	b=aCM1NyAPD+a7AxKAP0ClVG00GAYzgO9o8xAXPkWEQFD5X+r1QLfqWU1a46Y41Oflpxgm
	 XBmxdqUeo+igARYmkaBC5BuDqS7YPvHG2jXJjiw8kQ797045hOwN9uYfpUFldxl4GJ7Mj
	 UDwKOgJBk2jTFaWEOKRgMKRR4+bLRVZ/X8yGB/Zr+v7Jy5HH5oh7UaG+fC5R5+WtICS5c
	 ZWnrmBE/3sRz2hp8gJ+f7N1x69Gqnv2X/c/+y7uTElo3+GO7g/p2ArdKUKo1lU4cjfYrw
	 ePMHJWrzIsiUerjjCma+LQ8RKpiuX2RDnfsuIW4oN57iscBQAMHeQj1cM9vB6p0Cbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
	b=tnrUne3CxMvTMsi7FolScDaxTxAkxWS1Bqhg6f4nMrJUXSU3fz/qVdwOkaKBIy94f9hg
	 fJXyN1IHh0Rwwz5cFNeycICzH9J8dwP2pHNI1iw3mHGwSKpoGaLu/f5X5iI6K7Z8amnji
	 hBN5oX4wCDD/ipoGDtJc7wV9fYxOl/7XanfpmQHnBY4aSEVAFVikguztZ46/OqkY1jX8l
	 Z+MbunTBrOw7l/V7880i9Q7SdXTF2dASKkDfFhUsrSSO5fmhy42bhFsEvuLtp1YiIlgB6
	 uCkXLTSb7O4e+eNt+R/LCVVXFYyHse3/D3CEVgHGqrjyH3qSZB68Qa/gdOT1iCnwvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=UdcDVC5Q;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206DB606A334
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 08:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=UdcDVC5Q
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1726327eec.0
        for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 00:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798014368; x=1798619168; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
        b=UdcDVC5QVKeFTYcAsEQtL9mHGYolHkQbEOIZn0zh/M/tj0x82lq4Ru5iDBI+FpSydg
         PeWwcs82eZbN+c9GV5EUmZQryC7RxoFTRVZuOrEFdXWHBMdz3+kP8T91aYAaQt0gegri
         WbecGGbk/g5fQCUl6L2vVIDlfXLQszh6v04St6T0aCsLOmEBrHkQIXQS/h061P6M3cHG
         VJkNlPXGHR6QahqAutYRTwVKSWJVQITOomrYc0MM+zEr3XxO0nlD8x1RClhyia8MW8xE
         8sVElGXgIJ3Faq/t03fEuyZt/SG57d3up6wTGYgMniT3d/2hFRhwovkxYLa6hzrkfm4y
         EgFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014368; x=1798619168;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
        b=DdWMi5a7KLM71A3Bx2vlmY/w8lUB8jkDYir7od7E5SRY+Lv5Q1vzE/5dvtiGXaFQBX
         LNQ9KaB6fcZYrX06+6P6ViyZxyXH5QeyG6lhi9xiA4+hvvrXu51Yg9Tnuu/EIB4CDD4v
         ZPmke9aIunWAUuIQHKfQj/Kz8SqMU2zNaEE2iH7wpwzNEKad8YrOSlTA2tMhDv5LMmk/
         l6K8HWH6L1NfyVuG3Df3n6yKDDAASSpaQSvgZoPFqvrT07grCfw/weyT6ZzwyiQpNlhk
         MAU0Be5pZvRdsoE90MKrZ6zv5xDmBKJ4r+82PP3DN0CpAtpYrcVfPlmp3qwPsRsuJq9G
         C7bA==
X-Forwarded-Encrypted: i=1; AL+hErEdUzS9ahPOrizSGOuXWZX/SHySGOxgW6+gp1DLFYs5C4sVnwbtoQv5+yVLZSbrKsgCimfqQEp8oGL9Sg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGKKHsa3rxsw0/txGmYJGWantlyWy3ZF72WRhtWBOgP0uHAP7l
	A43+bEKD+6wenYIdxy0O77x590/FEhOt5VCP16R5IKbaBe/5iXM6vsbG7cE3qQ5H+5k=
X-Gm-Gg: AZFdTZd14oyelSwxpF3OZYT8FxZZtmTSCEuVexIJ5qwI4MeSeCooL2VWkuOabneJMXz
	VyGmbdgjKJ6rU5Junb0sabDuYgJPk/17dTBOnghVMkSOEoWJ0UoR3QD5bGgG5U2keKIcpHTFRwR
	pENbr29DUkauyiGY2UFjJbmlFRrNVa8MbMg4OizvxKtWIyneW6jgrmyme0QH/sdvuN4LjsfxsFx
	e3LnJNltpYBXejMUNbi0RphBsdTSIcCqVT0QAGIjb5ZxQhxIJeU87ceOoolRRLLdwsVaT2hK/tK
	T9oqLZ2f1sYfoUEUc1XW+nHw+hLBEryKWvicOBx+gPtf4x6u9+BGxL9pTBemNHXlOCVoWS6vjuv
	ZQNxJ8EEnQlfkoce98P7VFZB8eW4RI0V4uhFY6YZdMSxYuFFChc9FAWytb/BIlBJDsa0JulvQx1
	dtZqrHVqcRpft/TKKo3EGIH9XP6ZYs7sitdgXC3Y2Xt3qJIbiYL29sDkucS+RQdqroCmcVhqxwI
	C9ZeJk5jzS0XC8v9PVd8IFDd4xzJlJBa08ZsFNTsUkhOOWMBcWe5J0zMUlmu8QJkED8Rsuf3grJ
	u5tn68ikKWTVWP4A0RTJwxlkx/rKl2Rt+lxkwIwLQNuP47nwP0xRmI0NC9VOHezW0iOpCvfT/WH
	LSni4tBi3qiTTMxapeCH9uUodAP7cMxuiw12JdMqiCE8An3NVFUCRqVKLViBmw/SCCWkm80iGEQ
	2WKV1yqm+1AAm7
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr5490203eec.20.1798014367786;
        Wed, 23 Dec 2026 00:26:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-d2d-2239-8c34-6647.sta.dodo.net.au. [2403:4800:34cf:9200:d2d:2239:8c34:6647])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm42800310eec.13.2026.12.23.00.26.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 00:26:07 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] driver core: Don't reorder deferred devices while probing is blocked
Date: Wed, 23 Dec 2026 19:25:58 +1100
Message-ID: <20261223082558.39991-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

deferred_probe_work_func() moves every device it retries to the end of
dpm_list with device_pm_move_to_tail(), together with its children and
consumers, before it calls the probe. During a system sleep transition
probing is blocked, so the probe only returns -EPROBE_DEFER again, but
the move has been done by then.

At that point the devices are not on dpm_list: the PM core has them on
dpm_prepared_list, dpm_suspended_list, dpm_late_early_list or
dpm_noirq_list, depending on how far the transition has got.
device_pm_move_last() takes them off that list. The resume phases and
dpm_complete() walk those lists, so the moved devices get neither their
resume callbacks nor ->complete(), stay marked as prepared and
suspended, and keep the runtime PM reference taken in device_prepare().
Nothing reports it.

The work can run in the middle of a transition because
deferred_probe_timeout_work_func() triggers it from a timer. With
CONFIG_MODULES the default is for it to expire 10 seconds after the
last driver was registered.

With v7.4 in QEMU (powernv9, where the six PCI root ports stay on the
deferred list waiting for a supplier), suspending the devices about 9
seconds after boot with pm_test set to "devices", a pm_test_delay of 15
and initcall_debug:

  PM: suspend entry (s2idle)
  PM: suspend debug: Waiting for 15 second(s).
  probe of 0000:00:00.0 with driver shpchp returned -517 after 17 usecs
  [and the other five]
  pci 0000:00:00.0: deferred probe pending: (reason unknown)
  [and the other five]
  PM: suspend exit

15 devices are then not resumed: the root ports, the NVMe controller,
the network card and the xHCI controller behind them, and the USB and
SCSI devices below that. With deferred_probe_timeout=1, which makes the
timer expire before the suspend, all of them are. Afterwards the NVMe
driver has no interrupts requested, reads from the NVMe and USB disks
hang, the network card does not answer, and a power-off hangs in the
shutdown of the NVMe controller. With this patch all 15 are resumed and
work.

I found this with hibernation, in out-of-tree work for PowerNV: there
the timer expired between the restore of the image and
dpm_resume_noirq(), and 53 of the 378 devices on dpm_noirq_list were
gone from it.

Stop processing the list while probing is blocked. The devices stay on
deferred_probe_active_list, and device_unblock_probing() triggers the
work again once the transition is over. device_block_probing() waits
for the work with wait_for_device_probe() after setting
defer_all_probes, which is what really_probe() already relies on when
it tests the flag.

If the timer expires during a transition, the "deferred probe pending"
warnings are no longer printed at all: the timer work moves every
deferred device to the active list before it prints them, they now stay
there until the transition is over, and the timer does not run again.
The rest of that work, fw_devlink_drivers_done() and
fw_devlink_probing_done(), still runs in the middle of the transition
as before. Keeping that work out of a transition altogether would be a
separate change.

device_link_add() and device_move() can reorder dpm_list too. They are
not reached from a blocked probe and are not changed here.

The reordering was added by the commit below. The flag tested here came
later, with commit 013c074f8642 ("PM / sleep: prohibit devices probing
during suspend/hibernation").

Fixes: 8153584e3fdf ("driver core: Move deferred devices to the end of dpm_list before probing")
Cc: stable@vger.kernel.org
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/base/dd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 52123251965d..868fb663a997 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -98,6 +98,18 @@ static void deferred_probe_work_func(struct work_struct *work)
 	 */
 	mutex_lock(&deferred_probe_mutex);
 	while (!list_empty(&deferred_probe_active_list)) {
+		/*
+		 * While probing is blocked for a system sleep transition, a
+		 * probe would only be deferred again, and moving the device to
+		 * the end of dpm_list would take it, its children and its
+		 * consumers off the list the PM core has them on at that
+		 * point, so that they would not be resumed. Leave the devices
+		 * on the active list: device_unblock_probing() triggers this
+		 * work again.
+		 */
+		if (defer_all_probes)
+			break;
+
 		private = list_first_entry(&deferred_probe_active_list,
 					typeof(*dev->p), deferred_probe);
 		dev = private->device;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

