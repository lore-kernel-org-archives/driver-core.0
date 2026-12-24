Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101316;
	b=a1Yhnr+O4/dtm9d+uz7BjOGl6NuchZydJ5/4qdnQN66/Z6hZN57wRsCJBaYcuLeozzX0
	 2AKDc1gD31dHwBMxTXaPGBbIBzu8nacspcahaCU4yzufG1WP2GFuygf2kWsll731iKsWB
	 A8dJqRanT2SBbigTpy8IUR50DBF+7h18Al+cdM4EeUVAWgpaRo8Is+2eHjKzL0nkidEJ5
	 DPGr1y17pa6XeQzG9fShiu18l58q2LVfM07kQbJ0S/v14uWaGunNOykEAMM1oMZkL8QNF
	 ouArSdmSZ0JJuqbbP2dDxWqS0EPZ5vJFR56U7TCQQoJBjnXX3v3NaCJltVNVWCHG0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
	b=CgyPN0vaTgMXv3V9CSuztfXdvlmY7VVV7s08xjz5xhuW3LwDSZqcrl50n1mAdBnfo55U
	 Keh5Wk++8y7Dp62o9ob3lTzYMJH64pS1Flt783XxPVc2JXFGZWR2/RKNrVrMafAHbqu1G
	 42W4yWS+sm3SYdeAnHwuwwtyiz+KezF58a4np8JZ3KndWRuqsVk/HoTMz56h4G3PHWAAU
	 TrtSVw1LDkOtUJjj0BVeY66VD9zFrBOZC9QB5gsODOHAc8G1P3QWd/D4CWjofdW0meGU8
	 Vzb7A+QCxF4VuVhoH/8HPZdaBxWY9lcT0bWhfpFTbScMmDHZBY2pyd7okYViYqw9huA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5LePXCD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzsKP09b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2EE606A333
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 08:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2EE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5LePXCD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzsKP09b
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSJE1470576
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 08:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VY+1cgEKH5nryJAzoiJOSz1n
	heAB0pQOzvakpopaPk8=; b=O5LePXCDomTPNCrFjbQz+Sghnxm9BByqr7gb/bPx
	SlTaJSdj+Y7E9qTpKYIKNj/YC06GwMLKi9b4TSHHqPXctA0ZMoj88JsikaRJdS4X
	xo2+/HtTwSpQqbzre+kKfCZyaPG3GJ+sMKvGaSY/AO01MZ3TUZWOrBK8zm+L+NpC
	PDZcF4jq16Y8975Z1eX+r/aCDBDl4PL+y4hfQmguBZYnY18gLS6zkuSLpA9AJx9B
	6EH5voREvwC9z6ZwTr+WKPsfpQlJKAiAN8U7wZniufCw6Qz7XiMj/Z87yeoj6vqK
	k51DH2XKuu0CCAZ+cIRfvXolxiUtjH9KqW/wsJL/ypVxRg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9bb2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 08:35:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so2342820a91.2
        for <driver-core@lists.linux.dev>; Thu, 24 Dec 2026 00:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798101314; x=1798706114; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
        b=TzsKP09bgvBjo3sSjP67kZa43LtJcdTJQcLBCJqQBPkPmfrouS1MgRbFj4JRXYGNug
         nn+Ws2qBSW4hCKpvqZIWMQnPfCdehgeRKJQszdRg1jdFcc39WOTiCLevtmqn9xXElXr4
         BXUcYfWYK94BPt4prcUeaPq2At0qhZLJXwxcksJPo5c9Czk+d81DNhcO8WJGZQEIt2Cu
         0razu3uTOzm8AeZ+2xe9bl373+4mxv8eLnlKTb6bT1s+MTiRonKpXv0rRkKxQjOXRDa2
         xZBfjAnGHwAmHZ0kD9caaJXhquV2zSTo3rcZRC6curB2I71rqsHFtAo7hoWKQCSPBrxz
         uKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101314; x=1798706114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
        b=lPFEcDBzZDSEG8Q8b6b2yZp0vHd/7u+GVNQCj0N/uGN8zhuz+J0qHEMwOPqIwGtVj6
         QTSFfCiYU6Rzd7Rba7z0et0BYddWKHHiEsx6Wz18bs/SAHq+09YuHyFrLeYX9/vH4B9d
         0RD1IJCO6PrMeR9+dHrF7aZtTRn5//+ZSjGYc8F3gVjXnE+u6WLXUR8EMqX+HbgC0atM
         TIRkloBB+3SN8DazU5Hwyzke3fZFAd9twWTy4iLyZLPluMLMmMANA7JJ3as/QuGKGSfv
         aiGoczG7EoDA0coByXwcMwHQBDrJ4tKkbPyftMfsUDqzg2V6TS4bPakTwqrcDPRLC/cO
         oOTA==
X-Forwarded-Encrypted: i=1; AL+hErF+x65Sz40w3pwF8dA+XltGMQ9y4j1+sRFAhjAV97ylcVeeD41oieIFoW6n+cR/Jx2/asDd8oSWzfaGyw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEMhxR+lcaRMX+i+2b0BQW6z9fZPVQ24hAZOeue1TqKbfyfckjN
	su59c8c+HigMwTS6F7yF9XoAJxHxCCi2pMA3Rmu6l6cyCiBXrojI9eCTg2zgWcHRqeBboq248B+
	v1meZzfc1FPAs1IbOxlsPjav+LwapK5xBmES2d780sMeHBh62m3vDAVfybTH14UVfgg==
X-Gm-Gg: AZFdTZccpPQcZBl4YVfDvQ6GA41dxOrq3TLjN3C+rdBIv/44V7bM9dJkPMG9okDQNVG
	yQ032xmIJV3XeNXpdTXtPblWPHpWQ9d4pSiSY35S0UAv9TTAHL6O6yLNvxgdqkOBMxg85/hBMMe
	zQDIpMdHKguPOxdH9rzcvnlkdvOIHTzT96PxJp5IYy7lxKKZaYzwxU5wtEeNrzW+ZfAOxc7xr1L
	9hMEAIFPtvwxMVBza5fCC7kC/V3y1v9EAJ4YfiUtuV769XTwBC2AuXBn/IrTbpsYVw9Z8+WO+kE
	fM/8sHQ3IP4/Wj6kMxnSRgsyUya2MnjM0zdxVyXBS7B0ot/QKOAQRPEzOP4/5aSiW0ey2iPTkNY
	u3VDoFgawa9gevyzUoHynD3FT7Vf8gKgoeItcSZ8+3QKNkiWRqBwH460XsbyOIIz3gxLGpiGJ/Y
	C8m6FZ0lZbHHso3OoAVdhfGrEmWOYR3nFI3gBg7KL2y199Ip/9iQaAWPc3qY5fiNmT+D9eLfzIg
	rQ=
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr6393049a91.48.1798101314401;
        Thu, 24 Dec 2026 00:35:14 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr6393030a91.48.1798101313834;
        Thu, 24 Dec 2026 00:35:13 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26534904a91.1.2026.12.24.00.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:35:13 -0800 (PST)
Date: Thu, 24 Dec 2026 14:05:06 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Christian Loehle <christian.loehle@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayzZOnHR4KLfeRwp@hu-anancv-blr.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
 <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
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
In-Reply-To: <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: WN1hPM_LyUI3tHb4jlGg-XtI90MaIqz6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX1VaPkFM78Spy
 El/2HG9zfzaxdCaQSxlSNBLMrCvSe5Xv0Pbg//Prue6MaR5T8tpK4IoCRRW7HTrusjES8vKf6PX
 SBgJDH3U5PFpQBg8GfFU0EZGWklylJh/23rYZWDyYG1Dc7sGIQDY10cxL4CzHTh4OEE5ItRnMjs
 5Ck83qbrYqAVcSiAvGqVpm948Oce1/Jwy0qxyIXxeD9mn6Nf190Io9kKHgdoEXR6COxO7wMI3DG
 Hh6aFsqV95lAmo7Fa2vrDXrey6wgGf51SAMDC9FAfVXUHtI/oL1RlqQyYKv1MYZaI1xrfv3CcPE
 3V1WxFrcBMQV7fl+lln5IJbI5Uy4+8fbVXGD3n6+7HN+qRWImEjjSll5d+YhBdSBEEmrYBruT3G
 FK+SzJqNJn9a7NLhuQMpwjJ1jlmgHOBCsyXyZFS1WCumSHkkNQ2XotcZKipBZSKM+kj0/653kJE
 bmVsO1ji3+53JBLAU4w==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cd943 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=F2RlXp15rQ03n__1GQwA:9
 a=CjuIK1q_8ugA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX/3vg4BvP7uoR
 TNOhTKjIu2xJXX6UQdVei+Cjwzt+x2TPsktu36wF9Y9K+Lwm/0yk3Ce/+rMia8fmsFXkM9SNq0o
 vU5l4yo/Qreil/tbjcbnI5OiLNiCQQg=
X-Proofpoint-GUID: WN1hPM_LyUI3tHb4jlGg-XtI90MaIqz6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240033

Hi Zhongqiu and Christian,

On Mon, Dec 21, 2026 at 10:21:42PM +0800, Zhongqiu Han wrote:
> On 12/18/2026 8:38 PM, Ananthu C V wrote:
> > Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> > max boost is known") introduced a guard for cpuinfo max updates to only
> > increase, to preserve driver-set values above the freq table maximum.
> > Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> > init") dropped the 'policy->max = max_freq' assignment from
> > cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> > path for cpuinfo max and consequently policy max to be updated, causing
> > both values to be stuck at boost frequency even when boost is disabled.
> > 
> > Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> > use it when changing the software boost state. This allows
> > cpuinfo.max_freq to decrease to the highest non-boost table frequency
> > when boost is disabled. Keep the existing guard during frequency table
> > validation to preserve driver-provided maximum frequencies.
> > 
> > Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> > Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> 
> Should the Fixes tag be 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS
> request") instead?
> 
> My v2 test [1] only read scaling_max_freq right after disabling boost.
> At 6e39ba4e5a82 that value is still written directly by
> cpufreq_frequency_table_cpuinfo(), but boost_freq_req keeps the boost
> value. On SM8850 with performance:
> 
>   # echo 1 > boost
>   # echo performance > policy6/scaling_governor
>   # echo 0 > boost
>   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
>   3916800
>   4185600
>   # echo performance > policy6/scaling_governor
>   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
>   4185600
>   4185600
> 
> Could you double check on your side? Sorry for the confusion in v2.
> 
> [1] https://lore.kernel.org/all/4f0915c0-5950-4e45-a72b-0db2942f00b5@oss.qualcomm.com/ 
>

Both of you (Christian later in the thread) are correct here. The commit
6e39ba4e5a82 itself seems to be actually documenting this, albeit with
different intentions;
from the commit message of 6e39ba4e5a82 -
$ ## With the patches:
$ echo 0 > ../boost
scaling_max_freq:800000
cpuinfo_max_freq:1000000

I will update the fixes tag, thanks for the review.

> -- 
> Thx and BRs,
> Zhongqiu Han

Best,
Ananthu
