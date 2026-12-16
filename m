Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416279;
	b=489V4MC5RrdE61pgQGEFy5f3SApcRKeTLKx5PF/oBzIq72BIiqYRBgg4uausSCW2cvsD
	 b9mkY0JVbpD0r81ORkzk5gCOOitPCz0moTsIFXpxQ3dEYkXVgUPR922MArZnDqabK8BHE
	 mmwjQW/7lNiVyJyjkN8ilAZuQPv5b4Nui4U52uhkMKd2mVxYO67yhuioU6LjO0kNFI0yU
	 4iIJz+9F9duitBaEUboomfAohU83SbH/iDcRkIbLoKcigvRCPmztEZgphMOoc0qve1G3c
	 7yBPeQz3Jei3FDEXGT7/TzhTRd2osUt64gHjRRKVKYfKq35RUBoWP+xnBgygYSNtXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
	b=GcpDkkAOCZl24sjAT++DgLP4G+YlzWarAo41M5lLqiAhsf0jJdiuX4LFqP8AEEKaKiNk
	 kiaJLjdnH8iaXWlAKdumMa4dip+UHN/VvSqDyn09Rhb2Z/nULaya1CNJpqSHcXuTTSKjl
	 RgqtAXZPjXbPi6sCpw5ZpB/1DecrkuNM4vkSTifeBfP0IbF2ypuUiwFW74Mf4SGJkxrg0
	 9Wyw3xvY15sv384+4nnQ5KaaPXvkIxsEc+/GAWPAYFOOnaCLgm4p7hjqhf3X+SDQJPwv0
	 hHO4DAGSZXOdiH8K1vluDl+oYLLIMqXen7UyacQ9zg+1wt/3FAo1gYv69WzdzurFjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oj0it3Uj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jV/h+mrN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4B2606A321
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 10:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4B2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oj0it3Uj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jV/h+mrN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Bxnm939801
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 10:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=; b=Oj0it3UjtDseOvb2
	LgISy9JssqjTOtPwOM1tXztm0/rVJ4VHqj56j3G12xUEE1CEhcbEsUUcRf73jD8/
	/UIHWJ98kp8zn3uelUdutxkdCk7zE8+8qlGNoeIU0jzZnjqOrT7VNZ7/6C1LQTHQ
	ULadI6a2QenwsZVVo/hNcymWAwyZjlWDH8B55GB15E9Fo0kX0H6Ys7QCQ5MerLvY
	KkB2c/rHN9y26fOlLMGfd9IWY8lUHOkrXCi7MyJytT9jmz76NjAjzwsReNVB1C/N
	KTxz5qSZ3Z6+sQErX7KsdmVvNym3qr7Y8u5QMPEGxE4/vu5CKr41NjybJb5x80c9
	VkC61w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5b3yy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 10:17:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1872633a91.3
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 02:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416277; x=1798021077; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
        b=jV/h+mrNdqOZNmPV2hivVmMpuu8rxsMvdlsY06z0VAaUUnMMYc/srCaBgzDJtBM3vT
         3G4f17n6Kya1z0BpSCPZFitqqd9Mg3r8VngoMdqCpPJApKv3svCOM4rCOqRxYKCagp+1
         YlhgnAvo5ZbZKiAxetQCrBzE/K71JY4xBCHg8hSyWWg9nB79/o4CMzMGGn2YJ8OLkTK/
         gforiQA14RpKAREMx/fxDiPJVLLmsBSgpoSWcEFxig54Vo2M6E/OA1Ue0dp6vP+Hzqx1
         3xwxPFit86a7cbWuZe3oEZlJuoIMB9Hi8cXSUdSEz8u36Qwm/v+eCi8H1T2VDTFvMqi4
         vrSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416277; x=1798021077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxh8V0dyEv71StFIUT0nmcL3ZKeiJvnp5pNC3zrXI6U=;
        b=sBPusKHZLmeJu88qrDpSBSL/N+UOWtGbeWYj9Nm6DnkGkpqD3xKnZmxQy6GgtSy0aU
         FFISq+LLfsMSYVZRob8H6ZZbjTN4T2sL1W7KDYvxls6QfabuVOhYX0LQCpSjNkLu2kw5
         Og0EGxilfWvoZj0EorLZEjCTBeTAevbu5Z17e4fgwmJ7IsMk5eWwx+C/C4802UHYgJX7
         psEFHzl8PRGReylzY+JvyYw4qkAVoeoFx+67/c/nrDThVUaKmjHDS2sgNvVok+mTkPlM
         zmqMVyR6ooO30+7pF6tucrR4yKihJuyOSPgGoZng/FctvXCXihWbkJegpTEy/yCPexBM
         TUzw==
X-Forwarded-Encrypted: i=1; AL+hErE9ZHLr8VZ7bqhG1OuxgVsLx+oC5qHsYHWXpkBJCMbtvWYILTHDXWVI20r2ZCqbHgOtIrYJ/cg6uqrtww==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8uXD6z0hP2dO0oxbHni2G8Z4RSNTO8hBoKi5s8vDiC1kr9W7O
	8fNnMH5ZXW+RFlzfeh+hGJPm+0sw6lbaaSPgEVBtrMiiPOeiAVftim6HbkE1v7HMSXbDdcqV+vy
	WzHMwJtJfkrHymUOn3pCQ4cmTZzZXpy96XZ6fAiODtyINArgSOvenVFyON2B3BXn8XQ==
X-Gm-Gg: AZFdTZdCIi90AV7ujFft6nSbPXxlGkxvnviOtOP7pgqTRdIj5Fb29mbK+umlvO2C3y9
	xBU7uI6pe4JyGGjjc+NjEiOS2q0s1M6lu1qDKhiffGOdNRQ6LxLuOsfHogmP8hY7hJOAe9OkUrs
	ErdflLh7ciYJFz/kRooEYV959jnUdBTFzOyRQjLOgs9cj27Z66/1xzZTAjKiVCamMvFKx5UITEu
	s0DwgDsKBrKQlAhl0eQ779MBjToMRbSl+SNSZnu7GP4qtPcvGPhZ3buz6ilYMna9zKNgaX2mBVe
	g91925O2vxPbR3OiMe5bXJ2oFtPsxGvY1fD8HMG+/FRz0Nlw86AV3YsXYk3/Ki8nsNQuFmnDuUS
	OIt1zIYkQMp74qZFCxkgzVjI5D+pKOwbd9jYet/2bXwpbnBQ/nz7g6yQ4Uq1FyyZ0KDHEM51aBR
	dfRKJMuiwtEo6+mruEOJSaLXdhAagTq119rtSxo6kiCvM+8fA=
X-Received: by 2002:a17:90b:41:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b94c958b3cmr1289638a91.21.1797416277084;
        Wed, 16 Dec 2026 02:17:57 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b94c958b3cmr1289609a91.21.1797416276563;
        Wed, 16 Dec 2026 02:17:56 -0800 (PST)
Received: from [10.133.33.100] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm4705060b3a.43.2026.12.16.02.17.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:17:56 -0800 (PST)
Message-ID: <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:17:41 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "ping.li" <leeonion.muyu@gmail.com>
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
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+CDqi1YDW+Fl
 jtsg4zzbFexwh3duBdnCHkHb0R4sMKn2cCGya2tFe4S0dZFowsfiSwnkAwVQnfeTksrZT0M1ooM
 U6n28FrkWATzTUhmSGPsfW+t7EkVmak=
X-Proofpoint-GUID: 4zI3PGysHCK5UyENvKfq5IzcJIxDuOnL
X-Proofpoint-ORIG-GUID: 4zI3PGysHCK5UyENvKfq5IzcJIxDuOnL
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b226555 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=401-p9c1-R1HHdFDVHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXwwhV4BfywewT
 wVLtOiW/xmIlUKN6uT+Dzq48s+2uTS85c80dyTFzm1juqbHGOTiREwgM51oHUVlgguIC0eM0HAE
 /jr6fXB4HLhwXX5lZSzGOczHIrtDZ1J5e2eJNTA2+LX2dzj6f8aPeWWmdQSMjbJ7t3WJIqsBCzQ
 nT15y/ye5PFHoJMg/KSDc57JlA9Rsom1YSrB8Q80vZloBzf7gTkETBQVKZ+jKIsfgp3ZBA3xGf/
 1nsUDb65jeAbpkWWLngYxJK/aBoIBV0jkFdpq1yhE3xkYZ5XaCbiSgirY4E9gAPeb88NTXMmZpM
 hcTIFEvk8Dpsim0geCtiG9VYGoAzQuf+ns7B5Zt6btoAZ69nHe9zZfyLpsdctkghbilbFXuLQoU
 eQVx8K7olAhmRBdw+l9bfior1tUoJ/2b/T2A1LqyAjdVGxKoLNLyeEjtBLAopEWvpFkzcLrdMOy
 neMIxxOggqMgu6zQdUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040



On 12/16/2026 5:52 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 16/12/2026 01:45, Yin Li wrote:
>>
>>
>> On 12/15/2026 6:57 PM, Ben Horgan wrote:
>>> Hi Yin,
>>>
>>> On 14/12/2026 14:55, Yin Li wrote:
>>>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>
>>>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>>>> cannot be probed yet.
>>>>
>>>> Add support to discover memory-controller MSCs from the device tree:
>>>> derive the component id from the NUMA node and create a 'memory' class
>>>> RIS, and treat a memory parent as accessible from all CPUs.
>>>>
>>>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>>>> [ morse: split out of a bigger patch, added affinity piece ]
>>>> Signed-off-by: James Morse <james.morse@arm.com>
>>>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>>>     for component_id and compare against ~0U; drop the arm,mpam-memory
>>>>     handling (a phandle to an external memory node), unsupported by
>>>>     arm,mpam-msc.yaml ]
>>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>>>> ---
>>>>    drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>>>    1 file changed, 29 insertions(+), 15 deletions(-)
>>>>
>>>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>>>> index bc8d45a3a392..51cb7e691e1a 100644
>>>> --- a/drivers/resctrl/mpam_devices.c
>>>> +++ b/drivers/resctrl/mpam_devices.c
>>>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>>>                      u8 ris_idx)
>>>>    {
>>>>        int err = 0;
>>>> -    u32 level = 0;
>>>> -    u32 cache_id;
>>>> +    u32 class_id = 0;
>>>> +    u32 component_id = 0;
>>>>        struct device *dev = &msc->pdev->dev;
>>>> +    enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>>>        struct device_node *cache __free(device_node) = NULL;
>>>>        struct device_node *parent __free(device_node) = of_get_parent(np);
>>>>          if (of_device_is_compatible(parent, "cache")) {
>>>>            cache = of_node_get(parent);
>>>> +        type = MPAM_CLASS_CACHE;
>>>> +    } else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>>>> +        type = MPAM_CLASS_MEMORY;
>>>>        } else {
>>>> -        /* For now, only caches are supported */
>>>> -        cache = NULL;
>>>> -        return err;
>>>> -    }
>>>> -
>>>> -    err = of_property_read_u32(cache, "cache-level", &level);
>>>> -    if (err) {
>>>> -        dev_err_once(dev, "Failed to read cache-level\n");
>>>> +        /*
>>>> +         * For now, only caches and memory controllers are
>>>> +         * supported.
>>>> +         */
>>>>            return err;
>>>>        }
>>>>    -    cache_id = cache_of_calculate_id(cache);
>>>> -    if (cache_id == ~0U) {
>>>> -        dev_err_once(dev, "Failed to calculate cache-id\n");
>>>> -        return -ENOENT;
>>>> +    /* Determine the class and component ids, based on type. */
>>>> +    if (type == MPAM_CLASS_CACHE) {
>>>> +        err = of_property_read_u32(cache, "cache-level", &class_id);
>>>> +        if (err) {
>>>> +            dev_err_once(dev, "Failed to read cache-level\n");
>>>> +            return err;
>>>> +        }
>>>> +        component_id = cache_of_calculate_id(cache);
>>>> +        if (component_id == ~0U) {
>>>> +            dev_err_once(dev, "Failed to calculate cache-id\n");
>>>> +            return -ENOENT;
>>>> +        }
>>>> +    } else if (type == MPAM_CLASS_MEMORY) {
>>>> +        err = of_node_to_nid(np);
>>>> +        component_id = (err == NUMA_NO_NODE) ? 0 : err;
>>>> +        class_id = MPAM_CLASS_ID_DEFAULT;
>>>>        }
>>>>    -    return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>>>> +    return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>>>    }
>>>>      static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>>>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>>>        } else {
>>>>            if (of_device_is_compatible(parent, "cache"))
>>>>                get_cpumask_from_cache(parent, &msc->accessibility);
>>>> +        else if (of_device_is_compatible(parent, "memory"))
>>>> +            cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>>
>>> How does this work? I thought you were allowing the memory MSC to be at root level.
>>>
>>
>> Hi Ben,
>>
>> Yes, this series supports memory-controller MSCs only as direct children of the DT root, as shown in the binding
>> example. The existing root-level path in update_msc_accessibility() handles them, so they never reach this branch.
> 
> What's the benefit of having a special case for MSC at memory controller under root rather than having them always under
> memory? Do you have a DT system with an MSC at the memory controller. I think we need a dts to justify this addition to
> the binding.
> 

Hi Ben, Ping

Ping posted the DTS excerpt below in the v4 discussion. On his SoC,
the MSC sits on the DDR egress path and has its own MMIO window. It
isn't a sub-block of the memory controller, so the DTS places it
directly under the root rather than under a /memory node:

	ddr_msc: msc@2238000 {
		compatible = "<vendor>,<soc>-ddr-qos",
			     "arm,mpam-memory-controller-msc",
			     "arm,mpam-msc";
		reg = <0x0 0x02238000 0x0 0x1000>;
		arm,not-ready-us = <10>;
	};

https://lore.kernel.org/all/20261105055347.947416-1-leeonion.muyu@gmail.com/

Ping tested on this hardware and confirmed that the MSC probes from
DT and that bandwidth allocation and mbm_total_bytes monitoring work
through resctrl.
https://lore.kernel.org/all/20261111130457.4143667-1-leeonion.muyu@gmail.com/

If you'd like a board DTS patch as well, I'll check with Ping whether
he can post one.

Thanks,
Yin


> Thanks,
> 
> Ben
> 
>>
>> I missed the "memory" parent check. I'll drop it in v7.
>>
>> Thanks,
>> Yin
>>
>>> Thanks,
>>>
>>> Ben
>>>
>>>>            else
>>>>                dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>>>        }
>>>>
>>>
>>
> 

-- 
Thx and BRs,
Yin

