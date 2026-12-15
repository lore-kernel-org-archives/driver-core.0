Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324091;
	b=iR5YdT2s4itXJfYnROHq3nvwNLYgY6bPQGQoL5q1/movD7FrIpxR1jZoUDXBxRPNqOlp
	 FftjVkaQMW3zAxrQ/h1AymiOIH0XX6FLtYgznNY0sKU97Gdd3vQaakQzyrTvkdU09Iyxh
	 d9S0vtuNmAewdOxm9Mq0laS8uIPY1vSnxvBeVJTClYOXG7y1XLGTrjI9pTaGSv5zjdivc
	 lu43XWT0zwPpmVc948EFlf9BGTeAwDUutIGJqY7yVUA5FeX189jFhnqtNzWhWvC3EnbDJ
	 DNpg6rV1KnWca1LxxDBzXVugSLHO0FU2n6iWmRzwnAKMozZQ6V2vNX8or0MM8QWqe3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
	b=nmaUz4lMrSEveTx+DsB6e7qw/TsaY4mRV63hFwuui87nwJuaMBCYTaVYcdP4/xJA0gWe
	 j8rY4s0waBOm1dDFbM1R36rnm7smg2SWO3lJZ7p0q30Q3Io1CZf2YfMuk6LeKFk7oZV3Z
	 Ll/uwIQTcKIxhDu+j328oYy7n43LwI0Sl4AmKAU0OD9ArWIw91VZSPh6Vps0LmTw2MqQB
	 sd3yfRJNseHNVFrlWMIbZCOkwPgzGsUp+PadqCycfIUvIabwJuy8dN0UFh1QtUlhQoH/o
	 7M/oxmaXKJ4Em+1MSdZC/AEgEYg+5hXQxg9POORxsSaMqbUCGZ1bYY9sEOFWgXXEXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cn2F+Uj/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QdULZBU9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56572606A339
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56572606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cn2F+Uj/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QdULZBU9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Gewn726361
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=; b=cn2F+Uj/hIPBWW6X
	cfuIQVheh76hZhY8d8wi9IhAxQAUIgubEXXsz7ba5gf0p1SCbJ+4wIhXCPHhH19Q
	Vt5u2OHv9ML/+ES51jGD5Y4ZTCxYLevPn0ty6RLhDT/+6ZKmh4ORyCil02g2kvJc
	E3u1zY+wB4QsDxRjABj5vfIJCrIzcxrkjq3njqBvtttd6uNVQhMGscDMP+ksI+JU
	NvhmQ/PpBMOwrrAA6KButeUwKSYRVjexzJfTcfaTMj4VOZHymANBW2NF4GEvwIpD
	D7SY1Zh/Cxzq5NO3WnQYJ0yj7scBQPdEkpHvLn4DrXs10DqOmIZVQ7suEjeA2HZT
	42NGZQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsn7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 08:41:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so7680825ad.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 00:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324089; x=1797928889; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
        b=QdULZBU9trwZ6mysKFTszOrvJYri137118iFfh8peasgs9YI6Q3feuQS3s1d4JmeoH
         92FtOMa0J5G54hAaGNjN0j8KLE8995j810+mWaoecWK6kMjQKAhnhpWlgvh2rKxdd0tl
         MRNikkwxPmo9HUZ4DMiUJw+byHxpl1fTQthxmlLRXWeT7QFGIu9CSknpEc3hbekKycwO
         qvP/FMjCbNQwdgZhifRexuiLtHTi88nwUqgYbaDZUm9z/oxLIpR3CRBrUQEjEUjIob7q
         AStF4E1u6+t3+q6v7q+MlSNUVNEwTABN8P+y1iOcBa7qAiqizvVnHIPuq655kVUoz/RK
         W6sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324089; x=1797928889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
        b=TEhDQ/0E6lWkLGOV8K6Qmi4r01zm8y3qKg8DYJ5CT2W+HmG5CJu7X9zr+GhL+OlfKD
         CYtgTFebRzI5ihEHKAWMFZmZkqnaO8FcpVyJCcGzegIOET5SpfXr14hAkF6VigDA3q8D
         cnJLnjlAn8O17SYmo9UFiFre7raNs/bHRMlQggf8jmVoU/w4TXbjpF22VNQDo2PBEVTn
         tDv35Cfp7X8E+645zgGRs4XGypS8HQB8g26AapSHcR1s0v6neov0rRSpze+e49RMyJ2a
         /lsX7pWFWqeqC2RjAa/h2UMdy/7Isp0LuWlVXhRD2CPFRvFhigVQ2G2k1jWCtBBcpHOJ
         XajQ==
X-Forwarded-Encrypted: i=1; AL+hErE+I7HWebJWxFq5dB0qyn0C2AiTRdENgEP/urQGWVNPbMFWRV0BVk8XMAuD1PyGKQl0hArPMJyYeiRT3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEdNGx35svXGpRNftWmXl7yfVdXFmH80ISRDnkPM27rvESV3Sr
	rSNzFFOUEjnskjq61jQyW1R8rQmCuA95MObBiY0/Tn6EbtFzHNEYI+5AMtRWU6VaEbMSDgz+FOS
	A84cdFGcyr8Xf5iMnUDoIcj0DYCIHpW5/nwc1Yz6KsUXp1cxGB6rxUXho0NF2qxLCkA==
X-Gm-Gg: AZFdTZe4FMUag1uePxDkBXv/BlRkcakzEI0+6xoCSHPHsO71oCm9os0szKPU23n4QtQ
	q3TtfgSZs5skV97GAx3kYRtyAYdDEbwsreXb7+AsjhLeLBJkHAkk2TrYGqB5xTSAB4ewHsFtROq
	P/yJD+ySftAS8/kKBHIoKn9ogj4Z5J/Ap/Dr4BffFHROWhp+nn/yWBG+qTO/sJH21iarVLWZnsT
	Iohi/9PMRfNGwulxtxeQc9A35N6G47aYP8v5RAuZszSJ+LEGIBvlwedGPWc3tjK0z6ijTK6iaeW
	HzGMfe6iC+Ykfcr64XT47/2PhRN7W9u5WXJW0Fhmp2Jd0jtAGtBEEytrJiFrUxnrTqKD+Py7kwr
	AIpKcmmudzh104qcwBjhsckD38pz33DHOphZqqa3fJzbe3j/XRSIYUnG4ifBcQljPlj31WdlGA6
	+yMuhtMhpn98Z2poY7NTeWBgDVUTKWBlBqUOh5kqF2ylbF44GX7c9ceiHtE2DdxhDW
X-Received: by 2002:a17:903:1ac3:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f5041968cemr10201405ad.42.1797324089017;
        Tue, 15 Dec 2026 00:41:29 -0800 (PST)
X-Received: by 2002:a17:903:1ac3:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f5041968cemr10201195ad.42.1797324088440;
        Tue, 15 Dec 2026 00:41:28 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:28 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:04 +0530
Subject: [PATCH v4 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=4703;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=dAfrOzAopkz2USbKFPsq1jIcGEY27FHE7oqAgt0vN2I=;
 b=WW9gf+6kWxapZh9UPpqnLIRlEXGfnBSeNloZsQa0X1/1rRtIvP0RdGPgKBUq6Zg88JHcOUiwR
 Ho9TLX/ne0GAP43OGwNL5x1qyZH3lGSBIJ/QdE2BTUxxcH8nruEDPih
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX2K+fn0LQJdbe
 L1prJyRJ8qM7iq1naM90LcIu+9fiBxnLzTU9QP1SFnB3rE7Fip4mWkMfYx1TXOxWiH/k/BFX/iG
 n9IemMKWFDGJsBbRdrW2fxzZiqPQipKhawDV9SoObII89mGiUrKPoklz7QUAoxMtfq2DKsVIKaf
 fitF4QzsGAEaLpF9H4xqqfvqmQEBFBfdX3oNYCvRmVulQ9i4UyWVqUoikXYkVo33oq1M8LGFiSx
 zzzypUaySms+JTFXLC8hVQtuBU5WBnxFGTwr8pgDNLJGejLXnFytTmAaFzoYmMerVEzsVzmJg0e
 3ggVX2ENjIced2AjfSwgHi1vgCGNDc0K7O5Rkvju3R76+wSTz/V5mUcHYiZDX6q0mTvYF4Ooo8s
 5onUhFHMBO/87VqV6tchPXva4bXAprozbTSQ0TE2JFjAQNRuWZskK3DBEmPegTeRpubOLpXywDa
 RNuxvn90TQnWjPUOWZg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20fd3a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=2yvpktbjYSEXaF6n4vkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: JHEN7wuxdTVbeR48VZukdmUJNLgRHN4a
X-Proofpoint-GUID: JHEN7wuxdTVbeR48VZukdmUJNLgRHN4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX6lq8Kf+vWqs2
 Lq7j98amQzKCIwqvcfNH6eG+2PvsJTBbaft5dbL38XdmXtYszdwcWx9C70Qj/F4rpRby5Z6htmx
 PQ0dMHKqGFG6jnolyc4MFeNSiYUXygQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") introduced a guard for cpuinfo max updates to only
increase, to preserve driver-set values above the freq table maximum.
Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
init") dropped the 'policy->max = max_freq' assignment from
cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
path for cpuinfo max and consequently policy max to be updated, causing
both values to be stuck at boost frequency even when boost is disabled.

Cache the highest non-boost and boost frequencies after each successful
frequency table validation, before QoS initialization for new policies.
Refresh the cached limits when an existing policy is reinitialized.
Use these cached limits to update the boost QoS request when boost is
toggled, allowing the policy maximum to return to the non-boost limit.
Keep the driver-provided cpuinfo.max_freq for tables without boost entries
and retain the boosted limit for tables containing only boost entries.

Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/cpufreq/cpufreq.c    | 14 +++++++++++++-
 drivers/cpufreq/freq_table.c | 20 ++++++++++++++++++++
 include/linux/cpufreq.h      |  4 ++++
 3 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..80c3f6b8c3c9 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
 
 static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 {
+	unsigned int max_freq;
 	int ret;
 
 	lockdep_assert_held_write(&policy->rwsem);
@@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 		return ret;
 	}
 
-	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
+	max_freq = policy->cpuinfo.max_freq;
+
+	if (policy->cpuinfo.max_boost_freq) {
+		max_freq = max(policy->cpuinfo.max_base_freq,
+			       policy->cpuinfo.max_boost_freq);
+		if (!enable && policy->cpuinfo.max_base_freq)
+			max_freq = policy->cpuinfo.max_base_freq;
+	}
+
+	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
 	if (ret < 0) {
 		policy->boost_enabled = !policy->boost_enabled;
 		cpufreq_driver->set_boost(policy, policy->boost_enabled);
@@ -1458,6 +1468,8 @@ static int cpufreq_policy_online(struct cpufreq_policy *policy,
 		if (ret)
 			goto out_offline_policy;
 
+		cpufreq_frequency_table_init_limits(policy);
+
 		if (new_policy) {
 			ret = cpufreq_policy_init_qos(policy);
 			if (ret < 0)
diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..dcbe55f62627 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,6 +28,26 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
 	return false;
 }
 
+/* Cache table limits independently of the current boost state. */
+void cpufreq_frequency_table_init_limits(struct cpufreq_policy *policy)
+{
+	struct cpufreq_frequency_table *pos;
+	unsigned int max_base_freq = 0, max_boost_freq = 0;
+
+	if (!policy->freq_table)
+		return;
+
+	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
+		if (pos->flags & CPUFREQ_BOOST_FREQ)
+			max_boost_freq = max(max_boost_freq, pos->frequency);
+		else
+			max_base_freq = max(max_base_freq, pos->frequency);
+	}
+
+	policy->cpuinfo.max_base_freq = max_base_freq;
+	policy->cpuinfo.max_boost_freq = max_boost_freq;
+}
+
 int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..061a5bfeec54 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -45,6 +45,9 @@ enum cpufreq_table_sorting {
 struct cpufreq_cpuinfo {
 	unsigned int		max_freq;
 	unsigned int		min_freq;
+	/* Highest non-boost and boost frequencies in the table, respectively. */
+	unsigned int		max_base_freq;
+	unsigned int		max_boost_freq;
 
 	/* in 10^(-9) s = nanoseconds */
 	unsigned int		transition_latency;
@@ -796,6 +799,7 @@ struct cpufreq_frequency_table {
 
 
 int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+void cpufreq_frequency_table_init_limits(struct cpufreq_policy *policy);
 
 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
 

-- 
2.43.0

