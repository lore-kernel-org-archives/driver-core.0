Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597563;
	b=074S/M4knfS1bn1L4B2/fUCS4mgRCaQCML4sTC0R4PqM7mzDRwurokQ2LnOEjiuqDhE5
	 rWwuGCK3HDRKZpcggAzbS9GpIJAq0me4S21NYjYK6D+dqc3QjdbNxTVaHa/QL/KJtw3E3
	 i5AfQtb66z3mSgKC/GGrqr7974K6iFcIeiZaU8tqDsgdNwc8XHxQxT6gWAuFhJ3vr2Ro7
	 gTAbPcxLwok7/O/T6zJzo1ykceVFmN6cImQk1lr7IJI5KFX4OHyCCnVe7fLvqBsYwX3xP
	 xSe/RFGmM5/CIg8ol1k1cLawDl/qsF3HUBHswH/M4voAQedX97HDn2PyCH7Pu62POPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
	b=DK1rW8s9RYNAJTSNnD3I8jCwFa4VgCj2nTjp0cDt7syIOnsAmfjwP/rM8c32SNMig4vN
	 pQsnlzUFJQjGYn+vHoldty3tel8dBmSFbK+VGTYE+dU48/fnrb55Wh/Ixe3G2+bo8+8So
	 i22OhP4PNuGC3wZy9rPXWvDVZFoekbUUBVuya9tfSqmpqv4arzl29y0fgAoFowRKaBi8L
	 Ca7mtY1TrP3N4/vLLwP1JnzD7/eLdlawtC5g/s/jwuhYzcnTcSYMZmYYcI8u4Cu6P8Np3
	 bokx56WyewBu6QvLhKmEVKckZnuefOiQFiH0ewodiiEfXpGIBhW/R3ZGchjzQhGpUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nj/5YjSa";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RqIaP/V/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED44660A2604
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED44660A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nj/5YjSa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqIaP/V/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbGIl303321
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=; b=nj/5YjSaY6l/8FVD
	FhV2PNc8UudGGbzN/SXNt7j3LdK1UNT0QrD3R0kU7c+AwNonVNQ7rgcqA9KqKsk1
	9T/v+9+aFhqjkMkQ8St3QOuZxnbUExcQILGgBwd+bNkhuKkydqiMnHh43Z6dYpcN
	OdJk6aBeBSS+TKZ/drIJcXRU8tHJIE3T3+1oMYF3GdI4eOKwysfmrRfeEUM427Xi
	77xFtzCVt2y8/lICudmeEX26/Q708QBSgQQTxmzO0J/weRSoCVP8kebGMRvByDl7
	UCR4cHUPKxEmiLYeoS81HKhVbO9E4uzqIXgjC/F4q7I+DfExf3xL48TdJobH/OpL
	Mn/xjg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e00ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so17164495ad.2
        for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 04:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597561; x=1798202361; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=RqIaP/V/aRWZQvqKn+5FHYKodSccg2MOAOULEODWaEyHatkw2+/b4TyCxAAryqbwZJ
         r4QV9L117sp4sHAhGctg0PI+VQ+IoXZ1Td4e5zLJZq3dDhHUjO2bWv/bQyUlwTOK+Jgq
         vsjAm6hKWXREkTWGAVH2Mk+PbTp6Cc3P7ur4AjId48//N7oCQyfFbg7PSp49N2TgvKjB
         xxt2WOs8NWum/tMx/NqNpe8QrkJ+DkT7fjxaDF2M1sI845KF11/L2fFlXBacvGDY4hWF
         xIv2Pj2uAjwsc8gn67hfYxR/HcuJ3VoWdXJj1PD4PElv/2BVgNNi54l44cqli2wBNcmU
         i1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597561; x=1798202361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=2aY8F7L+U27rL8OMVcu8Vu9u+Vyv/H5i4ae4XLE74ShlmGel8mxB+OqsAJHkBufD0y
         va3ZagNYQIs++T126UFfxmuzKSevwPgHt1v/ENJ3y71SU9dre66cKeaZrsrRNH5/8Cpk
         1yA+2a6xmWJryWjfVRORq72RaQwaHvMZJFztVKPOayZRN4mDTk0CFZzegs0s7XCCo3ym
         9YrNrWe6XkvayEMrDk+X9y51UUAdO80ItSXYivvPxKn6f9PljW8PLE5oHu7Nj2yjG+My
         Jd0RVwvnVO0g4Djdt/tO6u2yr5D3UxJ0X9qEMvMpXE1Rm8+JY6uiDz1y5F7Zv59bLwlH
         a43A==
X-Forwarded-Encrypted: i=1; AL+hErH/8zK+8CAMYX+vkDZPOzPiKuSJuPIgOk4PDbX0q/bzTf9tyTRKvEEs0mRYUFg2FNrz9tWWt680pKzxog==@lists.linux.dev
X-Gm-Message-State: AB4q+uFcmuHNms+TazkFDVfsfes3BuuHVdzrMhG46luSRKi0zhy5aIQn
	tiN2Ug6Jdk3cNLK5k/xZk5jzw0yjOaqG/b/CWNbMvI9an1Kn4GzpoN4Ez7pxdDjuEcF6sRtfgcK
	zIBq5BClN1y2NAdlkc7NKcNU8rwrgcoR7rKiEb6PXxm0j8zXp/pS1uA+KDVWYEAWwFQ==
X-Gm-Gg: AZFdTZfks9/+9QRDLTZEefL3U14loKsjVdNWUBPIVV+mYa36zZJ3wP5L/isgX5SsnfX
	kkm2/ji9c0SpxzQSGv/CkbGxtGrICsMWHhJ9wmYIeEGbphqq95mBhSFV2ET4caGSZspQq2rA/Kn
	j1v7HgRgUE+y4sfbP85YlE6kO+bPKs8l6dOesktIK1MaCUQDSJuZVNgMIiwQ/J8dpRXz8TstVTX
	js0p0sL3tlMLZKvyVYZkHOLLGAb1vJB7CZV9OCfO09T8UiKpQAaChbR0BPoyvQ7Wjs0FIYyWjWI
	UbjClYCK9VFxSKU71MlY8LzzHH+Vae/a1E0lCPOXTgPng+dfaZ8A/UIHns6pONIRhKfDCOK7R/3
	6uPuUNXdaFxKraETwetvDWuWAqv2AjN9m2QSwrASSM3iGXNT0TAgV8F2uDB9tWQZX/rLk2Lqg2H
	rG+ih9Sg+N0NCDLwIBRyYk5JwD8yiHQjzD7fWKJDEo2YWRKxyrqVhAsQhxgUUUdircypWD5zVi3
	50=
X-Received: by 2002:a17:903:18c:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f549021364mr45499925ad.40.1797597561084;
        Fri, 18 Dec 2026 04:39:21 -0800 (PST)
X-Received: by 2002:a17:903:18c:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f549021364mr45499615ad.40.1797597560577;
        Fri, 18 Dec 2026 04:39:20 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:19 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:49 +0530
Subject: [PATCH v5 2/3] arch_topology: seed capacity_freq_ref with highest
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
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-2-9724fe992c7d@oss.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=2377;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=UQRyJnTmR2xKD+veZQt0G7dgLVfpRjRN8g5mD9AvK3Y=;
 b=9hMmeazQgbUEAWD4OC9CoSlPOvdSzmdEE9HqsbX/C82/Mg4fMkvFfWayve58HM7L2weWH/+IN
 8Vp0nq3nhUBDWmcTP5KU0g4o8b2QufvxieR//5A2iS4jc8AGt8pqkD6
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25297a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=TcNSCKXCNKdZ_9qoEdwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: L5YSafhVHNz6M3EwWxDaQVTT8NWbSbBd
X-Proofpoint-ORIG-GUID: L5YSafhVHNz6M3EwWxDaQVTT8NWbSbBd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX3/phN6/7kfdy
 8QezZ470ZSRXkKRNxGWAIndZJ9/O6FXhy18agi9+OayJuc4RVOwxDoK+j4H+LKW1vCOKcJKHXdQ
 jlXYpHh8Q0Dty1E+1dvTDmuIz8LFmkKGtW+UGzJQLcysa/PX9t2LMFcxOoc6avU63KDzDecjWou
 0d+8Kg3deD9oOiiTr1WhEcuO4+EeK8ovL5wGAZ6bOEjEp9MvyPtX0tl5/2/1fA9kV4wmHojDtG3
 /3UldCYzdN6wlsB0V0UzehH+SA57sb7XkDcBYzZIZjMMlYOU+r8eFfJAg0QsEAMfQ9Dp+U8Etps
 W1j4ODHSYW5h6AUMNmG3K113S9nTXKnHshQ8FH0haRQ9nHjbBAxaEaPsXVY/qV44gUZhVrxycrR
 Vz7J/kAl6o19fSXCiIsdwSEusLaUhr4bcKq9eXBr/OV6OVfDlOmFbXymdd+1Un/bVqc0VJeiCX4
 y4JYVKuhIbcuYqO+Cag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX955jsKyaTYng
 Tfy/HsmsQNSopHw98+fWw1BMBPGTPKrIcQg2G7sZVHrAr6gATbH59muADv+yIGX+dtTVA2qOy1s
 3PPQ/+pQQ5vMwljDd1oQJR3OpMfxSFw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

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

Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c |  3 ++-
 include/linux/cpufreq.h      | 14 ++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f5e976..dd5bd1b73c43 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
 	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
 
 	for_each_cpu(cpu, policy->related_cpus) {
-		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
+		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
+						      cpufreq_frequency_table_max(policy));
 		freq_inv_set_max_ratio(cpu,
 				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
 	}
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 17beab6eac69..67629bcab646 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
 	return idx;
 }
 
+static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
+{
+	struct cpufreq_frequency_table *pos;
+	unsigned int max_freq = 0;
+
+	if (!policy->freq_table)
+		return 0;
+
+	cpufreq_for_each_valid_entry(pos, policy->freq_table)
+		max_freq = max(max_freq, pos->frequency);
+
+	return max_freq;
+}
+
 static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos;

-- 
2.43.0

