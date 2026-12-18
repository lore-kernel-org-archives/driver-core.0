Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561135;
	b=dE1C3J+mQurkaKmpMEFK3pbqT0tSDbEyZUU7+iqibjLgBzil9ZHH685stQ0GFkcAKimC
	 g6tIT9J2l7dymgDcf9UIyXsn/JQeGN2ccmlvnKmXtgqiPHrpXcAuF7TwnHm5AgBR3FBLM
	 CLMsnlL9c4EpVOW9obAoVyFkIHb9jg6gYAmUgp7H0MBSAfrWIuRnqjiNq4dqq79RNe97W
	 Dg32r0eVeOPsOJs3gnNAzHcew3eik/l3VS2YKFWHCHxSepIifaKOVxdqtkj/XQuV0ApNQ
	 c+3Q1meGUVnILU1RiWuO70j0rITse1mlcHjih/jmzemPRCx3Zkh5QUjks0IPOvbOicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
	b=lj/tVC1YvUoigMif/0YWgaG3Fh1RRpMVcRyQZIecFh0M8268OV2z8ibRY0qQ7+oT1gLj
	 47Aml5129bkfhnhMWgN4KwSaDL5seS+BhxGydv8Gv0soJiiZIKuD8FQTivYQ+mszuvuFe
	 H8Ze2vzRi6bA08sp2Fm7YXEBFZTGQow3S1fdgsgenYQNV9qYiYzPtyFPhknNT6MnuNxmJ
	 0Nf7H2kk8Elft8qctbwdbOpeTfRCVVR6ZEYeeLigjS2JwmYLmjOV2hBa/drCpyXVputyb
	 XX2T0SMz/4nXsnKpL9/jbNLZXCkgmLQoxZPH4p9LO4a98oshOl8MG16hQB5oSQSyL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TEZRC6yb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNOyJzlv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FEE606A32C
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 02:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TEZRC6yb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNOyJzlv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtxo0811041
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 02:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=; b=TEZRC6ybfi0pDlZP
	N62s54/mvtLkjMLCIG/k9B7tUAmVDd8qpo3+EGGuPFjXLoOJeeQXfzUUWC/S+T1O
	gk+BPrkp686ym/p9YH8D5RM/Zq5r+MmWPMYfa1d89JQVBkWJX3WZBkLgZIvtQ1PK
	ZhCA08GnUEU2tut6WFKuSAoLgXL5pXyriBPKLOMOvdkJoIhFRJQ9utC1krD5NvE7
	a9+yeGKBYvpUfHzITrbxgVbQ+ouW2fWq2fIjQx4iG6aXn6znaVC2F/2wRAw4nvRE
	7IjZdEpXtNImYWaK7kfdC9LPgXusodlVYJ6PHsvfQuOao07kl1l8aZf1dxkHs1ib
	soNX3w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6ar10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 02:32:13 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0717e54b0so12206865ad.0
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 18:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797561132; x=1798165932; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
        b=aNOyJzlvhat5SzmGRNHMyxRQLhcJIpeH4jzhTO5G7Bf57RY5WhuheKtr9wr/3IN/4i
         Q93lWStrN8sw6JpnYndljWdB2kBnuNcfCrNQWtP9luGoURsHWUb8WGpkaEQEIkVGKJ9n
         PI+AgJDkcm3S6jvpElKsNbArI08aQDwDArcrCMf/4i1YacQGO5EZ0Jg+ZzlIwORuTHjH
         MnbB9TupEJex3vleehgF8AnJ2pPsZ5CdeRGDIfkcApAsU4YL5TzMtuoRyJ01mRBGDnv4
         1xLHsl96hQY05K4DrsOM8WVMQqftIQp/b7PSebgLZuISgHdefATIU0m+u8G5/1kibV7z
         poug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561132; x=1798165932;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBOxid9Mab/dHVgyHcxEJf7M2UNnt15jTQDGakC2phw=;
        b=BD9vpmJhcYilmC4PKa7Nvao0M6XGOIJxwBHKhGwmNplR5jXe4FiFP6o+ZlAEGcu95j
         t6nXLq77TTqTtDiuDGSJsMgVGgFPx3h8QEe4BaOBiK0DM7mXos1RVibxd/h/ZIIENzgC
         rNHSJdPX0pDY7ns3JTMeAhtNu22TWsIMm2o4/V6VirT/s6hfr9qsKCnfIUPnu7X/axfN
         kRSMqGXue8oKc6AgciCLvqYvUTetu2FmS86SYPeUYzHxdn7wJ9ZRnttl0tkLucN2lkMc
         lN7b7SgHfkvFnFts2qIaIEm7nQg59OtTI5h6iFSs4DX9/WV+nwsUY01E1sfu82LE0/zw
         SGqg==
X-Forwarded-Encrypted: i=1; AL+hErGeKAwJ/qxD01mXc1ASFh1t4DwpJNFWrpi84fMIeNtDBJdcIbx/OsTj0JbB0Kz+sGSDfXzMDNZMhVGfHA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH69FHXgpCPTC6UEqbpoFa7WpBNtL/RaFXT5Y2vhPRJY5NneFFf
	+JmyT4wCy+YRTgijx3VeEntNdIYgIwJopLrKes8xcKB9CPld/lZFyzmAMApYTUNIy/zDLDRWEo2
	C2VCTbxi0C1721b98GnmKkkggV+NJfAv5CmS+SmYgbKgCHyuuNmFXItFePElJoNceFg==
X-Gm-Gg: AZFdTZeCg3TLKxtQq2+rJRpOF8VlrqLDcT5Q2sXg9xW2i7lz5v1W42n4BpV17dhsLD4
	8M7OOOj9QEyimbsdNj2ub7MoyjMmsWquiIgxylZZQkLRRB5MsYBK09QvPmkTlusYz0+ZNk/zqAm
	agiKoyq6G7BJCealxF4ro3fANXZUMHACJA6miHRMRcQ+Ud7gzIYfLxonQFYKlzCYkAW6P+NOB9g
	86GlYRPhJJ5JuHzS+tB4aopG49MWNwdKp7A+fMm0wzh7RhXPnhseqSM8ggp6rOdezUbVBJ4XTsJ
	SEv0bidNwSjv0r0xShOsB9rwsdxxEUU29R6RaqKmwXNN5gsY3lsEd8d5/Wbd88xCB7LYvzE2Nn/
	pAqZI5oZwELnWrDcG0ZnQwkiWlzNhZ6aWzGSVt+aa/utEFIXUxGaOPd8AkoksMkWiQ5dIUVbJ9C
	oGucUb5q1Ygyv05rBcbU6upDb57uIiaMVTsgE=
X-Received: by 2002:a17:903:1a88:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f548eb7f19mr33416005ad.9.1797561132187;
        Thu, 17 Dec 2026 18:32:12 -0800 (PST)
X-Received: by 2002:a17:903:1a88:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f548eb7f19mr33415475ad.9.1797561131665;
        Thu, 17 Dec 2026 18:32:11 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm84028075ad.32.2026.12.17.18.32.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:32:11 -0800 (PST)
Message-ID: <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:32:00 +0800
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX55znncR/FNOi
 uY5dKyGGmyRSxpHMrlggOvHKA5bvcLMW+ZK5DFkBc5Aw82qyExJuPTTPISznxDcm/RhM1gtVK/C
 RDb6JnNwWmRwRt66LaYv9rtp9rquT8yrwySKZBPmkiOLWlTctL9CLSj9tGHC9Fxt5VJo7ebCenh
 gHGyQRJVCn0oGFUVcD3FAPdWewVQdnDpDN4/BaX/mVtKuW9b2bSJFv8KwBFf4Y2Eo7L45frC/QT
 p4UfJswNkzFgS/ciIC6s4mBXNkwlMkL2jngawAuDCbGT8uBig4s7dmMfTMlefAAArBLtbgHYjND
 PoyoFpV9HQC3B/QxZRxoChYzstV03E5+RA2PUJz60hOowwYtTBa9Je2HY7CsPBkdJ+NI/LPeoEr
 8d6ruNkzfDHnEKX8YL7snJ8f0WRGnGUiV6YJNlTcye0BV8cCL0o4cXbcKiiXRY5c5ks3v8MxbTM
 gTCXEwknJut/h6RrJ4w==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b249b2d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=7CQSdrXTAAAA:8 a=gC485kLsrfH4r9LKp0sA:9 a=QEXdDO2ut3YA:10
 a=s5zKW874KtQA:10 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX40j8LYcdGY4E
 XXGJpPyrHVZ6jTWESH+jkH1DUjnIzCccPye1y0wLVoFqJYO0FZU/YA2qU9Hx+39LfgewupYr85h
 nog9t7unA9nZN7YfHsO6exIburehtM8=
X-Proofpoint-ORIG-GUID: olsqoBOtvxkNqx81FKT9q7z1wTYuVeoA
X-Proofpoint-GUID: olsqoBOtvxkNqx81FKT9q7z1wTYuVeoA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180009



On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
> On 15/12/2026 08:03, Yin Li wrote:
>>>> +        msc@0 {
>>>> +            compatible = "arm,mpam-msc";
>>>> +            reg = <0x0 0x2000>;
>>>
>>> So the same address space as parent meaning it is not a separate device.
>>>
>>> No need for child node at all.
>>>
>>
>> Hi Krzysztof,
>>
>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>> window contains only MSC registers.
> 
> How exactly can it be sub-block, if parent has no address space, but
> child does?
> 

Hi Krzysztof, Rob

Sorry for the slow reply. We've been discussing how best to describe
the L2 cache and its MSC in DT.

This series supports both cache and memory-controller MSCs. For Nord,
the MSC is integrated into the L2 cache. Describing it as a child of
the cache makes it clear which cache it controls and distinguishes it
from a standalone memory-controller MSC. Combining the two into a
single node would no longer explicitly show that the MSC is a
sub-block of the L2 cache.

In an earlier revision, we moved the MSC onto the MMIO bus and used an
arm,mpam-device phandle to reference the cache. Rob suggested moving the
L2 cache node to the root, giving it a specific compatible, and keeping
the MSC as its child. That's how we arrived at the current layout.

http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/

On Nord, each L2 cache has a single MSC and no separate MMIO window
of its own, so the parent and child reg properties in v6 do describe
the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
the CMN-700 system-level cache is split into slices, one per HN-F, and
each HN-F has its own independently programmed MPAM registers. This
illustrates the value of the parent-child model: when several MSCs
serve one logical cache, each child can describe its own register
window, while the parent identifies the cache they all serve.

[1] Arm MPAM Hardware Guide, section 3.3.1:
     https://documentation-service.arm.com/static/656fa3bd130be919349bb6bf


Thanks,
Yin

>>
>> I propose keeping the MSC child to reflect that hardware relationship
>> and dropping reg from the cache node. The parent would use ranges only
>> for address translation, and the child would be the only node with a
>> reg property for that window.
> 
>>
> 
> 
> Best regards,
> Krzysztof

-- 
Thx and BRs,
Yin

