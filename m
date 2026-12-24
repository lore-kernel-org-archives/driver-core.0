Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114856;
	b=KCfRgmqqc2XO3ipeqlnW6XE9yPKw5v1X4pD5fb2nBsIZXXN1+r34sHR7fLxtBRv3VTfb
	 XojQUB/lld8nYQ1f0/gvuaWbV+YEVSkyprA/Tt/Z0EBtYHzIMaED7EYVn0qltmXoyneIT
	 3eYjuPcC3RbZRqf3Od7vglRzjsLVEPu8/bFadMrU93QJ9H+butXfGC4cH9Hy/qtbd9+Wv
	 5rg6o8DqqVf8I7ty1SyRRaTkICd+5BJ6laPB/d7TYS2WuMApwCR1LR4w4SAyl25hvJ7bE
	 0U8HMvdAgBRRmpqdyuNz80RpOceQazf2IujFw9bacBSzK537SMtyCmO/z5gOLwUSsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114856;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=K68DYotqhwpcJuD3kU/j4efF6qSUXjONW6e5B2a4Q9U=;
	b=FCGkntkzWb199vO2jJpXkhmzrjeI70aJ4Ql+ClVHZO26ALRJ9+SXDnLmE61Imx9M5li8
	 3zrZTK/TDERZ5ZXhHt902Dvl7OwL5l366wKULroKJNF6oKAcAdwKaRj/NBfUdUDlUMsSB
	 Dz1rjaO9CKIhpnO2rqMCkRidl9//XP+kOZ4pInrvDXwEZTcPZYswls2tHqh/UqHvXrI9W
	 jSLdNslkOC/QaYvGjISKXIsi/VpihjN0M+qRaMIaUl+HayF9FTjhY7nKa3nP0MYkmzFZM
	 X4ZDQ+IOmpsPS2vXbUNPHUU1n6+qcwxUPsQAyurpPHjIYKgjDL45z2FZ6R42UkzbFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nT13HTne;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A745B606A31A
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 12:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A745B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nT13HTne
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F16811476;
	Thu, 24 Dec 2026 04:20:51 -0800 (PST)
Received: from [10.57.1.142] (unknown [10.57.1.142])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 470C33F85F;
	Thu, 24 Dec 2026 04:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798114854; bh=g1RYgervObL11H+Z3ZiFNwDMO6MSqk13J0TVe5rs3wc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nT13HTne5s3owxCFWzzepioQ5v/oYkpKa/pmMdppjf1h+s5tldBr1MwhcZI5oVIvU
	 cuFvddthiJUyE7mnwdIn3TELtcSKf2qYtQkC7IYvizjs/cLiUAcfztneUZG5fOptFD
	 kmphmkzt/U17Lqd96jNfSV6fOvxUfT+qEEpYRjlQ=
Message-ID: <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Date: Thu, 24 Dec 2026 12:20:45 +0000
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
 <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/24/26 09:03, Ananthu C V wrote:
> capacity_freq_ref, the per-CPU frequency-invariance reference used by
> schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
> If boost isn't enabled yet at boot, max_freq reflects only the
> non-boost ceiling, so capacity_freq_ref never learns about boost
> frequencies for the policy's lifetime. Enabling boost later raises
> policy->max, but capacity_freq_ref stays stale, leaving schedutil
> unable to scale utilization or target a frequency above the non-boost
> maximum.
> 
> Seed capacity_freq_ref with the highest available frequency regardless
> of whether boost is enabled. Runtime enforcement, still handled by
> policy->max, is unaffected.


I think this deserves a small addition to
Documentation/scheduler/sched-capacity.rst

This also changes the original CPU capacities on systems where
the relative boost headroom differs between clusters, even if
boost is never enabled (as discussed).)

Maybe something like
"The reference frequency includes boost frequencies present in the
frequency table, regardless of whether boost is enabled at boot.
This ensures that CPU capacity, frequency invariance and schedutil
use a consistent reference across changes to the boost state."

When boost is disabled, the resulting reduction in available CPU
capacity is accounted for through cpufreq pressure. The original
CPU capacity remains unchanged."

Documentation/devicetree/bindings/cpu/cpu-capacity.txt
already implies what this patch is doing
"At boot time, the maximum frequency available to the cpu is then used to calculate the capacity value internally used by the kernel."
Although arguably even that could be clarified now.

> 
> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> ---
>  drivers/base/arch_topology.c |  3 ++-
>  include/linux/cpufreq.h      | 14 ++++++++++++++
>  2 files changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> index e51fc9f5e976..dd5bd1b73c43 100644
> --- a/drivers/base/arch_topology.c
> +++ b/drivers/base/arch_topology.c
> @@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
>  	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
>  
>  	for_each_cpu(cpu, policy->related_cpus) {
> -		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
> +		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,

nit: I don't see why this needs to be in the for_each_cpu()?

> +						      cpufreq_frequency_table_max(policy));
>  		freq_inv_set_max_ratio(cpu,
>  				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
>  	}
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index 17beab6eac69..67629bcab646 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
>  	return idx;
>  }
>  
> +static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
> +{
> +	struct cpufreq_frequency_table *pos;
> +	unsigned int max_freq = 0;
> +
> +	if (!policy->freq_table)
> +		return 0;
> +
> +	cpufreq_for_each_valid_entry(pos, policy->freq_table)
> +		max_freq = max(max_freq, pos->frequency);
> +
> +	return max_freq;
> +}
> +
>  static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
>  {
>  	struct cpufreq_frequency_table *pos;
> 

Another nit, given this is the big behaviour change, I would've swapped it with 3/3.
Arguably we could also add:
Fixes: b3edde44e5d4 ("cpufreq/schedutil: Use a fixed reference frequency")

Most of my comments are nits, the actual change is the right direction FWIW,
so even if we will add the rest later on:
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Tested-by: Christian Loehle <christian.loehle@arm.com>

There's also an almost philosophical question about what to do with PELT values
(at least they will decay soon) from a 'previous scale' but also UCLAMP values (which may refer
to the 'old scale' indefinitely now).
Let's leave that for another time/patch though.
