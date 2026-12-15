Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324102;
	b=S11GCylgsuyBbH/2YeJOHwemak80S4MqKaccRnFLh/6K4NT0R/uznnRc3bpAAEd7QUWB
	 PElajBPBM2eRExe3ueDKXzGpAttOD0LFV/5qSvh6lZPMokIR9BhYhdV2R9L7ACA+Lkuu/
	 +ypMw71okKgWv1jIzh+bwi9KMcLDbsgEgMYYvDy1g0B0BITGRR9Tn4imVApOnq3t1pKMO
	 VqH8oo3AosaxgNRAW/zTLQGPrS8+ZiMXq5sNtqZLFNRENMzT4YLqfA312pK0HYYgsS7Fa
	 vn6QVrLztzi5eNXogwjC/lotRhU+Hw6CB95l4weKgS34xbq85k/l2p0rLnQfquJkoKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
	b=EquD4UcsR+PpYw4Iipz3CT+RduAhvUexjbW5P3jPAWLpArSpFaN+u1Pa5sj20LMdStcc
	 /Dc7bf3yE9azP9p0hK4zxoh7i9CdvfL9G8FWthwxwUKpEaSoLhtNsiaasGFkmgQicdmHE
	 vcn69QJ7OcRh0p/pM1xbpyl+AqfBdNECp9VJLZ4ATXZizooJR6advjM2HXvymW6A1sstG
	 fRiudFxhPmZtAfMUihTYP11Y6c85t2pZb6GPCGtf/lLUVRXKNy7C/Cl0f8C0v206296/u
	 3n4iqFoEqFPd2oQCyJtdnnG9xRVbl89oWAelgFAAnvRkFps80ViXkTfuqreju6A9H5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AiPYBLPb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKGx27fd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F9C606A326
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F9C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AiPYBLPb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKGx27fd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nOAJ1749263
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=; b=AiPYBLPbVG13yoa5
	rJFJUKCqA8XhM3NbpBVBE/ov4CM1qMI/EERnjdi5nyr9k6/M+4KVZ55ROtO8t5cE
	mQk26OGsTeVxoHNMef42QdB092eljjWjrrfMElVQG+05ScCoss1dDX7YClttKs8L
	YRYXS3Uo/rQ1e+9R0e1EkUjsWwPdyEGQNx2UV68yaotIFhwVXk+JLpSftapeXTu1
	2ZsT6SqtDXXsJq+g5k9288hNf/+6A3oJ+FkuTBXLYtBq7+htjx7KUHM+rM8DOeHO
	egNWDgs5fnMplDfk1YeoJ9JPcUD+kciNChr+N56MhHBxumb4T8nLDmm8uitIj06z
	4xpTIQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0ej1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso6851545ad.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 00:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324100; x=1797928900; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
        b=hKGx27fdYFJY54LNBuiAHUZy4RWQd9rKDmc/AR0/8KIuFUquWR6xhJeCoj39EUD7XW
         EGLdn2uv9EUu/MMhVXTP8qdeC0gUixEdytrVP40DZwurFeQjUwQFP4KxlxVETAb+oP2v
         Ux4XScOpDdWAyidzOL94q/osGjA0LWRlHyeiyt3cV/Vzjh6wiAuWGG5lrVL+38v8tD2r
         O0KLZCfZB8FRttBfG6uC0J+ZEQDPr0Sy3MAaHl5bqe6C/b8AC5HsxtPB7rPz5K4/74Il
         1B1vI8p157vSCGAkLiMF2NE4R4533/rFU0EHbQUvuz00mIzH8FHSbBvRlrT3dSvibO00
         xtkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324100; x=1797928900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
        b=BfWg1AE/1ZXQUyqEWo4dzy1YpX047lHzPVCptbdGuPWm/yObXlsGSmdB+q/DSWjnGC
         x881Tp9W1ByC7/zy47jPx0DC9+OsyNCrCL9RDO1Eejz+wIo1E7cNA9zgGhJkdG+b4BVJ
         F8lwLi8Kh32+TzrWeNsR9ZU/cnSugm7ZC6FMpBgDsr21HbJb0SQzqVOgFXmR9+ac/VD8
         JeNwHwL16VvdQICSEvbskN7YFiynT3gCcM4z+kQ5ufDUl7orK6miBwkj6JjL2z9sXthC
         Dd1htoEovv0/bvXexdeDTjqk45vX+ellyO+i4T/FvSMAs2qA2Aq7JoCU+iCitAuwXhtp
         1rPw==
X-Forwarded-Encrypted: i=1; AL+hErHY0XsgYijakRV8s2AiZbgXLFCKHqYqs2gP7hcspHOnEyk8TQXSNO7jWgLmeO6BZX4S7XKy33dYNKzMaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHEMCT2mODj+i7rt5EPRHHLmQqEQcDfzGFdonSe38t0H7DbQwij
	cAdB3Ka9FwKMUvtH3WB9wNFcOb1qAGdc6TJdls+NpoVplleQgiaLEPgTUbVdcrAh5sj2h5Hv/Nu
	zgXU7ERgO3LdT2l5/sQpjcjskGCImKwh7nfyiJYwUuI0sZhewcThhdKd98s7uGbP/3Q==
X-Gm-Gg: AZFdTZfrIXECXqszS5oNNVFjncuOWQ3NcCVKi/5F07YQ2/q1FmzZlekkIj9vhvpfBaK
	T9yq+KwaJhS2wQbzO7m0rzqnSnVHuDgfdMkx1pmWtf4IXRRsm6OIjJJKdWFFAQguP5cEK0wGsn1
	RfIdOF+yKD+gQZe015HuHEqraYTEXmugmFKcjvCbJKr1FCWKGQLP/Abq+6K/fuFM5fYmkPjzyQf
	8+Es+zIefdZjChVg7Wgr+L8Ae9U7rXr35gnmP2ZdGYvEJyV2i45YHeJQPEjJXiCMTy6m4y4P3By
	eyUWkxpG0yF2pd6Pc7xVSjIIopUe3oCou5NRUZ2oe5SI+4Qeaz6z0x23qtvpFDR47fx/jiTii1j
	9BT5YO5M/a5ljttKKq2NcFvDBS/Czm4066WfkdZ8XnMwjVwXRBMjvWDtJUhzqhpmB8bsq/WfdC6
	731cmMgTRKqu5ZLcGrjNKjrDtN8tQ7PF0SUXKYkNnYTOvUSfbU7PYnSmUl3gTzHRRG
X-Received: by 2002:a17:902:f54a:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f50416dda7mr15350435ad.0.1797324099906;
        Tue, 15 Dec 2026 00:41:39 -0800 (PST)
X-Received: by 2002:a17:902:f54a:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f50416dda7mr15350215ad.0.1797324099251;
        Tue, 15 Dec 2026 00:41:39 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:38 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:06 +0530
Subject: [PATCH v4 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-3-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0BYND7uGPcvkOCfELQkBLrelGXhkrsmGXgTohIGZYXs=;
 b=4iwF7rnxMOU4QC0E8TGMQmxJ1p0LA9lBl3Og6q/kdSzGOZtApgVdefYnr7g0I7JSMmGfHNXsJ
 i35I/NF8q1LAGcgOvZjxzywkn5GDmv5g9+9z7NXQHx/sLFV2H7wPcQ3
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX4GtSVrHEjwLz
 VBcofbSb+jpvwT18Gxxbo0Er6Wac0TQx7zofiDXj1LwSfOb6b8dr5RKQ6phjR4SKi7CXnAwVMD5
 aUtKyDmaE4K8JL8OJEJ3OL4isKdD5wc=
X-Proofpoint-GUID: b3X6-XRd-22PZB1PgNdeMBcI3d1tCrIh
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20fd45 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXxcX5GK3Txc47
 /CZcxECPdWTiImM4BHWtHz2n2tJmPQ7JKb9r6Z0XHLEy3zE3UPFuNPLaK/5HdxNgvsW6Txj6x77
 yIkVIZqrRi6PUXeLplmbnGLUJNe077DY/6sI+z3LZrypZENiWUePevFGiqngV4ktso9YPjG4RxJ
 3C8czQ9o694sX8VoHWHOqbIXDcfR/Tv8pw3mlJoAoe/kWxBBRIKiNppbaAeyGyUWAM887zpR59L
 1vG4v8tLS2Yp9Rl3E6XcSeYx2orNWs7b+jfv9hcRVKaMIcNW0smKaEvtdsJuPha4i2g3VawZZzu
 seL4BFhsmYKJyByO4XbLOC/Ula0kydJ0wzxAKeTMKbGqYxnc0sZr5xqF+MJ0ZDznzzxJSDyUuR2
 q6ptMnCRmUDzPo6U3MCWQrLtsXNU5X6HZUKXF0m37b/bGEvI5WzJo6/8m81SRmfP072SBdv12Cg
 2qLCP7izmQNSaaBzg9A==
X-Proofpoint-ORIG-GUID: b3X6-XRd-22PZB1PgNdeMBcI3d1tCrIh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

On DT systems, CPU capacities are normalized again once all cpufreq
policies have supplied their frequency references. Policies initialized
before this final normalization have already computed their cpufreq
pressure using the previous CPU capacities. Normalizing the capacities
does not refresh that pressure, so the scheduler can continue to see a
capacity reduction calculated with stale values until policy limits are
updated.

This matters when a policy's maximum frequency is below its frequency
reference, for example when the reference includes boost frequencies but
boost is disabled. The resulting nonzero pressure depends on the CPU
capacity and must be recomputed after normalization.

Update cpufreq pressure for all active CPUs after CPU capacity
normalization so that it reflects the final normalized capacities.

Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c |  7 +++++++
 drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
 include/linux/cpufreq.h      |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index f3f455b656b3..71bcb188805c 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
 	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
 					 CPUFREQ_POLICY_NOTIFIER);
 	free_cpumask_var(cpus_to_visit);
+
+	/*
+	 * The cpufreq pressure of all policies but the last one has been
+	 * computed before topology_normalize_cpu_scale(), so update it now
+	 * that cpu_scale is final.
+	 */
+	cpufreq_refresh_pressure_all();
 }
 
 #else
diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 80c3f6b8c3c9..0fd94b0ec79c 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2685,6 +2685,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
 		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
 }
 
+/**
+ * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
+ *
+ * To be called when arch_scale_cpu_capacity() has changed while the limits of
+ * the policies have not.
+ */
+void cpufreq_refresh_pressure_all(void)
+{
+	unsigned int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
+			cpufreq_cpu_get(cpu);
+
+		if (!policy)
+			continue;
+
+		guard(cpufreq_policy_write)(policy);
+
+		if (!policy_is_inactive(policy))
+			cpufreq_update_pressure(policy);
+	}
+}
+
 /**
  * cpufreq_set_policy - Modify cpufreq policy parameters.
  * @policy: Policy object to modify.
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 061a5bfeec54..0a115a20a4bb 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -257,6 +257,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
 void refresh_frequency_limits(struct cpufreq_policy *policy);
 void cpufreq_update_policy(unsigned int cpu);
 void cpufreq_update_limits(unsigned int cpu);
+void cpufreq_refresh_pressure_all(void);
 bool have_governor_per_policy(void);
 bool cpufreq_supports_freq_invariance(void);
 struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);

-- 
2.43.0

