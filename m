Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292179;
	b=P/BmCWPzF/bcNBImL8xUXRHuo3isQuyEPkDbaLuB0XKhNiK3kkNUbl3onLuAfQjLO25B
	 24OIifk7ewKqKZb1faL7XyV+nY3bBznvjLaoRgNUawneqnXBWOTty8OhZTiyBGvje7xhk
	 WmfO4Hnbkb1Ts1loRV8dABiW5KezpRkgQ7GZf7AK3gJzOOl+qyy04UNF02CIFwj+TGLlh
	 y1YQSGKwDeinOYkWN10v43YYq6p6b/6j00WMD0oSYrmY0lHfKYfDYs9BLimsLCwJAP0aE
	 uuJH6w0LbBNk+VFUDji7x3g+amwVEZeCOc37E7rUPNianYsACt6mIqaxiEWyg7NkSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
	b=KJJUG6IgjK2zzyREAJBzYKL7QuhHC7rjaDSFR41/6BdS98cSMdltSbUxduHzuTvlb7MN
	 ZLa3RZ28w+NWEx7EDyXxxo8Mu0NeOVpH12hujIOacBcN3qywEiLXcrT1DzUl+V5grHNm0
	 bNsf9nXO5TdK6E+U5dZMgmN4ykpDO6j3yPqgsrv1iOiottEuMMxYzT4bwP0rQ0Bv2aSmS
	 ZWSE+PwApL9m5Pi1/Bk7lG1UPM7DDU5A0pIaeKHiVLTmSgFdvurqqqZm2jS0C6rnpeXgs
	 PgcIvoszv+txGrsc2rIzPID6PwS5f8C3boXAn5ED2o2eZUwL46q39ytugJ8SCBEJKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo20ZicU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWnDvcrz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47FC606A320
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 13:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47FC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo20ZicU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWnDvcrz
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6JE03663283
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 13:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=; b=Lo20ZicUOe5FqcfH
	Pjf8z8/FRyyqGWnBAkEd53c/umS5JfIHQPLbV3CQDuFteHlmwjQnjnOUx+eMcKJ1
	34tStNM5K9TVlnl1jsc42nmyZmcDGKe8ufnhZIu8Pa8CjeNCkyag67JL30r5ckoe
	XHxs2ud4654BXuBtiU0N2MOmZQiDEhHHbOuHyzPgyRkNMk7vm7GH04eukYs9ziB3
	C3bIMTFk/IIoLSu46S+Ddmr1MZ1D5OxJii7E7tmWD1n33L43xyZjEEU5uzM+4PmK
	RHM9dxTDo9RGe/r6f6FlqhQO0G0XtCfLfh1EO/L1INm/UCMlPy9BupAOlEHX0M0r
	9mfYRw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp0ygk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 13:36:17 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso3077199b3a.0
        for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 05:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798292176; x=1798896976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
        b=LWnDvcrzzyt3deQQFkNHqg3he705p0qw7mdVNb9Vw/NzJMb1EfjIJhCaNUn05K3h0p
         tsRT5+QNXJVOctkxJEj17MvJAqK6PaSNbehBkNf54dufXyXURf+8bC/ERcNsyaudR1Bc
         MD2xVEp1gLJJZosAmJekf5scQoQrL+VbbnGjAfh3Z2I9xs+V2kU/IVKYfCwlij//krcZ
         yBMApygemKbaUfJls/pt2pc+hJyLn6/vsgWyjBTjGW01obQg1giOuDIdhqyvh+/l7/+g
         /Yt2rmoFZwCwICBpkQFP1K3VSD9MRruu2KyC3SUQffhA3GZktUJrJ6qRdFu3Z31CRhHC
         uJuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292176; x=1798896976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
        b=WdBE5N1l+OVkVzbadE/DWVZX2Ikx9hg36X427jceLm/2w+oHpFlBhUcpkbMvQ61OZB
         r2TLty+so6xguaArt/9JNv/HvkDnBu+u8TIMfVrmWeLynjkzNPosAR78eIkuzzplMOux
         RUil60cE7KQ/e5muhsMeCwAn6K4N678cyEQqv3LYYaoCDanG0svxdlnZW1cLmU/3m5bg
         jqo7HFhYA7Fqe4/AS7XEvhpCuZkAzIytXJSBkDK9ISDdhhiaFXXYcy8mIKEXeplqeNCZ
         qNIQXL1fS5svR1P9O2BXONu3fThw2PlVTLcs/T09qiNsV/DWot9IarnuBOjKmNqaPcta
         nClg==
X-Forwarded-Encrypted: i=1; AL+hErEEnSBCX9Xr2I4L6fuQb+3huJoDP3UM6i54mv0exGrZoq1/FASfz0s36K/+j+D8z+3P+jXXHy6aP1hJjw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOvS0atI/XcOV6FIisTs4cL+0EGdoOEDXiRDBkHeMGsDeGkJSg
	XZ4/w8APZgZy7nNZC59K/1sYCjbps28llBY71AScWb0dZEThfHxteyND4Ol1gxZklrk6Z6qg9MQ
	WWcM9jhicqVpXruTRGAcqjGejWytHD5EA8r2I2dhnR1WtjdZx47rNX4gw/GL7HQZK0g==
X-Gm-Gg: AZFdTZfShujkZiDxwNpUa991TPbiGoJ1XXxXvVvMTfKmv0/IF2/pF1cHxb4/F8txNAI
	nWX/9cKx/bm1KzVL9Ti0MaB0FnA04IAY+TqavnAl40EXVvvjQ/IjLTtuH9Pi6SbNigCmBLJGhXy
	aTzN0cyDP1CHypZt6Xf/NenbQuTYX0DgfwWWBspxAhXXcYAc0F7XdM/acRKZw044XR1vQr3h7WT
	vMjxlglIfWz7649ufQHs98lB/z40tFDQz5EjKwIaZg7TK+uhRqgLwBnAuGoffPr/xAVjzJivigS
	L2EForQ3+2CJcLYslR39AV5SctoyjJch5SuhEqYCJ+HmvTyD/8ygHgER8Ha9XPR61Twjn5Y9HXN
	mk7Ijt6m14WIlgutMEZW1zpra0u9Ykjhpmr4CISZRjpOoTWyovSjbB0ULduAFmvrbPFWVaft+OG
	mmiolaN/f2MCcSCQoaox6SdfvxdKFzoO2YRxGp02SO
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr10752245b3a.32.1798292176284;
        Sat, 26 Dec 2026 05:36:16 -0800 (PST)
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr10752218b3a.32.1798292175746;
        Sat, 26 Dec 2026 05:36:15 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16514500b3a.53.2026.12.26.05.36.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:36:15 -0800 (PST)
Message-ID: <9d389bdd-73d3-4091-9765-59e75f4557be@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 21:36:08 +0800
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
Subject: Re: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with highest
 available frequency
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
 <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
 <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zgyznlm7aW_8n28-LRfHog-9hghuwuOz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfXys/MiRZTQLiK
 iaxxQdJVKBZc4iaw6X8RmI6GRxDhzYXUc/o1blbZmUso1th/DwGWW+7G4QLKLC3TV5ch5VFD14k
 f2ERhcnV0jKzovWiR6crK9TrVRvHYet8iwIdK2x0m1E9FhLRWiTfKQa0V3Ww43qz5+enQe3fAPU
 dD8sZO9NOOn4p0YcGAARncergA5+P0R+pMerqgZG2G0DFEe/1kfe/4U2HwvGBSM/xfx6q1go2Xg
 MT9WJWpvWSaIEvss97idu3taB4Kt4J432f0sBZ0YqqdXAqGOSE/xZ9TlNoXdEO41AFYFbA0HHUC
 lsG4E/m7FtYpXiABrrAxYDlvibdYXArCzotTys3BikIlGM7HOFQRYxZAn7aHfCGTideo77hwOP8
 QHnmzMN94Oz9282C8+HPLTix45/gTHBONvK1ebM9XrS1HfWg8l35YJeVs153OO5Pi9Y8od4aWBx
 b+9Zcg91OE1htCW8vtw==
X-Proofpoint-GUID: zgyznlm7aW_8n28-LRfHog-9hghuwuOz
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b2fc2d1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=lb8xluMMaiPwykRkg34A:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX+hqRDZk942us
 5DLmePkbHjfcnLxyq/DS8dCyHVrmxPvgjCqgPA9bbC3INuefSK89MhxeUcDy/dyuTMfnOg7Fx7/
 ufxy6laW6y8X/U5SRRi1eqT6M/OYCeM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260054

On 12/24/2026 8:20 PM, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
>> capacity_freq_ref, the per-CPU frequency-invariance reference used by
>> schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
>> If boost isn't enabled yet at boot, max_freq reflects only the
>> non-boost ceiling, so capacity_freq_ref never learns about boost
>> frequencies for the policy's lifetime. Enabling boost later raises
>> policy->max, but capacity_freq_ref stays stale, leaving schedutil
>> unable to scale utilization or target a frequency above the non-boost
>> maximum.
>>
>> Seed capacity_freq_ref with the highest available frequency regardless
>> of whether boost is enabled. Runtime enforcement, still handled by
>> policy->max, is unaffected.
> 
> 
> I think this deserves a small addition to
> Documentation/scheduler/sched-capacity.rst
> 
> This also changes the original CPU capacities on systems where
> the relative boost headroom differs between clusters, even if
> boost is never enabled (as discussed).)
> 
> Maybe something like
> "The reference frequency includes boost frequencies present in the
> frequency table, regardless of whether boost is enabled at boot.
> This ensures that CPU capacity, frequency invariance and schedutil
> use a consistent reference across changes to the boost state."
> 
> When boost is disabled, the resulting reduction in available CPU
> capacity is accounted for through cpufreq pressure. The original
> CPU capacity remains unchanged."
> 
> Documentation/devicetree/bindings/cpu/cpu-capacity.txt
> already implies what this patch is doing
> "At boot time, the maximum frequency available to the cpu is then used to calculate the capacity value internally used by the kernel."
> Although arguably even that could be clarified now.
> 
>>
>> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
>> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
>> ---
>>   drivers/base/arch_topology.c |  3 ++-
>>   include/linux/cpufreq.h      | 14 ++++++++++++++
>>   2 files changed, 16 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
>> index e51fc9f5e976..dd5bd1b73c43 100644
>> --- a/drivers/base/arch_topology.c
>> +++ b/drivers/base/arch_topology.c
>> @@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
>>   	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
>>   
>>   	for_each_cpu(cpu, policy->related_cpus) {
>> -		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
>> +		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
> 
> nit: I don't see why this needs to be in the for_each_cpu()?
> 
>> +						      cpufreq_frequency_table_max(policy));
>>   		freq_inv_set_max_ratio(cpu,
>>   				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
>>   	}
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index 17beab6eac69..67629bcab646 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
>>   	return idx;
>>   }
>>   
>> +static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
>> +{
>> +	struct cpufreq_frequency_table *pos;
>> +	unsigned int max_freq = 0;
>> +
>> +	if (!policy->freq_table)
>> +		return 0;
>> +
>> +	cpufreq_for_each_valid_entry(pos, policy->freq_table)
>> +		max_freq = max(max_freq, pos->frequency);
>> +
>> +	return max_freq;
>> +}
>> +
>>   static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
>>   {
>>   	struct cpufreq_frequency_table *pos;
>>
> 
> Another nit, given this is the big behaviour change, I would've swapped it with 3/3.

+1. Besides the big behaviour change, there is also a bisect reason to
swap them: this patch is what makes the stale pressure Dietmar reported
on Juno (102 instead of 79 [1]) visible, and 3/3 fixes it, so with 3/3
first no commit in the series should be left with the stale value.

[1] 
https://lore.kernel.org/all/2f7f671e-eace-4a6b-8a0b-20151f81d34d@arm.com/



> Arguably we could also add:
> Fixes: b3edde44e5d4 ("cpufreq/schedutil: Use a fixed reference frequency")
> 
> Most of my comments are nits, the actual change is the right direction FWIW,
> so even if we will add the rest later on:
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Tested-by: Christian Loehle <christian.loehle@arm.com>
> 
> There's also an almost philosophical question about what to do with PELT values
> (at least they will decay soon) from a 'previous scale' but also UCLAMP values (which may refer
> to the 'old scale' indefinitely now).
> Let's leave that for another time/patch though.


-- 
Thx and BRs,
Zhongqiu Han
