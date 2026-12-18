Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597561;
	b=UKoXnnWSXVDX8QgcbVRIPwzBoYCmSS/N4GP11lFNRRrb2OHw26vhr0DrRtscNEcV/l2h
	 jOHNCPdusm4SUBpIPqVyS3DZ7U6AAnfwLnq7XtSrcsmVcj6t7WBrEVTos7Z7f4K+m2l1N
	 eheoIs73WMCgAz9x8d1QV7qMxCqxeNAE/vTTzJ2O3HXZlYI0dGBACa9ivheJf+PopvQHp
	 ZiEvWwiDfhtvZtTKENNKCkqMFjc2+FtNtxraogfXiIBFtCY9j11WQ3Qbsmo86kyNLX02p
	 xcbTFNGkxHUsrVd2oJXIalRYVoBM1AENpssXm5uQZjUDcdRVvg/oVHjJEOprHdRcpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
	b=gwqZlth/xPTTR7Q2xcks/e1Zbv5UWhafO5erVqbySFlTjI4HxKnUnRJStoVFBknOVUlm
	 WidZm5synCkOYzdHFX25mOQ65SrADlyhdk8+k8b7BunFNVFGDBa/jdNpItar9yCbzB3MX
	 k46xx+k5CNlLhlE/TxW0Q6jY4RmGoUrcBl7LXBy/t8qBxdyhM4l+KAySnOmhTjvwbF/C+
	 6sX5OD75XIPJrqived+Iu65foGlwJ324gyCSxI3VX20JESA2TCdRdSGmKj1lB+sYukw+2
	 Q+LNr8yrHotU8XbPYYha2PEFyuDGIBoxsr9etDH6CNg9hbUS+ANC9U6pHvBV2QSBsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wn9HrP0R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="U6G28L/y";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF7D606A695
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF7D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wn9HrP0R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U6G28L/y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftc22075176
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=; b=Wn9HrP0RJURamw2a
	158qbeLWU05XJ5SQAugFjAZvFEdaTs7BzLRgZLnvtntUKFYr9y7Ptp1UU69AWyxp
	UFYl64Hstvjlnd6ME4ur+SO6Lq376cPGdfFgVgUfhEZ/exaoeS3q5ZsCiBImnLQ5
	MX7Z0y1/LukUKOiRkMu4wNyKyujCLn9ghb7JXVOWvIi+M0mcECnPfm+40tyhpIeN
	xwcBu0Yh4vSZE7shrpUDqiA/y78bNqf37PUZitbFvU8DGNDpBDpyT0sB1dqBBClA
	YkwGaLP0vc8VsnpEt3MY6TQXpmIaCXgOqHT3NbMXC941ek5DVU2NvGbTcgB4Pr0E
	kxySmA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5ac8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 12:39:15 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so2376934a12.1
        for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 04:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597555; x=1798202355; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
        b=U6G28L/yhSX3E4XGoodgbRfcluLzTXC2TFQ38TCS/7jIXBPgrM+W3IzmYXeUQTzyu5
         kx/GMz7vGAhPEI253xP1bxevin+/ow+TLJ+SAE53u4HdhgM2QlpKGNa6Ns07meiRKXE1
         oqOjfeZ45bGwK7cm2bxxXPemLNbuCZKrNqQPugqYWHdBzIBn/EBP62ah5Mn5DtWUiwfU
         658qGCEFClCAr8M2R9GDNqifaAW1uUENjb4C16iniCakDa3oquBfcvU7W79BJPn1e1C1
         YWBXmU2pgvRX8pfebRT0xU0RKye+57RcDAvF2+7QAHLZaPZBMSgzjVYrwoE8mWw7tuAj
         dRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597555; x=1798202355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
        b=KYjRwlGuSMwwLxByEiowcPxVHSIA5t70L8ERZZJbAdr47G6AwKvzh3Jd4fZRjgRyKI
         tZL5z4bD+swyh5dmhSGhDrdSPHzSJBTc4znubGsog0Hj+MKH7v9O2MPPzVAYoowOwAFH
         CjlEhZGLJT791jOf/GbXshEkd8dKxkqedpwuy4dhClskYc2QOGkPzED4TuQ/CqpNAfVy
         AxBYWnzmKZ1nZvO+tlzwjasjHStxiJlfscohiOuZ2Wb7fWhSEiNcHSRT/Vsd/dhpM1vD
         9fgMBnI+RBaQFBh7lS7SHLOOdXI/yTkvoDoBiG8HUO0Nxuu6n9mv3uZR3pJxH0DNK1Ux
         O0vg==
X-Forwarded-Encrypted: i=1; AL+hErFSEkuSC0gWt9DYkb2X2/Bu1/s7DEPmrs/Ytx6oyiFq5C48hY5Oj3yBbN3Z6KZfqXzQo8sYd2f4bP681A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpsBwERtemm+4ouzAjZkQ0TZjisb8FsfwG683ejVRkKijvXlaP
	K/JlzrNCoYTXjyF0Zk0USRQJuwC5SWdWqqMhgeKr6iRDwtoKYQ4iKdJfud28Fk17+cKqb4uKvFH
	HlmCWKDsnsZODVqCTOcSFJsAuvoLsB3+k0yQ4yZSLobwHybwYWNQ4a+0ORRIKfFdnSA==
X-Gm-Gg: AZFdTZfRL5IZ4g5v81kZQd+kT3zB106m6O3QdE4A3J6twQsotbyGKSb4Duatu0MS5GC
	TAr0222KVNtYkJGaYtVozJI48F2qYDf/dZFOM/Euy2QDIFbIoI87uOC8SgP3JhjAoj2odT9/fO7
	S4/HKKcaw9NAez0Y41kFhajw8xcbv0L5Q1H2XtLQpyhLe1nIA3nET3klP8pwPR5WOoYD7AzJuta
	eq8NlvXtIaf9v1uZyF5qOpxfhkHVEQE0m3U9/U1eAGixwqHwajycZbcdxhGDo3Bj5+5VB1P7CHF
	o6X8NDfbl5r153EqZShFMSmaz8FYCxZQZzs9+cxNzUNFEGroqY7rKFzHDlrWRUydoxyBWwkLMHC
	Z5gaKrhQYYU5fg742om0pHyk4+JrCWRPSCzCqhj71WrfRioS0GygPvQAbIaMl46B32emwdUFGuD
	GWT7p43HVZ1jkbmLVOKytmq3UuGwQFQ6bD5vGlptaOAX/Inq+8ehl20ucAbjN216N1aKXtJS/MI
	n0=
X-Received: by 2002:a17:903:32c8:b0:2f1:751e:906a with SMTP id d9443c01a7336-2f548c78c09mr43845235ad.27.1797597555051;
        Fri, 18 Dec 2026 04:39:15 -0800 (PST)
X-Received: by 2002:a17:903:32c8:b0:2f1:751e:906a with SMTP id d9443c01a7336-2f548c78c09mr43844875ad.27.1797597554498;
        Fri, 18 Dec 2026 04:39:14 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:14 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:48 +0530
Subject: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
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
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=3407;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=yV/atr/xHjHdkwfO67a2ndcTgBtDdOmSJdSwlZstYpE=;
 b=MT0gI2opqNVddJ5HKwoyFNH9cJNYz9D6ZVeYwX/lrQqngclYZ9vNFY72Ur80sPFURpu4SzD4h
 ukIDoqo1U9eDfMxQcD7tpFv0To4/Wu1tEpMUHSep/9Dq6bbX6X9aOHB
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6yO3OuL9kEcc
 MDOmPgyrPfpjWnfe8abpm2MuAlpiFF7Lqy9Qq6C4HbK/R0LFGOiXEqfbW8O8C2Q+/hxibXHBn7Q
 B2rrGnHC2iRTItp9EMTII/bgZEPH/JvcD9eyG6yngdaCTyDg915wOZHXELXHAhwN0TXpZEsSbg5
 S4flBgTD/UzBd/OSBtA5DmM+WeZU+4fUOKNqNz1mdwp3aWlOrVnWI3oX/EjK+f8Fercw/G4+NbV
 N8OXsxWv8xVzfrJimOjP48v3EA1WwqaxlWvHqHjcxcfKruKNg+bFkk61Y1lnuVKn3nJlyps8kCe
 LbP9L6RkCcjV7ArdDyjSxWxiAQ7hDYY/iNTAIw+5MaBr4UUcMSNAl8q5Zjh2CDZxgs9UU7rNU+L
 9Q3VnmpGfzfwA5nLlkb4gBmlfgQk4Hh7jMFD3HWjtPfH/Ovhwn71mSMjDZKpWxU0M72+2ObIs8B
 eoAhh5Uh33RUjqITc4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXwl8R8BlYb6j5
 KzK7oasZFe4kOol1enBgXAV1/zXXnzw5cRlobNLHAcec5ooFIms39d6ZAsxmjG1+UW90SD89Wmi
 3HYiKj0s2sjynwyot43UWu7KAXym/Jo=
X-Proofpoint-ORIG-GUID: 1y57pUuAsxVC39VUWQiYfx8h5uuN15fT
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b252973 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=7SAoR_cSDVFfrbRn_5AA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 1y57pUuAsxVC39VUWQiYfx8h5uuN15fT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") introduced a guard for cpuinfo max updates to only
increase, to preserve driver-set values above the freq table maximum.
Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
init") dropped the 'policy->max = max_freq' assignment from
cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
path for cpuinfo max and consequently policy max to be updated, causing
both values to be stuck at boost frequency even when boost is disabled.

Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
use it when changing the software boost state. This allows
cpuinfo.max_freq to decrease to the highest non-boost table frequency
when boost is disabled. Keep the existing guard during frequency table
validation to preserve driver-provided maximum frequencies.

Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/cpufreq/cpufreq.c    | 2 +-
 drivers/cpufreq/freq_table.c | 6 +++---
 include/linux/cpufreq.h      | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..994888e16708 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
 	if (!policy->freq_table)
 		return -ENXIO;
 
-	ret = cpufreq_frequency_table_cpuinfo(policy);
+	ret = cpufreq_frequency_table_cpuinfo(policy, true);
 	if (ret)
 		pr_err("%s: Policy frequency update failed\n", __func__);
 
diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..2650fa98c263 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
 	return false;
 }
 
-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
 	unsigned int min_freq = ~0;
@@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
 	 * it as is.
 	 */
-	if (policy->cpuinfo.max_freq < max_freq)
+	if (forced || policy->cpuinfo.max_freq < max_freq)
 		policy->cpuinfo.max_freq = max_freq;
 
 	if (min_freq == ~0)
@@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
 		return 0;
 	}
 
-	ret = cpufreq_frequency_table_cpuinfo(policy);
+	ret = cpufreq_frequency_table_cpuinfo(policy, false);
 	if (ret)
 		return ret;
 
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..17beab6eac69 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
 		else
 
 
-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
 
 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
 

-- 
2.43.0

