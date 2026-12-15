Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303274;
	b=of1TFQHCDyASR6xQ9pVseJENiqMFqOCUGfU3Khv1hhVWWnXnX7/C0DwEHAKnvkYlF8sH
	 XA7GMmw/LTiXW4OzXgRLt4J3q1f19WYaijDgDt9HtfdeR9xeSfq1fYpeiN/aMtLIoC5po
	 KF4oXTrcJ77XnrASJoR8YxxB0K96eJd+a6pfe64Ga8rVAk0sQEgHfSOb+kSX099HOdfnB
	 QzYu0PF8aJOC4pfB/nMQKg0nlsBcZDfgMYHpTl05wubtKQEjgFtxZr+5wgtCdbgZ0NGgC
	 vfvA4B7AG2IisSTW69pDiv22HvPLPVO0ih/x6kXbIRNy9FKhk9brZyDyseCT+9Rv2hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
	b=yxMoNg67JiS6LptDWyRMkHZK9SXxVHgYcDzRz3vzpc79l2CWMoXFyO2ostwko71a7UAe
	 IYZEZlpYghhNRyWUDB0UCEwinJnutLPwS71oUod2kG9w/ZPgFUOJjvntixvQs55P+OTae
	 +ZovnEdCUkKLyEC7Hdys6xj2F/0G4XIQc61jBiwjdWcYDebJvyGtdzu6T5EV18Q2/bytD
	 l1TqBXppiROlxxefrU0Ixs5woLHb1a9xf4DsrSrsrSOUS7BuZEJYPXoH80ti8XsWLa6jd
	 RKa/9bSfIwhlkxKIkhI2l9Ia5HvYkOIU++CxbxrOxwoz+LNVbHmDdQUuBv7H7TBhIVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPdjgoVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcqGYv9D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2510606A324
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 02:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2510606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPdjgoVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcqGYv9D
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF0F2Yr3728322
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 02:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=; b=hPdjgoVp9nVsGxRo
	GDo5reW2gqZoNlx04J9XXjB+YG7HWi53pW68/9kVGF0MAQdEPvkIFNfC+zgASgle
	RO1DTPGDteBsNQmRudf9utSRgqUxuiWLT7vy9iGx1z8AnpxqtBU+hqmvwkMTIFeV
	wtZWiSsdSwlk77CENCQR9F2RiWAig2L39CC2Y1OJGeHN6eu+erB0k8iP66/sgUbi
	7Ti34wznM02xS8AAhhf/bglFRmGBjvr1nQ2225s1PUnf+NRxDlvbPkHT/EHhszHX
	JnLFRMKMM6eQhCJeSN1CdKX/SFlZZLhZC4EpoxdNaN1N1WzpmNzKrWdU1AOqFLOK
	BT5vfw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf0f9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 02:54:33 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so189184a91.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 18:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303272; x=1797908072; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=gcqGYv9D9opNaGrBYWRzRkaXvckf3ROCHQqx3VT+LYCR5xRmGnYxZFM1EGwI4MgA21
         hUWmCVQtopgs/NFdF+KzPwu05oSMYLMcZxs7qsj65hLRtTEtoZGcICgpbu27IHA2Mlm7
         CE0+FhE3oYzL4MdCFkufhPp8qfOfad/eAiArwRoa8N4ILb5UDmpS5p9iVMAfiWvOgkE6
         Bofv7WHdTkhmWBPqvY5tjaiOUPDpBXrG7v1Mzdk2vF8BDDYcNVgnK7hyY6hO60bNuWS9
         Eq7a9KgfwavM8/chCVfOmZ5qiY7pNw3LNVXz1DUnhVquPxct731UGocZI08jZbexZA5o
         DRpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303272; x=1797908072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=F0llzx0Y/3QLfGwvei/IlxB+38pv8iXM6rXhU6AztAH1RwqPrtrD86TKSfy/y/qei9
         bvZV94wUeIYjSNK7dpVIxgUqdCpI4dt3LhUdxfY3BxPQMabwefGVnepuMmrMNGQEGTa3
         6rILk/y2I9yddTjF/uL1IsJAY3YCon9vmm84ssC2TStrrPSvEvNLGLNHn9ceoVyyOjwJ
         V1Jxqv4mbj06S8S9L7M0lgfWSWsYrXSzRVVB58aQ35bpYNs2wsie3WYc5TZKcBRjA51R
         2S/puOj3LQJ5O8sr6I++VW1QN27KMlo1klVe3SnH2eJBg6Gc2+XEFwYVHvsptfVVNGcD
         A89g==
X-Forwarded-Encrypted: i=1; AL+hErG9HlDH9CjkchjiRwevSKXJ/p7ofwU3ZUNigIqxwyofYoR93oxIEZlOLsEtTOFrCFvFhsL5bgHuRiKEMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHM/buOVxUYJ7CZ/9v8pxm7CpyxZ89KseVaEMzPkrUqEQAB2MQZ
	Dtpb27ZKo305VYFr6YyYOBU9LTw3YHftZAvK+B1tIutoF96Xu2lz7Yg15rTbze9s7zmdq30Yv1O
	89gnmVxo4imVAX9nXO8JpI84qLXBKXlepZ/iXPCRFdacSwoUUJgm4QUzxMO1w9VrPaw==
X-Gm-Gg: AZFdTZfOOxtaJjZYdRN8DY5sABSdOykpQ+uZ2GqcGgdHej3E7IjBhzFobK6hM072JAP
	fmROq+ffubxEVnuGNqKo7Ww8f/CHWqhOP9HMfhAuSILVmUNfvUcXtLX+KYtGUh0TYcDGyGT/UbV
	chpH62Blv+FobIbMGOJB42f+0eKETzOZiA5axmITYGipLDLD3qyFBUZ3GCOSgYW8De1TKDow5F/
	DYo5zRxvMYnJIp5M0Q2X16ugW9xq/VOf3spnEVfqtYRItcvETG1BfSgY05KTZgRa52KmRp/OkKg
	SPxnZZjzbJJ9YlGYcme3H8DREFrwtjdfXW0ZvOmiK1W4Qx83pHh53KpeB6N4k33hyyA7Tyxqqod
	WtGBEczTpylNX7eRuE3aNt51HP5hLWmLyJzsVEH4mmgdXRaGy7gB8WUySW7xFcalSIzTZgar0Jm
	EEZvlLn+T48Ue4EgJA91j25yI=
X-Received: by 2002:a17:90b:580e:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9314974a4mr696322a91.29.1797303272256;
        Mon, 14 Dec 2026 18:54:32 -0800 (PST)
X-Received: by 2002:a17:90b:580e:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9314974a4mr696275a91.29.1797303271491;
        Mon, 14 Dec 2026 18:54:31 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm715123a91.1.2026.12.14.18.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:54:31 -0800 (PST)
Message-ID: <8c7cc54a-1c8e-4848-9bdc-29c3a0b0015b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:54:20 +0800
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
Subject: Re: [PATCH v5 7/7] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        Yin Li <yin.li@oss.qualcomm.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-7-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204889@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20abe9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RBFpwuCq0pBYVnijJb0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: Sc3_hSIWDWkvIsFMR8vc_7hT2IiOEfqK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXxFXBudrfZ4Ei
 UcMxCoYZR27zVNwEbFcXwkuMouloMBDcrR8lzegBWGbVzH9S0IfHFB0WRBtU11vJbltlsanvF5H
 l00h0Yd2qNefkfUpV4lT4njWrA8Cp4hL55SjOkkH6oUw8WJ8BC6EC2xi9BB/tK8xY45gkdJoyI+
 EqdJHk8Zfq7w+ax/C1pXx0yW8EdtyEZoMpM730+dHDlkmtKyrI1D+8hVwNnsAxUpi2JyIEXIBiH
 8Ss3pi9gRdvSkzBAvpRJUYmX2odiwVJHrrQLad2TqkZt5bLxUtK3MStiV1Sa3gP8fl0AQiKQngB
 sgszZcGJs2hX8dkUZQTyr1F070dmThsGWfdPJyMaSr5X9U3IbuLdWZDuWf/RRBsPFO6hee7vrBb
 f37U7yD78173jL83sUVmoiheFiYBhTdq2K0OuLMmr/xGGKVp20Ge+oODvPuA4q1vK+Z5JTnfbsF
 bsCdii2oOq4IbMgzxUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX8lRAUB2FyF2e
 um3E/mBn5UV6p4FONDx1aCkNk41th/g/xfIhpMRMa9BPB6B+Jub+j+0Xsdz7kDXECIkL7ScLIAg
 VL97OkSuzkmE8xlLRNphmo9U6Za0pV0=
X-Proofpoint-ORIG-GUID: Sc3_hSIWDWkvIsFMR8vc_7hT2IiOEfqK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150011



On 11/9/2026 7:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: nord: undocumented qcom,nord-l2-cache
>    compatible string
> --
> 

The v6 adds a dedicated Devicetree binding for "qcom,nord-l2-cache" 
before the Nord DTS patch. The binding documents the MMIO window and 
address translation and references the generic Arm MPAM MSC binding for 
the msc@0 child node.

The v6 DTS patch also moves reg and ranges immediately after compatible
in all three L2 cache nodes.

Thanks,
Yin


> commit 945c2648afac411c203b55a624505e915359df08
> Author: Yin Li <yin.li@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
> This commit moves the L2 cache nodes out of the CPU nodes to the root node
> and adds child MPAM MSC device nodes under each L2 cache.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index fdbe290350ddd..285c6a3e5cb7d 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> 
> [ ... ]
> 
>> @@ -907,6 +889,60 @@ dump_mem: mem-dump-region {
>>   		};
>>   	};
>>   
>> +	l2_0: cache@19870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x19870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x19870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_10000: cache@1a870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1a870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1a870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_20000: cache@1b870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1b870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1b870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
> 
> [Severity: Low]
> Is a Devicetree binding schema missing for "qcom,nord-l2-cache"?
> 
> "qcom,nord-l2-cache" is not documented under
> Documentation/devicetree/bindings/, and the generic schemas/cache.yaml in
> dtschema only matches const "cache" with additionalProperties: false, which
> rejects reg, ranges, #address-cells, #size-cells, and the child msc@0 node.
> As a result, both checkpatch.pl and make dtbs_check fail validation on the
> l2_0, l2_10000, and l2_20000 nodes.
> 
> Also, per Documentation/devicetree/bindings/dts-coding-style.rst, reg and
> ranges should be placed immediately after compatible, before cache-level,
> cache-unified, and cache-size.
> 

-- 
Thx and BRs,
Yin

