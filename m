Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588196;
	b=as3hYhmJGjLgF/VkCem9hFFp9b9jlCZLafOmtZt06tqJOkWcqN+XKXfzy9x336RwdIES
	 vgtITz58ByDljhPU6DlCfrkUqncGO4qGTe5njNPokSOP3L11gCHhAb8LRDHo9oyYFK9eU
	 nv82quTJqwaN9eYWHSfClvSX4GM+lQlHFNqTdsnkPMcz24prHuHDbOdPw1y6ws4aPt1nw
	 2zSGLmunoFhAODRvtRYVOLkZiKyP0mMFg32Z1W4nKzINwxD8X8jVcKaYZQlRA05CDcOhA
	 uHdex+urmC7lJFM4l5xgXt5X2uYvvK5iuv7PPz7/8SqxEe+Uf1TzuU61aQ13kHoaKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
	b=zxGAh5YBqODDmy9LMqaxPG/R4N5uxXosE+ZSDQ9NGZQafssMmKh8/9L33iDk/e1Eu/cq
	 NdvgCYjaznNdZyuntIge+Y0XfOTl72Tosi5rbaWcgq1zoTv+UrGeaBTAsMqCv2s56+Iv9
	 wNRDQKj4qX8/2rP9HdmTLDbXPZ1UTx6WNfMjsjtSNIMUy1FagA6FsPyX8R0oy/5aGq0VF
	 Km4b1Bj8iPvZF/Poc6SENpIvvFJHKY/8GMIAeHvopC7t3l0vb06Dn1EHQAGuY3u++nhvC
	 Q12yhQ9qDpdZhwEFZeWMrkk3f/Ps9Eop9+O6FkETtrVyleJmKkA+IYSgdGJW3xYMMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="frnQ2g/v";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nv3HpVU+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4547B606A32D
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4547B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=frnQ2g/v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nv3HpVU+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8SJ1471268
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 10:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qwnbec4KoK3eOax7NrQgeMhW
	zVSl47KlkKBN2I6NGF4=; b=frnQ2g/vxIVu65jTAT5Qc5fT/hgt7jS0DYZFZyeC
	dYiF5wxNbhlLC2xJZAG0amgZ3DJhWsUwqQNkrasymPxMykiomPQWhFCtPq3n+MNw
	PJjglBGYrdD2G7PX5nUyusemUaQZJCvtsWV8X2QJxYbkNf5ZLiawAY1r/DZfMVt8
	nLizoAn2NOCNWR7WhMuWCnZ00yFIT+ihmiAe3nJ76mo152yx2wlxVsLhnb7jM/ve
	njVpuwAZK0+MRaheCNYfh/XH1LYOc+9BNeV8IYMFY/OWQKfkutBJyI8vCdskzBSG
	+Kmx6fFBPpKvXiJnkCmliiV5Kii+xzd9OHh+zeFCY4av9A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59qj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 10:03:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1360600b3a.2
        for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 02:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588194; x=1798192994; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
        b=Nv3HpVU+aDF+gaJOq6XAFHfW+gqMhYd5AySte5L4UC+8HR+jaAg9AupnWCq9ZCzm/L
         Gox0qfJSOjJnWBAdOcDHSY/GeoiLTgKBL9g1wJ5Kon0U+5k0JXs5R6v1ox3X9B9crUeW
         QB4JTpzm6ScMTh7zMwklc6p27ljX2QiaIer4o/Ziuvz7RYwBJxd8w/YrhJQYiiLvY4J5
         NBUtEoNxwBrH1Z4BKvPlET1LZowdKsVc+c6CzW+bAqag7Mvu+FidAC3yt61wiS133J+N
         Dlm+Wy1W2eHcnPUZY9sysajNr/7WxNeSkSpTg1lyj9UneNvJQp9CmseH4IfOGA8Avn3+
         eSkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588194; x=1798192994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
        b=WQEORcYPAdquUoyKqT4ZjdRrypvaJH/CYhGLVVhsUrPe++Tf+1sS4Sxp0CdUTZUo2H
         GntyPykSV2hVs4i3iyczH5Pnxu9nquxkKCwVUEzcYuLE5J5QIpwa0s8fho3u7OOMNNf8
         6W7+3B5ywIXlxsy7pxsO5MLY8K36thSChV0DThl8I87ZczN8ZVwmctJB6FxM/tFxKP9U
         ZzLkXmSDs8KFL5uP133bHyEW6M1qukcvV0syNS2DS8sUsXry0c7cICL8/pTpf2E0uaY+
         u3AEyxJZ38X59FWj8IpCxyvb/TpqDwRW7b61+DZC3fAwdBJDPGVljARqKgoBONoKczSi
         H/Hg==
X-Forwarded-Encrypted: i=1; AL+hErH+eJfSAuX+VeO2KSHzzuiti+HP6hkGye/IY7FJFDYUF6iYdSWOp2mReMLE1RVieq0wSW9t7gZn25ptNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeiWFuWgZ3U7ChXBkNUHxFduE2BeLGNeBfnInVIITXnMIM3YjS
	dHIiCcG8D7btGux9+RBlet/yR1SSyIr54dHslptjghxGrpwAaiGxh3PGpA6H/Ot48UHA04ZF41A
	z1mz21M+zboLRRGYfq1KUvoy1QoJYYqYqKKfYpoclSnKFflUd9ziNRuuu4QT4dTLb8w==
X-Gm-Gg: AZFdTZdrq3tpBmXyZH+fwXBn9TzOjhhqgqQ9DVcQKTwGtaU2CSQoN76D6vS+Trx84Lz
	28RGfwfbzGYPbn9UtkZQWYedI1krPAxtoiApmGWWH6tqiy5t4zsUUHk2335SwrJfDppEPLQ7xMV
	womEjlL7eTAaqRFxscme3zsjQToI/HjgbIKLPujuRbBPdA9n/DWJ2XEOCVXwT14Ybg2/licCv6Q
	uskykRgTerT694bQnSDcIVnHg9VMI2M2QEig0hLEO1X7gh8jgrYjTq4NzBUiS7w6gzd1dZPq+wR
	LojaFiDD6z4sLzfuXgUPM5Vf2ioIpDrUV0Sh38Sl5MgUybei4KjYeWxIZZzUA9Dbjjgl9Eshag7
	zsrrCz0GQkV0+gENfsmaaDbG/Qe62xBazzvdc/oLYWjkfGnJPa3h7CrVkMcXHf26YlMlkohIl5q
	HRes0OhQBVHSST9GT5JIYrP158z5oUag6vpYdGBakTW9GRACgzpqVQ4PtynZBnTi2DhtCirqIE/
	A==
X-Received: by 2002:a05:6a00:98a:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f210f11d0fmr3197207b3a.42.1797588194406;
        Fri, 18 Dec 2026 02:03:14 -0800 (PST)
X-Received: by 2002:a05:6a00:98a:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f210f11d0fmr3197160b3a.42.1797588193834;
        Fri, 18 Dec 2026 02:03:13 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm10280502b3a.4.2026.12.18.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:03:13 -0800 (PST)
Date: Fri, 18 Dec 2026 15:33:07 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v4 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayUE2z1t8bXOmmRQ@hu-anancv-blr.qualcomm.com>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
 <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
 <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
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
In-Reply-To: <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8095u1LeTs1v
 pBg8lAKcukl6MtcoEeCuHWsqABa91Y/cFzpdX81vH4971WSPZW+hFJ27Tm1ok5VUP5zvfwUa3lG
 2v/vTex+skclr+VASmtZTbyTEToIWovf7SOiAqEONVziGKd+5HfEXPwqVBHWzzs5wJXW37ICPKO
 K1Gwff49tITzkhP/ETCwzyDQdM4qWMLiTwzmj8nrFuEgQT5U7DQxq+14iY8KRbkL0vTp/amouK5
 C+7fev5KA5Togn+zrFMOfLB1kmhtqnAkQENjdSMWR62cZshyG5ER6YcuR9D9N5VzDK+F06+Itco
 aqXyNtsscsm5yzPDPPXk1ePodIuh89Cmsz6gmf13Ei7qQxAW8nnfQdFDYDK5nkzNwg8eRTMdiu9
 Q1fu6btQD83DmWC2uBATT8uIUjbkwOG5dNDMcrWYJpH1GVdc85VqVuh5orYU7NLfc7nARKesf7B
 cXBNWp79G0R2fbvLMnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXzG5rCdZRe+9G
 ogxmbp9B6M3hum5pI0CMmVHXPZHxk4hkHLHbb3VvIbzvRl24PptPCORloqZMItWuTPWRNRqIF/I
 j+tBZi6r7DPqNI2Oa6kIYcc0p/Nx+/E=
X-Proofpoint-ORIG-GUID: bssFC_7eVhiIUtAwDe_JKoNsX6WaQ_Xo
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2504e3 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=8MUfo8Or5xbBY2s0UGoA:9 a=CjuIK1q_8ugA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: bssFC_7eVhiIUtAwDe_JKoNsX6WaQ_Xo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Hi Viresh,

On Thu, Dec 17, 2026 at 12:06:25PM +0530, Viresh Kumar wrote:
> Hi Ananthu,
> 
> On 15-12-26, 14:11, Ananthu C V wrote:
> > diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> > index 48b2ccaa8c0b..80c3f6b8c3c9 100644
> > --- a/drivers/cpufreq/cpufreq.c
> > +++ b/drivers/cpufreq/cpufreq.c
> > @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
> >  
> >  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
> >  {
> > +	unsigned int max_freq;
> >  	int ret;
> >  
> >  	lockdep_assert_held_write(&policy->rwsem);
> > @@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
> >  		return ret;
> >  	}
> >  
> > -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> > +	max_freq = policy->cpuinfo.max_freq;
> > +
> > +	if (policy->cpuinfo.max_boost_freq) {
> > +		max_freq = max(policy->cpuinfo.max_base_freq,
> > +			       policy->cpuinfo.max_boost_freq);
> > +		if (!enable && policy->cpuinfo.max_base_freq)
> > +			max_freq = policy->cpuinfo.max_base_freq;
> > +	}
> > +
> > +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
> 
> I think I get the problem now. I think the problem is only related to
> software boost, where cpufreq_boost_set_sw() is called.

You are correct about that. This particular set of changes at least would only be
affecting those cases.

> What about this ?
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 4332cb114070..40f0456d025b 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>         if (!policy->freq_table)
>                 return -ENXIO;
> 
> -       ret = cpufreq_frequency_table_cpuinfo(policy);
> +       ret = cpufreq_frequency_table_cpuinfo(policy, true);
>         if (ret)
>                 pr_err("%s: Policy frequency update failed\n", __func__);
> 
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..1ee30d3d7ddd 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>         return false;
>  }
> 
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>  {
>         struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>         unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>          * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>          * it as is.
>          */
> -       if (policy->cpuinfo.max_freq < max_freq)
> +       if (!forced && policy->cpuinfo.max_freq < max_freq)
>                 policy->cpuinfo.max_freq = max_freq;
> 
>         if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>                 return 0;
>         }
> 
> -       ret = cpufreq_frequency_table_cpuinfo(policy);
> +       ret = cpufreq_frequency_table_cpuinfo(policy, false);
>         if (ret)
>                 return ret;
> 
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>                 else
> 
> 
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
> 
>  int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);

This is really nice! It's a lot simpler, and does fix the problem. A small change
is needed;

'if (!forced && policy->cpuinfo.max_freq < max_freq)' would not work because this
will cause cpuinfo.max_freq to be never updated on boost enable or disable,
because the value of forced is always true. But we can simply change this to
'if (forced || policy->cpuinfo.max_freq < max_freq)' to solve that. This will
allow the cpufreq_boost_set_sw() calls to update the max, and others will be still
be able to keep their driver max. And additionally, this will now also allow the
value of cpuinfo.max_freq itself to come down and reflect the present state, which
was not possible before even with the extra stuff.

The other two patches will still be needed, but with this we can eliminate the need
of additional fields to track freq limits. So for patch two I'll fall back to the
implementation that uses a function to retrieve the boost max, and spin up a revision
with all these changes.

I tried running sashiko and it talks about potential boost only freq tables, but
given how currently their init itself would fail, I'd guess they are not in the
scope of this.

With this changes and my fix added:

# cat boost scaling_max_freq cpuinfo_max_freq 
0
4454400
4454400
# echo 1 > ../boost 
# cat boost scaling_max_freq cpuinfo_max_freq 
1
4723200
4723200
# echo 0 > ../boost 
# cat boost scaling_max_freq cpuinfo_max_freq 
0
4454400
4454400

> 
> -- 
> viresh
