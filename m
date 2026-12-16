Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385534;
	b=OO8CWfe3Dmo4PBRe1PySPI4/lJhuEH3UoXnQwqrEjkYW2Pw2p+XbIAYgft9flL4ai61p
	 k6wCu2bYzgBZtbzCXuGuX5i792eqRZIDf2Gy9QcSYegmiIp8mO6IFB8qKbU/aGuE2N//Y
	 +Xk1CKTWVlhkC7saKIg+OVGbgjBlHx+aD4sFNDtHQ+Aig8DHpCSXP2DaaLZmSSv6TfTvv
	 rtwpahPSV5hna1fJkRoqjbTrgQYxb8ISwUoctScIc18hJCOZTE7lYUI6dFbBXnt1F3r5W
	 QMH9N9fq5vZH4QUytTmrAOVB1Ut6XVB8McDfoo5H18VyONcQ3lg4FsilsP/oJac/+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
	b=VuFLNe6Wt5AP7wVnSLjRWla4osNGmBUA1G2++k8fSFNLEpcBByKJ7UdNhR2mtPRWH2Rv
	 1jIxJR/kuXcmOmOs7SXjWteogdYEaCt2rajgTdg7HF2dEpry+MPNn8i9Y02liHai4eGPX
	 Q3i+4Sn3zVrnmnSSU5m8sRiEVukdZ6XzIGgyaVCATsWsgmnEovwkrIIi0pEp69TTzqMlW
	 155IKobvsni2y8Zmc2+JJSM81olBcMgVnC2+bQTVaiJI1gHGd06jsgKh/eIQqR+hqOtJ8
	 HmUm07Yi5e9zB0wKQVTcKnucgcBdZpcuFSeUf8RdIrdA33ejByxEvs4oy4OeK0cwqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cYMdPnN0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF973606A680
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 01:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF973606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cYMdPnN0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bEr9978146
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 01:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=; b=SJNVyBIQowjJFvbc
	UzzjeMMfi8lucnY28ZzSn4AIgr2BCyzsl6x3Ry+FnpL/A4vBwxE5S3TYJAwIqZTR
	CASsiC6O7IrsRNfKfvyTwFv5vGEdRix3ht13NSuOqpOB1mQF1EJxZ2HhyYMEVs1K
	OhcDhREzNX7Vbg93aRAVC9pONjJnrqUG0QbQ5A5ExCSTkgj9KiCZAckQ1fAQesyf
	rfn7L6PsqNqr+20tjjrDCMFVa+JHLPCQiy6fu4cR3rA3orN8pbZCmafaGb+j0XiJ
	mMLBewrsxwYgMt60g8p9XC3PuCTbzz/+4sE9AlyHlTaDyIsH20jSFuD4GZk4sHQU
	J+78Pg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn51651-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 01:45:29 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso1737868b3a.3
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 17:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797385529; x=1797990329; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=cYMdPnN0s4kLkt9Sp+2xT1vpk1rCzn7tfXvRhpBKgw8gdGjsXrg4mP59nOlpibOvOn
         j7sbPNzv6WnSLD5SG2WLkhtknoRlKFJFANi6jI3ZkOoFqb9YNUHiWTtcIteKjToh6+uQ
         FNh9rmnP3OjoX/T36SmkmFJGAWaBQ94IjaUbIqLDawUkd8nQLs5tju3GlnY6gL4hlIi9
         4rnt7d2j4lMETXBzARsoosbNFQzpXS5wqMGl/vR+QskEqs5y2LMh2/XA14PNQUIBcNPw
         wbtJaDgx8g14K7GljPPzqw+XdZVDFQk7xdVxkGjSgNOQrSmPdUodT/oUmpkG+k6r/+N8
         yfuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385529; x=1797990329;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=x/E+6JQaf8ZsyetwjqkcNpQ82wgNSbz88lZtORXEktL5DN6v81AJlpKe8pPPWNXxPM
         mUCBkPRSXYjLRT4GepyWxtxiF1Gdy7eZqj7mVLlfioG/xOebSulK8h58XpgQMH4RcEnp
         2LEVF0zAaJARppLNlgHYBh2X6MT1PWLmewqP8JyUBxVwXC22jt1UaEhTHoPhhOJ72Il4
         LpJtvxMkoe6U3UtOhBdXBu5yW/2GFQ8K7ajuhNsXxttc/vgrOpLlFxSgPbyQLR8bDCBQ
         N7e7JuWnNjTag4OqcgiBnjZLMr47p2dcjT4EDQi5nPkKfSIu4bRNEavi8g6+2SmztbRN
         uidw==
X-Forwarded-Encrypted: i=1; AL+hErFvKdNAbwIYlzob+k+ke2J39eQ468aF8nBY5a4RaeQydreVXw2rprL8pzel9cJnTwJQc7nrXdoJUh/GRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpQijYK7fu1nr6g4tUuWjgL1NCQBjMWBdaznxiYWfkmDi0FY3G
	6Bo6vyxzD7dKN21LT5Jrf/HT0msO/XEJh+LzM166Vf4JgHYNOGmOXMC+N1dd8VUncGC0XcDVdEi
	q3lI0P5zdfWulUt+/r8YaWSPI+hn3Nz0m49EdFlQsNflwmOJyoHns3kb/16uQWCOoJWo/Za6sWs
	wD
X-Gm-Gg: AZFdTZd7hb7IBUXVIwz1lctPj14U4sIrOSR9v2UiQKWji5v7hQV0YLkmg/QDlJ+JD2e
	1YU740Jk7OGwkAfanIe7EP1U6CsmOxuJY3wewHT8Q7fpX5pqgJgrL6J+0g2/Y8CyV+fr6XUH5SL
	3vK5IaUtY9FxelvFUVnvfoapNx8KfHPn7tPegjZFu19/H6apsZg4h73xvpOgY354O26tIKxaUUG
	sNXjyTYgq71vfzJK9B0vvHsat5co6g9Fy/rvQHEASUa/MuqU3dM/4ndSp1YOdYDaXoxZGXmMCpM
	3BHSd1KIZ0yC3fSi9oeVnhuaXYsG85RNtmOZ9r+9JzEF3O6Lg+ZAeohNDYwAMySJyZxxu1nG6bb
	aGrZwQYpAPNEZnvAu1MED3qjNZefKXI09r0Fn9nwgLuXD0v6jP4aAa0ZbaV7TQY6JvProij71Ir
	5ODDaaDZy8gtpe6mX474OOqUBPczFfDJ3iSA==
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608680b3a.6.1797385529022;
        Tue, 15 Dec 2026 17:45:29 -0800 (PST)
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608649b3a.6.1797385528430;
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Received: from [10.133.33.82] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3411831b3a.22.2026.12.15.17.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Message-ID: <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 09:45:18 +0800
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
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YhiJ576TLXvs494aZ2qb2GKa_y9cMf-9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX9D1HhkBEa8i4
 ER4ppqHXb6el7052b/rnlv6nwK+NS5d6MY2eD7sv83spK8JsdM17awpHYqCNBKLIBB6IMDdS/O6
 18pBd7dzrzFCwI6kkdt3W0G9R9iacfo=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21ed39 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=auk_UbF8516wwjIPHRUA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX6acQaH3S/EMt
 Z8bQPgbTTHDCMcJambd91p27fOjUqfMVK8RMM1XrbtFJvQT2CzFe+i7geTea1FT3u5LREO/lanu
 zHkn56kmsoNBDHAggVq1AM2eZao9Y22Ozj/198r4+Gyhu7c7Hfp18lPQKO706RJMkYy5gzDPtYf
 ClVm6xYi4AUyPRP7Fo6d1BCqUnvT3+S4bqXnNQiCciT4kq1ivJ1kvvzFmCaPWk3EwU//BeGCVPE
 PikqkspWLJ2lFY8+0iDtsTGDqsG8WBIQXsIOjGBZovSpzjhpafwSSSSZdqf1joiqMh4jk1WEsg1
 yEb7FiH7QL2YZaQJsfYclO26ZhSKTdxIZ2GDVPKxDYxESMrfrzAXj0rmalKh113LZqNVcLejUk0
 0kRbI0FXLQqspshv8VkRRQwBNmyaD7DacsL3AyQ3GNfMzWaVS1ZgZXa2o3Zp03Ot9A6mIhjMl+a
 HHJfBXGcOkZrbIFhlLg==
X-Proofpoint-ORIG-GUID: YhiJ576TLXvs494aZ2qb2GKa_y9cMf-9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160006



On 12/15/2026 6:57 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 14/12/2026 14:55, Yin Li wrote:
>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>
>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>> cannot be probed yet.
>>
>> Add support to discover memory-controller MSCs from the device tree:
>> derive the component id from the NUMA node and create a 'memory' class
>> RIS, and treat a memory parent as accessible from all CPUs.
>>
>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>> [ morse: split out of a bigger patch, added affinity piece ]
>> Signed-off-by: James Morse <james.morse@arm.com>
>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>    for component_id and compare against ~0U; drop the arm,mpam-memory
>>    handling (a phandle to an external memory node), unsupported by
>>    arm,mpam-msc.yaml ]
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>> ---
>>   drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>   1 file changed, 29 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index bc8d45a3a392..51cb7e691e1a 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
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
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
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
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
>>   
>>   static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
> 
> How does this work? I thought you were allowing the memory MSC to be at root level.
> 

Hi Ben,

Yes, this series supports memory-controller MSCs only as direct children 
of the DT root, as shown in the binding example. The existing root-level 
path in update_msc_accessibility() handles them, so they never reach 
this branch.

I missed the "memory" parent check. I'll drop it in v7.

Thanks,
Yin

> Thanks,
> 
> Ben
> 
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
>>
> 

-- 
Thx and BRs,
Yin

