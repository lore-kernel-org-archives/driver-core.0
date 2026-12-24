Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103028;
	b=0X8wrnFZKfSIp2A3TbZBflFp4nTn2jiEiinqwxeW1CZXy2JvRsVwkoLhlJVnWIsBLjT7
	 DPO0owuBLT7sEIVvrNsy+JnFcCU8YxyqZcri9a1ygq2Bd0LHf3ZktZSP2e6I6ToJj+OQk
	 MDWXmt6kmRqxs3fMFWWzBaRZnM90HmQokqSFz2G5oDoEi8sC1cgsCw8JsengCY5cLAOYP
	 lEsNNgBviVqRY1FnBqWY0O15ehvkfFoMte/BbbVxWBkCPW+vgeoJ5aLJVVxvj5QrFJjI6
	 Gzpc6s3sKJzsKgnVeWolcTxxsTyvsGRfovD+dE4J2OpzhUSrUZWJyPoMIG6p8QdiV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
	b=RJOMj8FFkMzC8aIs7Fbrj/oa2iMixt7/Xru8k8OZCM5pxNb5jfqzFgwLWYkdr19PJv3K
	 RkKuWGFGhz/Mieww7WQob+JoKcXp6bPZ7ACPlZcyMMuaCPh+YZBBGC6somUi4/QZahoyF
	 NmEjYp3RwFrEpeKZcolAMNT5k7pz/NnszCDvGwh6kT8KmtJ7OrmcyN8aw6VvQJLod7Mf6
	 uUkLsc0YVAFpazn5/K2YX4LIR4dbIcylL3yh26f2XzcBIu9VR3HdYvVID1AU2sD9WRyV6
	 8VF/GWnDnM2WgQuvSdudX3EkODPE6U7yOHf5xXVsIBN56NgF6TQqfMa5a3ng1TY3/RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThleU9xH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIEzf3dq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE3E606A322
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE3E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThleU9xH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIEzf3dq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93kVN754290
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=; b=ThleU9xHHbBKeCVf
	qM7s9MR5gPC3s9mttNLJEFJaK5lRoyScywv9lFp6LTGfN7dPKKicbmcjdWzVQ7Bv
	ABGJlivxAy8mNgbUUACE7UE8EAfm3lS3n6M2QZYJcU7q+vmD7mzYnr/HtLSvWeT8
	U9EmX6XiJtKRgVBAJl75ActWhh8SyIltyCNZ5qPND1S4XjwDKnm7e/uiF28hc7Lv
	2/PfbwSjS2EytQLCdZve/kGSUxrLvNLBSi1HDgjQ+XW55mi2JTTiF0WAVwL0dv+K
	mtMezgQ4z1X3aQN2NzYs2UZ+u0GonFB6RBx3V8xTglEjIZWqBXezG0bRzHPDKkQx
	yGzkAA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxc00y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so8293437eec.1
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 01:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103023; x=1798707823; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=VIEzf3dqKlHJV7y/8KXMWm3g71cOMhccb0bDwjppl/De/Nt8Buog88RdoXpSCSxw7F
         c1pni8UUjMv+ZvimfbFxosoybi+tJW7zr+93fxonnnFFUtbWn2vsx2hhnnQtXWAQ0XXt
         bxu+kLPZUz3nHdneUOYP6PjnqScPEcDOCp90OCRTCRglO40SgL9bih4kZe8HKBB3vy9b
         l/qS8yVUfKT5+/LuJj/eXHdugGH9782OzbnJoYNZdX6aPPnySZ/O3LlISPohGk9t1S1Y
         WIL479faKeqO23ek4gJY6ZRVkOZ4wGuAmKw1acRvm0OXwB2AJaz/NSwwhodLINNRp02o
         VqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103023; x=1798707823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=fkzP7bqgWIScgOBQC2iO4LK7QLWKT96Os9HvRAuK9SdnaddZjEbBAbcj1PU6WOIlfy
         GlN8uUVLmuvFD1tqz37oivzM10IN1z1fdbktga7BPiQV1Wzs3DD+K/6uBfnNTbhOUSWg
         OYkKyhYivlIC+WY7OGBSRAU7fCbsNb8CThfZnDFhQsXZSMG6PEkuQNnStflQs93r3R4O
         OOZ6ZH1SbJNU63Z7iNWqPeKMW/A26s3EBr+JSYrEhuKSPgNSVA+VikcVCOsofQS5dAIk
         Q24p+iyhTZw4GZ58NuctRsbFn+XkM2TjqiCHheqBNjuZSkMEGEM8Ql8MOV2GzB8M6v00
         F/Nw==
X-Forwarded-Encrypted: i=1; AL+hErEpJBRYw77gCSVI0E0v6QMxp8TvlvRQE+CRiApm9RsmBzCYzw1A79fceTHWlfoITloT6lH/VAUDOoafqg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlmXfPzLRhjAB6JfKJ8UdUPChOxTdqaNokC7FiSQXnObzLscmB
	d+7N2WQwFEFr+UHCx92O/u5Q7hMYn9dzoxlap1FOGbRWx/xckwRtFSCTsPDwAtaTSquKKmXnBm/
	M3O55LjFgNkGL9t66F06M1RjLZ358Zc3G247o65Zqv2AArntRa4XwVlEohil8Qp//mw==
X-Gm-Gg: AZFdTZeBjUn0bbrfVeKqCok/+YM4PCOVuJJ8Qg5Ea4oqpNYU9Ht0BjxwhlaH2CD4q1z
	kEXR16nu5/JH15g0MR9ess6U5aGW8DUILZFC+Dd2CrAZLC/Wem/9ZQqI0vjnJMOGJKCsDcnqydk
	S+ygxvQP6R9d6Vyk06a/lreMdPjVkMGvyVgRLWk9tr9Jw5jfUDDctFlE1ISbrbAQQAZ9MGpylfP
	5vPsV09WNQCRfkQEznP6/prgpeoFXnjEBBiSb6+A7EfVcf3hGqh4wEh8m3PundRjkRjBzW6lTn8
	S+PjCj3B9A5PP/yq4htRPUIYJJkJcKIX+aEswdxwH21fkXdIYacdJji5T72ct9iuAYm0QmSM6rd
	ApkHjJsau7k2n/+uTcfHcmKoBncAbvb6yL+Ruy9kqfHXEflXqkq2UCnQZ6ejPd9bgAbDvhGVSnL
	gOMQxDB65rL4T+Qt+3ertnSo4IoMQo68dZvIFns9wHcrnH8C6cS1rNoiqD0qtTjBME4CTTL3MDO
	QA=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr7517998c88.9.1798103022623;
        Thu, 24 Dec 2026 01:03:42 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr7517965c88.9.1798103022134;
        Thu, 24 Dec 2026 01:03:42 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:41 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:07 +0530
Subject: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with highest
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=2377;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=UQRyJnTmR2xKD+veZQt0G7dgLVfpRjRN8g5mD9AvK3Y=;
 b=YvT54fFQ0f7WlNl3/U1gKc4JNNbZ3kA8LEoOlqKUjcu+EmjXSKc+Ycj7CLxquI99MDcw8dZRs
 6TXnUO1l6nSAXP5oz8vveYNCLBkKQflzx2qOvWxvOkvhKL1qS7gCN9i
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: utR-v5eAA9c2tPX7MK-TJe9iTW4Y5NKY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX4sB243l9/iCY
 GRIEqVu7pQOkFJ6mokNi0v+UiPExQzMHPQ8onOVoGda6RDbFLSwSnOgViZLxqMqr2a1E2E4x4nL
 KNMHmEZuoONa5j3D5dOFUxftAkURlyY=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cdff2 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=TcNSCKXCNKdZ_9qoEdwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: utR-v5eAA9c2tPX7MK-TJe9iTW4Y5NKY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX+p4Gf3ZCGxeG
 b+NnJBZWB9ftLE+OjJxPmfdJQFJvL2/NnBm640U/ZkSp1vHdoRU58DrOuWEJo81ggwWYNmaI8EV
 mLSd19zWiqeD7wdZkPNrHz2v2k5v5maDlO/jv3UdXYJI3RCYRtLHQdPvRFtkbusZ/iJQW0Tz5m4
 x96ygOsEouUJQxjWB49aAxF8dTStJE49fnPL3CLeK6haSdBee4RmyWBVBadcr+iC1n65d8h+k2O
 BWpSK9GdRM6BfRAnjeMf4o3IGmvnZAGzyd+aQq2SthmMPZIO0vm+Q+CxV61e3YW11PDuX4fkQkV
 klir6MtXWsGD3e1u8kXZTwat8qz3UjSjScV41hfGWHWsuGAZkh8kaypn2WL5eCoXYDMU3pZJARJ
 Ky4QDLk6J/SLSBD7K5MssNXCBkyEiz+oIo1tUVVsUPXI76C+ozJAt1OssLd5bRASC2nvlXA3Tg0
 VXPWqHOLSZtzPkqlr+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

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

