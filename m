Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862911;
	b=BnExWV4k5mr48T6ywsjn7BA9lk+XvPnghTrQxdYzq+qr15+aTMaVwFTmZ9faJ2S6xo+I
	 tUXh+sEIOKkflctRy4xgaRyzM4kAGEG9DMONdMXib90iKZj+bXTI7L4Rc6+xbA7b+Q5cc
	 M1AVpiYKeVEDAEyPH/YBrP3hO5Mem1VeIlRRzVQ1u2JKlPTqR8E2YX4gY0FNvYV95N5Rj
	 sXSNY+KA5HC2sJbV/6rxkb2IijlZHeFX2bTEcA/1Ayp77TqY/raZqVBN4blR3WJqtK+PP
	 3/1i8/869p4TKgOteZ6f+NtfO+Ps6zQFOzsxZT5G1yS9/VDKMld2AtcQUdbmaVu8TCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
	b=GJrhGeE2WpdaOxLd0U1SDjKuSF8+tvhqnZfhGg8yj3WtON44i074TIV9cUm5qp826P/G
	 mebdBixdYypHvYB9Y2GnG70rpjF4EuZnrz+E7AUBWYV9bhSpxCISEwX2v+KRGHmWEp4of
	 MyD5TV7lbUYSPhJQHrWPjDu6cjGoJR428Mz8UUeN/y5zb1ktN26UpVU3NSGHCtHoneZYz
	 Mjyr+AGPqTuu+bFwhajV+zL0vhzmvO573DglT4dvIb4vZYX2LKvgnMsw7lECyNKG3In5Z
	 Mp6NY+R5jfabwUOcLDbcpoamlt3l6o1FSNC56d1QlsnVUpcxBYF6HlMvktt2wW8WqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXnLUm0Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTyEoxm7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B5A606A333
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 14:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B5A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXnLUm0Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTyEoxm7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUs3Y344893
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 14:21:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=; b=aXnLUm0YRs56LOyy
	mJKJRuHiAHqqM2Nz2sdyNEmicYXWxTjUm+eIsFk2T2pv6rnvCqh53PaEI/4Nub5l
	T1hinDofhui3Zi/EPjeBj94ZiSksQSoALxXoFrEA/dE9rpAQnDHEVJ+yhmgNPcc7
	+/hgO8wCeTv9AkdOwWSkNeRC1IP7jAtgnqox6l5w/KIUHQs+3IJiG6ErTKSZFsnl
	TqzrOqG6qRRALIWIvUT+VICt2UqNwmPdYIZtGXP5If3J5KZZ+n92A0lDnUpGkRJ+
	I0+tJT8hJMMYnpbOI2AcXktOeGLtzflc3h3Ip9wgMMY1J2ucur/Cu5y2v16Qy9rp
	obIbmw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0nmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 14:21:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so606286a91.3
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797862909; x=1798467709; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
        b=gTyEoxm7HIMGTMgiaIsm9FrK1tRlL7qomFXzDdjTB+2rbjXKxtacBcyj+IwrB2HWgS
         22OHTbEf0NuoA43+p/Gy+ennFn9jkZwXkOPuA0NvGCgba6zPO2oQYeD8A4vijkeLn7uB
         MFQA71cSqOnacmSkvUNHg3+wkwdH7O4S2DMD+WFfd9FdIxmgijKa4XYnXgaWt7trAW5O
         FyxlMPlMjWIclWYdHTLzaRw7h2XXko4X6oM4viUno1BcAK8mGnKo55j7d+qDzSueFNCx
         IasZs1y/rXVVPY2TFKg3M7wiHaYUJ4mpSsI9EUACIDpmds0Zlezjgn8xPNyP+Ucwac/K
         7c7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862909; x=1798467709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
        b=1xpXLyAQoQTraCc57AlR49zwQAaTJm5ssOaUzTL3cklkTmODyKGcqfY3DG28bPBqSG
         bc1cLFEQMp6GqkUJGk+nnFyPj+5tp5JFlxuKxfWxHz/YahWHYavt46ZQTbO68LFp2lUY
         wsuHFRq0jXZZ4/7+6bb3Z5MPR36PAfb7xrf0xBgZ/A48cYYcqy63HZA3+Yk5Uq/CN4yM
         pbQH4AWrxTrkJy1S0p9SkZjZf94zwRHu4jGsMJdDZr/42dAlx7zShAoCDU7vD1bXPIkn
         bymGpqcttfi9GQDdIe2mb5AsEqdx59wNCoPAICV/fb/dPHyvB/g5SYuG2iOzgL2gB4rX
         fM8g==
X-Forwarded-Encrypted: i=1; AL+hErE388awD5JgTwdMcmMebnVN+bhIvx43LmY3asAgOSTbYnlFCfZoDk7Hsxa9jlFnfTQLGVI7BeXYXpNU0Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGC6mOlLZdkcfQxcJHfc7ZMNHLWGJChPUw/tk1DR5a+oVBUH4aH
	F3nE9klo0JHUdlAnFZWksvhT+G5DxYlyLk78ram/VV9OtSUNskLM3iuOCj3J/QbJ3s0CHbzn1Y6
	wuk3acQPzsUiuTTRenN250zqrzZECw9SPhIiQLWPByM4TD4LsUBcNJEO3IvhPpUMVHA==
X-Gm-Gg: AZFdTZdky+3IyQeACMkrbTOAZGEXHH2KVaqASL52J8G3LpddZrmB/LVE/UY/cQ47lSP
	n6md3vnejamDpuKudZqlP6PDvEKBhTw0AKXaXvViKXI8b63jqx8ZjWA0QdyVRWyNeSfwW2njbSs
	vdRJVOJCfE/4FDzSbspSS/VZhYxHOLoSSgvEqlh/LFQLJSUWH5Z3snYdagfRc2XyHba8p2RNoxx
	kSkqheNhXXziY7UFe8s+6KjrHF0lIACsSloneUuOdd7ATAF26GPrc8fkhL9eKvi814XswqRos4h
	gnGZN7Y53NWafMgqmCHuy8VEaHe2zzZFHYEPzffHb3jQaQYq+XAFGqtM87XTxB6C8T0u0zYOgIj
	9EKSBlV1y++/F3OGoMJuyswyBK7FgCffbe651uIfXo8KV4O8InwNzCnvolOWgTTERDuIuOfYBnx
	OJ8o3V0PC90HMHGLhKjuHplXO+Ybj2UWo6xpOLQzVkQKQ=
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bba3aea1ddmr906412a91.41.1797862909351;
        Mon, 21 Dec 2026 06:21:49 -0800 (PST)
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bba3aea1ddmr906382a91.41.1797862908772;
        Mon, 21 Dec 2026 06:21:48 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm10560297a91.12.2026.12.21.06.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:21:48 -0800 (PST)
Message-ID: <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:21:42 +0800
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
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX7T/5bsQdWHym
 hbvceN/8aofsbc5zVtzBj3t7kTdiK7VDYesvF62Kx1cAZnGKmuTFiBjb7/2uv8W76j4mUdE0Cmm
 GYRaAF4HKJCqfgST/syeYsAsLmHGj6Kce/WIuGGcpWTxky4iKZ81/cBZYhz8wAZl3lNEBvacdLd
 BD+FLphvOW7uD4RACGVlUD59K0rg8wE2Y7PilqmcFwKHY/AYeqhPpBQnJ1KwXee9r38YQ+zPQfv
 fHu8fftGhZvraqZd0P6PC2GAOp82+HVG83mNkZtBZ1ewZXt7TWFiRXT+1IWcsXKo6miNczlJI/d
 MmcD7PhyS9/hsVI5RNrmRXqKYUt1yGqITrBPKWGD9iDDofgNZxeA/P3x0rAi0nAHv5xC1F+jRsk
 J7T0tKrAuUDzuYSIZAtiPl2czONiDzfROfn+58f9wkQebEyfXQC55GjX92lq8/c8Ba5GxJGwV7A
 e0CTWzA4ibhQ6eVsphw==
X-Proofpoint-ORIG-GUID: M7cWXqL0BG1CKGnp3C2GNaNZY74cpfIM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX/l8oZsanjaed
 rm8QxWSsJwVNClJe41zpyD2Y6dInxspmqK/l53WTXCjc/j2n9JmwNfstnUgqJWUHR9ST/VjYLZp
 K5lsvqpV//Nl/Npg32jutRsSYgM4fOY=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2935fe cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=iRaq9atocQxnE3erAewA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: M7cWXqL0BG1CKGnp3C2GNaNZY74cpfIM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

Hi Ananthu,


On 12/18/2026 8:38 PM, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") introduced a guard for cpuinfo max updates to only
> increase, to preserve driver-set values above the freq table maximum.
> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> init") dropped the 'policy->max = max_freq' assignment from
> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> path for cpuinfo max and consequently policy max to be updated, causing
> both values to be stuck at boost frequency even when boost is disabled.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> use it when changing the software boost state. This allows
> cpuinfo.max_freq to decrease to the highest non-boost table frequency
> when boost is disabled. Keep the existing guard during frequency table
> validation to preserve driver-provided maximum frequencies.
> 
> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Should the Fixes tag be 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS
request") instead?

My v2 test [1] only read scaling_max_freq right after disabling boost.
At 6e39ba4e5a82 that value is still written directly by
cpufreq_frequency_table_cpuinfo(), but boost_freq_req keeps the boost
value. On SM8850 with performance:

   # echo 1 > boost
   # echo performance > policy6/scaling_governor
   # echo 0 > boost
   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
   3916800
   4185600
   # echo performance > policy6/scaling_governor
   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
   4185600
   4185600

Could you double check on your side? Sorry for the confusion in v2.

[1] 
https://lore.kernel.org/all/4f0915c0-5950-4e45-a72b-0db2942f00b5@oss.qualcomm.com/


> ---
>   drivers/cpufreq/cpufreq.c    | 2 +-
>   drivers/cpufreq/freq_table.c | 6 +++---
>   include/linux/cpufreq.h      | 2 +-
>   3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..994888e16708 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>   	if (!policy->freq_table)
>   		return -ENXIO;
>   
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, true);
>   	if (ret)
>   		pr_err("%s: Policy frequency update failed\n", __func__);
>   
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..2650fa98c263 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>   	return false;
>   }
>   
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>   {
>   	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>   	unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>   	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>   	 * it as is.
>   	 */
> -	if (policy->cpuinfo.max_freq < max_freq)
> +	if (forced || policy->cpuinfo.max_freq < max_freq)
>   		policy->cpuinfo.max_freq = max_freq;
>   
>   	if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>   		return 0;
>   	}
>   
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, false);
>   	if (ret)
>   		return ret;
>   
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>   		else
>   
>   
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
>   
>   int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
