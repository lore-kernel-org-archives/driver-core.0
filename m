Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318238;
	b=qK1ES7Ty6kDgp33vPi6oNQStZGkKEaz09SMdOXIflUENuy0VFLCMJK3aQhV0dan9sjT5
	 K1NwT7zpKNFS+y3kvtT9RIrW3AAzKgtqLFiuodSA86hcib7cIE/TaymcWkbG/nQosGajh
	 qv4cj/n8vUNijGif0+vpPucJ/VvdjNuXpWdbi/zZAB0IuQq3BiOF7yZtLX7Mt+pONsZYj
	 r0tDKpU0S+5WpkNLEt77Q8zyK34tN7QAvUNuK2n9m0GxQqyiDY5s/ejr/EnnYI2uxvRWk
	 YR9Fx2dWUY2qftO0P/6XHpt5LouwKQcBT5XhN8fiYq5SjfurGcM/04IKb2Nf+3M8vPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
	b=XVteEK7KCDTEeR+nTOyuVwVoj3L/zMM3EdbG7uyUd54nslo82Lyy4xye7RPVaWJG52wu
	 f+b6Cj3WYclTpxJi/yCV0Q1t+uy4DywZk2+CXSeqZgu+6nhZwSOaZGo8wXiDZOiFTs2aE
	 GMuJHD2Vt1EwoYCgHvRvhsd4FOYBTGgCFBPX6vNBUG5IO3kigYVVfnJuLQ6/AzCae3AtM
	 L9wozQeRdn2669wHjbOXB+/vWAvH4XFJBGirML7l8Yy3RTIFug/dKnJa7m9V41YnDvAed
	 Ylp7qpKQ59dnVuUKzKaBMlqZq/pzHXvqhAfc/A0UXiWWdfAcv2KpPORiZQXFV5AAU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qvku6aIG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFF8606A33E
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 07:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFF8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTFzyq0V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qvku6aIG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tvVB1465469
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 07:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=; b=GTFzyq0V9/Q7sG7D
	cfKnifBexY8Nti5Jt4kj33j/CLhyND4vfe8CDfUyZrOGe00hRInRuxZ0ZdDnppNU
	NPbBAams46v1AR7G39IL0zQMHYnS6mPG64mCqRSByPY9bWeh+eLZcqYrlFCn1QY9
	p3b2W6PotdlVBD5RBwyuLE16xMVwweZsSRQ/FlipYteCUkMEBBTHGXO5/dAhk8er
	7eEEIfmH31/nMFYrvf1qd+Gr67TGGAgWAtNKlgfHFQbYR8hRQBN6rr7ieKmoq8Hr
	hmoJlTiYEJ6J+0JSXqwXsaH5qOGjiMOXE3qEmVOev6KL2LFw9FsTOAOOBerCuWQw
	bHKjwQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40e71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 07:03:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso471689a91.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 23:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318237; x=1797923037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=Qvku6aIG9Hm3nSr9uNRszj/0AuXgUTk/SHqW3U8R6eE1AOm2Fg5Okxme2ddYHqOP38
         xIAbMVMiXQV0lKtrBCRtklJvGpSD8H3HSv5TU1bfEyH/baA3aBajgt8ns93dtHfp/olH
         aFPm30XjcWPdZUPHn42Ws3R3XDqfLMW0860DqfLoq5ZhJHydDmOkmpxrrU0w5KA5ibn3
         krvZBlsMSzUTHWwSKTHWxW8Gi8ioRjv51uQ5i9rAxXBYGKqMtkpw8+sHr4DRApOXVDLz
         /E2P/GjLiw4/6FQ0naziiTju6f/oZ1LzWrVY0t4qj8HDlPl5OQdbJ+rBleqlfG9Bcl22
         RtLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318237; x=1797923037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQk8oNye+Nxg/9IIZvU4xvCPU+iUvOIlbcoLj0aGjbc=;
        b=EUAngfq8/0Ok2MJGOGZcW5RgduA5+0fIqxtgF2+Mer+bkLlp9Ow1wf4N5fn2pDND84
         C9QVvnFqRauSEAzcWJfKW6sbP/1xCtDZP9jaz1N8Hr2D6kg0D/g8FIUNTgZA8YELfW5N
         UGs5DjCr3iC6l/u5Zr6Y2R/F94o7VaXOXsqeL9sN8YRtdprl6Dw26KZl2cBJMxSu369A
         iVNHp/qX6INxoO2KgvIszmlL93/Qwlf2agGsBtyEPymrM+jr2x6LYfjCgVY+iaikuLhd
         AFgP8bX/573aS5XFTpKDvvDunoKanHOXii9vuJGiLnOB1kV+y9UDb7YW+qAlCtNQVQj+
         ZauA==
X-Forwarded-Encrypted: i=1; AL+hErFXmf3vLR5RmwcXZFDATJA6LE7ipYbO1tvDkAbj4G1bCQGaUQiRMRO75B4z18Cad68pslEET2/5QG2lSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQb3ycs/FV1hHJ7VzMIcvObgtNtivu/HCtu+MlGe7wxtm94rbk
	NS6qmYnBldjBz0YDBAWg8jZhbwH4fEXzMhA0NDLHA41xsl+LUKocFGrh5H4ef2UyDukZSA2tcbE
	lwQ/yyeknMHVUxGsPJsLLk06FudC2vLyCKjolTM2rrXOQYGaJ9CVj+l2zuJBrvHgk4g==
X-Gm-Gg: AZFdTZegfJ427TC63JwNHeuUTmaTGHin/C2kCwdr96jIwkw9heL48u58e+1vNxPNGD5
	YFq8dKKCkmBbVBin2ampTlQQ/NoQCORclWEcPQV1owViMqvrUgAsifQnwhn34wtf4kec4+nq4/x
	zcj/4itvka8IZ0rIMERjmCpEhe/EE1sfauk5TpfopZdYn69oIf+Pif/yuPYKAyK4FTVJq5NTvnu
	tqwJL8sm+a6bJ/hZxMOqCiK9RaOlP3ZlWHJDXPtWlHAmjRc4CMTS0O+UDWRtYGKhTT4wnTPYCI6
	24XdyaaSY1nEgeH0hs/6HiMO9g/9YUipGPttMWy5+niwGoRw+2cmqCatwI0wR7ZGW6z9PqSQ7op
	VmjBFp38ttay2ZqL8u6gFvIG++LWuL5WnD2SVxU8U74Woy9go2i9NCCMcWv3N9JzbGBb+hTFlFO
	zekeWLqGFwPRVcUFUVWtj1dU+g/uOj9tTFOvyFLdz1UmCLaw==
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815791a91.2.1797318236466;
        Mon, 14 Dec 2026 23:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a4:b509:88bd with SMTP id 98e67ed59e1d1-3b931c9ca72mr815764a91.2.1797318235962;
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Received: from [10.133.33.74] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1924194a91.17.2026.12.14.23.03.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:03:55 -0800 (PST)
Message-ID: <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:03:33 +0800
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
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261215-petite-garrulous-capybara-bc37c1@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20e65d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KhlFIAADrHikXfkOj7sA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: HdTRtRXLFmsoqunT4UswfvcSlU-lV-ON
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfX2sMQnpwlOoSR
 bPwV39q3fn3QcRy6+J7wYGHKLy8CQfShwUmeBII4Btdzwx7LMQgFBcf3TBE/yGZCRyujAUv7CW7
 EUUIi6QI4YWswbyzk/4U39MuG4cOgn13s7KeC+LTmGSQGXgjMmf6bxU1REn3PXwaJye0ebCH6+L
 62TSwdrf77eXu9mTV7aGL81bhLpdU7CaU0rA8+5ubM4EnRiMRCT55yqm2BQ6dRdDBJYAR/KC/+R
 9bX5PuGf3pieQ1TdLyR0+ilT7fkWGH68R5tLoj+uKe9buvNagtRSV8Zz1p2DvDVOwnajEC/oGYm
 KTbBHsgrWRreJSQw/5uPcoNbzdKGrq/Tr8LWmP9kHboHwvw+Eexj6kO/REPNgJ0vipHwbnIYIKt
 NwVaRT3xTFyLP5Sb5+1yr34/Al/my5p/ip+fVyeAfuqpWn64LnRBlNtQA94m+kM3KzIttk6vfgo
 y2jIgnh/b2GIRiaxGrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNyBTYWx0ZWRfXyPTXqYruBOu+
 4IgvSZ0/kbq3Tv/R0p8ARe+RgUaYIN4WMC8n19j318+6tTBsfJHIrkYHC4XxmJZ7xCCZ3mq6y4K
 uLOjhzbxqQMZStVKdOvbzwgKjBeA4BI=
X-Proofpoint-GUID: HdTRtRXLFmsoqunT4UswfvcSlU-lV-ON
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150027



On 12/15/2026 12:52 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
>> +  msc@0:
>> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - ranges
>> +  - "#address-cells"
>> +  - "#size-cells"
>> +  - cache-level
>> +  - cache-unified
>> +  - msc@0
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    cache@19870000 {
>> +        compatible = "qcom,nord-l2-cache", "cache";
>> +        reg = <0x19870000 0x2000>;
>> +        ranges = <0x0 0x19870000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
>> +        cache-level = <2>;
>> +        cache-unified;
>> +        cache-size = <0xc00000>;
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
> 
> So the same address space as parent meaning it is not a separate device.
> 
> No need for child node at all.
> 

Hi Krzysztof,

On Nord, the MSC is a hardware sub-block of the L2 cache, and that
window contains only MSC registers.

I propose keeping the MSC child to reflect that hardware relationship
and dropping reg from the cache node. The parent would use ranges only
for address translation, and the child would be the only node with a
reg property for that window.

Thanks,
Yin


> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

