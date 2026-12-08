Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709817;
	b=F5j5IybLvoAI9tiIUJs4v7DM1ocSW+K/nfzwcXKYriyfmP67VrKbFEF7xBBtEzjPaG2K
	 wzq+agNparspgwfY8kpDZGuzD+pOs9c8wU8MzBAT1hRX5/gPniwX5LlSDvWMCL0MIvAbk
	 Q17ZR9XYlCOmhr1IGLz5QWcsPu/GPDKMuALXH8xQex6nshOl7Gn9VPnppUASrAnR18rcp
	 pfSowTNC2gApqp7hlT25x/zDE1Twt4CktvXcJti3za0jApOtRok/1TrdgDGBywZss5nwU
	 MjptbYzEdnjLLyLh6QY5B8B/o4wioLYeVjwf29uEULnEJyEsmP8/djrydDSngEpWbTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=;
	b=bD8g1v8FYEYK7iIuxwg8QAmfnorZxA7KwygxofwEIlIRVoXpQxopZasy8kvqlbrBrbFP
	 bFUl2wUIyclXyZCPoGJCbUFJqL2a0e2VscXvrjWgDGkFOj4ZU4d6mrtzorO/rIWx4MuqE
	 7DuByG58rhhMkgNhDwHiIs//M2fLw1SsbQJ9Vtp83slOze+99BkJd5hAxLWjuk+f59ibF
	 2iIK+fet3qhyi+dIYWkvUloIIRAUL1tSP3kJIubvVypq3M4HRMGy0DLnh9eB5wjto1wCa
	 QPkxXgR7h/BtFieE3rcatoyQzI5ddmObuEiZIbjGh5UKGymv0EcQCpKbVNf1XRyfCRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xz8VzBK+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9yi3664;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811CA606A334
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 06:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xz8VzBK+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9yi3664
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDkmT345810
	for <driver-core@lists.linux.dev>; Tue, 8 Dec 2026 06:03:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=; b=Xz8VzBK+3TZ00NEE
	Xr5KjdUmDbXaYsC0Cpfr50aR9zZ4MJ4S46i6pJP0atF7Yjtpf8h8qlORcg9OoMuD
	bwpi1p3+LquZccF6u4DV2EHy8kdNFco+/7o0fINfY+L9TyK0fVpV9ex806AcF8ru
	FJZglci+h96mEMPzrrBZIPAiPGlz86lgR9brKa0GF/fP/E91124KFHdSHXuSAR3i
	+8ycduImpx/OtBI+O4MBnyoJ58OSmrm+HVBqJwKlxyA0BhmwUKqYH4LbVsUmbqkD
	shihq+ER5LUFn26sgXifWVOgTxo/np510UFWfSh9VWjpbVMuvzBagDMNLFnL+ZAZ
	b1a5Rg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf449cu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 06:03:34 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso2373395a12.1
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 22:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796709814; x=1797314614; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=;
        b=P9yi3664r4V7zXYVlw8unHzzg5kL6I4NQIo+UOpT58WPysehyH2QxHz2vOBC5yffNu
         jd4eUOdQVVdbvv0KzJSbJAWZ27lN+jZ/Z7AGdYlR0gh2ShzAGlKjov6WkenCYFdSwtc4
         QV9mtJM6+tYI9uM8BjFIf9MPdPu9yYWzUVJbKP1sPbZZ6A4h2wCIrg9RqzrzqaXdOzRv
         qCZq9dNTI+d9ja1akx2ZZeHeqRduXPu7gUELdSJHjNDh+Wndo/kTwptPHyaXoHxveQQi
         hsvBvKMT0C5uDc+PG6O+21xZC5Li3BV5IHlXyNpGh6r/e8giDvoo6W8n6uOpnYpnfEg1
         rf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709814; x=1797314614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyEPzjRkRqZNuK8cY8GKJH3BnR18uWQlXy/eJ7sX2yo=;
        b=wBJ3GxZyzynEsjDPTsxYaYOc46Po5hQYjIh2w9IbHHkg6U1/bPD6H3BMvg8UdtbKLk
         Vv6AJS2C886SRF5xf/U5LsPwzSGupHtUJyy2Hph+ASQlgD8WXzF3pivOEWtiUzYCQiAH
         iP5MR3bay4Ue5pCNMCE+AF/1PHSeITKqanURJ0PyxbuXDFvbubBWAYWXrKdNxB6TRFBR
         n7OI7MP62MqJs9GH3TgE4ZaPDzn9QH2MANcrNTCEJysRHv4y0KlRtdZQy96iYbnSI3VP
         XqFlLE0e3As9Is/fQahU4YG5kBt641A+t8HSfWZXqgway/DN1G+WacUTQYWufJhjbSgx
         mZug==
X-Forwarded-Encrypted: i=1; AL+hErEAdFCxm5NWALdTmbrr8xfVZepOEpvaNhGKXCaNN8K3HFbkaYVw5AWIRH//w5oDS08y4G0Ap3AUOxsN2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pmk2HLbmYL0j2Ivkj63qlByjBmXOoDsob/lDMX6k9tXzQQwuF
	H/+QdYz9n/QniGOT5g4g3jHU9xIllJ0zSgkM+dWHC/1dbUbGVTRqlxXHZCfT6M9YYDOyDfAFkqQ
	9Tjpc0YR/OZyRIuXek1cIocmsbXWKdbV1uViroIpO4TFjcLIPyJ6gi8mJ768tpTIULQ==
X-Gm-Gg: AZFdTZduBH6tKRNDmlxqP4FKLkytEj9GfIrxEQzSypNCNej9+wUi1XHXigFMMM6354m
	/v/kZsKbHjL3gO+jQ5pYMtTQ8TdeLQLXsgKk2r09HYFQWT0qInmWKVSlRJVb7aEEsEV6DI/2Nmx
	+RscRgutZ1XSHiVA6zd40FLwR5LZ0eI7W4UMx/cySyBLPj7aqaoXcs4gcwJJ3X7yfO1h7TZIN0A
	y3509WGX8xvVihQO2PJh60vfH1BOOS103WWqtWfPbVMwe5ccZTPFzaZ1tMdhXugPgYyvMewswf/
	73YgiNQDQDXW11OQQGd3C4N2Tz1sERcmJJC46aF1mt0Kbg5pXaCBAXmaLMyxQMiPld9NZQb/HUd
	U0XlsiaXqYMPsnyNwSk8ie3RBXNqJA8ofZXJTRx5P3n7752ggLyl9jZzML6csTNiSzMq5A5zblH
	8xTvphklS4W/qkQjAWy+lRHtWg2p1qn3c5lA==
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr12376492637.25.1796709813801;
        Mon, 07 Dec 2026 22:03:33 -0800 (PST)
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr12376470637.25.1796709813345;
        Mon, 07 Dec 2026 22:03:33 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235643e6sm6432647a12.5.2026.12.07.22.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 22:03:32 -0800 (PST)
Message-ID: <911c4c79-2b93-4a1e-85cc-ff2a6dc558bf@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:03:20 +0800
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
Subject: Re: [PATCH v5 0/7] arm-mpam: Add basic device tree support for
 resctrl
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
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: DO10cRqhyK6PJ6edzCn3OyswiYIJYHEH
X-Proofpoint-GUID: DO10cRqhyK6PJ6edzCn3OyswiYIJYHEH
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b179db6 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=Ikd4Dj_1AAAA:8 a=ag1SF4gXAAAA:8 a=QyXUC8HyAAAA:8 a=20KFwNOVAAAA:8
 a=omOdbC7AAAAA:8 a=JfrnYn6hAAAA:8 a=pGLkceISAAAA:8 a=481S4MkAFhPkSz4oLCcA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX3/q3a+r3wv6C
 l9BJJCDdXvy+mP53MsrmyZgv/LgTsyY6W3V5LgSaqdaBZJ6cB1iYHgmv5x04c9xc3iXaBjJPi+3
 UTKuVuTZ5MtjvmA1Cjv7Y/r9il/AYhM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX0BvsiIwGg6lm
 URrl1meWVpDR3jfxdbBvFqFJGNm1tcWQYoFOnJmgiWAhh/hkZc4vrOn6t4xu/2kZonFqdtU+6dd
 80iGLwNsj1ZIlphixcgg1IDuuo4FltrLqkBUrY3WTMYfGrXOZnu+ceFNKrIvkn1kIAIrxT85koU
 22WEy8MQ8jgXOOM00hbFjrSCZcTD9XPdVwd/poLl749Ldiuh5vjOZcdbzeSAjEaysb4L8qf5PnI
 0j7vD5rTvRk3KFE88nWrVpQVKNlukYjxITneXc8AtVyu/28d8pLhByCCbL/j8YycrspReHORATN
 DNCKLqEMfsrhiAJ8Gd5F4ZYbiOOtDbo/w3TBl7qoUKHByT4+iNutYxRoOZJd0GYPVXSsnNQos+/
 ych3T3wTIW73VUJv0RoET7tt9JJhPuwIIjMNBRz1klNXT94lM4z7ahrWJfB+i9oNtF9GHOXlGXv
 WCB1jFP1SCNx0REDU7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080022


Hi Rob, Ben,

Gentle reminder for this change.
Please let us know if you have any concerns or need additional information.


On 11/9/2026 6:05 PM, Yin Li wrote:
> Arm Memory System Resource Partitioning and Monitoring (MPAM) with
> resctrl requires device tree (DT) support before it can be enabled on
> DT-based platforms. This series provides the foundational DT binding and
> parsing support for MPAM.
> 
> The verification platform has been updated from Kaanapali to Nord.
> 
> The patches are based on earlier work by James Morse, Shanker Donthineni
> and Rob Herring, with fixes and additions on top.
> 
> Standalone fixes to existing mainline code (placed first, independent
> of the DT work):
> - arm_mpam: fix the RIS index range check
> - arm_mpam: fix the MSC MMIO window size (off-by-one)
> 
> Inherited (authorship preserved, with fixes noted in each patch):
> - dt-bindings: MPAM MSC binding [1]
> - cacheinfo: expose cache-id generation from a device_node [2]
> - arm_mpam: device tree support for MSC probing [3]
> - arm_mpam: memory controller MSC support on DT platforms [4]
> 
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=b38bed339681
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=2af39084438c
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=a6ab8b6c77cb
> [4] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/commit/?h=mpam/snapshot+extras/v6.18-rc1&id=c1be40782ace
> 
> The verification platform has been updated from Kaanapali to Nord. The
> Nord DTS patch adds MSC nodes for the L2 caches as a local verification
> example. The MSC register size is 0x2000, as the Nord platform implements
> MPAM registers up to offset 0x1FFF (permitted when MPAMCFG_MBW_PBM is
> not implemented).
> 
> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
> ---
> Changes in v5:
>    - Restore memory controller MSC support: a concrete platform user
>      (DDR egress MSC) has been confirmed and verified on hardware.
>    - Update binding: restore 'arm,mpam-memory-controller-msc' compatible
>      and add a top-level memory controller MSC example.
>    - Switch platform DTS from Kaanapali to Nord.
>    - Rebase onto next-20261014.
>    - Link to v4: https://patch.msgid.link/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com
> 
> Changes in v4:
>    - Reduce binding to minimal set covering only properties in current
>      use: remove RIS child node support, memory controller support,
>      arm,mpam-device, cpus and interrupt-names.
>    - Drop memory controller MSC patch (no concrete platform user).
>    - Drop RIS accessibility patch (no concrete platform user).
>    - Update DNM Kaanapali DTS: fix node names, compatible, ranges/reg
>      format; use 0x2000 register size reflecting platform implementation.
>    - Rebase onto next-20261014.
>    - Link to v3: https://patch.msgid.link/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com
> 
> Changes since RFC v2:
>    - Fold the binding schema/example fixes into the binding patch.
>    - Fold the foundling MSC fix into the DT support patch; remove the
>      unnecessary parent cache availability check from
>      mpam_dt_create_foundling_msc() to keep it consistent with
>      mpam_dt_count_msc().
>    - Remove the #ifdef CONFIG_OF guard around the cache_of_calculate_id()
>      prototype in cacheinfo.h.
>    - Remove the [Yin Li:] annotation from the cacheinfo patch.
>    - Rebase onto next-20260918.
> 
> Changes since RFC v1:
>    - Fold fixes to inherited patches into their respective patches with
>      [Yin Li: ...] annotations, as requested by Ben and Andre.
>    - Move the RIS index range-check and MSC MMIO window size fixes to the
>      front as standalone fixes with Fixes: tags.
>    - MSC MMIO window size: genuine off-by-one fix; the ">" bounds checks
>      include the access width and are kept as-is.
>    - ris_idx: validate range after of_property_read_reg() and keep u8
>      downstream, instead of widening the call chain to u64.
>    - cache-id sentinel: keep ~0U notation, leave cacheinfo.c unchanged,
>      replace unsigned long with u32.
>    - Convert mpam_get_cpumask_from_cache_id() and the cache/component-id
>      variables from unsigned long to u32.
>    - Fold the device_node refcount fix (of_node_get()), reviewed by Andre
>      Przywara in RFC v1, into the DT support and memory-controller MSC
>      patches.
>    - Drop the "clear mask on error" patch.
> 
> Previous versions:
>    v4: https://lore.kernel.org/all/20261028-mpam-resctrl-dt-knp-support-v4-0-bdda1e445cba@oss.qualcomm.com/
>    v3: https://lore.kernel.org/all/20261008-mpam-resctrl-dt-knp-support-v3-0-35196c2b43bf@oss.qualcomm.com/
>    RFC v2: https://lore.kernel.org/all/20260914-mpam-resctrl-dt-knp-support-v2-0-bf6645bb2f65@oss.qualcomm.com/
>    RFC v1: https://lore.kernel.org/all/20260811-mpam-resctrl-dt-knp-support-v1-0-ea6397bead59@oss.qualcomm.com/
> 
> To: James Morse <james.morse@arm.com>
> To: Rob Herring <robh@kernel.org>
> To: Shanker Donthineni <sdonthineni@nvidia.com>
> To: Ben Horgan <ben.horgan@arm.com>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Catalin Marinas <catalin.marinas@arm.com>
> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Danilo Krummrich <dakr@kernel.org>
> To: Reinette Chatre <reinette.chatre@intel.com>
> To: Fenghua Yu <fenghuay@nvidia.com>
> To: Jonathan Cameron <jic23@kernel.org>
> To: Bjorn Andersson <andersson@kernel.org>
> To: Konrad Dybcio <konradybcio@kernel.org>
> To: Gavin Shan <gshan@redhat.com>
> Cc: Andre Przywara <andre.przywara@arm.com>
> Cc: Drew Fustini <fustini@kernel.org>
> Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> Cc: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
> Cc: trilok.soni@oss.qualcomm.com
> Cc: aiqun.yu@oss.qualcomm.com
> Cc: ganapatrao.kulkarni@oss.qualcomm.com
> Cc: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> Cc: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: driver-core@lists.linux.dev
> Cc: devicetree@vger.kernel.org
> Cc: Ping Li <leeonion.muyu@gmail.com>
> 
> ---
> James Morse (2):
>        cacheinfo: Expose the code to generate a cache-id from a device_node
>        arm_mpam: Add device tree support for MSC probing
> 
> Rob Herring (1):
>        dt-bindings: arm: Add MPAM MSC binding
> 
> Shanker Donthineni (1):
>        arm_mpam: Add support for memory controller MSC on DT platforms
> 
> Yin Li (3):
>        arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
>        arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()
>        arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
>   .../devicetree/bindings/arm/arm,mpam-msc.yaml      |  62 +++++
>   arch/arm64/boot/dts/qcom/nord.dtsi                 |  72 ++++--
>   drivers/base/cacheinfo.c                           |  17 +-
>   drivers/resctrl/mpam_devices.c                     | 278 +++++++++++++++++++--
>   drivers/resctrl/mpam_internal.h                    |   2 +-
>   include/linux/cacheinfo.h                          |   1 +
>   6 files changed, 389 insertions(+), 43 deletions(-)
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20260731-mpam-resctrl-dt-knp-support-c15dcc3a4a98
> 
> Best regards,
> --
> Yin Li <yin.li@oss.qualcomm.com>
> 

-- 
Thx and BRs,
Yin

