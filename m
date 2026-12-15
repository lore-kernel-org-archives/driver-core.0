Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303493;
	b=kv/3HNPr1cObm4xrvy+WJ9cdcX/HEvtGKeQFREXmB1Zt1TfDxWsDidZGp/+0AuLWeaoJ
	 y5YcmbWZNxivnTUGY03roGFEPbV7XR985Sk9AWvvMKrQdOZY0vbDdrAe5QIaTg/Ar/Rvs
	 qxoWXs0NmdX/LfSb61O+XqNoRZK8fdNBOXgweRY8gRBqIazkaNhFQamS1pCLXZOsJySSN
	 IpZcrWlTGaNO67qT22SWpixFPeSAIgl3446wfjcnssBWnuy8zowyHvAHBBujCWU12xEqy
	 WBTryor8QiLmIVqUxWde3J6C603PrDFVNEs2Ur9pIG19Fg2KavrcMx7PUx/jvf+40Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
	b=pzW52OBGj7bM1ad2zNKNynoMr4rPYvLNdrKUaYVyGvS2mnsHtaSc5clhqAUq7wcBj20N
	 odzyoLo47MXTMhKWCtamL4Bib2xBXtDZQrts8tmtQUOobNLHOuhi0i5Se/+YMKb6pbmSi
	 2qnS+PKswTg0fl9fYnN6SGPP83aGNdst2Si2rs/5NlmuBpUbN7jem74Xmtjz+kwSGo1hN
	 CSQDqABtaJcv8yGgyQJf8ggisUkxqHZ6+WJh+CzdqLICiSUQ87ak4J2/qqbPnOxEl2eBd
	 CndLoJ90sc6h9OMHx1dqfxZLvtIFFk+2wggsQxOs/s9ChmBISRVrHLocrlKnDhS7gJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShZRF4JZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22452606A31D
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22452606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShZRF4JZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN70bw1319663
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 02:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=; b=Ta8ubXcgvvJTdj6Z
	4riaWf/SJW1McCGjNAn8ECsMJW9AzrOTZLrkOuFiLgeecw0BCOYxUqPiboOuhDkj
	ckAN2b3/9BfNV41PepZNImcJg44/QxAbF+awDeOAOiSo5JBjTqLfePtmVcarIyzA
	emSELK3dl9CmGzx9MvTtmuGKxoVFF42GlYNsLmXfIbr7YvznGDwsI2D3YTxSljuF
	0GBpYB/ZmTHj1hlt4+kzcCnHMgW6LLD1sXyN7c/WlITCBp0QO6D2h4hVxRgN286U
	8TGyJtDnkuprUK8qPzOAALVUvlSSEkd6f/npBzhPOy90OBC3/0cu6eSkq48zog0h
	w9rRNA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegckka2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 02:58:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so575393a12.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303492; x=1797908292; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=ShZRF4JZWMwV4ak2pHY0Iy657UCbRE6IqW4V9LRuj7kLB/IvCVhMeSIn4/umnEUEtS
         3pteMuYS0yItgT+pptj5ID9OPUx5GNPHL3KZAJF9mSOFiG5DyKx3r2MT4QpH3p7mN8x3
         l/4m/MOSjfU7yAj0v2gM1Wgk3kGCuNygaBkcqDx+tvw7m7UOgE1HaR2xnujLtF+9PJ1V
         jaW8HiuEuOu2J9WRBx0WYp1Y2xZG6amP1BEU/r6z6X9t6AyqeH/3Va5sD0lnDjSWJoez
         2CChTKGxBY0eDCcL1w/JVOJ0kft7iz0UwQU3kWpmZHbTghkUcmm2WGTDwgsaeOc7MwpZ
         gpgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303492; x=1797908292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=n57egQudNIzukVWTMt/FDhivhhRbuV3lAi24SWNWtgMAMgwmtvFLlwah5s42Hj8gd0
         vVItyx1DYUVvzks6xQHCA97j6uLY1Ue2QiWYQAwy+CfPQRHqlMwy5xkOAb2h4nzfKcBL
         kZbygZDvNBO6aB7AL4oMoQ8HOqRPvZaLe/483yNYj7+0mn+qjR41/yb8U6nUEJ4HeInn
         IkrEgL1Pxpzux/NHLqwfZdNeOVeJGx+9/lqN3Bk1YZUbK3PibrMYDY0lJF3Q83DZqMx7
         MKgFNW3Oo1vs3tzMm2d6mlGLP2VABHEw8bD1oVBLRGmmvVAqc0KBnx6Ef07LJE7leGEw
         eBnw==
X-Forwarded-Encrypted: i=1; AL+hErGXX/qb6B3io8uQQGqTX9NbZfzxXKpB0TK/wAqU7Z6N73/sT/Qif+UfihwWbo0TgHDtaeMic7+uS2Gy2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z+XuiDCMI84ZxypBDY20NuM/dKlxone0Gu1IqpT+SWwTbyEiY6r
	NcUxr1ovLZdffrhYX5SkgY5iWsmE+PQy9R88F2PbEEFoMndPhiYyHNpo81xHq0SsxN1e6B3u4pi
	h9GSBkX9dCmk31Sc7FlQoUEGitmDC2Cr8A4kHOe2VVG06CJ9Q9Tc0l/wKye2AgjYlQA==
X-Gm-Gg: AZFdTZfMMIu5MB6ZI0gIEQgQTTnGpF52mIoQOTMN+/EWexJF+sijR2eC/0/HWAyZT7V
	r8kx+kM0rwqC662K8YwMR3uQa8OVDn+1MeeyNiltIrI0BGLEFc3BKPwGgc9jflvaCaBaPu+g7YI
	alkkZJrX3n5ZIJVBTVJv6YRuuJ3wHwQLjW0RaUPgj4mZEX/v9Lj3SmLKOuA2HCjI07h5MUPTWpt
	TQmADX9WI0NICacJOc9VrDGOek8jzEPU5NRl+A4yEgbHhYBmaFrKb22Y4tHAgqH8/3BYhTnfG0a
	M6jt9v3/C9Cxx9/S2p0TIJfLgEpNHf/Ky+UR0GnUnCCKoZqN1+BGtBu2+cHrE3KBXc2tY9KZFYQ
	iVoeKecZ0RngB7rV+6HVACbG+CCWWCI3rk2HyP2P7qTyuV98aSGzW+kvHIygcMjv+E5+7vObiRA
	sO7LJnsAdy4DEuByrElwPJg0c=
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676511637.44.1797303491124;
        Mon, 14 Dec 2026 18:58:11 -0800 (PST)
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676499637.44.1797303490610;
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89c7sm117339a12.3.2026.12.14.18.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Message-ID: <953e5312-6003-4a55-8e7a-17619e989299@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:58:01 +0800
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
Subject: Re: [PATCH v5 3/7] dt-bindings: arm: Add MPAM MSC binding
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
 <20261109-mpam-resctrl-dt-knp-support-v5-3-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204830@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204830@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Gylb9dkwxyNMk41Cp0ZkVbWNFTTF8fXx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX4Gis45O/o0W+
 zcxihWG7wsIR9El1Nus7Dk02MgH2pcfX6T0ObgVW1lLa04shENQK/8aNVALd3mI7jvIwUn2OuZI
 uvQJmYN2Qzkhia/MrkXalRxENekZYYUWs3FjOSjjf4bqDgd219/+Jz/5/Lp5i5Iqf/k0fiCAz93
 Bbr2hblkjWRo2MnAzkZFausmmveVtPsCJF2lQyNSM7a/1GzgRCTLr7cy2PI4MvewI1JEpWgQ4MI
 W6la3o920Q5r910WNgBXbtXpwO6Dr3niFJJpqCg0UUaJCWjrC8+cGK12RpTQ4WQVpTYu8VwQrAa
 cdUP6oyoqN8Ikz9BSQnkzsmNTYnA20itauMj521m+tGq5J7y73xNL+xmy/38DsQiqLC3biEfbrw
 6j51WXryqpObV/gf7Z2kTDv+ELNj4ArdXcCUTTx+PYV2hx/W7dvYlnkB160eQLxdhxyQukQaWfp
 uT0RLJtUyVVhN1PGVvA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20acc4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=WCqZPDOcVxPz0aitJ0wA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: Gylb9dkwxyNMk41Cp0ZkVbWNFTTF8fXx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXzgYhjLj3gfOC
 SzNNeqiWcIkxZYVwgCq9+O280JRbrc8nZXm6FRmbEzXyyiV0dOK2MT0XeKNgMzRK2UrBNZWQCTn
 AMjWBJLh6Iokc1TmGMbw9frhs18zb0k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150011



On 11/9/2026 6:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: arm: arm,mpam-msc: 4-cell reg on 1-cell bus in
>    example
> - [Low] dt-bindings: arm: arm,mpam-msc: missing top-level required
>    property list
> - [Low] dt-bindings: arm: arm,mpam-msc: property order and unused labels
>    in example
> --
> 

The v6 addresses all points:

- Add a top-level required list for compatible and reg, since the
   driver needs the MMIO resource at probe time.
- Change the cache controller's reg to <0x30000000 0x2000> to match
   the example bus's one address cell and one size cell.
- Move reg and ranges immediately after compatible and remove the
   unused L3 and ddr_msc labels.

Thanks,
Yin

> commit fcdcd9b567c42204dbc32cc6d1155a3dddba1926
> Author: Rob Herring <robh@kernel.org>
> 
> dt-bindings: arm: Add MPAM MSC binding
> 
> This commit adds the Devicetree binding schema for Arm Memory System
> Resource Partitioning and Monitoring (MPAM) Memory System Component (MSC)
> nodes.
> 
>> diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> new file mode 100644
>> index 0000000000000..b52599b47a1cd
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> @@ -0,0 +1,62 @@
> [ ... ]
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: arm,mpam-msc                   # Further details are discoverable
>> +      - items:
>> +          - const: arm,mpam-memory-controller-msc
>> +          - const: arm,mpam-msc
>> +
>> +  reg:
>> +    maxItems: 1
>> +    description: A memory region containing registers as defined in the MPAM
>> +      specification.
>> +
>> +  arm,not-ready-us:
>> +    description: The maximum time in microseconds for monitoring data to be
>> +      accurate after a settings change. For more information, see the
>> +      Not-Ready (NRDY) bit description in the MPAM specification.
>> +
>> +additionalProperties: false
> 
> [Severity: Low]
> Should this schema include a required section listing compatible and reg?
> do_mpam_msc_drv_probe() unconditionally maps MMIO resource 0 when probing
> DT MSC nodes, so nodes omitting reg will pass dtbs_check and then fail to
> probe at runtime.
> 
>> +
>> +examples:
>> +  - |
>> +    L3: cache-controller@30000000 {
>> +        compatible = "foo,a-l3-cache", "cache";
>> +        cache-level = <3>;
>> +        cache-unified;
>> +        reg = <0x0 0x30000000 0x0 0x2000>;
>> +        ranges = <0x0 0x30000000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
> 
> [Severity: Low]
> Should reg in cache-controller@30000000 be <0x30000000 0x2000>?  The
> default example bus uses #address-cells = <1> and #size-cells = <1> (as
> used by ranges here and by msc@40000000 below), so a 4-cell reg is parsed
> as two regions starting at 0x0 and triggers a dtc simple_bus_reg unit
> address mismatch warning during dt_binding_check.
> 
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
>> +            arm,not-ready-us = <1>;
>> +            /* CPU affinity implied by parent cache node  */
>> +        };
>> +    };
>> +
>> +    ddr_msc: msc@40000000 {
>> +        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
>> +        reg = <0x40000000 0x1000>;
>> +        arm,not-ready-us = <10>;
>> +    };
> 
> [Severity: Low]
> This isn't a bug, but scripts/dtc/dt-check-style reports two style issues
> in this example: in cache-controller@30000000, reg and ranges should come
> immediately after compatible before cache-level and cache-unified, and the
> unused labels L3 and ddr_msc should be dropped.
> 

-- 
Thx and BRs,
Yin

