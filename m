Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822750;
	b=IKSULOOy7i+ijFA/kHJ8uEKyWd+5BHqqb2uKhcoXBsaLUyM4TBGeAhey+f60l3cY0Cj+
	 6ySu7io/f0HSUr9sjVmr1dw50t9WfcxixZ/HqinnfkzNhxdcE1JL1hyJ+tMIC6I2X3x8u
	 is0vepf+Ok4rIYBW+t5gATsCdk8bf/J1s1lNDaqfnpsrjkx23TBefgLNXiaEYnShXpV8y
	 rgt3g9KJ5nENZM2783eEBSWROWVxjG+2Kpux15A0Pi04tpe0xndyrLzJ+gYCH0sPB5xYp
	 k8+dsEbuN88jByGhhy0tT3figphBgWhMEY3EhWVry097JCR7LhU2msFBrkd/UdZrupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
	b=anJFlHHnprYWayK7bueNenE/1GUeejXCGdSZkPdTl0yd1KEVx83RGkCHUtOl0J5j5Dy/
	 JaBSkZHxAaub97XUuyiPU5FNxU0gd5FMr5w8AGx/2EzsKsWL6wPq/n3oRkcmoJ77CDBWR
	 kx9Xx5fnfNWxYQo0khXtHx1sfpd6v4UR3DcXya256qpYtbn6RjfC9qPJcD6MNnPkopDI+
	 fDuiNh2CwhohP2sxy31ccszAS8LnnVft5+IWP454ypEeUSXkPm65HZqR/8AG802JM+vSm
	 uYEFHD9UQqLsgHiYb8OGITzBhzFPgdrAOBUwcxUciKryWRwCcDRoQJZLiwMuhwEgn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eLAw/Hho";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B553606A687
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 13:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B553606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLAw/Hho
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMVQ1498682
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 13:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kIP7DEniR5W
	jq9kCrROZzcsFI75UsQqtFu3RlMmPYew=; b=IqrRjzrPHAoqggljv8EARyyaBoX
	J/sT0SebgHHrKJry+yRbbMuMOdux+dAUNbUfJon1JtUpzoKW0C1imjZOcB9DC50m
	gV5XJURFMzAbihG5YTTDaMHUV2IK8JxOEgchC5wwp0F+L/1HmSbYms1jPvJLPIo5
	QLhqX3ia+3M0Xt/ZpUVlD0e4mAwBryc6LXveP9C3StkT4mygKOCl2Khlvps1zlKl
	p0/Y6Tpjy3ybccv5WjA2EzHM4WMiGmtiJauecJ06X/p1PWZARECKZaN8rH+AqxJr
	FamFfhQ8bxSxMnnx48QOJaBj4ViLaeJhtSW3dzjL1KRtWTfqmioelnQDE2A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1brdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 13:25:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c13273dso16176691cf.1
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822748; x=1797427548; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=eLAw/HhoQ9jqzDj96Z00SIXBOoWOF4wfwU3gC2hUaAJelXCu43mZK9MFJcUrocmRpl
         UuSUdD8WlSYbDWDjPNXasVBFNAi/SwvOR42KW3mcssTA17jLRuGDvy5+u5PlURTCuDK7
         L79V9/h6ABLQf5UhTNY9fhqHQViYqryGZN0RfcarR7wOCaWzdgCkpAZ6NDoCkqyW9CQd
         RJxaKfckGy47PsE2Q30gr9BB05DZrYQXJWzj33wEdXlpEvyK2RpobcHoY4rviTJ4ci5f
         qJYz7T3QFdimeqIMmCk5bpslIZQ/iXd8+UgD5fWTc2tejEm3v+p3vu09pjtng8tIsoZw
         KSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822748; x=1797427548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=I3BqXkzUNQnotvjt5+XAoYyi6+UP2FvFMTvF+9cwFpXYk1Y6Vvkt6uBvtBe0mjcBwL
         xhSRm7+al4NikBiUE5VcU89jXKL+yG7mWcEQ4uWzpGC/xJtWtS8qU05mwRmuHl1t6I+l
         +YAg5KzBoAB1a0JogGx+Ho9Eam6jWxWJbWOUMAOVMoWwTlvUiy0KPbPtYsiW1LozBEGc
         7jbqBsNF8ARkvtGJSNIDHEmd6y+iyrGvYgvaugHOZIS2aMt5kU532i/B2AZJ4iCDy+VU
         FzgrXN5uF4vN5QwsjX2V+CvfKfeJZyKGxI0LixuLMlETboRJB0OAPy5Zm8lj0rLITLkV
         N8wQ==
X-Forwarded-Encrypted: i=1; AL+hErEge22lZBZ2exNpT/Rsp9stJocryeMNUsytkW5LBYTNDRyoA5U4Y3e/J/eUz5YJ5s4d460tAuxJ6bMm6w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8kFnlzwQTLdNP7SWDv2qkU3urTAPnT/yO5Tz0+tIcC5a1q0bb5
	0cUm4108R2l0VSHx4IBhZmz8x9CBhvUTVi6J5pOglXX24XUsryxqM7CX0NKWqVMSwkLF6VLXRn0
	+iQmunXYaHgwdxoRgmkaGNfe51OGa96qAzdHtqfK+eqvEtNzXzFEqDM2DhsOVoHRkDQ==
X-Gm-Gg: AZFdTZcZQGK0QtDw5vVjFEfUJ2ritwNO0rVo2SGAiEH5w13PP0Obf0zahMytBnuOcE/
	qNH836STokxjrvk0Pye4qe5+9TaSa0Fe7e/lnW8/S4ruE3A919mwD8lE+3yFl7Ajm9RnN1fDHyP
	aQgQQd9h+1QTTunqorBxuel/6DuOiROYV1Nc+WBLl8KX1+5Rh41bRXRxZr4vBDkjDAb8P+IFO+S
	24NVTuJ6oOcoyrcaF07nQdRwuTVHqyk4ZI0/BQguEWQZj2M2dy6ziYF5OkNjYQz3eyStyu5dDlx
	Fhh0YI/MxD4zaboYDLA+XjuSfrcdA4NPkTCjKPdYm05ClokNV5FfhNiaB3V8XrLRL+q9MC2SsSR
	UM+I4OegavcZ6SEo/sPmN2G5Z7zLYchKD3TjJFtDcK5qqd29IcHjuaPqjXoVDCHi+jS8FoRRXwV
	X2Fc32hP3tP+uqGH4CJY3tU3mgWnSNz98=
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31134071cf.76.1796822747554;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31133611cf.76.1796822747004;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:46 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 2/2] driver core: Fix use-after-free for devs in the deferred_sync list
Date: Wed,  9 Dec 2026 14:25:25 +0100
Message-ID: <20261209132530.168320-3-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: wuj__fsM--O8vwj2SIeWWPJ9xAC-WqeK
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1956dc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NmvYfOb7eQr4MIvXuioA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX+bjc/CxwjeMr
 T/aMzWCrg+AicN++qCKD5EjyevOce9idmfYPQz+RLFx4jsSWw6GLIHoV1VHXx4+sQG+ha3PjZfW
 Gav8EQs3Sx/wZ8pEFwAKPATO1hr3+Dug/bgiRZTyzoWOlMStexUrgq6f+8iQK29XzJuHiIXQDUa
 QI7T3G/I8R9N/ON2HVg5aGEHBsWKhnvgMJvtv2y5BRGwbxU9j+O3hDE4bLC6bYGi6c8x/sSCZCT
 MdIBl/6W2UFYNhZzk+JkpLFGLkQ8YJdtMX8AHcVWbGujtRjLTYobpuxA8CB/c4o5N7RVcVhuiaL
 USUixiMYzcklLViqbjABsymX0ETI8Obvwiu9CpLcVQcWL1ep8kIpgraGdjX/JzfFeqlVbwiJSs2
 rR35d1Kzr25Uu5DRfTOWXPRt09alBNFqPHqK14pw/9HBc/D8DUvBFFOn1SdHexS6O3ArxjN+KGi
 89zjxtW0kmx8DihhpkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX+GO8HJL7Nb1+
 qw8FW1ww3A1/0mGO0cmuuJ5eWyj+OZbhRQ7WpYbDFgGhl0yGe4osgMnHxZYZ3edkihjNC3141Wz
 t4s6Xi9iSlPirmCAAP5okAxuCkIjduE=
X-Proofpoint-GUID: wuj__fsM--O8vwj2SIeWWPJ9xAC-WqeK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

When sync_state is temporarily paused, a supplier device may be put on the
deferred_sync list to be handled later on when sync_state is resumed.
Before that happens the device could be removed and released, which would
leave a dangling pointer on the list and lead to a use-after-free.

Fix this by removing the device from the deferred_sync list in
device_links_purge(), which is before the device can be released.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Suggested-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index ff64fa20b693..b8ab198accba 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1304,6 +1304,18 @@ static void __device_links_supplier_defer_sync(struct device *sup)
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
 }
 
+static void device_links_remove_deferred_sync(struct device *dev)
+{
+	struct device *pos;
+
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+}
+
 static void device_link_drop_managed(struct device_link *link)
 {
 	link->flags &= ~DL_FLAG_MANAGED;
@@ -1565,7 +1577,6 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
-	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1588,17 +1599,7 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	/*
-	 * If the device is on a transient sync_list leave it there to be
-	 * processed later on, but delete it from the deferred_sync list.
-	 */
-	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
-		if (pos == dev) {
-			list_del_init(&dev->links.defer_sync);
-			break;
-		}
-	}
-
+	device_links_remove_deferred_sync(dev);
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1714,6 +1715,8 @@ static void device_links_purge(struct device *dev)
 	 */
 	device_links_write_lock();
 
+	device_links_remove_deferred_sync(dev);
+
 	list_for_each_entry_safe_reverse(link, ln, &dev->links.suppliers, c_node) {
 		WARN_ON(link->status == DL_STATE_ACTIVE);
 		__device_link_del(&link->kref);
-- 
2.43.0

