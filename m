Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439949;
	b=cOHR1H3x+R08RvXHhG9zMBFgeIKvDEqnMmFkxcal3MYv/G5rfBSzx8ta8kP3Ab3cQCRn
	 POwLP0ea2VimCE4j4HlDNFyubhVMPIwbvVLszco/L1xz1Qk/vkhtgHxV+SC3BiSvVASiw
	 P1wUoDPv+Ji1BwKKuddeWHo29DHMeqDBR6IlLVKGgQBDmfZZOQCbkstcGjIW9JdSHeozn
	 QYG2y3acPKPqlJM5XVBG6FNEIdvKUS8JyqZepUvLFppAKhvi1bamXVZMa0KpZDslHxDnx
	 JL/FKCzssPzSkDeKgXfbIgvJwhX5/cLJVVM5m73xZThWnRGpAoNJixZIhVSx+CVH9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pyq+7XpS7LxcMRByFTV8DSLoZMK9b/SsGrngEIFqysE=;
	b=sy5iBGKDajwoueRmmA4K4TbELG0Qe/L7Cq6SWyY3DR37oDHv4mWIcmDr4Tsmy2n8l6Fy
	 xHM4lPZtfATyj2RrPdarE55mzeR0KMUVyaK2iWd7VT4CuNfUfKuZTNMwmizZIghp/J/aD
	 /9NHXhsV1dGzQ1uRHnrYp5wfFulfRFUf2pQJcu6Hm15c11LRcwndUyopMs5iCHxnMqC61
	 YAxK+DOALi6dFdyUGz2v+Eo8S4cEr+2SdBHBcbZb++Ju+Dq01OcUHW7TIbUVLJd8665jo
	 xNxg16oev7kCw3HlVkwdxYQufsyKJg/9kPL+D/Mb9VPOmn/tmLAtNUyzYfAOKHMk6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+pDgu27;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Dqx/o/fR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEFF606A684
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEFF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+pDgu27;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dqx/o/fR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p6ir042072
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pyq+7XpS7LxcMRByFTV8DSLo
	ZMK9b/SsGrngEIFqysE=; b=V+pDgu27cjtWUeYHeUC3NnHU2ajeDMu0ok/WrhRW
	WC6vf+9Ndbe+KbGz49Ci3TELmICM4RdoNSQoSQbNQBfWuZF/qo7jcybrYPAshLuh
	1NsPPZarBAnkroRYjph56YkXZspU9UckO/AFwPJ65nbpVlZBEH4PQc8QohW7zidK
	baSxaCpFd5ZyEJ+sDk2qgzGK3dLjcZj+OKTycK03lYvcRUdPd/x7/QQwE6YQGWXY
	7HW2b6/xMFQj+Nx20qkmKbFbg1jWFCSu1q7ed7PSbmB7hyeHLlPr5ZYOZpd2R2ko
	j2wVlDeNLkUD9hcrkHQMhJxEEHfxFdwiXfGR0nj5tPGg6A==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjv3aa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:39:07 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so4084020b3a.0
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 22:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439947; x=1799044747; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pyq+7XpS7LxcMRByFTV8DSLoZMK9b/SsGrngEIFqysE=;
        b=Dqx/o/fR5WlCF4nvhr9Luuyx7S76mqdUdyqGmrHv4VNWZatDHiCi+5ZzQ0EFWiyj0p
         R4D09u3QU2noS94+WcLrqVlTKf7C4tKJS9IPWebJzRruDm9dE68IkponYrnHKK7oBfPS
         kF88wpOv1+8VPWjgCu09r7qx1tpNGinbbfjaLGtWVam4Mn2RWuRCcleZw+oAfPgm9sxm
         GjqyLMb4PSn1UjlWSJxyvZG4pHx75P+yeBsc2/qqSro4turXJhEKBMbrNdAMOG6Wt1g+
         7nqTEivhICpgQ1uWCyJrOjWAAFfkrOmN4qQhgtfk+EqDjF/XrIlN0HgCLDE/1h++VT1p
         n+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439947; x=1799044747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyq+7XpS7LxcMRByFTV8DSLoZMK9b/SsGrngEIFqysE=;
        b=rNge28n627BASeHpmE5RA1m9hOfGsSifuy3qZriHO7aHxERyFc2htiyL70VBfpuBiA
         W81KRtyQGlBSud0s2p0vpMW+GGJaDXGTaoYMWvAvhRpHYVYQJXgSWJyum4rbZHkBRUQx
         RHmxLuMIwTRBpxGOH3Jx1KH5q87a++oLZfGdo9NB8QXOiy97i03cQqZxIy6W7Bq0cC5x
         615cltbH2EqmIGkbVND+4Y+9o5otugki+D51k8IPDLuf85+bVkRhSIixM0eJCM8fSUw2
         +UjrBWX4yWTp+XDHk1ZwYxZxWdnPoKPKqMVQlyppCBVeMGo8t/MRbv5//2XT0+YpthIl
         pVTw==
X-Forwarded-Encrypted: i=1; AL+hErG3WpYXZN82vTn6pvR7WhT2/3kCo2dkNHm6TDng0VpJ6zxIvvRwI95YTYPsAAxdwFo3FKEqlz7JWAxqmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhh4HPg3Fm52wvTFqCin24ej4pyzWRrA+AlbinU3ZzqenmHyMY
	F84RaDV0dE7G0lIoP0cpFeJJ0LSAS9y9m8hTvKyAz3CLA+nDZoG1jHtlpGknGz8qBQSODqNSCAY
	yvDbYYtya2b9QikNevJQYQ+ieIlIc/LwbtOnx007CJgCEUCkCb1XzYIaoUnpHRjfWJw==
X-Gm-Gg: AZFdTZcSeaCPA8MIUNpp+kswX0ioQaBLNCnDS+efZQiqUM83J2yCxTM1C/bR5Curvz7
	5Z6Tkybvbro6VrBvAg7/jhk+i0B/KaYLC9CMJ9cwFvuWK/k+WrWTAT/DjBctRXWNLi/PDteX+hX
	i8dU/YMgFLKXqz4snLjxBaGDcnYv0/k5EONpWILa7CJCf4yYz1qfN3olyh6yGMX/dYMXJLPMegR
	Gm4OJcvfnLOoVV8yETEhZFt3guLr71wPdnvceqk40lXmv3axVZt8Ew0vhtEvVeCwaC6VCJLSQtT
	sdJFicu7rj1tmVNdG1NKyuFU5eB6zp8tRqc9N6p2Gky8wN81mEmXaaOI737cpPa4wuxovg/9zos
	iTP+Fq438Zv67vfmkiFRN5WALGjgwPNdb8aijbHikoSddV4d1fSgDcFd0f6o1YNavXv83BQD5yY
	54lIQ38ei2GDViKamp9tRE6roSA1SEMYq+FeLIhdura9KlxUWHTPXPYr/fv4KfZtBxXsxsHFY4U
	A==
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr147446825ad.41.1798439946540;
        Sun, 27 Dec 2026 22:39:06 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr147446645ad.41.1798439946064;
        Sun, 27 Dec 2026 22:39:06 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm35212975ad.4.2026.12.27.22.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:39:05 -0800 (PST)
Date: Mon, 28 Dec 2026 12:08:58 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Christian Loehle <christian.loehle@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with
 highest available frequency
Message-ID: <azIEAr81fGR_UYdZ@hu-anancv-blr.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
 <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX5INq+zyrGf4k
 PSDz4KTUkeoeqeD0/Y4KpgVbvZCBBSyLBljK0QaorOIQxHj7SGEOrslXyOaeP1/9ozaH8WHVS1y
 U3hOOlbZk0+OphrxUHuqxNcS0IsWWyU=
X-Proofpoint-ORIG-GUID: 4sVlK50TV5rzeQN8NUqpR6CM-8kTaHPX
X-Proofpoint-GUID: 4sVlK50TV5rzeQN8NUqpR6CM-8kTaHPX
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b32040b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=y51DmutGtJDRH6Z8kE4A:9
 a=CjuIK1q_8ugA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=cvBusfyB2V15izCimMoJ:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfXwivLr8Ycx+ZF
 EaayXL0OUU8KhtGxwlTjXYViQ7l+PDVYE2q4s2VrxCGOn+OJb+BXYJMMPc6efcnhKb8RVOrBgv9
 W5Om+TXjVViMx4dnnrOhMv3MX1ch5pcDoBdXeC/+uTJyMnHY6MoVqikAg37lDa6CIGVvY9Rv8cA
 jUh9BtIzS0IsBzG8/kDTFZkBvtv+Vck0sPpkemN3r1JyIUBVlnQl1vAfRXTqb7N+5xrQ5ArRmaM
 1oBVZROzppIGh/qnYUAKNcekkt/NDIMk57pLqnzVQSfWp5THWWIiJljRH3lYN1v0pJyBKjgWyLt
 EF7VTYEuqzVVvu2NYGzt6WQawwWbgub0XXAuII/XC3d3v9fkhev5SFvBg/IyU4vK4+z7/9ENnl0
 NYseQw68NQp8AxER8tCZTBofPIs5uD+qMOmaHzCsS2I0z5GuorvnelRZs1rzTptqJWDv14bJIpC
 VnOIEYzuxrgCN8Q1QGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280025

Hi Christian,

On Thu, Dec 24, 2026 at 12:20:45PM +0000, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
> > capacity_freq_ref, the per-CPU frequency-invariance reference used by
> > schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
> > If boost isn't enabled yet at boot, max_freq reflects only the
> > non-boost ceiling, so capacity_freq_ref never learns about boost
> > frequencies for the policy's lifetime. Enabling boost later raises
> > policy->max, but capacity_freq_ref stays stale, leaving schedutil
> > unable to scale utilization or target a frequency above the non-boost
> > maximum.
> > 
> > Seed capacity_freq_ref with the highest available frequency regardless
> > of whether boost is enabled. Runtime enforcement, still handled by
> > policy->max, is unaffected.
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

That's a reasonable suggestion, let's see what the scheduler maintainers
think of it. Any comments, Vincent?

> Documentation/devicetree/bindings/cpu/cpu-capacity.txt
> already implies what this patch is doing
> "At boot time, the maximum frequency available to the cpu is then used to calculate the capacity value internally used by the kernel."
> Although arguably even that could be clarified now.

I am a bit split on this one. Technically, the description says everything
correctly, as we are now trying to use the actual max freq to calculate
everything. But then again, if that frequency is "available" is the question
there. I suppose the current description is not wrong, as you alreay said,
so maybe let's leave it for the time being.

> > Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> > ---
> >  drivers/base/arch_topology.c |  3 ++-
> >  include/linux/cpufreq.h      | 14 ++++++++++++++
> >  2 files changed, 16 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> > index e51fc9f5e976..dd5bd1b73c43 100644
> > --- a/drivers/base/arch_topology.c
> > +++ b/drivers/base/arch_topology.c
> > @@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
> >  	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
> >  
> >  	for_each_cpu(cpu, policy->related_cpus) {
> > -		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
> > +		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
> 
> nit: I don't see why this needs to be in the for_each_cpu()?

Thanks for nitpicking here xD I actually calculated the max seperately and
used here first, and then dropped it thinking "maybe I shouln't just convolute
this area" (it adds like 2-3 lines). What I didn't think of when dropping it
was, what was supposed to calculate the max once and use it now calclates it
for every cpu! So yes, thanks for bringing it to my attention again.

> > +						      cpufreq_frequency_table_max(policy));
> >  		freq_inv_set_max_ratio(cpu,
> >  				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
> >  	}
> > diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> > index 17beab6eac69..67629bcab646 100644
> > --- a/include/linux/cpufreq.h
> > +++ b/include/linux/cpufreq.h
> > @@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
> >  	return idx;
> >  }
> >  
> > +static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
> > +{
> > +	struct cpufreq_frequency_table *pos;
> > +	unsigned int max_freq = 0;
> > +
> > +	if (!policy->freq_table)
> > +		return 0;
> > +
> > +	cpufreq_for_each_valid_entry(pos, policy->freq_table)
> > +		max_freq = max(max_freq, pos->frequency);
> > +
> > +	return max_freq;
> > +}
> > +
> >  static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
> >  {
> >  	struct cpufreq_frequency_table *pos;
> > 
> 
> Another nit, given this is the big behaviour change, I would've swapped it with 3/3.
> Arguably we could also add:
> Fixes: b3edde44e5d4 ("cpufreq/schedutil: Use a fixed reference frequency")

I don't really think we should add a fixes, but I do agree with swapping it with
3/3. I was thinking the same and the reason is what Zhongqiu has mentioned in
the thread. This one will bring up the stale pressure problem, so ordering wise
it is better to never bring up that issue at all.

> Most of my comments are nits, the actual change is the right direction FWIW,
> so even if we will add the rest later on:
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Tested-by: Christian Loehle <christian.loehle@arm.com>

Thanks, I'll keep them for the next revision then :)

> There's also an almost philosophical question about what to do with PELT values
> (at least they will decay soon) from a 'previous scale' but also UCLAMP values (which may refer
> to the 'old scale' indefinitely now).
> Let's leave that for another time/patch though.

Best,
Ananthu
