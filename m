Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597574;
	b=0QIBVviyYBjLCxV/D/XZiipj1ZK8eL0RqmmNVYiMNwDDgOqJKRNAtPErhjyvYdXNnzR9
	 bBNpZKkQsoL/bD7SyQZs7UdZ/ljg4LAgquOpQusEVg2Q25FfL4xlioipLNFmospBafIMa
	 RgL2eOIwGJLNFPWQk5I59UhwGHbXyUiG+9hHG28VFQGcGZn1Ht+rE420K8RDDZRzlb/U8
	 bAXxv0klv6Ifme45f6TFSI3gyzXERzelD7Br/89UUyvtQ9sTzf4JDGLfVWAOkveuQEZn2
	 A6vxssShYqhFHxH6l7+OOxC5oUth2xApa17KgX1RRuXjMigPdI4Ek4g56MK2gE5beUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
	b=ruY4PI42ly4dqsQpDYIVDTybmO8/w5QFv0eFobRTfWJ2pD93VRsgL0Of2hFX9VsHlyq6
	 kYUfMOsEC3l0+7+86GQSsR5QFiql4WOlwQlmJgMbM715fh0ge3L1zrL0+pWR3AmR4g/VY
	 bttImsHQ/isP0w+t68VCTXv5wsopw+lTPif+6Osp4hLHR0za19kwzVTft0CYd49cyk/QC
	 S36TcXVkbyUU8rtLZHrR5Mvioa8TRECvb7EjtvCmaTl9ayIj3qYSC4GVwqjAgF1Lfl34E
	 21JpuSA16+J0GfJWjF9BT65zR+PHKW0vpwAS8K01T53iaYrgR8T6UCVfvidydbMb4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nY3O8aU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQUgN7OH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B826606A691
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B826606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nY3O8aU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQUgN7OH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftcV2436784
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=; b=nY3O8aU9Fib0Zode
	O2IP4LJOnnfx3cYwfm6h/SFRYQXQ9AVB1XpvfeZRnuvt4TX22g7p7BYfhBauvHqk
	WA0jnDw9717oEE9ui0/QcqjPPHBhrhJTPr8TMouy6MKDCZ+HQwMiNNn+mfmeELiQ
	/AqkbMAp7ze4XIyxG5dAIWyJMXr9UoyFAyDG9J5OHusbBhNgwvZaRSJpca2/xMe2
	UrzH5H8ctJTjA1pf6gP5PEbBaaHW+He53mVoNJ5HCs+GS0+I76wAW5Uas7siPGta
	fUO5bb/79IW5Wy/Z67BrqWNg4KV21ptp4XW2YebdN63bVIzyWeCc+qzR5ikBR588
	JYExDw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2n34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f531930252so26484015ad.2
        for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 04:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597567; x=1798202367; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=VQUgN7OH2JbRdGw4QNYzZ2Y9dXSuVXxuXRWaoWrbeEJVMD74fmvKtahSKBuVmbRq/2
         BgoljbrVvPyWp/QSEdDPUfdKrPTcR1nZuK9NZDhSuckvhNvA9ueJXJaSqSOQv9PnFAIR
         PRwwtu4Q4wcEFCnMcXmKRn6ofOO3BqKvE/DxfgA1bSe2oAUULIYeDvJXHH5RnZMJFhHl
         clkNzbnHWFHvxEYK6QfKKwupHmwd6lc8zf/tEAOuLAQcejxegLWKV3xUaVB4i170Qkto
         9ut2sy7A7ZVJNJ72i24XRIuyMtBNZQrzPkwQGHDGLHNpcim5p87MAuHpLbSdRocdY5s6
         S8aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597567; x=1798202367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=OOSlo5i3Aiw5O1e/fERd+LE1Jl0LtyACVtzG13YVx2ecQJst47qUgK4wtGkPFHb5Nc
         JEW+E/FekSZmOWKDGwl1qOu2dxdCSKFotghb86s/lbvbanx/hW8xqIO920cs3jF/NPmc
         /gZHHYQBdolStieLz+VG41uf5u2D4S3gLW/bHIvarm2HsJhx2yMF8tS7atCzW3hHD/2i
         fjnTpBagxy0qbHx5Vc35fxNwNDv/Au+dMk2ctlIo7R8mxejzHixQNDApYf3GUZGpA6F4
         lm2+rXqxYW5yTjKv5lZARQyHV283c3hHO92pbjhQ9S5UtwVpAvNu1A67auD6gNfoGaTJ
         TFdw==
X-Forwarded-Encrypted: i=1; AL+hErGon2mUdr+/qvj1VhEJLYNyKVv1j1y7aewxkjNYRLFr+N9dC+n/DI0Fm3VtedgHMnj2jFLRwqjqRjnz1Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmY5+on2Wk1UK2VQ79VDuPsdWj0xQwnYLEbZhoBJMHAilG6K1y
	oeHhcjDdj9lbQMPb1acKYEB+MUjLG6Jp7tA3B4beg4o4V7oH2A+p76Qm1BgFYXUk2FKIPpOx9xX
	ApRmfF3Y9QxrlQrTtZ+9TpP+F3RgAe9JepkppjGLBZX/Xb6XkZYVCHrMkHwqxVaw5my1AbkHLZg
	==
X-Gm-Gg: AZFdTZdU6dRnSJbltMMmwIDsAB5HFi5OtTlfjOnh3FKBBNJSL500vU3O8zAgrLqScFt
	lgHP5wYh2ajyv1hI4ytKpA59wd1Rs76dolgt+RFVihJ1pDmyE2ZnmLQiv0LhuvAi6Lj4b+kElEa
	VN8QOrxqbXr7AoeTDRZVGRZOiEhH4jc7ZwOMZFUDQI6hlF4e1ZIeLY7RvltF9meVMW2XkNrxvX8
	SXHMqQae2wZmwY4e1iA8CzMBuxHP0xZZ4uo3iWkF50XHxFU4TfgOzuTbw7XWWU7s3SiBJ8/XNvA
	wIok0pC5wxxaPh+vk8Pyz+HZyE1PBOL85uS9hjfbbRLmgANwpkDcHI/ahjqNMR3FepTJU6jEDDA
	tQIke4hw2yzzxsDGIw2J4v6yXIppRYMmp1t6xBIZkFIFojP0QtFZEVrZcKJuKx7DlDZgPKn0XTD
	JNIVhYd/PIaW+LIe+cab/MEpl44bE+ha0L1HUESOVSeJdv3pJfkixJoIx1elaqv1bet/oxiQtjO
	ak=
X-Received: by 2002:a17:903:1b66:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f56b51be8amr20984695ad.18.1797597566791;
        Fri, 18 Dec 2026 04:39:26 -0800 (PST)
X-Received: by 2002:a17:903:1b66:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f56b51be8amr20984295ad.18.1797597566300;
        Fri, 18 Dec 2026 04:39:26 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:25 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:50 +0530
Subject: [PATCH v5 3/3] cpufreq: Refresh pressure after CPU capacity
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
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-3-9724fe992c7d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0zCz3E2Q1WXoZNNUGjUt5loUyJ9TwKPCZlT4c3Nzo8Q=;
 b=FwhPPkOcZ4saXQJkncc12GssJ7J0g6S9oDWhVIAgcbFb9nCpNPVFQlZDOM30wTwnmJtJa1DVK
 CEeGiJWeUy8DyEQKYq2A6wDFEQuJkJGdm7pBQHIbzMCk6jfBw7FcZZo
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25297f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX4UJ0k/2mEWAr
 dBtAdIMD3pHG0cfdbFh1IfsxG1GTqqlR5rtpRVkS0dEeTQ6zZThBksipUYix5/8eDuYRw5at7Rx
 c4cEQurxyjVxd+8zf1lsUvTl9D9Nw/moWteHzu+NqKVIcYGyqjQO9R/UTUr+rSVZq2kv6cyFg10
 p4NTVPdEUl9zyjl9lNWkHTYe78l8Jerrh+dK/CQ4LeA+RK6MUumDI7ON7yDLxyq5ZjmO3VEoUD1
 Wzf3LUd3hHZ9NJ4ATlt+6nE6iOVx+BE4yp0oZFDVbNJwQJskjV6KFsJbiQ3gUuLcPfgX+Ql+bK2
 UdeG2JUu3Y75T8jSRS6umVDujpVIizuampISj73tQ+LqJpPxZQAc1nnoG2SFuLIo9RT7zMTuOPK
 l9aEdb/o1IAWAMk09NiLEZB1Jm1FntVcywbfzc135IjOqMg3C/m4+2JCw+Tuydj+7cPem6T6h4v
 zoRVWGeGNr4OfI+Y4+A==
X-Proofpoint-ORIG-GUID: dxdudkveInMjQwx-sM-wqYb_NecHNDO2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6JJfh4VjXzOW
 pn4GuxJ+4AgIYeuEglMqg3xtFmnVeNKeeiYwPElnKu0Icnbxfm2uELlVXDMz6bsl7WJWmsYgpI3
 9lvkAR5TbVsR90lMUQc6FmNwU4VE/xk=
X-Proofpoint-GUID: dxdudkveInMjQwx-sM-wqYb_NecHNDO2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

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
index dd5bd1b73c43..d88f00943ebd 100644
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
index 994888e16708..fd565b7b8fef 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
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
index 67629bcab646..62b446daaa3d 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
 void refresh_frequency_limits(struct cpufreq_policy *policy);
 void cpufreq_update_policy(unsigned int cpu);
 void cpufreq_update_limits(unsigned int cpu);
+void cpufreq_refresh_pressure_all(void);
 bool have_governor_per_policy(void);
 bool cpufreq_supports_freq_invariance(void);
 struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);

-- 
2.43.0

