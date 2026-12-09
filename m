Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808410;
	b=iNSVHYLN9ru8Do+904L89gEsj6tLMPcA9sIVyzSE2cYmHLOfWV5O2EF9FecEjgBzA6Jm
	 Gh/MO5Fcmd01KA8KSsWl082yUOmfLMQdMUdIL4Z1vsEO8BiCWMgFsbsoYPK00MnRTangJ
	 2EuZOBgFE4WOnXp59CZK1HOv1Ng+ViteYTzARMcYsy4lNbk7SECu5by5YWROMPM5z1o2f
	 0yOxytE/yqnaldfR9gU2lPVUqG6HV2GZSXllrKHlG3ullWnuwrjhu+dlZ3GSSQEcD8uLH
	 dRj/2yCA3sozShTSPSHETFUDP80O9tZ9GPXOfnLCq3Gmt6epyRJDHLzhaxLXyJ7fq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
	b=lmmW5pz9vNd2/6so/u+RWqx51VWPHO7jboVzFjIZeo/rPSQZfkeHp3fZ8Cvijow/NKjv
	 3kcsAz3QdRD2HYSLE+vqpKD4vfyx9AuTXUUGjctcsXLblfu4IcoSlQt1e6CCk3gaLTUWZ
	 2PgB4hpnX04Jhcnse49rsrhHGzAduYO8I8O0O/pyLNhKRGYr0jxnxkUAq+78HJtz+wXbw
	 WjpbMK3uMgsohERo+7wW1/i5hRQHRcYCxYo//jDYG4GblQRDecEQhLecK5ta8vX6shQdz
	 qBOW8pvcQdLZXHyGjVADyRY3BO91/aJOE9SPBqrPhkGWjHt/kUk0MF/buudeF/xovVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WAmqG/wV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88F3606A339
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 09:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88F3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rrj3VuCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WAmqG/wV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97bSod2699103
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 09:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=; b=Rrj3VuCL9ml5rCpj
	pJo1h/yxt7bbsyNW3niUqUIZoNX5oqdnbvGb4R53CRmS4cQW2aHYrJ/fRTRWLBcE
	iJn6EmBQCepm88FBb4UlEldrYSh2gpTVfCj0+zMAgJrPSnglP9FLrYIfBdyVshtk
	w4iEt7CQisfloH5VQfqJ3N1wvqHMVSW85wPP082CEcXyOwsq9/TgQ11PChdmq8cw
	pePa2XDSLwchM3YKvISkBtr7PBltPtFsda41DZSa/BJGT6GhLr+XkWAHn3/VI8KH
	Oj2Kq1gF0ECWa58TVUnie8IQzCa9j5Ojlyjjn66nG/+jJ306DxAzTmwTi2m2g9Jl
	3y338A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rrky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 09:26:48 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so10807105ad.2
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 01:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808407; x=1797413207; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=WAmqG/wVfps2AFuwQTozszqKNpyLBO+0fGGRJP+q1CQ+2zB5Wbh0v9/q1KAkxSM6Wf
         sKNqNFqNcJmjlWlVGNV/PhqW7Kud7nwJp/j6x/DNdN2b6AHL+7QfZgNArO6Ug7rLqVyZ
         eHlgGfqshJRZZ+xwVdYI5/lN92XNEnKMllcR7p/oXColdOdfAZ8Rgggcbi8ywtZv07Mo
         Kd7XCHxaet3dmPR93wG0VGFqdd1Ob6BP0BYalYlY6phLghd316SJDa6bRZdlWovxuuNR
         tyQecKLPgcOOnv6JtPWI9R3hvRgpCLqJFbBwLqGGY4+mvDLer6EUVl4d2zNR10sDQMXL
         iERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808407; x=1797413207;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GzeL02bLhTdF6ulo0Iz53lZV9OQ/FGo87rIRhCKJALk=;
        b=jjsobu6teH0CtO2cqig76J1ubb9rwcwEfc/WGIE/etjft9w9Qtv8ESccV+9eiYATnd
         5iVYtk1woCc7ptoqspTWNrA9itMBuhZjb1eLpougsP2j2zj+XSLuHWANBYzEZ58mtK6i
         DxHkdDl2wTlUMqr36Vy2Sln5ZIA6cOhUjlV7VyTt6kPK4XzhLV3Ux0DdJ/45h3MFt4I0
         JploI96SNwmK1kasbASMsH8gxHCrz6aAGpeqZIxtWm6Wsu+4D41gmlYA3s02RgtxqhfB
         VnhfEwZ1A8YYppY88atEifSlFXmhqbRodlRvOFJE3VrBfTxztSW6Q/Y4YwWkGXeCvUcw
         8X6g==
X-Forwarded-Encrypted: i=1; AL+hErGIzplByCZltZ3cb9J9y0o1AAYxezAwSK5tJ/p0CT0zJiXA7+TnjW/i36VbpuXbVqjuJCD8DjWif64GiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGuZqokokBvBUUS4KoJwcjZ8tcwaPz09XvsIEl/RvjXhnbC18jI
	uPPcwpR/Crvv5jiQy1TjGXAsVqEGLIet5JlYzRGj/gRK5uk8i4HZmqK0m41HcBjQVrZopWR35VP
	7IKvKooWkaWBy0IvF+/mVlxz3a6Du9l9/WnWvBuih2hKLepXxnh4aKOLfP8LNANfKzA==
X-Gm-Gg: AZFdTZfzBe9tUTyMxuhR1Y5icf6vw6sH2shHTdJdTi+CJ5m7wnk647FKJFm7UX96SX3
	sHDpT5HRozDRntvp9Vl0u8w9alTtiGEjW9QvOXcUOm7BxZ+Np43eiiu/l7pIZUNbYVckFkIf1Aw
	Q9ez3YDzdnAhn9mb9l2a6xp8Jl/y9yVT8YZaoq0Bj5y5+wFOyCRI5HIepxT7o0Fl0c78DCuyCnu
	JIY3HV085vyMf3vRHy3CHYGt4pbA03p/GjF5wjD032FsNEPxQ+uthrfvaqCyZDzZMCA0Potz1bf
	FmDL36KGVTLaRWg45jkEO6sYTRo4a4QXoB6vaNgVK2ISLTVD1R6vl58Hzzb2r45+0CLELmPzH4f
	i1FTvD1iAxEaYe0KJZt96gITLJ+C/2M+wVltc8Uvf/8vVBiLRAkgoZWWOw7RrOP+Jd5M=
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129855ad.58.1796808407410;
        Wed, 09 Dec 2026 01:26:47 -0800 (PST)
X-Received: by 2002:a17:903:2f0c:b0:2e9:660a:7944 with SMTP id d9443c01a7336-2f42c5565f4mr22129695ad.58.1796808406917;
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Received: from [10.64.69.165] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm12062455ad.60.2026.12.09.01.26.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:26:46 -0800 (PST)
Message-ID: <d5bf1890-1b43-4008-a9d9-b646b01ca8c9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:26:35 +0800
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
Subject: Re: [PATCH v5 1/7] arm_mpam: Fix the RIS index range check in
 mpam_ris_create_locked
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
        stable@vger.kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
 <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JPlHpvPejipPZ7SyTPbcv_qR6NhjlHbY
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b191ed8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=-jf5B0n1RJ56b120GPgA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXw5QLKinyUQ1x
 U30UHwOQNR1Wd07w1lH7E8zrktT8yBeI9ZzEwB6gsw3N5xaXGjHYXVXdCaNjTIrY9KVDIB4vumb
 9DA5SqY8c5sb2fNW66CPxBBvL6eWTDU=
X-Proofpoint-ORIG-GUID: JPlHpvPejipPZ7SyTPbcv_qR6NhjlHbY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXwGlEwL7NYlj5
 e1qr55y0Cn2fjsf9arXd+d9qDw8EA7BLI3WZ6y64HcIL3eW/Uy92osLoRtjMnx80bObejH9oUZe
 qfu2j0DqNX1FqSRt66dnrH9gHjpluwFP1Mkki6NCLDejMTewg9f864OSI4IWFbuOzoG99AkxjxS
 2p1gePM1dvdLLXKTCWXtubVH8j0yZJIKaU3L3MkmlC8M5ady/wNWjwWj4DRO8Um3gey4QDRuxs1
 axMyF7nuiNCs6I14wXBa4bEv93zI5AKNiakKYzYaH/kd5fn0bcVhBHOwy+meMChhLoyN6bKJmfX
 8ioug3TuJPN7mDDwzFAUX+v8m6rrIXrFfKS4aq7LtTGzRfL3HuZYO3oV5NWlsW3AO7I8Jelpl0g
 p62/r6yamgRuAGTKGifdrefpSurCb0jeFmmjj8TnhcotTr1jKNMVFPbbu1WL1m+LQO000h0DnnP
 7mj8ewkiVS9Hqkly82w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034



On 12/9/2026 12:39 AM, Ben Horgan wrote:
> Hi Yin,
> 
> On 09/11/2026 10:05, Yin Li wrote:
>> The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
>> which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
>> is defined as 16, so the check should use >= to reject index 16 and
>> above. The previous > check incorrectly accepted index 16 as valid.
>>
>> Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures for firmware described ris")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
>> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>
> 
> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/
> 

Hi Ben,

Thank you for picking up the two fixes!
Looking forward to the remaining patches being reviewed.

Thanks,
Yin

> Thanks,
> 
> Ben
> 

-- 
Thx and BRs,
Yin

