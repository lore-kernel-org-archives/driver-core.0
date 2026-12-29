Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511445;
	b=eSW6KBz2cuEY6CfO/c6fYQheJuYkS3FxbSQt0WxEAC46rOgI9ZwDbBFvpD+4LNtL59gJ
	 PvP4VbS4h6mpJBDjKiuV4oqr2moKyNZjwTO84HWBFWbTfdpU/ZWP01F86l7Ibmcffjpw9
	 Jr7nVlPEwC9AbgaIjsFO7CPnTGkVFPhsDmUgCkalkx3bK8UlVzHbf06qg1GDBFxb/dqYZ
	 SJytqmMbHiauKcfcKoHlJyfZFQRAeOKZKCFDPC2Rv2sRfOGtKyrkz16rAv32k8ROVXpp9
	 3vhFSnlpRwMEtBJUZAubO0F52Ydn0MGsTXDu5YnK1/sxVVFCp5BmTUw16MwLrtbcpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
	b=VXyqXSNkHVX+OmD4FYX83Dx0ksG0PWhRq71/zu4i8SngciEcwsRfAx5k8fniHEuglvee
	 1bAOtkxJXDfFP0pNJCUBx5QZchb1MQCTM4uxn4ya/urv9OPJFQ4pCxGccmBzQGDZA5oHa
	 ynTvQrnhGuK/voFzXODCd4u6FgK1Ryn4tkC1BpZc2Oh56psPBi5KK47g/qt9cSy7MAdgv
	 IgpUnKRRD9NSnuxWgXpB31Lu2qlcKkibuHXIWpj326raidS6Qt32PwkgIyx+Psnjeuxnc
	 +qR2RDP1mcanTPhLqc5AUuR+vBA42RqRoWly7I0OkA55ANBsekTQt1k8t+Mvc2fhO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKpCitfL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FD9606A682
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 02:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FD9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKpCitfL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0BC352752185
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 02:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=; b=DDCntLBHm/TJqxXJ
	e//pHhuQjGwx33RlSn3wzOUCTrqmrKUHNkcl638erynitDVYE1AqJ/2y5WJkfeaZ
	BsC5861OYjJDTuVOn7RoRYlOIEzr/lK+9XLy/+w2MKGXrKZY8FYV+FrHEX1Sdv0O
	6qDD74Fyz2DhRpOtAzQ6kZlM/L57wYL+HyosuI7V/ik5dleDvLSy+hZSDWrlQFZy
	CLlTgb2z/h5rrGFqMVCyi0QlpPF4jqbwdG6Iq2RtjGftzNYqvF9NC1I8kZvWUMtC
	17Xl9JQ2G7YoK/qaeW9nMNKMUoxr8qTJRro0okbCXQFOKP1GFN/6M0gSrOEFUZpV
	hE+udg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn2abe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 02:30:43 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so3580151a12.2
        for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 18:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798511442; x=1799116242; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=QKpCitfLYqUPejSqSMkBSCoJrzclcOL8BtVvaiYjaGg9+o4VjngfKkGFisPmb33V4Q
         6DB17GLH5eZHKnJeL1FYaSe4e85v+mzFCGVGztyDhTgZ4yplEvlhjYOU6K4vOz5UPrVS
         QaBINqzjU4SOALIeIr3NKwGi1Wg/7DuoWRRNiffysmtRQx4XFrky+6nZPwXF1DMzm/rW
         SRjwE+ZPxb/owSsb8ixbGeTWMlt8IAoIhY+aSpXS2Cch4UxdNoMbC017kkagEZKeeK1B
         H6E0Q6pEfz+PpyCBBqaIuH5/EQzNFiwJe3cW5UF1/wmG7pGA3jwcW7QrBmz4dz3MJcC2
         f8Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511442; x=1799116242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=vSJDyWU46UMRkU56/GOiSs/PX8QsUPzT6guibMhahTiu1uxU67KlbPSGxAylPfN+0A
         rL4uPMiK7vuzOovHsQpGXNJ8LYWUk25VPMLHYm/n7vbqQQPz9UNbHgHIjr1BNdtu+EPN
         nseEeEM8EBSPyEKw6t2pgiaiIHH0VEDBOgUO2PwwIgJb4RCmwvCmLAookJ5owjBHRHkU
         jMbSfRJo+D+AZSnWgBrlgnedgeeLWdRwljfchEiqhzV4ikw1Kl9TBp+l57vfIGPL0TaJ
         UpRzS/fW69pgwBE30/gjsIZ2p+np5MIULtCLlOCnOWF8ySvCd/Fw8QKOf5Kd3W5jnLA5
         FzKg==
X-Forwarded-Encrypted: i=1; AL+hErGijVTpVHi6E1P1zJlzFgp8c5mMdjKZgCKefZ53Gzn3QNaVE/oMV6aYHwoeadYTd9AlhL9Q1gV/RJgNKQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzbtq5AsiJEJkHvso7fGwJylDfx0LMrMy718yApDtM1XJFxVlW
	2txfst+9oFPqe40rmB6mElRl+/cK9KM0+MmVD5/72YVkm7SUhwIh46Z2DiJrHe1oml57HEous4X
	WuSHAqWahuw/hmORhrbKPQg3Elky+LAQFJP2G5LBzOyWe7FNnSMRwYk2zBOqTrMORZA==
X-Gm-Gg: AZFdTZfgg39n1bJdI8ijy1+tzxNuRpWBZpguuxkUKx3NB8bTnnreJuC+Kj3srVD1dik
	rpXcd/nsnC/VSumjzK9JBEeoIuKpe/teLr6bLkT7n4nptK5+GtqWherGzqtT7kMpQkiiuRVhbrT
	LDyzJVeTtSOCut8dnWNJexM7hEhMwijk/FvEGBv3uuNYWtVIQDlpoVtsN1LCQhuJrfG2nqXj/on
	Hq8mKvpazH3MjsR1maOK5ng2kYuScRKKXpiCg/7VNo+6rKRGGGi4laNj5/SJV8t1PGXwQOkgTPC
	6Ie1tq0a5Q2EghYI6GEExK60dto+ZV6ohES+3M4U4H76eRTxCGNVw7EskwQR+eX0asvYeMMa9iC
	ul+8zW943ldpYgu9bCtPmoeT8JF6VeM9NrgflK/ssj8uu1ZQx+bgj0ZUcc29fa0DGzj1On3YNq7
	gAvcB/NoYA0nQDfq9oKnrh/O6SPkkXCun5dSpo/akudi/1N/Y=
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716242637.68.1798511442006;
        Mon, 28 Dec 2026 18:30:42 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716220637.68.1798511441533;
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4761c4dbesm5601255a12.5.2026.12.28.18.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Message-ID: <edf6f499-da44-4722-94e7-372418261cbb@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 10:30:31 +0800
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
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
 <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
 <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
 <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX6DztHCNq/X3/
 ypl4y8Za2N7E6sPbX0ZGlGp6yw6xAMNJ0v3fQEQNXM4KlCZY4AuDfw2Cbe1QBhc6O8UooZjnssw
 FG8VGtUcVD7ZNz7QA7pUczhytOgxgIZoK1QWxszg1MgyQhYGaS62KJRi3cYpWU6GFzwAZlrjLcs
 gcX+G5qo75q082eAt9LlSqK1f4+98Mf7ZXJ9VieuzSvo0vLwCtQ8uwzcvaBxCKYSeIkQvbvvaSE
 fdRJlJBhTCrIVd4N0XX3IzHyoLKYRRKdE11jwHbIDeGL8KMAdgIul6dWmiAwpuqzUABgT2YkIlA
 jOsRbKSGNUX5OiLyH2y9i6Ug0LCtF6RNV10diDv6GVy7hBK/UNZ8WegjDS66DBHFktAk56H9tM3
 7tbZAh0+xYCl+mawOtbDBYRHL/8VkBEhCRhtHMmmSGx0Shw8ObtxPVFTmgLpC+COTOagBtwqa8B
 q9B9WwTSlD17waeIZeQ==
X-Proofpoint-GUID: OrvBdjIEucGjEfnQshAbI9rkI4oRHFcI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX0sp4E68oYtXd
 m3gXnKqMU3Wb7Zmo0kwn4ZE1lTYSaO9G1IlnetBVgWvlE0ijUIlQpTdOjrHcOK31531A/mpKoRp
 c/jBmUB1vnZS7qBbqOsOYJuiJKyetHs=
X-Proofpoint-ORIG-GUID: OrvBdjIEucGjEfnQshAbI9rkI4oRHFcI
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b331b53 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=4FAHaYSrOYc_Wla5-7AA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290009



On 12/28/2026 6:30 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:19:32PM +0800, Yin Li wrote:
>> Hi Krzysztof, Rob
>>
>> The link I provided previously points to an internal archive that is
>> not publicly accessible. For reference, here is Rob's earlier comment:
>>
>>> You should move the L2 cache node to the top-level, define a specific
>>> compatible for it, and keep the MSC under it.
>>>
>>> The bindings were designed without any actual h/w with MPAM hence why
>>> they are not upstream. We can still adjust them as necessary.
>>>
>>> Rob
>>
>>
>>
>>>>
>>>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>>>> of its own, so the parent and child reg properties in v6 do describe
>>>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>>>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>>>> each HN-F has its own independently programmed MPAM registers. This
>>>> illustrates the value of the parent-child model: when several MSCs
>>>> serve one logical cache, each child can describe its own register
>>>> window, while the parent identifies the cache they all serve.
>>>
>>> But you do not have this case. I do not understand how other device with
>>> different hardware and  programming interface is a reason for this binding.
>>
>> yes, the CMN-700 example wasn't a good one.
>>
>> The cache node has no address space of its own because it is a cache
>> topology node, not an MMIO device. It describes the cache hierarchy
>> through properties such as cache-level and cache-size, and is referenced
>> by CPUs through next-level-cache phandles.
>>
>> This node already existed in nord.dtsi before this series, without a
>> reg property:
>>
>>      l2_0: l2-cache {
>>              compatible = "cache";
>>              cache-level = <2>;
>>              cache-unified;
>>      };
>>
>> Therefore, the parent-child relationship here represents an association
>> between the cache and the MSC controlling it.
>>
>>
>> Based on the discussion, I see three possible DT representations:
>>
>> (a) MSC as a child of the cache node (Rob's suggestion). The cache
>>      node has no reg property and uses ranges for address translation,
>>      while the MSC child holds the MMIO reg. However, this introduces
>>      a parent node without its own address space, as you pointed out.
> 
> Sure, let's go with this one, but I do not understand how "This node
> already existed" argument is related. You have no cache@19870000 in
> nord.dtsi, have you?
> 

Hi Krzysztof,

Thanks, let's go with (a).

You're right, my earlier statement about the existing cache node was
not precise. There was no cache@19870000 in nord.dtsi before; the
existing L2 cache nodes were named l2-cache and located under their
respective CPU nodes. Moving them to the top level changes the
existing DTSI structure.

> So anyway you will need to change existing DTSI in incompatible way, but
> I acccept reasoning that MSC has separate function from cache, thus is
> distinctive device.
> 

For v7, I'll also keep the MSC as a distinct child node under the cache,
as in v6, drop reg from the cache node, and leave the MSC as the only
node with an MMIO reg. The cache node will provide address translation
through ranges. I'll update the binding accordingly.

Thanks,
Yin

> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

