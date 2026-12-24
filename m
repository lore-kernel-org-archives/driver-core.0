Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114059;
	b=MNkLMEt9CJKKtooOyFkRp5YpbooGqvBs8nr7BAnNa/Tym72jpKP+9+FiOOCFEbtxgxrQ
	 B0xlaFhYFO1PqgpmG8Vs6kYaFIObx/xejVNzyxgl70Krj3ALVjK/n+mQZFhLvRaFIH1oo
	 sSp/EHcNPE9jhkMxssUYKUl89J/L8yvEbh+ZzO6/PfU/2oaxZdJVAM+BW+tIEXQij1yP+
	 Tewo8Dolrv7t1B8xQu8N+68d7Md5XqNFyD6iYMhZfAwo7+xeoO74Jn20MoKabbcybDabh
	 Kx2aZjzVFMmc4ecrE9lUja/BR4IfkJKBbSbJpJHfWfc4EFUv57jiU2MDI17lKpRXJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114059;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FkZA93fMtEjIw1xK+FLFLPk10ifm4fuDYFDPRQiheFk=;
	b=jogEJA+RFe4b3YmV+atX1QYCTV9Yzx028oD7/uKysJIwLn/thxCDbNC4wC+rV+wQaFeX
	 flt54eGa0VT2d4IWqU/GnZOQxHCZNsF2GD9SNGbEN86JbFxKyT7X6JwjlOiCd30yuK29d
	 N5DocU4aIOgcoMTsf3DDY9XiLxSzJXU6LOKq2RMtjOmH3Fveg/FbWsjDxQWSNvTo9z8xS
	 IUoX1CuzAWbQho5uNeo6HvrYAdagEpzEyEr5a1NaWXOkx9YX4w/8WmjWOn0+XrPn28IDF
	 g5NdSE3LJHY2Poy4+60pay2E1V8jDIpitVMs9j3u1zL1NzG8/WXcRNwi/Ph7zLs3zhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jFAzOkzm;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B3B8606A31F
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 12:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jFAzOkzm
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F2F241476;
	Thu, 24 Dec 2026 04:07:34 -0800 (PST)
Received: from [10.57.1.142] (unknown [10.57.1.142])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CB2A03F85F;
	Thu, 24 Dec 2026 04:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798114057; bh=xaA0iDeNWd4N5f8CHiXE5L2X8vIVw5xzwV+hMwbmUz0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jFAzOkzmshHu7P+ExLiY2OyFjLfzR6H+WCbJ1DQe+9fW6ABKvAP+k3frdHKQKS/XT
	 AtvgfjqnuzBYSLk+4QCQ4mNBevQnz6vRwgI0lNHGPEZT9quxV186ypM2TPoins5gR/
	 rBPTFnOnZVHAL4UpxEnqm7rNkH0+hJBtZzIhI+zk=
Message-ID: <2fd8a924-7e32-4fde-98b4-d5486ada86e8@arm.com>
Date: Thu, 24 Dec 2026 12:07:30 +0000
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
Subject: Re: [PATCH v6 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Pierre Gondois <pierre.gondois@arm.com>, Jie Zhan <zhanjie9@hisilicon.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
 Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 09:03, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") made the frequency table scan only raise
> cpuinfo.max_freq to preserve driver-provided max above the table
> maximum. Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
> then switched software boost toggles to use cpuinfo.max_freq instead
> of policy->max for the QoS limit. As a result, disabling boost after
> enabling it leaves the QoS limit at the boost frequency.
> 
> The table scan still lowered policy->max directly, so an immediate
> read of scaling_max_freq could show the non-boost maximum. A
> subsequent policy update could overwrite that value because the boost
> QoS request still allowed the boost frequency. Commit db80ad776cd2
> ("cpufreq: Remove driver default policy->min/max init") removed that
> direct assignment, making the stale limit visible immediately.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo()
> and use it when toggling software boost so cpuinfo.max_freq and the
> boost QoS limit can fall to the highest non-boost table frequency.
> Keep the existing guard during table validation to preserve
> driver-provided maximum frequencies.
> 
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Reviewed-by: Christian Loehle <christian.loehle@arm.com>

> ---
>  drivers/cpufreq/cpufreq.c    | 2 +-
>  drivers/cpufreq/freq_table.c | 6 +++---
>  include/linux/cpufreq.h      | 2 +-
>  3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..994888e16708 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>  	if (!policy->freq_table)
>  		return -ENXIO;
>  
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, true);
>  	if (ret)
>  		pr_err("%s: Policy frequency update failed\n", __func__);
>  
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..2650fa98c263 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>  	return false;
>  }
>  
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>  {
>  	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>  	unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>  	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>  	 * it as is.
>  	 */
> -	if (policy->cpuinfo.max_freq < max_freq)
> +	if (forced || policy->cpuinfo.max_freq < max_freq)
>  		policy->cpuinfo.max_freq = max_freq;
>  
>  	if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>  		return 0;
>  	}
>  
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, false);
>  	if (ret)
>  		return ret;
>  
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>  		else
>  
>  
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
>  
>  int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
>  
> 

