Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440181;
	b=Kb5CKs7408cPXizrgLBotUDN0BieobYKd4Okctrcb2E4q0I5CkSO/WYveWXkMNa6S8Q6
	 Snx70rJPSn9fY45sl6cilfWRXx8Gru+cCRWGq4pyy78aJ8lvg+v77utzrTmYLWprz0zI0
	 HMsUEfTy0Hb0mzlqLiumbYpG4Suc2iJg1eYAQemvzCbBq9FYpNX3cvS6Kp5tMsuh/W5mV
	 JZJwYsPeDtBMQbkrA3TWRsEAQ4EXA9tJgVcx3ne54VY2W3M7xhgqVNf0G82N+Xox/W7UL
	 o3L+3O/hHBL5IjxHMX3ElSoBsW4AFQvfIsQp2kgRfWgc2uCX4FB1oGsKUGVpD7E1enA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440181;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
	b=MM1xVi6/ATTffG/gf628zMRgiCiulGxz5X44be4IZL2NqU2OOGl2Y5nymovNhT9BUveL
	 uE2l8xinogcCpBDvxEip2uWcF26n3kbYckPGQBBkilOY5ytdOPAH6u+6u0UIKaG49Ln50
	 OFT+F6MlAJZtAN02gig/CvieD1bs7a2hJfawtz8Zq1hynlo5iYLfqWSVCXHnNIqqm5eZE
	 MUZkxFgVdWkAbIjxc2bJk1ExBgfuTc+VXK7f8VbOvnM/gHRhB1N+4U9WwUwzgQngq1+gg
	 aavawFX05Y6lCUUqs5a3e/7FHDUdMSuxQrKvVVmxGXm1thyDOPfnJBObv7SrAN33vLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PquWaUXA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGGo7EQq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CACC606A683
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CACC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PquWaUXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGGo7EQq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pPT03817666
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=xWHRpqVChOYVvDG9qV6enBkJ
	3tNEOkddcBCedxEciQM=; b=PquWaUXADT4sLNhOckk3+ahjjAk94Rx1pRGusjtE
	u4GZ1V34jTcJeoQESL4hoAU+uifpv9ME0YUecUOdR3UfsrOOyZ+zSxAm1KpuhR0S
	C8GVxAXh+BDlVEWYP17cMc+pXzkkMEDql+PStGBT4wEGbxpNdpNulf+JbKzXZRPi
	HkK2tkxZ3YeYcQwe2Z00VtgzY2q5vxnYeOfUokY1h3iEdz0NiXhalmqtFbAfqvC0
	jqklmy8o4kPmmTJoaNsPp6mVdXdeMUcgjsRB1h54l5DYndmGIovEnas5o4xk0FmX
	muFs06WVd00AEyP+Sh3O/gUdehWf1ZcMarpWyqViTPMVtA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym7yc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:42:59 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso57065045ad.0
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 22:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798440178; x=1799044978; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
        b=fGGo7EQq9gSER1gtMGBYHhz8wmRLFVGhKu2RjwqGuyyo9F10uInlu97VJvdvCQh/gF
         eOzzXNPxRpLDmyxwniXZFUxJuYEkpQHLiGLc3FW8b1jq/J2aChdbWw/Ir8OHQLgMyxiR
         lkD09PKlVDCvdmDiGSegtK8v8XWtrqL32SekwFWn6eSsAQuK4YTZM0t4VxWp86UPdxTN
         ZAR5zzUuMrr3TapSrhJTxCJxv8yNe7KnbdNmPr7Y9XDX9TQRA0WgzVADqx5aJHV7OyFt
         +cfYHMQbtadBs3A8rq1QOgsbbZWHQMlQqQhUMXnYX167MOIkHzFi6XVZurXeelSa4RQb
         uZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440178; x=1799044978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWHRpqVChOYVvDG9qV6enBkJ3tNEOkddcBCedxEciQM=;
        b=2HZ4MT0WMs7Xuc0ZwD6nSjPTMU6dnQw9F4gDpmC8vQjZWgl39Ou8qqNeL4hlhtkiMI
         kETD5gCJv6m2Mo2CW1JERQzkoZNirpNU1PTNEdSnyEwXb6e1B5wdZr88sYcJ8Y6KjA9P
         kehHdOYxwd5x0TvbNlX6axqEnDU2X9RbjEoaFzP5SDZOtfOlwO0YTRgZL/AcDxhS5ykm
         X180pj6FtQChuBw8P+CemfvqIF32ZxqrvEfbFEasST1A4hIqYhoIwrkS4Zo7bfeegBHz
         YTH3ukp8LAIDouVgHy0PstT0o6/hfr/18NYVjksb4jq4u+xQ1+UqNJiCOF24s5pGw6B8
         hbhA==
X-Forwarded-Encrypted: i=1; AL+hErF2Bx0PO/wilLo0IHUmmh/VWb3IQVBhjDkToWQLs5FQwF2ST/flBAPP//meewjfGuaS84qPYKOeqzhiJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFnQdLX2vL91fDlHS/BhjIDtGJ9wuE4Re4M+Cl8Z+SAA//K3DGp
	60KPPbH5xFPq5agOZA3iz/i6YvalMg/jj+qSVjNl5DAyXlvflbEdPh3AcNfephFtu1BdkEsZPsM
	LA/iWRpe17Dtag7+tRE07rsWASWJDWSYOIRCruSN9ZKebV93Vcym2OTTGxRRWjgrNSg==
X-Gm-Gg: AZFdTZcQUsniEjQTJMVKBKtw8C65JdfwHDMhpyWazxLJAJGvqxyxyQtzQuVWhYzsi3a
	Krkl8pCtytLXawumPvXfqdHHpvN34uNDJuOPwl2YamC/wWpVOjbEu506cf7FhcHUAu/tFRSgeOk
	KdeMVbTjcQR93C+sh6u76GM4Pb2mHoiSdmGdWkakhxRuB4RwyZg0IpMTjbY+mxbUB3w6tlmOs9p
	PaRNia0IClGhm0GddUqfBBqbfKNmPN929lGWjqMb3XkD2h3RixPf00Ab43CHrVoOceUPGObbSgy
	UUTDn87VDjS7dbSPhUvSp1XHFNWdhuKDR0mvRGuFZjuE1dnJhT09hORrvOs6EyT6FanJ2Fr7NPE
	smTkdKXaPfwDqFMq5bFZMiNRmG8cUjKDacCwIv/o309LIVZDQ9o1oSJyhk68rPwK6aWJpW4IkMN
	Oh9eChC15WWx6QdOLrSd8Tn6zzoBR3UsoVx1OW81l7oxnVKaPanwKFM8vnNnL9tOKdZrIZ3wjQV
	w==
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr139003235ad.16.1798440178108;
        Sun, 27 Dec 2026 22:42:58 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr139003035ad.16.1798440177610;
        Sun, 27 Dec 2026 22:42:57 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm140926595ad.20.2026.12.27.22.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:42:57 -0800 (PST)
Date: Mon, 28 Dec 2026 12:12:50 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Christian Loehle <christian.loehle@arm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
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
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
Message-ID: <azIE6jf65uFXO923@hu-anancv-blr.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
 <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
 <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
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
In-Reply-To: <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfXy8wqZDbsmPpp
 qHsKGvswgLYJt3ih3aUOAxiUckuHL9MRd2oUFOH4Ir76Ro/V09dPvQ0CEeM0PQIB4DBGETRXN6Y
 QXl3r3zOJeM/ZXSzoq8/M7GzkD53rYk=
X-Proofpoint-ORIG-GUID: N01hhJSl_3inFoKpF11MPzt-dqlrJzZZ
X-Proofpoint-GUID: N01hhJSl_3inFoKpF11MPzt-dqlrJzZZ
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b3204f3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=Uj37M8ybHeN1t948rDIA:9
 a=CjuIK1q_8ugA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfXzLTQmseXnpjA
 rcfQagh9ijZ97r+SMWguTpR8yQpa/DdRojRS3QbVDm9+cdOa5Eht1HjbhM5o/zGqyc3bfLqEfYN
 IIHyPAOktfgw7I76Y5u+jPv8OPso5b3BC9efJZgZwuQdV+Evhq+ym8bMmLTe5P2J7POM/tG+X6I
 gXzv8Cm9RzZntPyCGOLsf00Fpt6YYm/l7yxcXoP9jG8CBSEm/M9e/i6mJHj3c6dcihRSqqlzUW6
 A0KyPcuEUncqQxy16CAVfd5ryBUNL/PvwHajr5e9661m154MCvpOPJM0LC1hM3hfh3ddRIqRT20
 KGMhM+c6Bun7KhuTbT8Fx9hDdVQ6NbolJRwvlpgfEM3R3wvMspgC41aL0j8ZWGb+vP3UD8dexD5
 kkdAU18190KpMS3GwOnyCGhbfST6i+pr4Fr+wdMIrqfXitcm85p/PJUc86Sgjo3i4SX2EenCQF0
 /8fB/w7ik2d2U61ZZgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280025

Hi Zhongqiu and Christian,

On Sat, Dec 26, 2026 at 09:58:45PM +0800, Zhongqiu Han wrote:
> On 12/24/2026 8:23 PM, Christian Loehle wrote:
> > On 12/24/26 09:03, Ananthu C V wrote:
> > > On DT systems, CPU capacities are normalized again once all cpufreq
> > > policies have supplied their frequency references. Policies initialized
> > > before this final normalization have already computed their cpufreq
> > > pressure using the previous CPU capacities. Normalizing the capacities
> > > does not refresh that pressure, so the scheduler can continue to see a
> > > capacity reduction calculated with stale values until policy limits are
> > > updated.
> > > 
> > > This matters when a policy's maximum frequency is below its frequency
> > > reference, for example when the reference includes boost frequencies but
> > > boost is disabled. The resulting nonzero pressure depends on the CPU
> > > capacity and must be recomputed after normalization.
> > > 
> > > Update cpufreq pressure for all active CPUs after CPU capacity
> > > normalization so that it reflects the final normalized capacities.
> > > 
> > > Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> > > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> > > ---
> > >   drivers/base/arch_topology.c |  7 +++++++
> > >   drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
> > >   include/linux/cpufreq.h      |  1 +
> > >   3 files changed, 32 insertions(+)
> > > 
> > > diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> > > index dd5bd1b73c43..d88f00943ebd 100644
> > > --- a/drivers/base/arch_topology.c
> > > +++ b/drivers/base/arch_topology.c
> > > @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
> > >   	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
> > >   					 CPUFREQ_POLICY_NOTIFIER);
> > >   	free_cpumask_var(cpus_to_visit);
> > > +
> > > +	/*
> > > +	 * The cpufreq pressure of all policies but the last one has been
> > > +	 * computed before topology_normalize_cpu_scale(), so update it now
> > > +	 * that cpu_scale is final.
> > > +	 */
> > > +	cpufreq_refresh_pressure_all();
> > >   }
> > >   #else
> > > diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> > > index 994888e16708..fd565b7b8fef 100644
> > > --- a/drivers/cpufreq/cpufreq.c
> > > +++ b/drivers/cpufreq/cpufreq.c
> > > @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
> > >   		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
> > >   }
> > > +/**
> > > + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
> > > + *
> > > + * To be called when arch_scale_cpu_capacity() has changed while the limits of
> > > + * the policies have not.
> > > + */
> > > +void cpufreq_refresh_pressure_all(void)
> > > +{
> > > +	unsigned int cpu;
> > > +
> > > +	for_each_possible_cpu(cpu) {
> > > +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
> > > +			cpufreq_cpu_get(cpu);
> > > +
> > > +		if (!policy)
> > > +			continue;
> > > +
> > > +		guard(cpufreq_policy_write)(policy);
> > > +
> > > +		if (!policy_is_inactive(policy))
> > > +			cpufreq_update_pressure(policy);
> > 
> > Nit:
> > Doing this more than once for the same policy is redundant, right?
> 
> Hi Ananthu,
> 
> This refreshes a shared policy once per CPU. The "cpu != policy->cpu"
> skip I suggested in the v3 sketch [1] avoids that. Could you consider
> it?
> 
> Also, it might be worth holding cpus_read_lock() around the loop, like
> cpufreq_boost_trigger_state() does. Otherwise it seems hotplug could
> move policy->cpu behind the loop and that policy would be missed.
> 
> [1] https://lore.kernel.org/all/fbd7fe35-5e14-4589-a072-909e49a92e76@oss.qualcomm.com/

I will add something along the lines of that (or that ;p). Thanks for
the reviews and suggestions :)

> > > +	}
> > > +}
> > > +
> > >   /**
> > >    * cpufreq_set_policy - Modify cpufreq policy parameters.
> > >    * @policy: Policy object to modify.
> > > diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> > > index 67629bcab646..62b446daaa3d 100644
> > > --- a/include/linux/cpufreq.h
> > > +++ b/include/linux/cpufreq.h
> > > @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
> > >   void refresh_frequency_limits(struct cpufreq_policy *policy);
> > >   void cpufreq_update_policy(unsigned int cpu);
> > >   void cpufreq_update_limits(unsigned int cpu);
> > > +void cpufreq_refresh_pressure_all(void);
> > >   bool have_governor_per_policy(void);
> > >   bool cpufreq_supports_freq_invariance(void);
> > >   struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
> > > 
> > 
> > Reviewed-by: Christian Loehle <christian.loehle@arm.com>

I suppose I won't be picking this one up, since there will be (some) changes.
But thanks nonetheless, Christian :)

> -- 
> Thx and BRs,
> Zhongqiu Han


Best,
Ananthu
