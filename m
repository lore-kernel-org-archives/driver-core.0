Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316705;
	b=ajr+3B5SXRZvUQUeshU/3EVRH/71THxouRAV5j5QHEtZY00VS18jLlYMu1G5MmNPY7qm
	 Z0/CMVRKeqC8uptRvJ2DQTZ0qgLrwoPY7W7rnaQM06rdC2czuXl/EOdK5vXaF5sS/WBw6
	 9h9vXsCgALt8YF9Agky3gHi0kdwojaXZvEcXARkVlkIzY5Lhf0TOFWMp8mwnugi0Qe8MJ
	 MKynE22gvxbXFCUw6Ik7jh/grTjEnF40k5WL6vI/w2oUf8qQIXUkeDjEgVfLxSHmGWh4R
	 Hrp77XqgG7NFtySTX0aqcfIN4SPa7pNhf1xOPjxTdDErB0iMdPeLc0RSrNsDzFf1apg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
	b=5p8Sddar9shm3AhoDZ0rhZnYO2vN3WFMhzpVpZRoTYsKZFgnSk1Nz/uCgBFDTFQlqJaG
	 pfdj7u77CEqrGJXzofvYn/6PQrFFCGSNYzmPIWADT89EmNG+LZpw0fFzNXnLOGa/aDwwp
	 OdtJ+6LkgGCM/WHdjhDgrDodit3VQtPSMDK7T8ytdgJ3a2KE+13rDLK4ivGRSaeC4HVUo
	 eAQcvzN4okvkGEZSBxR5WwRe6saj0kjt3Frjh7fhvEJw0vgGWDx33/T8fwMpcuk/ut6p0
	 p0ClAV4t+xb7gltMG1sRcxaVMh5yLzq79S5QrQjV7qW8rRZRX/XheF/Yxbmnzm1upLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LL3/757W";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DyaYlUuF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E42606A32F
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 16:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E42606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LL3/757W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DyaYlUuF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmTFF1101249
	for <driver-core@lists.linux.dev>; Thu, 3 Dec 2026 16:51:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmK
	U6/5SREU=; b=LL3/757WpYep0mrX6l2MBIdKNh5QZDLPOJ+F+Cczv/psmE9MFyy
	C17SjlsfyA+RrE150ISVc7UtMFzDhgFCSW7Xi0CVVoh+r2Pn2GkorLvNnHOi6Yjm
	pdPlV2YpgGssCBPZ8A1y9XqUbh/xLGQ8N26ZwBC/8cS6e8MDNtbyAVamreVYPi2N
	RNuQXhIFYlzkbmtWrv4ZhuvR4b31kPpA+r5ODq3vOR+ebmXXdOOfeYAD7iLO5ocO
	kQTBuZ5jGeszsVJVICgs7Fno4a5HWGV7hO9gwzRK16cjq3fD17WWa1EYLCgH2fh8
	JChJtUbKv6gkzPfQkMfp5E/HM/TuoaFH7HQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjsmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 16:51:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso2041267985a.3
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 08:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316703; x=1796921503; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=DyaYlUuFPiXUktejJ74/znAwhlf02SRKfajBNOIdrtymj3x3n7alwkLrVEIIdV8zp8
         LY3k36q603EMiW7h7tKGnZREsZdOsMvMkMcL0JMZ684HzYxJ21MLlg5w7DBpIBU3qjZf
         iZKI3E8bANlPOOA42jua9TNsPcBrMY8//A88I6hlEkg53dfGDADUAfr0Fjzjkcf5FEem
         1g756F30SU62WuomxQH0z6zMtaPOi1l24eCBU0Zh5NVIMiJkFba2N5OlNztAC6Cglr/z
         YgIZZp4yJKGQXLDa9fs+e34KDXOnuFf2cr8P6BOQScmrcsZL2PskXGOoACwSbqFZRXbX
         CqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316703; x=1796921503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=tXbTP2XbhALA2t3ViQtPME8dfEh4RomL2NJ+OYTuTQxDb+jEm0eGy8Knn/qPDsH5vn
         qYKFx9j8p7z1IxTXx8fdjU8M6UpwIXVNPMRrIjfPX9X44I6v3d/EbZkxvaN7zBqnKPuY
         iYjvY6nziXLKXJEWr+0tvszNW5RUyq0Kws1iyicIMkmuINd2yHoNLO3ndjSsm4V76DRa
         YnjKHDBqZuIX7iAorTW7VnJqjTQP/MqR4XENL55O8UMMfVGGvNNB8W2mL9HQ3L2zq97D
         WJvSwtx5Kwac1vECEhIJ+5eCoNK+2F84Sd/LWF13ydcid4ce9pCHDN+uRFjT9fq06OpT
         9WBA==
X-Forwarded-Encrypted: i=1; AL+hErFJiOxem93n7Jntd9eOQAnGAHsWdXRsV2XSJtd2j++snlWE5PbG2KYZlYLXBkaJPWjimkbxddfvewKuEw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ijmyWeGxoVO8wfJEQ2umCQdjGuvXwcAPKod7BC8DAjUrOOx4n
	pwzmpRmEkGSXn8r/7ZJQTHfEwYCl0wdSOZbWNSWDTHjRMbA+4sjrMdg0FqcLK0ayd53krgAoSE0
	b/DURNBTF+Z0jACG04A7sys4Aq114yesxTXkD0I+9n8Dekh8MU/GdqWNUbCYkKX1TbQ==
X-Gm-Gg: AZFdTZdthNL+odbHc5gRK4muqgoxvhpEUFIsMJevh6eBglUrXJjWIqMoWhcqK6xr5/U
	L83bAvLNlYVaYPXHvwUl/5s/O4oykosWO2/Qs51budJmf6hR5+3FhidTi3XadgRNSJtiXaN0f5w
	k+ustcwEdwTF50D/vC4eUc1WiakFyBpD3bBX/CUc1ZJ5PCC/in3XBc5csqfe3aDff78D1pUrxoM
	1gwwCvl4e0UA+lRy1SfaS1OrCjyRs67VNmB3yuooKW4Exvp7O51n9WWWJtNR7ybKU8OeUJNGdc6
	Ay7yVM5TfccmvI7R624zagNAgBJfLOVANJa+LxjejqoDO0AqDEhidFmOzLYKppY82ft+p8vfLt9
	eOLWnBWlzkvBT9Fkwiq2iocEuyDvkMFklv3d/S7VbmIt8qUOU7l2CYMqejLwQvbVSQFIC1pYue7
	YpKRRtYJRvAMKFWKUVFw1c/Y8bNcCYw6Q=
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005480985a.32.1796316702657;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005476285a.32.1796316702142;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3804eesm2994066b.13.2026.12.03.08.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:51:41 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 17:51:32 +0100
Message-ID: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX7pE+VlpULzyZ
 zJL8aAAcasor4ZCm6x36iCThgR6MrkeexH01yUI654vz7YpDXEi30TIHZ9fg1mmhROB9AQ/LYtY
 lOftp1nugYMnPzlBVP3UKSsEAlZLjyQxq1+R4AONJjYurT9pT61akmmi3MWvUsguiHWdxGnH2Zg
 F6zRhR6HZ+2DEWwaQZ0CrXSXLQcmvCfL58L7BE2kJeUVZfeCSob9FyTC4URQY8JdLFdozKMHoiV
 oYmUKh0ZUAzgWFhtokhZoqySyCZejVlyzuIVh7N329gMiujNGK1qWzfl6A3BwQhLcvuWIpQie9z
 1iQ9CURufcoJh7yJzrgMUwyuLgL9iC7eDNHRgLhFuw8cfEe6NVQEzbn32p+ftesl0S3ak0qfD7b
 2ynQt1CDZpEqBg3rPw69CEQLG67jJ8S6Vg9aj/3fsUCnK/QvFk84SdRjJzdcS2DcBgqwEynVd5H
 6NooaQsDfZyS/RoH9fQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXwBJhCZmZP96g
 Kzxpo1bEBi8RID03vJ7T+Rkgw0F+fT5niNpejk0VktkzA6nd6vZJc+8l3IVMHn5fhVCI/TJELK7
 MEcnZAzp0A8ow2HY68EaEMrfDiJcWd8=
X-Proofpoint-GUID: yA2k_RhB67sxI1TECy0Txk61vvsC3XJs
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b119e1f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=inQTvom55eQ5NzjN4NoA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: yA2k_RhB67sxI1TECy0Txk61vvsC3XJs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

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

Note that, the put_device() calls are done outside device_links_lock to
prevent a potential deadlock, in case it triggers the release path to run
for the device.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Move the calls to put_device() outside of device_links_lock. Sashiko.

---
 drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
 include/linux/device.h |  2 ++
 2 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..1c394714d6b1 100644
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
@@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
 
 void device_links_supplier_sync_state_resume(void)
 {
-	struct device *dev, *tmp;
+	struct device *dev;
 	LIST_HEAD(sync_list);
 
 	device_links_write_lock();
@@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 	}
 	defer_sync_state_count--;
-	if (defer_sync_state_count)
-		goto out;
 
-	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
+	 /* Stop if sync_state got paused while unlocked. */
+	while (!defer_sync_state_count) {
+		dev = list_first_entry_or_null(&deferred_sync, struct device,
+					       links.defer_sync);
+		if (!dev)
+			break;
+
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+
+		device_links_write_unlock();
+		put_device(dev);
+		device_links_write_lock();
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	bool put = false;
 
 	device_links_write_lock();
 
@@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put = true;
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
+
+	if (put)
+		put_device(dev);
 }
 
 /**
@@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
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

