Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298669;
	b=JZLmQ4czHqjXcSZCvm+LDM9iZbIdgRGhOtgWKjRZq1XdohR+YHBdyGhkCmNoyJOnWZoR
	 0v41u/3SthlwVUaFBiYLbX6iov77XN5kaSZJzXRm+XZatAWwq6FyMoLb/jGbvwecG8tst
	 +FSsfQoUe4r9VIDyrqFOhBVDfo3DO3qy30ztVM5UpzXqZpXl11FTh6EHJslj+/skST1H6
	 2wh/nWP4ZMXYBG9h1zrJ3476m/RGx9KB+g1YWIwgGRKNkf5YRvEShb3Gz1G/sexpGGJKg
	 HSfu7KeQM+yiSSrHWqen9tsGVIlA4lwDo3s6ZZhYFfIosx6GUGWdxztrslbkSiqAd7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
	b=VrfQM0NWqPGC0P79ot8VydnL+9ElC5Px83nyoqy/+cm4frFvWsx2RJzy0A2WmNGDSziz
	 UkoIXQNin1ve9WSGB0/lDEF2STY9OxoiDRPFU/HsxtkwKP7lLue21CKSze/p7Blk+dOsL
	 8dnJ+v4Wr2eZZYBGVzf+0v6uNuz4PyHsAayT47M8EE43Le4nyKo0fLcBKASA47Y1vcLOg
	 QhLwTVfSyWVvGBWXtcCafnSqSJgtdiRqCRRcgWU9UvTnMyGzSvPoPjyRcDTPGW2dHJIuR
	 4Cmp4ly0bqR8rSwpUwyN9xsx+85arJ+AN6yoqPZWbvsS6gm3UC7qJvqpeWBF09mw90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H2z8jmFt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXf4+Sl2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E2B606A32F
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 11:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H2z8jmFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXf4+Sl2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGEsF3603766
	for <driver-core@lists.linux.dev>; Thu, 3 Dec 2026 11:51:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2
	vaxqFhhI=; b=H2z8jmFtEpFlspx+wA1K/qqfbE+RwI7yCXkQd42lGj6ow3i0TG2
	TqPsMQhwoMm12kGtIYCmumcqblP3eVIUAmMGaRaFFf4f+5fAIT7uXISkoph7bC8g
	xyXip6yZ89Uu6obLCcsbPCPUUQ1UfCQTyQsFfL9nCIKHwP1KIYfIzAdMpJFBBLYB
	RzABWWcH51tIpsSQAa8otT4EUPHWILpYMLC4l7xd+lMyavwFhYC5G/h3RlBiF5CR
	P4qgYcL6aZ9Y1PUHODVDqyzWqs4vgUC0jo04H+5mtnNV6TWFYF3QKef46dFwGsiD
	Qe8IM45so07plEKEQ6crlPIe7igHST719pA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c992w0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 11:51:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so2219255285a.3
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 03:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298667; x=1796903467; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
        b=EXf4+Sl2BArIRX1s6gBrfogixjUeSjpGfyaVEASUsXOfzI3uJQhgCbny5E8Y2+sfNK
         5mWgvRHOJcfEWAe2qWMFCiw9N7CX/z6VSY4HBlAtrckAt8/60J+qBxuDQgTlGJwyPJIv
         ovrR31PxKkHjK/shisCoXSNKIfKbEXrFIWz8gdnYprjzwJilscxDNSyCXr1xUobINlhC
         0/p7r21TuHOXbQYFrUD6T55wQynaIxNVquBNdDqgyALZO4ip7YRyi7ROMCk8HunTPCR2
         ewim2xosdA1SBlPugYjmoTjqOKovECYEpGyBesZlIm64xdXwMXTo01094iIqsf+POZE3
         fJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298667; x=1796903467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
        b=bAVmH+o2d1BolYeBz7Fa9GQfxDxfk6YxDYHsbr2cF+nHcNTyHyJejBPkU7bpu5E/U+
         G9P15ZtpbDl/x5ztW2PejeiKmqp3G6uBMXkDgShu/+PwegHxlkjPBktwz8Ttn4zuttc/
         7z3rCQtZfCZ3xiMW4CV0IZBplDetb9PiVKEJCNYY0xskT6CIzRqlgWPAxLgZuhq1p3li
         YJ6Ij3I+UYYzt2AroHAJTyBxY5Qg7tENAW+RNtAXOoe4b4LwFX795By4cCIY8E/Ra7Ko
         cJnbEy8L5zg2dWrBJWDjKp1hUTg/sIsL8sG+WAPIJHBshbCJGKh9DFPTLlviuEZBRvuK
         6PUg==
X-Forwarded-Encrypted: i=1; AL+hErH1ant6RALT8PahJG4scf8OMQfz+5kh3MPPKwXiyFhBAbKoCDW+7AoAsdZwgfMUpgbYUzGZEfxSAIldiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Zh0vZXBgSnK8daRSnf32ku9IHrWWhjjUjC5+cHUfPSJ5OhX2+
	1DVIoyhDY8y+0K6l2z3ttVelJEPMNMnJQDxE2ERR51tZPB5K5ZyR4Es5Z2S/0brMXPgS71MuZec
	Z1UBX+2IhRoWigZXiQ5ipAhE58taFQF0tDwLq2mmfF8V6j4aSAES9OryWoF8v4xpJiJKP8/nmtg
	==
X-Gm-Gg: AZFdTZcaFaCzjwnqk4pIaNQ1048DjMNLUcUp1JWFghAfMz0zmNfg+G0ESxRE6yF3r0g
	AeEP4OfQIvaaRAujegV4W4wQQMc+Q11ivOHmvWyunzgr19yaYVekg5W/s5dx0ARzrP9xfHz5rpR
	Tcr8b0zmxSeBfypBRDrsbHPOa/PCru8vLjGbfHv1bVgOnD22cSGKdugjWr1Lv5ws2Z3rcif21xS
	AlHTRQvxqSlaxtF64BSOF6ACy+hqGK7fRmlVM8rt91rr6MFP5g7dMSFgMtYxigwkKfDsyYLSu2b
	it0cYtjgrK3pveYbWEfJhdKFoMbTegPptnzWjQq5gvyJft0jucIiDscaktusk+UA2gi/sNPVEcf
	Eyts1AMNPhdT/8G1NIk5pVs3/p19K1aLVjo/bfedCbgpbmcn+ShlZBMN0VZfbsacNH7YIjR6Ahb
	7c1wjajVLQR6BIS5y1IPbqIE0AdOIoWbY=
X-Received: by 2002:a05:620a:258b:b0:93f:633b:ee13 with SMTP id af79cd13be357-949ba965a39mr7831822985a.28.1796298667183;
        Thu, 03 Dec 2026 03:51:07 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:93f:633b:ee13 with SMTP id af79cd13be357-949ba965a39mr7831819585a.28.1796298666654;
        Thu, 03 Dec 2026 03:51:06 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1447341366b.11.2026.12.03.03.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:51:05 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 12:50:53 +0100
Message-ID: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1157ac cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=suWpT-ggreXudhtGGVgA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: BPLa_91WquViHcvB3LQdkHamIT08KPYd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX2rGo5eyXfQWs
 lD/HvjR01kXdcN+7/uMZ1Gdy8c6XFPHkNKJBvlZC4GvfYJakTZhuTOtnaMwAphMh/yIzFZOXHwm
 QXiXdQivgFLGXLXpXfqufl1tqP6F0iwWJy7YGwH0qzl6PW7riIXBTfW+b+DwfrAmPIJ5WZGLArn
 OjYGcJZ31tTBxYpoyk6wCUfUcaL0BOlgQihll7vqjHhqti6lGD/Cl32ZQFg6Eo8UfFO3kG/Wr+p
 XmzSj8NoU0ogsudDog97zAjujZK+AMcU/HRYqfRRoTv5uIohvedbegpzBuiXHucljeBH9U6cJNe
 kF/idgAT5Jftvf3rQUbesZsQnIxVCw8jSNUS5GJcRCp56zq3Ib4mXi2p7/MPW/kMqm2veB6LpDk
 TuviOt0KntWleYdFYZdq8zdLz3MoRkrQQtQ27eVZnftxTMlV75IcmXi4gbY4b6uR9CnSm1JTkKH
 3JVIbvScjVstGR8URqQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX1b5Vg+nArDj4
 WDW2YwAKc2tGIpLTDBRVzPVzJXGrjiktM2oLfwDysfkwvbrFt8MgNjDRCiXK9QoRTN0SWhSNcYa
 +MJZxnhDBCXbWbV8ZHxsJSK5hbYRA1U=
X-Proofpoint-GUID: BPLa_91WquViHcvB3LQdkHamIT08KPYd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

In case sync_state has been temporarily paused, a supplier device may be put
on the deferred_sync list to be handled when sync_state is resumed. The
device could be removed before that happens, which would lead to a
use-after-free.

Fix this by holding a reference to the device while it's on deferred_sync
list. Let's drop the reference when it's removed from the list in
device_links_supplier_sync_state_resume() or from
device_links_driver_cleanup().

Now as dev->links.defer_sync is shared between deferred_sync and the
transient lists used to call sync_state, the two cases can't easily be
distinguished when deciding who owns the reference for the device. Let's
therefore add a separate list node, links.sync_list, for the transient
lists, so each node and its reference have a single owner.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c    | 25 ++++++++++++++-----------
 include/linux/device.h |  2 ++
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..693c5d645f83 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(struct device *dev,
 	 */
 	dev_set_state_synced(dev);
 
-	if (WARN_ON(!list_empty(&dev->links.defer_sync)))
+	if (WARN_ON(!list_empty(&dev->links.sync_list)))
 		return;
 
 	get_device(dev);
-	list_add_tail(&dev->links.defer_sync, list);
+	list_add_tail(&dev->links.sync_list, list);
 }
 
 /**
@@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct list_head *list,
 {
 	struct device *dev, *tmp;
 
-	list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
-		list_del_init(&dev->links.defer_sync);
+	list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
+		list_del_init(&dev->links.sync_list);
 
 		if (dev != dont_lock_dev)
 			device_lock(dev);
@@ -1278,12 +1278,9 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 
 	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+		put_device(dev);
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1297,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1587,7 +1586,10 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put_device(dev);
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1867,7 +1869,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3251,7 @@ void device_initialize(struct device *dev)
 	INIT_LIST_HEAD(&dev->links.consumers);
 	INIT_LIST_HEAD(&dev->links.suppliers);
 	INIT_LIST_HEAD(&dev->links.defer_sync);
+	INIT_LIST_HEAD(&dev->links.sync_list);
 	dev->links.status = DL_DEV_NO_DRIVER;
 	dev_assign_dma_coherent(dev, dma_default_coherent);
 	swiotlb_dev_init(dev);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..ba6879502b60 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -485,12 +485,14 @@ enum device_removable {
  * @suppliers: List of links to supplier devices.
  * @consumers: List of links to consumer devices.
  * @defer_sync: Hook to global list of devices that have deferred sync_state.
+ * @sync_list: Hook to a transient list of devices queued for sync_state.
  * @status: Driver status information.
  */
 struct dev_links_info {
 	struct list_head suppliers;
 	struct list_head consumers;
 	struct list_head defer_sync;
+	struct list_head sync_list;
 	enum dl_dev_state status;
 };
 
-- 
2.43.0

