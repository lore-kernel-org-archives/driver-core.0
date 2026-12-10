Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895457;
	b=d+dTiwT90RP0KVzH59PEqnoV0K7fG9VkxLS7kC94VRMW99MT2vhJ+k03LFW3LTQVKUKk
	 QRxlMBuqXC84VtU2Thc0T5HoNaDJlqrDk7y/7CCrs5GfnaVX8AHwPRqCsgglRyIi4z3sv
	 elbPdaHBsp/oCKNkQEjBitD4rp0DV7rB981dEzrLusJD+Tkp43nl7MvidjJPS4os37HtN
	 9LDRV/+BvKklZ9o1zam9TZ85j+ohabxwkUy3J8mtCGN+0nOyn1ZQr+GOOlA6hlDcHJT2E
	 jQR6rbiYPsK4B/f1SaBJnvvOUl7aFUFFGSR9n8DN1iY3dTh3oAVaq6T9+r062rlJiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3dITyt8mJVyiAMdvWCmQqyMKV/qN3WB73Ftw+ZrL+w=;
	b=5Ut/sI7jzxgdFxioCqBeIuXTBsarzzyyiKo7Pph4Z1GB3qPKyIP+rUX6hjK/EiPBqxXV
	 x8CphyoJyJvJOybZj0pCIMqhn/eGATHrAZwtxTVDmgAD2ZqDSDfRPjvQOjzKvKEeZzpJv
	 XVgmwDJ+ohiiFT/sy0251fhXZueln3sKafShYxt3yUTyS83OoeuVTor7Pu0ZJV0hZOJ01
	 +UEUpZ78eQP8OvVAzgzviua+Z9aA9v5RNsgeF4i6Nq58PlBdK0un6XVmQvUehZivEakFp
	 aSNPKvR4NjHCya2IHmNSfavRYqtmdxD+0QINy8PeeocYA0TxOhbfMkpSfxiF4T4i9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qti.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohKQNKQX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753D9606A325
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 09:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=qti.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohKQNKQX
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5fZNG235199;
	Thu, 10 Dec 2026 09:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=C3dITyt8mJVyiAMdvWCmQqyMKV/qN3WB73F
	tw+ZrL+w=; b=ohKQNKQX4zrXcZanSo/Wu+Gb9Wz8qpQ6ChYqWxVM3V5Thujrizv
	yWchEbEakkkngEWTDiIIcqVuxkWjcQGOUnPKfRG2pLbmVcBswd29ffhdS3UuJc9q
	3RXCmxtdeXa3tkGdQQhehAV5iUU+5crdotxVpfGXesqiab38rdjoCrGjCn3BQKYl
	JaHYgBTt9t/fJ7zfQoy86GaAW+V0WUHsnllDaad46xUUh7rRdPo/ka6W3UtEklTB
	v9veMN9qw5QkJObmzgXJ5XBorBpqAktrxvrVz3yWlUJCSkY99NlXA53RqXgniOxB
	PccjW/onwMchNw42f1ph1dh8CKcKPr9fSLA==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqm37q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:37:34 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9bW2n2336267;
	Thu, 10 Dec 2026 09:37:32 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BA9bVi62336256
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:37:32 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id A3A273F2; Thu, 10 Dec 2026 17:37:31 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>
Cc: driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
        Johan Hovold <johan@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@ti.com>,
        Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH] driver core: Don't advance the trigger count on deferred probe retries
Date: Thu, 10 Dec 2026 17:37:29 +0800
Message-ID: <20261210093729.4052540-1-wenwfu@qti.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a72de cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=7FHeO1Gj2GQBtCk7POsA:9
X-Proofpoint-GUID: wK5QBCAet0zOUcvzFRFo0Y38xGyEdVPG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX2sR3/cOM0Xt1
 aKSFLC/9AYUXAjkw80xnoornesvghTTjYeWtCO+TJxhm/xLdaeVxL5IjZ0dIcE/t7u1qjZGl2YD
 nXLUPCcAyZihg5MulWn9M9c7Fgj0Gb4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX+2/RGXJw+9kG
 M1Bsaem9L1grfzO90FaNP6klbFTjLTK3RXjqRJJrJiHGy1fCkjuU1odmlOuGIVCi9WF8DoQiwti
 IGs+Jl5R7wj4Sld2jjdD3q4hGOcH5uRDghnSEUohcxdyo1ZVDEsy6vzc34BBq5m9k6KRU7zDntr
 w/Pnro2mwg9DlD4QcB46v+ja2ATQqztodbbMm5DWL5BTRJPi+EG45kssUjFfgaL0lh4ZBD2u7zj
 2JphG/fnrmUO6VzGkCiHUDX4IxMASR35dsSqLaESVplePDu4mV5O0ag5mAo7OROO2bgcw/qSZAy
 kT7NvXp6ranSrakZRbPvYYGZOZ+GlQI/Hu2B5aP8sleYDbtLHlxnF+rLqZ7J8VIp6ZxvUakZUkf
 /ynqjQzvo/gkYh9Z4BXwTZiXV9f6kTQuATi78V+nJlTXnc+WXPpqkNxqMJqf1dcpHfXL/PQcK4c
 1u6jYoeqHgOzTmQEeiw==
X-Proofpoint-ORIG-GUID: wK5QBCAet0zOUcvzFRFo0Y38xGyEdVPG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1011 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

Concurrent probes that return -EPROBE_DEFER can keep retriggering each
other. driver_probe_device() detects a changed deferred_trigger_count
and calls driver_deferred_probe_trigger(), which increments that same
counter. The retry therefore looks like a new event to any other
in-flight probe, even though no supplier has become ready. This can
keep asynchronous probe work running and delay async_synchronize_full()
before /init.

This was observed on a Qualcomm QCS8300 board running 6.18.63 after the
geni i2c driver switched to PROBE_PREFER_ASYNCHRONOUS. geni i2c defers
while its firmware is unavailable, and unrelated pending devices are
retried together with it in a steady ~41 ms cycle with no device being
bound in between:

  [   60.615831] geni_i2c 980000.i2c: Direct firmware load for qcom/qcs8300/qupv3fw.elf failed with error -2
  [   60.626237] qcom-pcie 1c00000.pci: supply vddpe-3v3 not found, using dummy regulator
  [   60.639600] geni_i2c 980000.i2c: Bus frequency not specified, default to 100kHz.
  [   60.639781] qcom-pcie 1c10000.pci: supply vdda not found, using dummy regulator
  [   60.657319] geni_i2c 980000.i2c: Direct firmware load for qcom/qcs8300/qupv3fw.elf failed with error -2
  [   60.667757] qcom-pcie 1c10000.pci: supply vddpe-3v3 not found, using dummy regulator
  [   60.698837] geni_i2c 980000.i2c: Direct firmware load for qcom/qcs8300/qupv3fw.elf failed with error -2
  [   60.709263] qcom-pcie 1c00000.pci: supply vddpe-3v3 not found, using dummy regulator

The firmware request fails hundreds of times before /init, which is
reached much later than on boots where the retries stop early.

The retrigger logic involved is unchanged in mainline, and the same
pattern can occur with any asynchronously probed drivers that defer
concurrently.

A user-space harness built from the unmodified driver_probe_device() and
driver_deferred_probe_trigger() bodies, with two concurrently failing
probes and no further external event, was still retrying after 128
iterations (counter at 129) when stopped. With this patch it settles
after 4 attempts with the counter at 1, leaving both devices on the
pending list.

Separate event notification from retry scheduling. Advance the trigger
count only for genuine notifications, and retry a missed notification
without incrementing it. The pending-list handling and worker
scheduling are unchanged, so consumers still retry when a supplier
becomes ready during probe; the harness confirms a supplier becoming
ready during or after the consumer's probe still results in a
successful retry.

Fixes: 58b116bce136 ("drivercore: deferral race condition fix")
Assisted-by: Codex:GPT-6
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
 drivers/base/dd.c | 52 ++++++++++++++++++++++++++++-------------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..e19ab4124 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -156,6 +156,31 @@ void driver_deferred_probe_del(struct device *dev)
 }
 
 static bool driver_deferred_probe_enable;
+
+static void __driver_deferred_probe_trigger(bool new_event)
+{
+	if (!driver_deferred_probe_enable)
+		return;
+
+	/*
+	 * A successful probe means that all the devices in the pending list
+	 * should be triggered to be reprobed.  Move all the deferred devices
+	 * into the active list so they can be retried by the workqueue
+	 */
+	mutex_lock(&deferred_probe_mutex);
+	if (new_event)
+		atomic_inc(&deferred_trigger_count);
+	list_splice_tail_init(&deferred_probe_pending_list,
+			      &deferred_probe_active_list);
+	mutex_unlock(&deferred_probe_mutex);
+
+	/*
+	 * Kick the re-probe thread.  It may already be scheduled, but it is
+	 * safe to kick it again.
+	 */
+	queue_work(system_dfl_wq, &deferred_probe_work);
+}
+
 /**
  * driver_deferred_probe_trigger() - Kick off re-probing deferred devices
  *
@@ -176,25 +201,7 @@ static bool driver_deferred_probe_enable;
  */
 void driver_deferred_probe_trigger(void)
 {
-	if (!driver_deferred_probe_enable)
-		return;
-
-	/*
-	 * A successful probe means that all the devices in the pending list
-	 * should be triggered to be reprobed.  Move all the deferred devices
-	 * into the active list so they can be retried by the workqueue
-	 */
-	mutex_lock(&deferred_probe_mutex);
-	atomic_inc(&deferred_trigger_count);
-	list_splice_tail_init(&deferred_probe_pending_list,
-			      &deferred_probe_active_list);
-	mutex_unlock(&deferred_probe_mutex);
-
-	/*
-	 * Kick the re-probe thread.  It may already be scheduled, but it is
-	 * safe to kick it again.
-	 */
-	queue_work(system_dfl_wq, &deferred_probe_work);
+	__driver_deferred_probe_trigger(true);
 }
 
 /**
@@ -901,11 +908,14 @@ static int driver_probe_device(const struct device_driver *drv, struct device *d
 		driver_deferred_probe_add(dev);
 
 		/*
-		 * Did a trigger occur while probing? Need to re-trigger if yes
+		 * Did a trigger occur while probing? Need to re-trigger if yes.
+		 * Don't advance the trigger count: this retry is not a new
+		 * event, and doing so would make other in-flight probes
+		 * retrigger in turn.
 		 */
 		if (trigger_count != atomic_read(&deferred_trigger_count) &&
 		    !defer_all_probes)
-			driver_deferred_probe_trigger();
+			__driver_deferred_probe_trigger(false);
 	}
 	atomic_dec(&probe_count);
 	wake_up_all(&probe_waitqueue);
-- 
2.43.0

