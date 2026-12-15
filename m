Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304826;
	b=jmAlFGBXgy/+VZLo+TnkqW5zEls9AIkf9ZcO0AEP9JZ4uqtK4ye8O1m0NONF+IcEdmLh
	 rQIC14aCwWllPXM79PMQVeo5f/mdRQNCJwimOGJH161EKvIPiqaYKr3KPqoyxJm3P30hQ
	 q5doLOQRX1ik6oknAYI/kxHDFPGIqNSC0Bg0E9c9WXdVs9sFg1w1wY8VydGyQhRtGLBba
	 WF3Csi+ZoDEwsa1f60+0UQah67M+HrYoGt131PP7a2JOYbqRGOzQI9tjhpvxF2z/C/vFa
	 pBExL2n7qtcF5Q2hthOVRGZB0EIbQJolEAtLJIvSUsQrZPGw1swPrf12RjgAA2lyOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
	b=cfRM8jII/YSQhJ/nWFdDFypimMWpbi1GwdgSy3e/kVVQSF+bgGB7WHQBGJsKvxTdb46C
	 zNxKF384Frsvke8Faqy4eWgrb/IcxSb/WS3BTlKijyN3/33GUvUVdMEn3bXq6ZDwCO2kv
	 KQ303/G6/rxoYdcKi8HVfbYGv5ll74vfpN3t1gyl/jCz/4bOYB66ykEQ5BYCUDVhYQTvW
	 mGK2Fth96W7zLnJyuQvpo7zjZj3AL1Uok0dnN7J/sHtGzaVUovXpPwj23BJEFjRN6+Bxq
	 X/7Y6+JtbD2ognhgvvjJ4QK5VEVgoUbVLroHFUU/8xAH2Z9zMaJ6wfR/8BnymN8MnpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NcRka7Ic;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=beziCtOQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4211B606A322
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4211B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NcRka7Ic;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=beziCtOQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GT3W3215821
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=; b=NcRka7Icpd8xGs+m
	tKB4DWAZUsK7WkLQ/+bIAquN8prU/d+cJ2OlMK3wnLXPdbaMfvdh7PT9HcbgPE92
	Mer7+jJRHpIHSnqtjXMJFHVLATDnQ6ns15W2wda9Dm9EUuskKTwnrgu9iCALKfIa
	+KQpShsNSKkzLKuy9mbwHkQXoZPK5zA/+FFcX+Z2BzhLw+IdxoXgxsI+iCD5IABp
	s/KJ2dSmiAb4Z+ysXqfT7aEokV+dhZ2ddv3+oravMjkQUuRuj3ixgLHbbCcgKFGT
	8WSpVCQXAGKxhT1nWXqeANY5TwHfBEfMXRTQUqXZkMvMJI1LdBiFrri3KunG1Vyw
	v2k/nA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gs3xa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:20:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so262395b3a.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797304825; x=1797909625; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
        b=beziCtOQ3jvl2Mt3XUNIT+xgy0Ja3trq7LXc8nMgYjExaSDaudrHNwc9WcHHXkC3Fv
         3p2cPk2MrM4xaLW0AmMSkpYJ5H7XIZrOSE3kDGWH+OUmTap6YcxPrrRrtF9C1ACM6b/b
         1l7xRejBYBmmcW+R8z5lcRxLHoy35T2eT2kdve7Y5lGDNu44HjebRkMvwXG4HvDdoHMB
         /tDwcyxRDV7r5M/o4QJbSGkBwwQL7xfpq2n2uU1TTMUnXgpujew+1YSwyhLfY19T3qfq
         8U7gPgUv6/gV4tfJP+TswzjfzjvDvk1mZNAFBm2t18vEyHKlBRC9JzQp1O/Z+LBx3k6d
         HfhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304825; x=1797909625;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZv7HxF3g0RdfQBnRAKbZSaeE8zRIsSWbbUsQ6ysEjI=;
        b=BWWhaU2U+W4sBP35PjutxMYVbcExMLuaLvtACSgDO6bGnS/LjkMkDUxson3Mdmzua+
         pORtLXpfDmo7SlXvCJUG89P4qMW4pCA0oGvB23DXOhEGAspTBXoXUeGhHPzYWFDxTArD
         cn+7kpKbq/E+YtZYWXR23qUWYTAng9AVBc0NBUr8VrOyzR5lv4ALMn2HiGcKHSvfN1SG
         rA/8KaKMn8etEHvLsRCMvXGgv62s5+E662BWYXsbrXcKC6WdrKhxwQ/qdi8UoRQ07aoN
         mOIe43EETZhuOEMm4LJHzfhml6Y81qVmEIYc0bMKSentrcZk9LFnMJOAFwHGDPCk6rah
         Moxw==
X-Forwarded-Encrypted: i=1; AL+hErHGp6Tee0lB0lBNdpYhuoVHdB+qb9GYp4Afht3Z6LFXEADg8oQWjWOgFaAm5wWpvy9ECPXf3ihJFbWwFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHnOLDXYFPjbbaSPHILlgP1DLPJvvWGI9x0nfg+GeXnZgKDxhXp
	RC9fD/xzJQB+BORvLHNee+3xQTdXilN+2RnaJvM1ER8Gj7L+PyuoTwd0Q4mh1edmKCzvCaAaMUY
	4aKhH0J9gJzQhNhMVh1gRmWmGCmodEcim89izCKZ9B99gFRNA4X8vjlll6+/YhneFQA==
X-Gm-Gg: AZFdTZeQHCrv1P0RMz9HlFu2XBBIPoBJFREHscwh4pBo6jGVb32uMp981yHotrlcSmh
	qg54gfcfp+Eiub2fbNbU/i4fQ4l/2TEOSe97KtEmj+vpDgSs3giVI7w1OPk5ccUMNYZrh3FUVkM
	fvhpF0D7nQFrgdWJhcx1S9dxyXejn/q+H+016zh/faA+Pt7CqptjtFEDhUtX/cEhgdT/6N1JOkF
	n/AtWdacAXaxjrhhzE1TxgoIh/x6WdeIgrXxD/K2zL4geZfqezEYPhDeb+lk55OeGJPToubSmlH
	qcay2MOTLtGzd3sQ5b7QfqYfDzKeY+AbaYk0PPltYGNHFLMVTR7jsbT0nGpEaK1gek1kgCN7Shb
	Jj1n8paqnRiI/hTsFHUyq720EuMDgJuD8IWVgJrqC2bzICVhu1j6tuNU33AW0QZXwwE4xgyygnU
	n16EW5yVqHFabq6TPWmDOv4rc=
X-Received: by 2002:a05:6a00:9086:b0:8e0:6731:e67c with SMTP id d2e1a72fcca58-8e9ebd6b6aemr6680006b3a.53.1797304824372;
        Mon, 14 Dec 2026 19:20:24 -0800 (PST)
X-Received: by 2002:a05:6a00:9086:b0:8e0:6731:e67c with SMTP id d2e1a72fcca58-8e9ebd6b6aemr6679972b3a.53.1797304823823;
        Mon, 14 Dec 2026 19:20:23 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm323373b3a.33.2026.12.14.19.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:20:23 -0800 (PST)
Message-ID: <9b5afc39-2646-40ad-a7c6-f2b7d4ab51cc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:20:13 +0800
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
Subject: Re: [PATCH v5 6/7] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-6-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204865@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204865@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX79eTvBhpELTk
 ucIu4+Vuarmtl/AYX7dGVyA2I5WQLiaPaONNN/Y4Iy9rnImS168i/onx8tLLeOh2bJ7fsROXow3
 0ZUwKxqyrAkvxKFKgXfiGKRqmgA/9WE=
X-Proofpoint-ORIG-GUID: 1WKfijXzGnWxMRUNrz2zRQyOBcEopCvL
X-Proofpoint-GUID: 1WKfijXzGnWxMRUNrz2zRQyOBcEopCvL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfXyxU3qBX52/+t
 hK3/AUEcOm2w4208LG7bTt8CWcPN4s5u0NIgFpXt1hzb+r/Q0fABmVEIsTGmt7n4ugUJvsURbyh
 UcB6vTPvUW1P10HCQ1dpF6MTc8gtLZs/cBJ9nqkSY+Y/1LEiIuIVhUkQ2CBbZsve2Qj0LHk41KZ
 JvJIlHsrdb1UWB/Uh+nwUck86jzcIppRbPXlBUi6seKyHPvh1Y62oHyYtkSkyH5+BVtXbGzpJJ/
 jvscR3mISY0UiAqZ+we6J04wimhAADEuaqmBjFtkyxhbFCuu+08N375qbhrVLPXqTRu4QvGhlOI
 jmafGBx+uk4IVUiy3PY48tWMGpb8HKzGq22FRtfyM2zR9oBZiQgWJkTySROX7uXkdnU4VV4X4hR
 A8dcgYzRnL7ZXbqCzElCDemL/mOqYPWibT3o1I7XOezMOuBe7dTvP64UIclDm59NCdI4rf1kC+5
 dzv3PnkG9fVEkmBvXrg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20b1f9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=Ikd4Dj_1AAAA:8 a=TED3ti3UH-zkKlKHQGEA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150012



On 11/9/2026 7:20 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] arm_mpam: invalid compatible memory parent check in
>    update_msc_accessibility()
> - [High] arm_mpam: vMSC collision in mpam_vmsc_find() for DT memory MSCs
> - [Medium] arm_mpam: mpam_dt_parse_resource() ignores memory phandle
>    target node
> - [Low] arm_mpam: undocumented arm,mpam-memory parsing in
>    mpam_dt_parse_resource()
> --
> 

The v6 drops the undocumented arm,mpam-memory phandle path, so the 
ignored target is no longer an issue. Memory-controller MSCs are 
supported only as direct children of the DT root, as shown in the 
binding example.

The vMSC collision will not be fixed in this series.

Thanks,
Yin

> commit 76edb90c680c1ae30161829584d4c65a841ea202
> Author: Shanker Donthineni <sdonthineni@nvidia.com>
> 
> arm_mpam: Add support for memory controller MSC on DT platforms
> 
> This commit adds Device Tree discovery support for memory-controller MSCs,
> deriving the component ID from the NUMA node and marking MSCs under a memory
> parent node as accessible from all CPUs.
> 
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 78caa8ae13490..e0ac6ef83d6e7 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -365,10 +365,12 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   				  u8 ris_idx)
>>   {
>>   	int err = 0;
>> -	u32 level = 0;
>> -	u32 cache_id;
>> +	u32 class_id = 0;
>> +	u32 component_id = 0;
>>   	struct device *dev = &msc->pdev->dev;
>> +	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>   	struct device_node *cache __free(device_node) = NULL;
>> +	struct device_node *memory __free(device_node) = NULL;
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(np, "arm,mpam-cache")) {
>> @@ -377,27 +379,47 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   			dev_err_once(dev, "Failed to read phandle\n");
>>   			return -EINVAL;
>>   		}
>> +		type = MPAM_CLASS_CACHE;
>> +
>>   	} else if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory")) {
>> +		memory = of_parse_phandle(np, "arm,mpam-device", 0);
>> +		if (!memory) {
>> +			dev_err_once(dev, "Failed to read phandle\n");
>> +			return -EINVAL;
>> +		}
>> +		type = MPAM_CLASS_MEMORY;
> 
> [Severity: Low]
> Is this arm,mpam-memory branch dead code?
> Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml only documents the
> arm,mpam-msc and arm,mpam-memory-controller-msc compatible strings and does
> not define arm,mpam-memory or the arm,mpam-device phandle property, and there
> are no in-tree Device Tree users of memory-controller MSCs in this series.
> 
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>> +		type = MPAM_CLASS_MEMORY;
>>   	} else {
>> -		/* For now, only caches are supported */
>> -		cache = NULL;
>> -		return err;
>> -	}
>> -
>> -	err = of_property_read_u32(cache, "cache-level", &level);
>> -	if (err) {
>> -		dev_err_once(dev, "Failed to read cache-level\n");
>> +		/*
>> +		 * For now, only caches and memory controllers are
>> +		 * supported.
>> +		 */
>>   		return err;
>>   	}
>>   
>> -	cache_id = cache_of_calculate_id(cache);
>> -	if (cache_id == ~0U) {
>> -		dev_err_once(dev, "Failed to calculate cache-id\n");
>> -		return -ENOENT;
>> +	/* Determine the class and component ids, based on type. */
>> +	if (type == MPAM_CLASS_CACHE) {
>> +		err = of_property_read_u32(cache, "cache-level", &class_id);
>> +		if (err) {
>> +			dev_err_once(dev, "Failed to read cache-level\n");
>> +			return err;
>> +		}
>> +		component_id = cache_of_calculate_id(cache);
>> +		if (component_id == ~0U) {
>> +			dev_err_once(dev, "Failed to calculate cache-id\n");
>> +			return -ENOENT;
>> +		}
>> +	} else if (type == MPAM_CLASS_MEMORY) {
>> +		err = of_node_to_nid(np);
>> +		component_id = (err == NUMA_NO_NODE) ? 0 : err;
>> +		class_id = MPAM_CLASS_ID_DEFAULT;
>>   	}
> 
> [Severity: Medium]
> When np is compatible with "arm,mpam-memory", does calling of_node_to_nid(np)
> ignore the target memory node resolved from the "arm,mpam-device" phandle?
> 
> The phandle target is stored in memory, but memory is never read afterwards.
> Because numa-node-id is on the referenced memory node rather than on np,
> of_node_to_nid(np) assigns the wrong component_id (falling back to 0 or to the
> parent MSC's node ID when multiple RIS child nodes point at different NUMA
> memory nodes).  Passing memory ? memory : np to of_node_to_nid() would query
> the referenced node when present.
> 
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
> 
> [Severity: High]
> When a Device Tree platform has more than one memory-controller MSC on the
> same NUMA node (or when NUMA is disabled), will mpam_ris_create() attach every
> MSC's RIS to the first MSC's vMSC?
> 
> For all Device Tree platform devices, pdev->id is PLATFORM_DEVID_NONE (-1), so
> do_mpam_msc_drv_probe() sets msc->id = -1 on every MSC.  Because all
> MPAM_CLASS_MEMORY resources on the same node get class_id =
> MPAM_CLASS_ID_DEFAULT and the same component_id, they share one
> mpam_component, where mpam_vmsc_find() matches by msc->id:
> 
> drivers/resctrl/mpam_devices.c:mpam_vmsc_find() {
> 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
> 		if (vmsc->msc->id == msc->id)
> 			return vmsc;
> 	}
> }
> 
> Since vmsc->msc->id == msc->id evaluates (-1 == -1), every subsequent memory
> MSC on that node reuses the first MSC's vMSC.  During mpam_msc_hw_probe(),
> mpam_ris_hw_probe() then resolves msc = ris->vmsc->msc to the first MSC while
> holding the second MSC's probe_lock and part_sel_lock, triggering lockdep
> assertions and performing unserialized MMIO accesses on the first MSC while
> leaving the remaining memory MSCs unprobed and unconfigured.  Matching
> vmsc->msc == msc in mpam_vmsc_find() (or assigning each DT MSC a unique ID)
> would keep each MSC in its own vMSC.
> 
>> @@ -2574,6 +2596,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
> 
> [Severity: High]
> Can update_msc_accessibility() ever succeed for a non-root memory-controller
> MSC with of_device_is_compatible(parent, "memory")?
> 
> Standard Device Tree memory nodes use device_type = "memory" rather than
> compatible = "memory", and MMIO memory-controller MSC nodes live under bus
> nodes (such as simple-bus) or memory-controller nodes rather than of_root.
> For those nodes, parent != of_root and of_device_is_compatible(parent,
> "memory") is false, leaving msc->accessibility empty and causing
> do_mpam_msc_drv_probe() to fail with -EINVAL.
> 
> Conversely, if an MSC node were placed under a parent with compatible =
> "memory", neither of_platform_default_populate() nor
> mpam_dt_create_foundling_msc() (which only iterates over compatible = "cache"
> nodes) would create a platform_device for it, even though mpam_dt_count_msc()
> counts it in fw_num_msc, preventing MPAM from ever enabling.  In addition,
> mpam_dt_parse_resource() only checks of_device_is_compatible(parent, "cache")
> and does not handle a memory parent.
> 

-- 
Thx and BRs,
Yin

