Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287527;
	b=i+zlowlv5QSW49UG+X65supuXszGAkxm2MFWJvbmgU2ZyHTTVBa5vkYWDRsx7XaaD+MU
	 x0ZV3LKjFpoEuGF4g5TLUNDCZtm6s/yTwZd9kFF+VEzKzclGctUlqvaL7O7hD3DW6TDuc
	 4NdeFfLBuWLKNNLVdUl9qHOj63iDdpnfvNuifCpguaRL9duqGEc7s6q+p31/3JFl9KWZ4
	 qLWxszI5zVRdanFJvi2WRHuH8gEXl1yiYbNUcTT8tHDVXLhnb6Q8lTAwnEBQZbdYLS9tR
	 3f75AZ18lSER1vrCwI2u9c5ypPZr3qEhlZBBf9C27S60hfxOZdLQxTLm48Mlg/x9vQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287527;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=HYA/brmzV3tz6UcDDxMyt1tKc9dnncrrnHVhBV2djlU=;
	b=yKcQta9icB1/lW6TmWcK2mai1ejidc4P3yAVCqKqPy7nIBbeccCRjmXG7JO0M/5cPuDg
	 u6jU+CrlJc30sQGmwGH0pNCscBBgEy+uen9Q+ZbrAJq/CZXTlk5FmGuRwvmVhXnH8B6DV
	 /IWBg1A1VDd8+Xzgz6bd2vFm68OYc/aANeTR1TGZG4viieZgyB8xP1PUWAIQnxM0/0Hxh
	 7mVvlfHwRUDc2oUjTyhOjtn1WQFOcUatxkV9lgOSsm+AXVeI74EHJX4LLvRk0lz9tig3e
	 mdk/XM9dsCxHmxUNOnNmyuuExjN6xVwI1d7HNhBJXz8xHUUAXA5RwY7Dju2miJ6LGOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sn8PSFkr;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8F7606A320
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 12:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8F7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sn8PSFkr
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261226121836epoutp03565f1de5f276aaba244c52b5f2d8e3aa~0zPf5Pi8z3166631666epoutp03w
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 12:18:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261226121836epoutp03565f1de5f276aaba244c52b5f2d8e3aa~0zPf5Pi8z3166631666epoutp03w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798287516;
	bh=HYA/brmzV3tz6UcDDxMyt1tKc9dnncrrnHVhBV2djlU=;
	h=From:To:Cc:Subject:Date:References:From;
	b=sn8PSFkrMCpMgG/kdvmWbsY/ujJhb+Rv1/vywd28pbh76lT6of3IFJsHIBpxm+P8c
	 jdQfwNcBZ8C05qgLYT77Ej66zSmpWyh+Sx07Cuz8n5fkvEOR3xHxPjPJYvj5MHZLVl
	 prThrIx/AVJLOOkLalFq6bq3keRS0k9FsJTa4gxY=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas1p4.samsung.com (KnoxPortal) with ESMTPS id
	20261226121835epcas1p412a0c10d20693a310289fc7e98fefede~0zPemTCgZ1381913819epcas1p4f;
	Sat, 26 Dec 2026 12:18:35 +0000 (GMT)
Received: from epcas1p3.samsung.com (unknown [182.195.38.190]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jxM8C0JN2z6B9m5; Sat, 26 Dec
	2026 12:18:35 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas1p3.samsung.com (KnoxPortal) with ESMTPA id
	20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60~0zPd-L62D3274132741epcas1p3u;
	Sat, 26 Dec 2026 12:18:34 +0000 (GMT)
Received: from sangmoon-ubuntu-400 (unknown [10.253.105.252]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261226121834epsmtip1742a399fdb1d034659e69830eccdc5df~0zPd7bkq31967019670epsmtip1Z;
	Sat, 26 Dec 2026 12:18:34 +0000 (GMT)
From: Sangmoon Kim <sangmoon.kim@samsung.com>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, hk416.an@samsung.com,
	soohyung75.lee@samsung.com, sashiko-bot@kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, Sangmoon Kim <sangmoon.kim@samsung.com>
Subject: [PATCH v3] driver core: add device_shutdown tracepoints
Date: Sat, 26 Dec 2026 21:18:02 +0900
Message-ID: <20261226121806.2713670-1-sangmoon.kim@samsung.com>
X-Mailer: git-send-email 2.55.0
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
X-CMS-MailID: 20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-712,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60
References: <CGME20261226121834epcas1p3bb7745d5479972c65b1485b63f7f3e60@epcas1p3.samsung.com>

Add device_shutdown_start/end tracepoints so that a hang during
device_shutdown() can be attributed to the device whose shutdown did
not complete: the last start event without a matching end event
identifies the device, its driver and its parent.

The shutdown phase currently has no ftrace coverage: pm_print_times
and the existing device_pm_callback_start/end events only cover the
suspend/resume callbacks. These events mirror device_pm_callback_start/end
and are consumed the same way: live tracing, or post-mortem analysis
of a persistent ring buffer (reserve_mem / trace_instance) after a
soft reset.

For example, attributing a shutdown hang from a persistent buffer
after a watchdog reset:

  device_shutdown_start: gpio-keys gpio-14, parent: 10500000.pinctrl
  device_shutdown_end:   gpio-keys gpio-14
  device_shutdown_start: foo-driver foo-dev, parent: 10600000.i2c

Here foo-dev has a start event but no matching end, so the shutdown
hung there.

Signed-off-by: Sangmoon Kim <sangmoon.kim@samsung.com>
---
Changes in v3:
- Mark the parent argument of device_shutdown_start as nullable for
  BPF, as device_shutdown() passes NULL for root devices.

Changes in v2:
- Move the tracepoints inside the device_lock(dev) critical section.
- Pass the pinned parent pointer to device_shutdown_start instead
  of re-reading dev->parent.

v2: https://lore.kernel.org/all/20261225112601.1718045-1-sangmoon.kim@samsung.com/
v1: https://lore.kernel.org/all/20261222105026.10340-1-sangmoon.kim@samsung.com/

 drivers/base/core.c          |  6 ++++++
 include/trace/events/power.h | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d..2cfbfd354 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -33,6 +33,8 @@
 #include <linux/swiotlb.h>
 #include <linux/sysfs.h>
 
+#include <trace/events/power.h>
+
 #include "base.h"
 #include "physical_location.h"
 #include "power/power.h"
@@ -4912,6 +4914,8 @@ void device_shutdown(void)
 			device_lock(parent);
 		device_lock(dev);
 
+		trace_device_shutdown_start(dev, parent);
+
 		/* Don't allow any more runtime suspends */
 		pm_runtime_get_noresume(dev);
 		pm_runtime_barrier(dev);
@@ -4931,6 +4935,8 @@ void device_shutdown(void)
 			dev->driver->shutdown(dev);
 		}
 
+		trace_device_shutdown_end(dev);
+
 		device_unlock(dev);
 		if (parent)
 			device_unlock(parent);
diff --git a/include/trace/events/power.h b/include/trace/events/power.h
index 4d17eb307..0d7191281 100644
--- a/include/trace/events/power.h
+++ b/include/trace/events/power.h
@@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
 );
 #endif
 
+TRACE_EVENT(device_shutdown_start,
+
+	TP_PROTO(struct device *dev, struct device *parent__nullable),
+
+	TP_ARGS(dev, parent__nullable),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+		__string(parent, parent__nullable ? dev_name(parent__nullable) : "none")
+	),
+
+	TP_fast_assign(
+		__assign_str(device);
+		__assign_str(driver);
+		__assign_str(parent);
+	),
+
+	TP_printk("%s %s, parent: %s",
+		__get_str(driver), __get_str(device), __get_str(parent))
+);
+
+TRACE_EVENT(device_shutdown_end,
+
+	TP_PROTO(struct device *dev),
+
+	TP_ARGS(dev),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+	),
+
+	TP_fast_assign(
+		__assign_str(device);
+		__assign_str(driver);
+	),
+
+	TP_printk("%s %s",
+		__get_str(driver), __get_str(device))
+);
+
 TRACE_EVENT(suspend_resume,
 
 	TP_PROTO(const char *action, int val, bool start),
-- 
2.55.0

