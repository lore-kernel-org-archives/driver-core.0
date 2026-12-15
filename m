Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324097;
	b=ap0TseL5qAsKtYAHDrhBnr6KNRw1S6KM0UI17yEWSrJN/QqIHtPso05n5+rqk/0To4pq
	 7fRa2/QMwYpoTRnxhNchZ6iE1vUWDKMdtIl+CHV2SYlWosu+1hdmVPDRaJr9KgdxbWOwZ
	 KPXhPhMfiNOPiBGgqBCexcelA9bxriZURDGX6IjEDZFtDrG51hw8fdcxNCyYQjdRorG5M
	 PW6NFjHp1bjCXuON0kBeVF0XMMAb0xt0wdL4FJE3vqP6uBMzgCkfc1dTFxrAtn3uIj9Ph
	 7QAb6aWSaKM8Ysv5X+w+mOQYTRN1Upohx7qcxIfN0T5chn+dWCxMfHNZrdiQTMt8UTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
	b=yeWznnVrRJUDzzjKAgc8OhUvTxLSmJlc/zMDKKro/Bisg/s6R8eRlX6/a08hyxxny9Z0
	 5C6TVGOZruAI/ywrsmmPs85RTQs91m1Oi+8W9/1d1PBxeUOquIADJ3h0taRRgWgQErEDN
	 mTXihR7m2xRyBhk8990MevkJxE/7Hb2rmdZ4218TcrMZLDZa2EZ5UuqnytT92X4ZlXYZo
	 JiZwjrjzIvWdGvrwNkuCSiQMgH5XqcYC+/UVYOcH6haZntznCFc/CiGQ2we8U4IjSlPOq
	 TnUJ+io/rrRiJVvzVB78P/HMzdEDnp05+9ztGRgjqpQc2VR8mxuJFWcAiO+DaEnKGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gw9ahohO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UkJQs/SJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DB9606A31F
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gw9ahohO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UkJQs/SJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53Ouj144941
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=; b=Gw9ahohOhBtQD+AH
	pKNzJL1HvUQ+6cKLNC6XFBM4qYr00lEp2oLYH6HD9xh2vsDTYuuQnRbL599NCUyd
	aAm4CEKyFACoJVvrXTYkXWhN/Pj3hZOXiHN9Pl2OpRuBTRQMF/fdUWNvv5YwUjfm
	70UCzTS+X6/SmZ9SQ0oUfNyQaYdvLg4Bmm/IlV3nmxQGaiD2MCDfTRohFGKEA0h/
	J2+tndmnlWimJAPUY00D42/7vNpjinv9La0BfYIm349LfFGphD7MyGG9nqLL/6sI
	bbo9wN6vnJq0DtPfnNFY2hG8fBM/5fuNWqQV3v/NKFodVI4bWfINJKpa/eU0mBA0
	xT0mEg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgt6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so5981875ad.3
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 00:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324095; x=1797928895; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
        b=UkJQs/SJcAtEwqnwV9cqtEFSGpBvfThOeDRoiB1N3OHxxHMWAprzm8MlfG1IxLZeGy
         NAfqiX4Pcrzj96eHKrJ72a5/vHIowUcTJv8IdDawx+fcorf2AZcb1Tsh/ndZ/Uo8wJYX
         Qb/UgNk4h5A5oR6aI3c9dkE3ZUMM9SO8pg9CxyCQJk+tbpSzfxl7FZZd+T5ceZJdLc6v
         SpL5Gsh1fOlbtjJbYzgcVf6Mp4P+bZirGxpApFsO1IOPeZJEXXVaJvWZ5sJHmxAGCYH3
         cuEAElB+26bC1sHTM2bN7CnJG+ul18F+1YVI38zV9Z9aaKvdEwj37+UPSYMXPD5DWoAd
         F3iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324095; x=1797928895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
        b=VxhiSYK0abYbpVYpUE9Np1Wqam9FadVN9zp5qyMtvMhnmzLA1BwG7vpa8TAiHS0gKS
         sCuYcBPILqWduhHv0SCfBO1/X0zPFixKh5crkAUp14NGIvVclCSuxx5PdjOLyAkXU2dX
         t0/TCRbqW0n6H0jFujupifhXsJ3z6jd+MvM5cp3AwNZuBFDeKexCMwPlAim5cqq0TjKu
         APg3ioJUYFE0dHCn35S7e9GpQ/46uJxJVZdMW+qSQ80tWoYQbY/GY00sK8um7DabSWKm
         jNC/b2hhdp9/JAvEgGQtqVCAGt3TRUS3aLrM3JTxj6xdDdm/CbX1HCRi+yrGuL7yx5ky
         I0Ng==
X-Forwarded-Encrypted: i=1; AL+hErE+BoAj3DaVdWpkxM3AqXFuYg9d6yBuUyzExJJp6MhFK5j9NLfnpqi/sj9Ijvr+D11D0mfzJG3N5yj98A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEz+tX9n6+rXYTUsQ7XSsgJQzFO4eGa2x9EaMiEmTviLNC9hpDM
	mMCR2KrBu8wm7vigbEB6O+vkyAy0ZeELqcmcX/qixcRFAiiT4iP3zD0E32xx9I3jH6od8mw9N6h
	2OrxW/cQwicxQzpRGQwsVNZiQuzZRAYTwL7OPQ+ALlvxZ0qUIHICAU3MxaSt75w1lww==
X-Gm-Gg: AZFdTZf36JI51JaBkf3xwJS1P8pyzYeFUykhqos/Ejeo/8ofjn7hSknU0vGKdWKT9Ym
	oKUtMkuqAuJH8jJ+V+K1jHv3LGF1RVv6MX79cux+eyLK5fj08FfuJDRR/GoyzBMJuK6O/W28psN
	9/s1kH/i2G+9p0/o33DxEbAzhUVDn2nL+ShF/leaFqfJHks7XmsJ8SrLtz4cem8jfyfwV6YYPnX
	+hnqFPyHnVPtxDLyp9Bv/4/maQE3WF4HzYTO/4juCpvl+AHRbEEOQzKyplOOntr7F0WY0rrMTa4
	S9PB5LlOUFDB1y3opgX2PqCtuZfpHVNQ+4BUNIFV1EqdFBnF1Li+Fw21K9m/RBMZj9BPyKGyunE
	Fux74vQUYzAx8rug+mkz/e30yw1vfndsC1O8M+4I72UuaFO3hIgeMtqx+UUY/LsmPIl6nbSggTC
	/D4BE4GDdJl/3wBOpoNI7H9OdaEjH00p2GgkQ8oWwb2s9ZnfC4ABb+3Tj8aoo+Glt+
X-Received: by 2002:a17:903:2443:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f4a93dfd5bmr74788065ad.40.1797324094616;
        Tue, 15 Dec 2026 00:41:34 -0800 (PST)
X-Received: by 2002:a17:903:2443:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f4a93dfd5bmr74787895ad.40.1797324094042;
        Tue, 15 Dec 2026 00:41:34 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:33 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:05 +0530
Subject: [PATCH v4 2/3] arch_topology: seed capacity_freq_ref with highest
 available frequency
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-2-815d46bee40f@oss.qualcomm.com>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
In-Reply-To: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=1487;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=feVDezC3LqAHGcy9z92MUsWZLy9FIFWn9MLyTYvp1Jg=;
 b=Gz33laPFXSDBSLN6LkgK86541+Y/fxI+LIwOEd+MfW9EtGR7wg2Y75qvO/850S8YA9fbcotyH
 Lc13B5+B91AC7TP2B1fFpFguVmP5rotinOtIsoKS30hBiic4ciiR+pF
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: wqNeLBAXWDzoVD4NFWKh9yH8UtwVb0-x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXz9+Q/bZu5ZPV
 m3ECDp4NC3YfCaV7rlYlP7Vfv4bXvWuMAgI31p/7qNhq9sZ+mDGNnqWfHI7X/U6oZi6lbZnInAB
 QKsbrB3snxLc5YVNFAKp4Gaey1Y7bbOR/TfMFuurYNvkq0x4pPwSaVjsVQdKkiUjwFRxDfojQYt
 hMzyUsRo4gYM2h8PdbnTECukq9DBJwUN37jGHOxuERgWv5nYZKLNlVd3wySX1MAqFsTOg1EU72R
 ZygVwS9oF3TioblZxx6wOZiu74VKSZtNsA+/MiSlX7Ng1Ci9vJTLBLf3+enP0kJgy+XxQzRV7rP
 0zi/EIywkWYLlTB+GJQ07IRRbyR6JMsnUpOdOEyM9udKmn+7eSMVnboy5muCN/H8fi1zVrYSF1A
 tvGnA1XYnDAQpiD2qDEHasN8IYCH38TJUwBFGMTEbAzwWJ/rlVoiJVgo9UkW/j1q5a7xLYlXC3/
 iCT5CltlI2/agbEOlWQ==
X-Proofpoint-ORIG-GUID: wqNeLBAXWDzoVD4NFWKh9yH8UtwVb0-x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX0zwUw2Ywba7G
 qWGGrGRRBMut+87bmXXBbozEFVDdUCsiKJDiVhBwasHdUFdFdrPv+XEFrOuP3WCzktbqszmqh3A
 ka0mjqvdEt5qV6Snj3umGn/Nkn32s88=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20fd40 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=eDbQmpGUsTtsbVbJnUAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

capacity_freq_ref, the per-CPU frequency-invariance reference used by
schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
If boost isn't enabled yet at boot, max_freq reflects only the
non-boost ceiling, so capacity_freq_ref never learns about boost
frequencies for the policy's lifetime. Enabling boost later raises
policy->max, but capacity_freq_ref stays stale, leaving schedutil
unable to scale utilization or target a frequency above the non-boost
maximum.

Seed capacity_freq_ref with the highest available frequency regardless
of whether boost is enabled. Runtime enforcement, still handled by
policy->max, is unaffected.

Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f5e976..f3f455b656b3 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
 	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
 
 	for_each_cpu(cpu, policy->related_cpus) {
-		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
+		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
+						      policy->cpuinfo.max_boost_freq);
 		freq_inv_set_max_ratio(cpu,
 				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
 	}

-- 
2.43.0

