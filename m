Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437941;
	b=CXEyE8aa1kS+FKlnQOilwBIVtvUERuWCAvg0NisbK5PldrzioPTXwKq8A1VROtNT4kc4
	 RC5GXpQ1A+MgM7N0wrxqzHeFMTWMLcS6ZqO0CYM6APkdlrmbcw+ZnJ0h4tA3JpJTSx8TQ
	 u4n0YXgm+zI6wzDMnDQWuaKy0XnudgxXJTnrXNus4iHKwm93X9zp4KqoUdqNj8d+bNBaI
	 Qj5H2q6wAvO+chXDA/BRgiN/ScaYfxWsF4v1m/7sPG0d1jm0w9opAyfejKcuVpzTvTmhY
	 Ltg0eAAQbK9VTY4jTQqKyZqn1omLudvmy1j2HtGGWs26X9KXGcpBjPDGw9dQbRZFPAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
	b=PWmkD3MFGAZ1SeT1As6V3sMwI5CB1YsSdo43ZQaQdUuwptA19BhbQkjrzE2E+2VtXDDi
	 kwuyFprrqEjRGbb0LE6KvDi6j9ZroajYh++U66eftKNeEcrIdMtP3H+LKLhzjb6Qk74AI
	 Ewx2SjuzobuKSri1RNpPMbnEiz6u7yYy0WeP8H2J+WEiQ6wFrVjgmqhQU1btlqp+NLPmr
	 gvQDmtqKPmGKFgPDs+HvZrTNM7PcSwQNEzn0D3hOx3j+3pX0hCVkQjeoaN8JBrcyTtZ6h
	 RTRWaPZyv4hGvYz6u2yDNNTzT2fpoOCD4gnXjgGuoS6O4IE2rA/SNnSByaZdT/KAnHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OIJ/zxa9";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA017606A69F
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA017606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oge+dVmj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OIJ/zxa9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFou3T2893696
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:19:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=; b=Oge+dVmj/fxMn0t/
	0qB1QTlsQs9N0hs87e9qBFBxP+9eIPXuM4yoGS2KX04/BqmUXeecQ4IMDEWKh8eJ
	s956wUZ75lP97YPo349ZaA2DjDmZPt1XjDz4LqIU5PAcB/wG8l54Ukqv9vElyOi2
	pPpbhKxjy8LGNeFJOuddvX1Ploe3KfU1AeZQiSP2z26Rz4p7bsBLtcT7b6jdzc4O
	apYeyMp3sNS6jzzoyKz2vI5JEE27dJqwkJf3WZgzqBmkuXcWW2JjbCautbSeodAQ
	7uFRtwhdeGRHVmPytnkpfFz/fEjkY+hHwSa8aOJErr2G7aINTzk863Xa9cLHp7U+
	fliniQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crgh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 16:18:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc37ee6562so414195137.1
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 08:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797437939; x=1798042739; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
        b=OIJ/zxa9mqiKX6qaot4UZPqo2LceOV5pQ2uIp4gayRoJuaPEG5JivikmDJF/XspsOe
         L1sUSHiDtJMhdJeEE0SlgkdktZzx6FBIBY9QqphEMR7sr11AWIZuX1OQL7WEC7kzjNKw
         9ThMatChRqmGWVUzriRC5+P29vCrsV/gb5hzIqY5R5Tpct/LlCvrZK5GUJZ/EBc9fJL7
         wdj3c5qXPcIbQ+tAqKE8yeibPvlVLNWpoboaVVZgCj5qyZ6QJXnJTtUkkfl9BnN9gKA+
         +oOUNIrgQmjI6IPAMspu933uTyg7gt20zP5fXecd5eRME7aKhTk/Ar34R9SLcTiubWIl
         I9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437939; x=1798042739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGu9TuVeKBwCm6ukSFnizd4fopZmwWLlt0f5FG5vD+4=;
        b=IeAD59tLa8H5yDniynHDjiQw9R4iZDBqUwi849M4TJJpaY0kEcUit1dIbfKBVU6rxF
         Tgo2haWy/8k9x4yqcT+WziswZYuu56rNU0WPCPGw13FfKEkCFgOZD7MJnhgKEWsqbyko
         pckeS5njkKsV2D4KICawMA8JmUjEIzadAZjiqxvxKpQ79U7gNa8kNw6Xxp6U7Lz2oNJ7
         gJC0tEh2y1PeIZ68WHYNImO94kvx3SPInqRY8hf1cFZAbGhXLUKUO+DxAPP44Hb+eZYd
         g+/bCH/8lfvY1V86aT29bESRKxCDU177yYRvMbHRzGUN1CF0BpZVOB7AMlzqQtYqZR4v
         5MGA==
X-Forwarded-Encrypted: i=1; AL+hErHAO/eUvN6qxx1m1dWOx525lhSX9fMZXiIHn16MRYTGt67mNEfyq+3bjmnSeDOV/m6K27VXA+ldVAMfpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGKcAj/vVO4pP0VSsqzVuO+V++UOsrm5fjdZtaKi88MruHNh1QZ
	sGIB4NvJkss3lg06N7Iqr4q4OYNWxNkR4lFsG+LVGWhZRb64l6ZYoC5bnuEr53bS2ShWsaHe/GS
	gtAKBXQKpgBBXu+0yt7MMrOV7TDlv4I+EzMYy7TtrMuXaCngHluwoKlFytIQ/vdtv6A==
X-Gm-Gg: AZFdTZeHo31N3Kv5QK+PUsSvpUzvMmjpSjacd7sZ2NTnCA30kHHig+kEt0H+5F1trui
	fJ3iW7dKqEwh0p5EvnavaR9SwJDDdTaCZg+10V4BaFd3k7dGAt/+6h5fV6WR39oqHmSEOm84P0t
	6s+CHKqjblhYChXJ2Zk3d8OQkRo/6iVnfZU2Kjz4DLpM3CrqeKsd/S4klg60mnW27w/Rj6iPpxe
	3BtYI/ETQ2omx57A2LJNWady7El+nIpwTLAL05BJdls8CzZiUx9+e3ZlaOPqKQD3dPTVZGKixb4
	IZRS8gLwB0tvEW1B11gTnbBEi0yiYkT77W97NfVko9OQui1qxyN8VeG2pmAuW1o9zc77Wc7SRU+
	wm96+P3iKu0fl3OGiY8D/ktoacZZvucwnAQI8MMpouhYtrWNUEnojBQsCCGkm430Z3WsC/rD7h9
	7Fl1tu9hrA/TUqxJ981gsZiMJrltFu1pAxxRSjnLzLjFp/tTeyM55FWcPMbLShLcFHXO0IO2bTk
	w==
X-Received: by 2002:a05:6102:32cf:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7dbd256f5d3mr935998137.30.1797437938779;
        Wed, 16 Dec 2026 08:18:58 -0800 (PST)
X-Received: by 2002:a05:6102:32cf:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7dbd256f5d3mr935978137.30.1797437938263;
        Wed, 16 Dec 2026 08:18:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm7521542f8f.4.2026.12.16.08.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:18:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:18:47 +0100
Subject: [PATCH RFC v2 2/4] devres: use __krealloc_node_track_caller() in
 devm_krealloc()
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-devm-krealloc-gfp-zero-v2-2-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Johan Hovold <johan@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
        David Rientjes <rientjes@google.com>,
        Roman Gushchin <roman.gushchin@linux.dev>, driver-core@lists.linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5158;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Peur/1gJpNKK4TDSIcUpCw9FT7ASBdpKjC1bsZP7jZw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIrnsVRE6RTZ9E5H7ugOdXok8TgxM1wds+DoBj
 lcFMa3AydGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayK57AAKCRAFnS7L/zaE
 wz33EACso1aNkkUzNhSNmmwn2Y7Z9LXVBy9Bm6hqaCRl3PD9840gi8JMrl38HxCbhXaUBFem6mB
 yV9fnTi5H6rGAzwKsCZjAIN6ZXxSw2ayRylwYnfHLstXMtEj2fUHmUXLDgKXecp585adh0JRK8P
 iy1/G7TpRBRK2m9jpXMSCPDUToUkUs4e77BlenDTb5tdIfClysdQ3GZ801X14zBB7IDCxQIZTmK
 e3robZZnVEe3HsPzNCb01zJbaVvTVZYkpowQ3YzAsp/tq3xbvu4xlSTmBYTtIagr6lfFahRAPuq
 XMNUBHu2z/8JhuJqLC6S2eAZ7BD7AV1Tfc7yzpnFTgTeSchIG+lHlVt9OkvAia5OexljoAT7PMj
 s839WagsDkB+s76woAFOQQRvnOjpVKcSEQC8+9w8TlfLae92d0KAJi9seWtOSPA+u0W82/efarj
 SzYn5DQsTkZMws2sNNaYuSD/1kZkA5xzHbAHQoGpNEmbRByk322etBTmKkDmi7we9tgn7TGmjln
 iAYcZ8HmOLms126yHqxwvIy/hqx+1UH+a4j3fxHY5Jgcj6CvfjDCIlg+FgDte3XoaXf2E/DDItY
 pAcP0jdnjrsZEGyW0FfKJS0d2yHM/DleTmNnaYY9eM79sRSYqqebI/aK3sdAGAiWCNyWuQDBzCf
 +3kscld4Z0q2q9w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22b9f3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=F3Vn2yPRvGj57mEZOM4A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfXxW4ADEltn34G
 iI6OPyAN3yvCmdC2jRtWKNzaEubReDJy9AcInmAq4HiCUMGxXY48yK/rJMkGTb5MDgMptGtRHlc
 1ytsD2ve4hUiK3VQQKlSTkmy2p9yTb0=
X-Proofpoint-ORIG-GUID: sAZSq4tzmLveneKwskBgd8023VZGM8vd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NCBTYWx0ZWRfX/yikHrdWi5jy
 W65DJYPPhO304No+gQNJRpK8BTdP/2F/LQB6rSx9LzAONCYCoKqwK1o+WvmQn7rPJBCwzjMD9kY
 JVkhW+bW9YmlSe3td9spzs7oNNIAMOP/RFr820Gsp9+uwzIazpBraKzxpor3UJjyodpQNuS0WNc
 uCXczyiKa0d7E+8yS4BRajNThuvA3dmgF227GJUBX6WimzStCNGHm2jpNaq8zD/Nu0phIgJKztX
 YISokAjAR05RKFFHJR5UIu3MU+PDngVzq0U1O4CmX8Qp11rf9LwWWvK35wBLKYahQ46W5TFUSRN
 5NsdaJXcxB0bRvXczOzUHHfe76YuIELA4slTEdVUcG5tv5Dd40ZayzBxsKKFpogWjlJzNSleWa+
 Y7RhW8MUBBTJC2+i3f/yFnzUNkT46aQkoJcY1I9XblUgpd/xHgPAQELoXXzu/YaULlzS1FCSwNB
 kdfKrxz1rkILs+frDQw==
X-Proofpoint-GUID: sAZSq4tzmLveneKwskBgd8023VZGM8vd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160064

When the new requested size fits in the existing allocation,
devm_krealloc() returns the old pointer as is: it doesn't honor
__GFP_ZERO and doesn't update the KASAN and slub_debug bookkeeping, so
accesses beyond the new size go undetected. It also uses ksize() which
unpoisons the whole kmalloc bucket.

Reimplement devm_krealloc() on top of __krealloc_node_track_caller(),
replacing the devres node and freeing the old chunk only if it was moved.

Fixes: f82485722e5d ("devres: provide devm_krealloc()")
Reported-by: Johan Hovold <johan@kernel.org>
Closes: https://lore.kernel.org/all/axK3MOd2_xpJeyMt@hovoldconsulting.com/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/devres.c | 73 +++++++++++++++++++++++----------------------------
 1 file changed, 33 insertions(+), 40 deletions(-)

diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19f97a30571d229629129d25b6d0be..7568a8c97fe897d6a929fae8e9cd2b91e930dca2 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/kasan.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/percpu.h>
@@ -980,8 +981,8 @@ EXPORT_SYMBOL_GPL(devm_kmalloc);
  */
 void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 {
-	size_t total_new_size, total_old_size;
 	struct devres *old_dr, *new_dr;
+	size_t total_new_size;
 	unsigned long flags;
 
 	if (unlikely(!new_size)) {
@@ -999,64 +1000,56 @@ void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 		 */
 		return NULL;
 
-	if (!check_dr_size(new_size, &total_new_size))
-		return NULL;
-
-	total_old_size = ksize(container_of(ptr, struct devres, data));
-	if (total_old_size == 0) {
-		WARN(1, "Pointer doesn't point to dynamically allocated memory.");
+	/*
+	 * Don't round up to the kmalloc bucket size, let the slab allocator
+	 * know the exact size so that it can zero the spare memory and set up
+	 * the KASAN and slub_debug correctly.
+	 */
+	if (unlikely(check_add_overflow(sizeof(struct devres), new_size,
+					&total_new_size)))
 		return NULL;
-	}
 
 	/*
-	 * If new size is smaller or equal to the actual number of bytes
-	 * allocated previously - just return the same pointer.
+	 * Make sure the chunk is ours before letting the slab allocator touch
+	 * it, it may be modified in place.
 	 */
-	if (total_new_size <= total_old_size)
-		return ptr;
+	spin_lock_irqsave(&dev->devres_lock, flags);
+	old_dr = find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
+	spin_unlock_irqrestore(&dev->devres_lock, flags);
+	if (!old_dr) {
+		WARN(1, "Memory chunk not managed or managed by a different device.");
+		return NULL;
+	}
 
 	/*
-	 * Otherwise: allocate new, larger chunk. We need to allocate before
-	 * taking the lock as most probably the caller uses GFP_KERNEL.
-	 * alloc_dr() will call check_dr_size() to reserve extra memory
-	 * for struct devres automatically, so size @new_size user request
-	 * is delivered to it directly as devm_kmalloc() does.
+	 * This never frees the old chunk: if it needs to be moved, it's still
+	 * linked into the devres list and we must replace it first.
 	 */
-	new_dr = alloc_dr(devm_kmalloc_release,
-			  new_size, gfp, dev_to_node(dev));
+	new_dr = __krealloc_node_track_caller(old_dr, total_new_size, gfp,
+					      dev_to_node(dev));
 	if (!new_dr)
 		return NULL;
 
 	devres_set_node_dbginfo(&new_dr->node, "devm_krealloc_release", new_size);
 
+	/* Resized in place, the list links are still valid. */
+	if (kasan_reset_tag(new_dr) == kasan_reset_tag(old_dr))
+		return new_dr->data;
+
 	/*
-	 * The spinlock protects the linked list against concurrent
-	 * modifications but not the resource itself.
+	 * The chunk was moved and its contents copied, including the list
+	 * links, which are stale. Reinitialize them and replace the old node.
 	 */
-	spin_lock_irqsave(&dev->devres_lock, flags);
-
-	old_dr = find_dr(dev, devm_kmalloc_release, devm_kmalloc_match, ptr);
-	if (!old_dr) {
-		spin_unlock_irqrestore(&dev->devres_lock, flags);
-		free_dr(new_dr);
-		WARN(1, "Memory chunk not managed or managed by a different device.");
-		return NULL;
-	}
+	INIT_LIST_HEAD(&new_dr->node.entry);
 
+	spin_lock_irqsave(&dev->devres_lock, flags);
 	replace_dr(dev, &old_dr->node, &new_dr->node);
-
 	spin_unlock_irqrestore(&dev->devres_lock, flags);
 
 	/*
-	 * We can copy the memory contents after releasing the lock as we're
-	 * no longer modifying the list links.
-	 */
-	memcpy(new_dr->data, old_dr->data,
-	       total_old_size - offsetof(struct devres, data));
-	/*
-	 * Same for releasing the old devres - it's now been removed from the
-	 * list. This is also the reason why we must not use devm_kfree() - the
-	 * links are no longer valid.
+	 * The old devres has now been removed from the list. This is also the
+	 * reason why we must not use devm_kfree() - the links are no longer
+	 * valid.
 	 */
 	free_dr(old_dr);
 

-- 
2.47.3

