Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103031;
	b=nYzkoLhE6FyB/jl6wuRISaWXry8kqRxlaXCSTSS2aNSD702f/LEDy+N03Xw3ioQgiE/0
	 1DFsXcxsaLfj/Lb6kuPY5nhg5XkSWHwmDIqJt3F/UTOIUKeGm8xHkWspPmX+D9JxM4XQg
	 lPcESviqAVTyKEKDsqh5Yg3aBPKpOcpSMIgToN5VsZfncv79ciEGBa+QnJn4IRdJqgXWm
	 1WO1DXwQyNCx6yTXQ9lqu69LweBOmvbw+zRbNy73+doaScwwkYF6akfKW0+GyKHRwCmTe
	 N/LUjJiV7GjKB+lYxHvf6gAnb/Z8SacloBK451ECTD2NkNDiH4fQemJQNHiy3xzB01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
	b=5Zc+cYk7RewU8GONmC64BPRdzz2u4DLcYwmoMsuPE8fdXepu6FOS6uZmLX9QrjYbGZ9b
	 Y7KXykUyYP8ikp6A3yrtfB0/Jx40VHy8mEH0RPx6+iF2AiYUGq7QnyURCNtGBz/hIT6wI
	 MCeohtVlYPHbm0sBlIslFE/zZ48E277AIpcShbFMEtkKha16QaAJMi1229WQYt6yOPm8M
	 Q+7BD6+ekAdpF1iAJ6/cC5JJKV3E1rCVdVzot++gMM4Nd6Vy9gdhZjR75cUcK/Ap9MJT0
	 1ZOAw76tD7kVydNL3ASC8qtrhEV9sdk8BPn+w2P1N5d3YRymzI4CyrUkJ6Xfyzq3O5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlcjdsiQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JqJK7TA0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B49606A326
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B49606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlcjdsiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JqJK7TA0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93OES1222222
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=; b=VlcjdsiQvYZi65am
	YnU3Jge+xfbSSuxvdlWATOaGL0DGX0p6WX7Y00YJgW4WJups01xX6/dm94afnKPc
	KpCkCS1arMSDGpxWdLP0vUn8WQ5ZZIdGbtpJihNPUfCHVp5N354bxj6QMvnQ92fU
	cb0o6sHH7FFmambKYQxtWX+OZDE1qUryzhxDRow4h1164FkpAzw9b088lKK4HS2t
	u8iDzqo00SLI433HueufTj9uK78B3T4RsWJrahLSP7x58X+9ZbKl1375y27QZX/p
	j7GJP5RUGxVaDXwD2eZZNo7HTzlHc0TzLawmYmsGpbGcQSt015XpYRU21vv8qj8R
	Nv6pOg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk0eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:49 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1d1abd4ed63so7239c88.1
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 01:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103029; x=1798707829; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=JqJK7TA04Siwwr5DTPPVkRvYUY+fwNrpp1X+Ksg4mJ5PE5Pope+1EmIm7ziPtUJ7RH
         GEyiJ2ZlGVU+fLQk/0ErHZdeX39VbbpQ7s2Hj11GxpcIJ44dVItDALHXow0tXWQNRc69
         vXG4rM8REl3NNfSaiR/2+4X758WQZ9d+Bnryq+8FzRUSKS77oYayrd6D/9P7HlzqLtSQ
         x2hCRVYi5o//QwGePtPBfNnZhSANydtLlSTIzQ1vRGdTtz4rbneif9KzIiiR1ZMNgqKp
         cZGLTACv8GJQXBE/MGu3au8ISNQSOieNRI9pvzDKfTsuswZ54ZVUQStF541jhl4CY07M
         cfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103029; x=1798707829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=kdeJ6g9uTD71mfsGO5CdGcG0huWlOwlLatHXf9EN/jP/KhSxTtUcI2sFVQ9W+MixZm
         YkiSmsRtp9cmvDd1bzti5Jj9absPcl9x9WU8StR/9JGK06SdcfRJoTG/TfPqPtq8iFGX
         XdISUU0kCm8BKHGDm2Rg4uFZFBZp4plG5NN0meTUwrIOsTL9uHnTTmanBdswKXauoR4s
         BDTvPFdXoeRmNdIpZIWn8B1iNSOJwYnSvaf4btX7fsc8NjfX8MDEpaWDAxxNir7qGgu/
         EP/5GU4yS077is+YpIUV3wulKn7ceVEdH1Caozj4OUH+yeCwwzzXVq71n7e2XPX0wCXS
         5IMQ==
X-Forwarded-Encrypted: i=1; AL+hErEY+qNVey7f83/RPMAu5cAr04Gxl24eMG0I+ARqdSjuV460QGXMDkvy3Q8WOHL1heP8tYZYdtdNwQzzjg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFl0tXAcMyhfeW5bOMMrFsEaHdvLL7/719P326J9rZxk5JyVg87
	YTAKK8Y4Ia+V8Tuj/jxyhIAJbzwzCoLBe/vAr+/7c/m2cbuvAccQ+o4/EqrmZZimaSpg8UVciaZ
	wEUvHyIWX59OTwd4OUM8rBbklbP78M29xM9VDO/93QjgPjTYSzsvkuQPZe4IP9aBOAw==
X-Gm-Gg: AZFdTZc7KLPiDDXdePOAyfmM34UaDcSJWd2Duu19kZ7Jtj/wD/kEcdvWjoz4KQLNsks
	LD9eFSVwAOZdZoWyNH1/OlT0yPIN8FJP83WbT/o70Ml+UBHdnm0qR6tf0T6sAJONRd+2VONPIwu
	ZmsnXLGxYV6TGfB/nxx3aX8NPuAP74SEpsmtU5xkWn2jQuMbBrkQXhb/qetSU6Kt+Vs2WyrEcY0
	DQ09/MojQrEufuj0+NS2sOIUrkXUQL7izA26J1LeGG3IvCnnfxcqXSv1v9mc40viHw94zgYQrSZ
	FEMFMEf6vCqz2sXcsp34U/vGuwJfjqHFOxlJt+iKOCtNAIAc30mWv8JrWWQBGjFARijLcsi55xl
	IgTJlTV7Pm/NLgstR8kMIlLY6ctlSPbTxlCdafjAavl3x4KpJRcv+JKrbb7D5aFGXEzKYdcuoNc
	xrcDWwKpPu98c3EHXN9ot2pgGLnbMXGy15vtmVHCGCPGwz51HUP32SOQjSJJY1RrV3Hsikc3aUS
	GQ=
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7025187c88.1.1798103029086;
        Thu, 24 Dec 2026 01:03:49 -0800 (PST)
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7025164c88.1.1798103028544;
        Thu, 24 Dec 2026 01:03:48 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:48 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:08 +0530
Subject: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0zCz3E2Q1WXoZNNUGjUt5loUyJ9TwKPCZlT4c3Nzo8Q=;
 b=FaExqI1SFM62x0r2CJyIL6t/YRhVl59tdnmrRxR+v9Ml7ddGoK55G82Tsa7SSd7ilUrgsXdRO
 /fykLZmntuGD/ytTQdsbiqnTBCXvrdSwk62gZ3B8NkTBUG1Oof8m+/1
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: bDvI9gmZ1mzerwDKtPJbdpO-fHyuMq-9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX9JWcxPisDMGS
 DLnOiDSmjyzRsD1KHF5xlnzdQCBzd7C/XmdSyFS538x9zK8IKssz9eUaJ0EgAhiL9rLsyw3K1i3
 lJQk1hwiD8g09YezUxg1B5M0dhGsJnTmle3DfV2ddYi14boMbs6ECp+S7GfBdpLQ9qCWrP23yNr
 MpR1CPyHffTRxmtNVmKZbejkiIGm3GrUllLvBXORXBWWZuVKZQMDRbsVuE+B8QV1KfIV4V+0ygA
 tfWM/huIpcz7IUZv7Df1IfmCdsvrKf6KVMTQYTk7S3MaeR6QnvIfPQcq/+0QK4kAtqn7I++aCgT
 tJ7eZ3UH1FAldiljAJ7CKJRX0I5LnkhMbX/YzWD0lAYCMsP38e6411kfo18J7Bh30Wu5sB2DzOh
 ANPF541frx9IOM+FFKb6nVee3eZ9t60r0zwERtVUZARHrJ3BPCVYG8hY+DLYc/gxxd0Rep5PoCX
 sve+/MSJ4t/uyrK85hA==
X-Proofpoint-ORIG-GUID: bDvI9gmZ1mzerwDKtPJbdpO-fHyuMq-9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXzGxvsHpRdJaZ
 BFiHQcKVbjTb/MsH7Y7RgEPC53SeWeVkR+Ed53ySDdIUbJ2jF9wjT/OMHDCs4jqjjOSNqMI99l0
 KiPn5HeH8byMFkIjTmSxP7Z7cE7tzJA=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cdff5 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240035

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

