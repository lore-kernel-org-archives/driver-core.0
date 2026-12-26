Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293535;
	b=U7uU0fbDMqKX+qE99cslgoQ6diFNvLX/rjoAQA9ZzKrYqZB2k5qgaJC7Hg2ch3/bcnlo
	 GUGLSnz8odugmVmyenZkywHkRHF//no4sODB+BCmI1gv9klZubrciXYY/cojK88ruiS3I
	 9uOMd4/l67ss1lCpvbeHlUMLhOav7zDlQk/sfaEiKg5DqDRPj1fJbKwUwr4acLf7wF3eC
	 FrYtzupVPUPFiQsE37CbSh5FvnxC3hU/znKGaVS5hoMtJ5GTAquN6v7pVp2W94NsbjbC1
	 ODbLVCIAM3ZdyrjYzyikoZMKxsHpnkmlvDP5mYWmhy3giXyUndTs9sAHjt0YoFOBdqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
	b=pcIfjtiLqIAu4UuBTVddtnKM7M4Fp90DVVAH3ubb/mFkaHH3NiQ76LhulAFg7pzwTggE
	 VGDQ1Dq/svmRmjiaGMvlSEdcKj2yG9U06QAoVL6E5orE3kY9yyIi41pvZZFmNYWCAED3G
	 HG2dOF3VML1dbceRSfs4VA4QKzO7STIq0rpEsgLdk+vfT8hJyTu5GSCdChOIhUwqL2seZ
	 X/P322T5OsgXqhLaAeqJW9J8V1bTtkkpJ77LuvTOAfM4uNhWQ6uN5rZTd/d17MxiyXk+D
	 f6A6OJ7gyXU7s/aizm8j/warDKr31UABPQ7JAmaFb0kDoRB0bUT/xs84+kEh8lerF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nQ/cSHVZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoku0+9L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB38D606A320
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 13:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB38D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ/cSHVZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoku0+9L
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6Rr43600084
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 13:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=; b=nQ/cSHVZRxwnea4f
	JYhUYtfHK7nDKWbQcEXkWFlTsNnbddoyOAV23C7MbYWmoeoaZ9Vdz/UM017sXmxA
	b49JLeKAlHaMoIMDfgwyOUcT2A2J9HEEaAIXVzMyWMkhNInCtqtburZnt03LHs5f
	z6UNdd0fGxX9i4RliT5mHrUwoZsnQszZ+DeTM2YIdJTx+zzsw2lu8WnIW5irh4E2
	7dRo0Oz5NnFrIbEVUr0zduppmmQaWha4rabFaivg9rjkzMeBeQ9CKkB29ZJoDd4l
	SuVCj5kahfwCH2PuVqMmPJ1RY9y3fA2XWRIwmQoBCfuE8L/IJt+JlaglQbPMHgOJ
	pT2Ndw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjrpbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 13:58:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2aaf759e8so337276b3a.1
        for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 05:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798293533; x=1798898333; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
        b=hoku0+9LXP1Hqc97uQKQPypYd5VO6G7tK7qD5L7pZUseITNUO2OBVhKj5hhVytNEjg
         HBgLsDrrN4R67kHZd16dnRDToUKVHK5XqhNW9yZJkvSxAquA9DZGBBpLCwPnmo16gE8P
         m/l2zDdhmFANlpgIrofjF/RFdKIlHQaaQ0dCemApVotYBPytcYZnOBz7Q5OejI59sEc6
         apppL/I9qWq6MiflwNSG1LpIMzsVGkb+dDfPVPkRKp32cdD5z8G9LdEwK/tY+L8t4rKP
         e+jBKg8MEmXc1PQZ4oAtB0Rq/zQH1Pv/CzrgRAuInCOomO+15MsN9p+8ZrY0NohMdD+6
         FSQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293533; x=1798898333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
        b=kp82khwDyFv7Z1FydMIeRl17LT2wJjoGTNxbTGgnWqRcHXxqTGXq7NTnoQHmniwfOe
         x3YUN4GaGfuxFcv8+QvWkmMDRbpifbbJA+thc0fMJOcvsBpaf/i0d7JHqnpkL8fTv5o6
         VAWoiJhAfxxh6KDO89k3b8YGo8hyy3nQW2Se6tHXGYxCZRGrROl6+boYyuDkki3dXk99
         gGvmcC8chKzBVrNBUnnYnBxMKYlH5zluEMF5nIUIaoqu6HPeMmd/2RUygGki7+h7H6lx
         au5olOfJUF3Z9kJgvfJtPtiG6hZV8vzZ9PZdNdTvdc29FNFDFmqKrOvM1sErU8ZvvTZ5
         Dikg==
X-Forwarded-Encrypted: i=1; AL+hErEq7MKC2Ap8ImD0ErLxNge0tceycl2WKfEmqPOfyYgZBo2zpegGsIW9RJyj06Y2qaszuZiadY7XMQFuTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5njUL/9L9NKj+9ClXFks01j1h4ahqjWQHK23bG3f9ZKJU36W7
	PpKE3ZnR5BnLyNVYQVVDkE8G5JibNC8cekF/GQZKOnacDfUY6IufWMbiPplFKVmzoWbjLPqtWom
	VTLe63BYpOI+6YxyKB/gyna9PcMx5V9llXONlN4Fdo1v2j6Y9xPkImVoxKKkdXCIwGg==
X-Gm-Gg: AZFdTZdiF3v/sh36HrXGVTaeMa/H3YA7kAGQZEq9TDkAcJqYoleAq/Nc0+IOUPLYYrH
	o1EkxgZi3mr/RCt67IMSBVIb0QjaOXJyQ2RZ8I1+5IGr32gaQAugdtSrwXsITbhe1B6J7cIyDyt
	gdhy4cVyAG0Ac7hlbMDvqyzVSUtboeWtsgur5PzuepYt+pQvNFO4y2SaCc4U2mok1n+NYtJJWe0
	ZW3ZxdkurlBp+UUspHJ0GkxflCrDHSxa4JCacdiBPlC8GkzGwxZXwloGYfWdCRJ90m2S7g/RqYv
	n/3rwxXhiM7F9R9/cIDMan58Sb7D0Bp0cIFKt+fnwiiy2vPB+9yQ9X/jP8CY5FSc/r73+ne9z1n
	WXWApC2/IOs8QHE44VYmUwtNkFsDiSwfjVF2pWQlW61MQSUXGfPXbUqFXzcy2PYaN6U2oKQYKNA
	LwDROf/gTAW1hxm3mPnlF4MsTc11kviynHOt7guH94
X-Received: by 2002:a05:6a00:349a:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f274e06bdemr10986633b3a.36.1798293533233;
        Sat, 26 Dec 2026 05:58:53 -0800 (PST)
X-Received: by 2002:a05:6a00:349a:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f274e06bdemr10986614b3a.36.1798293532702;
        Sat, 26 Dec 2026 05:58:52 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm16882126b3a.38.2026.12.26.05.58.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:58:52 -0800 (PST)
Message-ID: <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 21:58:45 +0800
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
To: Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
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
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
 <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX39O90KrQOftx
 H3wvr9sQ9PQtino8ve+mG2qSkJPFgF8p6OMMySuknA63L8D+1jdr8eeE6S8sGnvyPut4UyTnoXF
 CvWMYOUMY64MjaMEEWnfRj9ony2FQZw=
X-Proofpoint-ORIG-GUID: 7VgGHGt_AJItHRrsB4MTQ-F44QI4kWir
X-Proofpoint-GUID: 7VgGHGt_AJItHRrsB4MTQ-F44QI4kWir
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b2fc81e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=S2wFCqsRhvfug851AXUA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX0rOzAn32f8jQ
 HDj4xXNgYdnNcrGhbc+uwaHH/QBoGWKdUHKcatPxkAB/GPmXXbRqtz9nozDbgsX7LwA3p9WDo9H
 Xmhc+9ZoJdgnHqZCYxg7u2kTAZAYZiWxmhYShUINBQInjV1gMCM3NJErmXo9cshm0gf3yCSJA9m
 tIffzkTo3a52qAYVFYna8x0D+UemYd2HnXJmrhDAnRjgK3fExC1MzpIkilg1sYpHC3eNjtefxIR
 55L9hZo2GdxnsEJ/Co+uVMiWzGCYIM0T0QnKaKoorDWswO/tnIaJXXh+HOZQnImITZTImP1ztTb
 SFh7MW2oCH6eL06PLMzwjhAKsby+jDbzpWZQUinuiozBPnUmcxjqxBy9jMHZW43giZfh7b8+sJ0
 dcUciTURtvABwe1fojRJ2PM0NF3lZ2t+wwybrRdkULITfNd+UwDzJuNEJxhx1dKv2VUTIkodVEM
 rpPCVUaSy51KUKrDFuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260055

On 12/24/2026 8:23 PM, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
>> On DT systems, CPU capacities are normalized again once all cpufreq
>> policies have supplied their frequency references. Policies initialized
>> before this final normalization have already computed their cpufreq
>> pressure using the previous CPU capacities. Normalizing the capacities
>> does not refresh that pressure, so the scheduler can continue to see a
>> capacity reduction calculated with stale values until policy limits are
>> updated.
>>
>> This matters when a policy's maximum frequency is below its frequency
>> reference, for example when the reference includes boost frequencies but
>> boost is disabled. The resulting nonzero pressure depends on the CPU
>> capacity and must be recomputed after normalization.
>>
>> Update cpufreq pressure for all active CPUs after CPU capacity
>> normalization so that it reflects the final normalized capacities.
>>
>> Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
>> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
>> ---
>>   drivers/base/arch_topology.c |  7 +++++++
>>   drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
>>   include/linux/cpufreq.h      |  1 +
>>   3 files changed, 32 insertions(+)
>>
>> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
>> index dd5bd1b73c43..d88f00943ebd 100644
>> --- a/drivers/base/arch_topology.c
>> +++ b/drivers/base/arch_topology.c
>> @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
>>   	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
>>   					 CPUFREQ_POLICY_NOTIFIER);
>>   	free_cpumask_var(cpus_to_visit);
>> +
>> +	/*
>> +	 * The cpufreq pressure of all policies but the last one has been
>> +	 * computed before topology_normalize_cpu_scale(), so update it now
>> +	 * that cpu_scale is final.
>> +	 */
>> +	cpufreq_refresh_pressure_all();
>>   }
>>   
>>   #else
>> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
>> index 994888e16708..fd565b7b8fef 100644
>> --- a/drivers/cpufreq/cpufreq.c
>> +++ b/drivers/cpufreq/cpufreq.c
>> @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
>>   		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
>>   }
>>   
>> +/**
>> + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
>> + *
>> + * To be called when arch_scale_cpu_capacity() has changed while the limits of
>> + * the policies have not.
>> + */
>> +void cpufreq_refresh_pressure_all(void)
>> +{
>> +	unsigned int cpu;
>> +
>> +	for_each_possible_cpu(cpu) {
>> +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
>> +			cpufreq_cpu_get(cpu);
>> +
>> +		if (!policy)
>> +			continue;
>> +
>> +		guard(cpufreq_policy_write)(policy);
>> +
>> +		if (!policy_is_inactive(policy))
>> +			cpufreq_update_pressure(policy);
> 
> Nit:
> Doing this more than once for the same policy is redundant, right?

Hi Ananthu,

This refreshes a shared policy once per CPU. The "cpu != policy->cpu"
skip I suggested in the v3 sketch [1] avoids that. Could you consider
it?

Also, it might be worth holding cpus_read_lock() around the loop, like
cpufreq_boost_trigger_state() does. Otherwise it seems hotplug could
move policy->cpu behind the loop and that policy would be missed.

[1] 
https://lore.kernel.org/all/fbd7fe35-5e14-4589-a072-909e49a92e76@oss.qualcomm.com/

> 
>> +	}
>> +}
>> +
>>   /**
>>    * cpufreq_set_policy - Modify cpufreq policy parameters.
>>    * @policy: Policy object to modify.
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index 67629bcab646..62b446daaa3d 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
>>   void refresh_frequency_limits(struct cpufreq_policy *policy);
>>   void cpufreq_update_policy(unsigned int cpu);
>>   void cpufreq_update_limits(unsigned int cpu);
>> +void cpufreq_refresh_pressure_all(void);
>>   bool have_governor_per_policy(void);
>>   bool cpufreq_supports_freq_invariance(void);
>>   struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
>>
> 
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>


-- 
Thx and BRs,
Zhongqiu Han
