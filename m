Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103018;
	b=3Qabr26v4W7yDXmRxivXd70pMnNnOqo6BVioeRAb5/j/ZB6HBl1xQlKMVS8H1ex+MmzE
	 ToH6WzCdqB/i9a2ePF9qQDu3xQW9TRiw9uB3EwOhfiA5XuO2/ztZ7IbmqaStXN6j334s2
	 yldUCq5IwNsOpf4xF1Cc5J0cqNyTEUoDgHpxw9E9Qk9zwxVDZw+qk7GfsROknQX2KDPov
	 6XmI2HCu6UULihBcpA1L06UpkaEVDkDNHGD+LsR+766BtlQSXAHpilOJwKCjhF5CHbO8V
	 pOJPKicfA92bqt5WGGmMEZElpUO3pN7LmV8t2IUAnWwmyXMdNQ2sF1kZnF9K7oIPUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
	b=rKrojtNzMOOuZA2Dlmjwd7FgwEPjRPBjnmwy41+LgEbJM6oTjXtdw8JhDLT9a5vN6XZh
	 hifxiqLKoqzXUWEpHFMW9Bm+CK4VZBSfuTs+wBPX65qHI0bcagFJah3V3cHbC8unleYF0
	 PQ8GkcnGBpgFVUnUJ5wbe0VRsNyHzNR8wA9OR7J0s0OD/UVnD48UbGZphVyZ5aRyGC++t
	 GNwoln/K48U3KpF+Xi3z8bn6zBdIJxIunfhDBG748pTKTeEo1FPHA5+N5RkzhqVrYJJ6q
	 YO4jY+f2xaxqwy9bywOJJL6sgf2Cnl6BV/eferu0MJw4+LikF+Z3YgOWtltf64gpfhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4VbR5rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZqqzoOIE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A1D606A31F
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4VbR5rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZqqzoOIE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Ut21950911
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=; b=l4VbR5rcWbYKAzzi
	LyoybT8VJrR5ignGoq8DFBWYjvDDWDgfamUhCmJwaYqxSgv3Twi85x/y6YHQ0BsE
	mceojnher+PRBrnj/0iskZ/0FFk3VVO/jCJGApghFbEEqNBDUzj8YJtEpjk2JgU+
	NRsL5w1tKePQQdJ7Q2Q3bf5VNgsKu8zHTI3yq2opRFKD9fENzzQqShYpyly5QonY
	uA7Tg6Ix1RJDnoU8OdfFtkRlsZyK/GuIXI12MhcyzlYUzzlRdA6jRQksA7Dt5/Fa
	huvekhwhsAOswXvLmqoeiQgcWsGGFgGvhDIVHrxfYWvKlSmn4LGjKFqp0R8uxS+6
	9fy9vg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9ehh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 09:03:37 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso3565527c88.0
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 01:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103017; x=1798707817; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
        b=ZqqzoOIEn76pVmMqNc2oQJMdQjislfAUm0WYh/9+ntwc8CaEwrnKpr86mTvsbLs0Rw
         5UqkFuUIE0uf5Sb9mRd5NKwc0TRkZhStof7DGxuNuMUYncKSw5iQZZHIzAsjB5S8YD7X
         EEgSLKUGdyNEduXyROjKUF6veG83touo79sJmMSVscNW7LomnBUG5yzeAUW6nHR81BEm
         45wri0M8gg/z/k1WgNzc28y4cE/KVPVAu/asCcEHgE7katxixEqoAgJNZDt/t9MGYdeE
         YfnGMO+vNEzES/EEWY02U9HQlhT0RQ4nhFSL3FCoNUYi8VvE7vOxGrzBBu78V5LCPWgM
         UNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103017; x=1798707817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
        b=J016NxSWpho6pjeDdVZ/n+7fCo8sPAyt81ZE9q6lBS2v1ed2uMcx4ea6kTTmkytWwN
         FLVAQHwhd2lL3cZYgKbJZ7E93tJuu3XFyCUqMYOvGJDb8M7veQPXjiEMNLu+T2lNj8xO
         r4LDGAYPPsj2Ojqz6JWBRvw5nu6P7VcebNg3ZsNFxyMWgs+hgOaN8+A2QeMCDB6bDCvv
         3cI/NyxmrVTafdwQEG2uqy7okJhiq1hqxZ3vUjauR5TtCzKb5pHjqD740TnjIoUOrbcV
         nx7ssNLbrs+BOm/gLaygO7LM2PfT00cKquaDkVEKyxsz6xQNeewdeBoCk0B51HK/PiEu
         fFfw==
X-Forwarded-Encrypted: i=1; AL+hErE9V8NxJ1Ve9MSsQ8TzygwWUCMVgFxom/b5/MV02uTeMf2ZgaW9qLgjV8+VJDoqwATvm+pTVSVGhniU1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHVGkmDDW5Jza4pYq9iYttK7zBkyHPT0cumQShFoyw0hC9ptdw
	ZVxDzcXJsD5nsBGJPSNktQM4i+1AUbnr9WR9NpD38+ymEyPYUZWMi0OD/ThpUgTSoQ0n1pi7aKD
	nXP70ds4MEZ2KRzFfp2lqqYJ+reLXGl4tlROGjzLLTzSwmSIJKYGqMqZ2XTW4MTAIeA==
X-Gm-Gg: AZFdTZcetEwhlgo9rmVr27K2XCy6tbUgtRL7vJp0HKuZspDR/b3bxQeEhzq2rX6AzP5
	Cj+PSoO1EruvFgMIkuH+Iu93CDeIr2yEiz/IJoa+2iFq7LPKplK6C9Og+upMEoD+VZ9C0nVYgON
	QoiU9dtxoQe6/rdx/th0NOXS9AtkYC0lThTgcLE8jIDNuvZFda12wr/AAAAtiAQ/d39XJlJm+ov
	rLp+b25ZAFcfdP26yA499sXGh58Z0rd14weL/TnNPCeeIRrWSktsjyJs+vFNimpzn8KBZMBuyj6
	zz8kWNR6aGOdGGy6OD0aphjJohnLbLdSIPGMHDnAfcYYwfzCqtI9mIE9X9bbgeqPGnWkdm/01Le
	kSWONCWWJEcX4ev+MTY0Q7IcOQhGKFY78LUB1Kbit3rpn3IqEqFZ2RM3K9VfuDzvp5TmZFexQ+2
	7jLDWgXwRh4rjH6gqX6HeltjIzmew6KddKR70e5YBoEZHht32S/HoH13iLxylAWcSv/xP5k/oSe
	uw=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr7423198c88.24.1798103016612;
        Thu, 24 Dec 2026 01:03:36 -0800 (PST)
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr7423163c88.24.1798103016078;
        Thu, 24 Dec 2026 01:03:36 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:35 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:06 +0530
Subject: [PATCH v6 1/3] cpufreq: fix policy max not returning to non-boost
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=3716;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=pgIfDAh847/NjkeCDDU2jrmbWIljEyaLUoks0yLOf1E=;
 b=0jFIZaDstDNl4bTo77R1Qaq4FE0RBJC6uBljuVJUHo7WaGjqiwP/+BnUf16uFUsoaCGmt8w0z
 D1NHfeeq2u7BG/mZNXuC2sm8br5gO0pvFZOX2kEMuGfiUIaS9/MIC0f
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-ORIG-GUID: 5VAooBt9VAgGKO4znMJzgMNQT7h68JF3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX4ynKJ5M1DAJZ
 GTjCHEEIMzbkx8s+KAWTk+DJYOp+xxcF96cV9P+lbltPCv5rk76gVsnWH1NepvrUm++yeu2TiWm
 HFbP2XaTdS+bHQ1fr09AyouQIWxCtYlKXbh3B+XQb6doxzu3v4K3cKlW4UAcoCc5BuWaEmWkzVC
 b5jwbxX0LoGFBl2fFFNtgONLrtucHhzIH4E0YJ4OEDwgxaiEP+z2+Dtk4tvNOwRdWI3kIKSYjdt
 5j+NoygL8A9Os0jBOokNpTjtGq9wTEU/+KfAIjCk8Jg8yvwTTWVRZxX9xbu1kLZ4UkkHs7Hk7zx
 MPy1yAZ3dtSbiM3y5XdAzyRC38Hdfx7xwPOT/VlOG+izGROjaHfiE5LlZ0yVvSpyOdqyI/A4IKz
 H7fVGlhMisjE++IdjjyOpTrDr8OZp1znIx6Tycjj1YKH0WENqpnRsLUbOF2RTeknrhtxz82giQh
 O3DeS/0CWT3BbxxkN+w==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cdfe9 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=jhG9L4ENJhnfRFZklKMA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX+VWV1xHp9BWJ
 J8OhTtVZdpm4BcjWxr+s2A09BZ3u6ZuZHOnwBItARxn0/si4TlgfftXzsvNq7k2iP+uHd8w7juH
 fpBp2hRpAKnte7YrIQASin8ewBn9OQc=
X-Proofpoint-GUID: 5VAooBt9VAgGKO4znMJzgMNQT7h68JF3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") made the frequency table scan only raise
cpuinfo.max_freq to preserve driver-provided max above the table
maximum. Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
then switched software boost toggles to use cpuinfo.max_freq instead
of policy->max for the QoS limit. As a result, disabling boost after
enabling it leaves the QoS limit at the boost frequency.

The table scan still lowered policy->max directly, so an immediate
read of scaling_max_freq could show the non-boost maximum. A
subsequent policy update could overwrite that value because the boost
QoS request still allowed the boost frequency. Commit db80ad776cd2
("cpufreq: Remove driver default policy->min/max init") removed that
direct assignment, making the stale limit visible immediately.

Add a forced update argument to cpufreq_frequency_table_cpuinfo()
and use it when toggling software boost so cpuinfo.max_freq and the
boost QoS limit can fall to the highest non-boost table frequency.
Keep the existing guard during table validation to preserve
driver-provided maximum frequencies.

Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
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

