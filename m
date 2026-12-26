Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273942;
	b=TApd+PbP+xvLnOr6pxn+V/9RfbYr0L+g7G9FGGO8z7TwQrOqroAx1Wj6OFMog4NRCuK2
	 xs4/wfczTdEYlzaOW1ydFnpr7lLkqB4306fov+v0tVG0EJH1WKiC+Iq3hhUcEw/pnBvDi
	 CxrIpedzVAzpZrPlxaAUIHL/4bZ6e/frjAnJfvYu5x0QkqaXU4qMXljxMxilW9bIdUgU2
	 My8dfZbOKGnOxhAonWyOf81/464N2mafY/PGOt5aXb/lvVqrDvNTDSox0f8c507U0Idft
	 ob0qG041nToHDiYnrRKO44lXCTfndvtQ/qHKTqkiRG7PbYmFPeGygXPJIUZ6/esTkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=;
	b=Obygo1bAJDrBJBmDELO/GNPUAvn/N2qI4JpVM84o1x/yUN5T8E5ZVNaGJvg1apdp8HGZ
	 KTmObX/zGZXFJpdmMjOpVMh4SZGBBUO8mv4JE8+c0/r9s54Au/8oJgoIphZQm8TeR5Zlc
	 DHDu1+mB4LOF+wHGuDh+DsZ4gsvtnQHXWJUXJ7FochVfpoYWuoaJWIPF9t+WzqvnvFLoA
	 ehnPF/SNXCaIhuXbz0ZCsSj0XKXs7oA4GKt83qVxhy0cDWYQq2rOzm9yd/UpgFQV3xGe1
	 R1vpv3yTa3Jb2YCyckFPjg8OCF7W1BVRTZkmQJF/jkG36gIfl8hGyCGrmUjYTUGXz1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FupNJrY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFwlg3yf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2717606A31F
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 08:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2717606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FupNJrY8;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFwlg3yf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7a5Ri2915660
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 08:32:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=; b=FupNJrY8U2GHdZ1n
	F5jsilp5iQhWfS8998wzdo7HnWthuIZ9O0dof6YweQzotXS4/q9OKPKqpWulQDjM
	F4/QgvHsJ0/0JP3rTacZvs9nvdCBZjjXK5yvGevq6SEG4gsuE7vpi0v4o7/vGnfq
	RgiA8uCdqYHAxPOBhpEv24jV2HJD4rr5YpMKZUh7NhqgGN8lz0YDkjErMHUaKm2C
	XItDFx2WbWFUfIjsB61HASqPaxQ57+JolIy3Hgxl/JDV+7Cklh/XsCFzCuyI+j7P
	vHK1mAwrKDkKAfKZb1Nz3i82y3hLE36kUGQ9IUED+YICQ7itfERbu7sAgn3aSkiN
	WZLHOw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjr9by-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 08:32:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2b36c3b16so124646b3a.1
        for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 00:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798273940; x=1798878740; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=;
        b=dFwlg3yfHuz2LPyiyB7qAW349JusIi3HHcMvqkfoSpj+xywhNf1qMTsdN7NyCYSJK2
         qeG8N27wPIWRVjiI/ltI3t9JPHtl41zxz8WW8KOpGatBQHEoj7Q9Pjz7dCUPqTyqqUg7
         J82nBRp8LMuq1apW94ra3YOpAcv4/PgrSooBbJhs4c54l+mB4rujNd/lyQ5BMCkTSzxb
         Oh6rRO0snH20mOjFTW23s5Ukev3WhARTyhHuvwJRvIEK++Cz7rDHMLMZ11DAe9ydG0C4
         QPnBKnsBSE9Fnn2cZNeHwK4ou3QU3HCt0vX1O1lAmD61UM0VM9fNBYIPhzkcO3Pcd4XT
         gSOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273940; x=1798878740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=;
        b=UmwOSrydvv9TkZV052vz90Z89ADaPBWYBgUWY/Z2h2OVsolfypo6tlqJKwGgU4+tqn
         NStmuWXC21lKn6HXcc5i6e8DCKfom9mBGdYBouQBBM+r9NeXuFYI7l3WOhdg2jmxyk80
         pXqaibQgNLE7j70VL3EuNyCh+iUCtCyoah7XpgqCV2t9GZjGnezU5r5F7iJHgVSlHMOa
         TJRUloCaQzbm4j9Hi/qwNlPBeUZzSQENHXXcDKng3II7CRhXTZA7sOvrwngomW7qhBIe
         h1uD9oVqUFaAYajjPurmsqhStWkqkFyjcyfCh5zHrFzpfGmtDpRTXT6lP8MgYYkzJZtN
         ETIA==
X-Forwarded-Encrypted: i=1; AL+hErG7XF4wqVbdHHaQb/1YZst9jX5uV2s0lNnrficbqbJtk2Tp52uXiHr+sUeRoatyYLtUFUqs0pLpcd5vmA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRvfR7zOqxS/WtfJq5wFVD40ac2BDCWLIcgcguvyN7Q6cR7rsY
	AMBPgigbe/ia3rEWEBZW3/tb1QTbbxWL157BrY1gwaIkin8oPWtoJz9vWcFoy0ghdC0inL8GeuS
	WwiOT19LjytUQGOuThWvDBb7rnhd8qgepdrLdiJlB7ob8qEHC5azZXi5XZJ6kpRDnAw==
X-Gm-Gg: AZFdTZeONaTrkW/2x8buwgJGqA/3ZFCeLOte9LtsPfg8DJclN995Nq7VfEzIMQ6eZDd
	fLT61+mxvv5u1gwO0vU4SgnfQ6t/ChFe9ENVITzjeCK6uU7/9dE9G0zk2y3I6OxWC/atdZKDkh+
	1pYdTXqqSlA4YhW44xJA2TmB9VZsNM/SlJZTyet4he3Z7CeMjpguCs5+zDa6dPIK0rw0/zf8nrV
	Yk6Jb9akbHBmm7tYE9Kps1nAmXKDLom1+O+gEZde838JKkL+d8g6vadR+vaFk/RV1GrSKrmGvh/
	g0eaSBiYVSYPYttfmEcx0TyxVGa59rglOdqO01WXx8R4jbZOHrTbXZpSf1/mUFRuYg4wNATMe/Z
	hmu16O87IXyOG9bJZcjqJhpIj/RwFtav9Jua8xZUv2I3NJouNV/ggV04quLSScRV2/N6x4664Fz
	WxuKb5U/MvM5tZjVXvPu1NxB3Mk3xpR53S6x7osYVV+5b6A/gbXw3D
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr10405655a91.19.1798273939970;
        Sat, 26 Dec 2026 00:32:19 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr10405619a91.19.1798273939417;
        Sat, 26 Dec 2026 00:32:19 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm30634140a91.14.2026.12.26.00.32.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 00:32:19 -0800 (PST)
Message-ID: <e620be77-9cd8-42a3-8dbc-10071ca12863@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 16:32:12 +0800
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
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAzMyBTYWx0ZWRfX9rs7vUcKTaL+
 gopNk6BvsJ9HUv4LGPyH/BaOYdD0brbVVLJ74JAIQsIke/W+gckojx3LjUlHqosysYogH9WYeCO
 28JOgEWsBv9cUvwY/hs/i1UnWLbWwwU=
X-Proofpoint-ORIG-GUID: KlhJgYlK552PCzR1sxLPzKMCfw60co_i
X-Proofpoint-GUID: KlhJgYlK552PCzR1sxLPzKMCfw60co_i
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b2f7b94 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=OhutUxDV9k2Bnvn5i8QA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAzMyBTYWx0ZWRfXxk4/f2cQy+Xk
 PkjaZG6b56WIoWExyz+0dYU/M9QN2t3E0POzkGe1yq4k+vwQ1rDLZtk20w5o3NSgB6H8FWA/r3O
 MfZBW//vIuxlUjuTv/qPpdQ0xcIk9vccHw/dyN+2sReC5yrsM5hLMoDUbIHESL4tBpgIZ8M3AF6
 kfXSoew4ZVAJomOFYBYO/2/mj4psvqb2Sgs4MS5xJfJhIFR4cDGNTUXrDqJPrSG5Ph9BUPFlvOD
 sOUxqAf99wRSIMqjH0F8vg9FHx2xVlDWveBwuCZzz/WUuLCwvSPSzYiNezZS5KohyHMybc8d6Gr
 vIl21KCaq2wUXNmynct3GOTlBJJ388ySuIiUE4YEJa78YZYNFrcUFJm3OW0JTy+hCblkVGqYMvS
 dIrQBtPRiuN01BTDE9TmssBRTncFdUDVSW/ymnzFWEzOko5i/jlWne06R2jEvUVB5h/f86woQF9
 MFTtyMYF6o6RgXYFUsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260033

On 12/24/2026 5:03 PM, Ananthu C V wrote:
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

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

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
