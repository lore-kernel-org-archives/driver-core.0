Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936650;
	b=wDMOw8QFAeQ+8/0XNX0vpEG0QAZcDE1L0fa/3/pbBxwtwcCJIVGZyKnCvRAbBD9OyAeJ
	 pB86lg0SlycN9hxP7Ww+BiKWTsYtkGs/Xm7loYEtLwYbRXBA81KKyy+qEIMTlIubLLD9C
	 p9kYeJFXUuH1oyXKd6fSxHJVFbcPbhtBk1nOBtQ6pjsd4hI2q7J2R02GHdQQGV/SOjyok
	 CB8nO6pvW7hc38pbSu7/LG9l5CqfU3pul4nMR9nA5rNLYDSh/PubgsH1RDZ09hAtvbEdM
	 aUdfFmeEfAOUCRE9FNgopa1dN7Y60pj/z9zBL2eQwu/MCrBHY5vBZjqOTIMqLE1gb3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936650;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=iNZz4f8JI2du105D1uhl1wURWCymo14zNmMqaNavj0U=;
	b=i+MYqtVgECLvf97l4x5sxdvGidrQR/RPzSWctx2Yp2XFQuxtvNdwg3IH+ID82U0uUtRP
	 qtV+mu/yJJYX7fCgAq7YOFF8kVS+SmME6maT+Es4rCkhA7nRZrSvWlqqUzI8rRpkXCoQu
	 MhaBm+DCRFPvTdBP9SYE3K9umym8HqmNbJw8dDm3SBSIyomtC637V2G9nFKx7ZlKhdzE1
	 FHCHFYp/2xW9+PeUAXdZS8am75ESJSIQ8DDHPSw2Ke0mmtMqkObD92zsyaCWBEIjyLfFC
	 kjfHR7ud6JGYaQGFvCS2b/Yf3RZKTI5x295oMSa9CZTuCotpQpPgWnXfJ66zbTkrQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Xo5zcRHh;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54BA606A333
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 10:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54BA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Xo5zcRHh
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261222105041epoutp024e3366955f8db54e34bf47121bcdd1bb~zjdmF10C62673926739epoutp02j
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 10:50:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261222105041epoutp024e3366955f8db54e34bf47121bcdd1bb~zjdmF10C62673926739epoutp02j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797936641;
	bh=iNZz4f8JI2du105D1uhl1wURWCymo14zNmMqaNavj0U=;
	h=From:To:Cc:Subject:Date:References:From;
	b=Xo5zcRHhBUGNCnNvdhF69dEmunm1t20xlxLA1RVZ58/rcxigP41RcpWh+wwMoTg7l
	 ASFv0C2EmpQAtRf3aAL9kzGWhAb6b0hAF/zcL2Ha/QBCrVm6Xq1NR3xUfwMqQJnwx4
	 A4TFyHrp2ozBCewBAm2604GV7XNQfFfgNG5WIxKs=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas1p1.samsung.com (KnoxPortal) with ESMTPS id
	20261222105041epcas1p1e4dd65fe670dfcdb90bd32e93985bad0~zjdlnEOE20862908629epcas1p17;
	Tue, 22 Dec 2026 10:50:41 +0000 (GMT)
Received: from epcas1p3.samsung.com (unknown [182.195.38.194]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtsNc6V5nz6B9mB; Tue, 22 Dec
	2026 10:50:40 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48~zjdk2MyJ10085500855epcas1p2j;
	Tue, 22 Dec 2026 10:50:40 +0000 (GMT)
Received: from sangmoon-ubuntu-400 (unknown [10.253.105.252]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261222105040epsmtip1dea5c08f106b5b863e4b1ada039b4095~zjdky_gAq2232922329epsmtip1R;
	Tue, 22 Dec 2026 10:50:40 +0000 (GMT)
From: Sangmoon Kim <sangmoon.kim@samsung.com>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Sangmoon
	Kim <sangmoon.kim@samsung.com>
Subject: [PATCH] driver core: add device_shutdown tracepoints
Date: Tue, 22 Dec 2026 19:50:07 +0900
Message-ID: <20261222105026.10340-1-sangmoon.kim@samsung.com>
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
X-CMS-MailID: 20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-712,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48
References: <CGME20261222105040epcas1p272e27438bac5464edb2642bfbc8a6d48@epcas1p2.samsung.com>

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
 drivers/base/core.c          |  6 ++++++
 include/trace/events/power.h | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d..1efcfe8c0 100644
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
@@ -4907,6 +4909,8 @@ void device_shutdown(void)
 		list_del_init(&dev->kobj.entry);
 		spin_unlock(&devices_kset->list_lock);
 
+		trace_device_shutdown_start(dev);
+
 		/* hold lock to avoid race with probe/release */
 		if (parent)
 			device_lock(parent);
@@ -4935,6 +4939,8 @@ void device_shutdown(void)
 		if (parent)
 			device_unlock(parent);
 
+		trace_device_shutdown_end(dev);
+
 		put_device(dev);
 		put_device(parent);
 
diff --git a/include/trace/events/power.h b/include/trace/events/power.h
index 4d17eb307..3e5798941 100644
--- a/include/trace/events/power.h
+++ b/include/trace/events/power.h
@@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
 );
 #endif
 
+TRACE_EVENT(device_shutdown_start,
+
+	TP_PROTO(struct device *dev),
+
+	TP_ARGS(dev),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+		__string(parent, dev->parent ? dev_name(dev->parent) : "none")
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

